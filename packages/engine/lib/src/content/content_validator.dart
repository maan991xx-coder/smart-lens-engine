import '../safety/safety_policy.dart';
import 'arabic_text.dart';
import 'lexicon_entry.dart';

/// One problem in a content pack, located by a JSON path such as
/// `entries[3].arabic`.
final class ContentIssue {
  const ContentIssue(this.path, this.message);

  final String path;
  final String message;

  @override
  String toString() => '$path: $message';
}

/// The outcome of checking a content pack. [entries] holds only the entries
/// that passed every check; any issue at all means the pack must not load.
final class ValidationResult {
  const ValidationResult({
    required this.packId,
    required this.entries,
    required this.issues,
  });

  final String? packId;
  final List<LexiconEntry> entries;
  final List<ContentIssue> issues;

  bool get isValid => issues.isEmpty;
}

/// Checks a decoded content pack against the rules in SAFETY.md.
///
/// The check is strict: unknown keys, wrong types and missing fields are all
/// issues, because a pack that half-loads is a pack nobody reviewed.
abstract final class ContentValidator {
  static const int supportedSchemaVersion = 1;

  static const Set<String> _packKeys = {
    'schemaVersion',
    'packId',
    'language',
    'entries',
  };

  static const Set<String> _entryKeys = {
    'id',
    'visionLabels',
    'arabic',
    'root',
    'relatedWords',
    'sentences',
    'english',
    'gender',
    'category',
    'minAge',
    'audio',
    'review',
  };

  static const Set<String> _reviewKeys = {'status', 'reviewer', 'date'};

  static const Set<String> _sentenceKeys = {'arabic', 'audio'};

  /// Most sentences an entry may carry.
  static const int maxSentences = 3;

  static final RegExp _slug = RegExp(r'^[a-z][a-z0-9_]{0,47}$');
  static final RegExp _visionLabel = RegExp(r'^[a-z][a-z0-9 ]{0,47}$');
  static final RegExp _english = RegExp(r"^[A-Za-z][A-Za-z '\-]{0,47}$");
  static final RegExp _audioPath = RegExp(r'^audio/ar/[a-z0-9_]+\.opus$');
  static final RegExp _isoDate = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  static ValidationResult validate(Object? json) {
    final issues = <ContentIssue>[];
    final entries = <LexiconEntry>[];

    if (json is! Map<String, Object?>) {
      return ValidationResult(
        packId: null,
        entries: const [],
        issues: const [ContentIssue(r'$', 'pack must be a JSON object')],
      );
    }

    _rejectUnknownKeys(json, _packKeys, r'$', issues);

    if (json['schemaVersion'] != supportedSchemaVersion) {
      issues.add(
        const ContentIssue('schemaVersion', 'must be $supportedSchemaVersion'),
      );
    }

    final packId = json['packId'];
    if (packId is! String || !_slug.hasMatch(packId)) {
      issues.add(const ContentIssue('packId', 'must be a lowercase slug'));
    }

    if (json['language'] != 'ar') {
      issues.add(const ContentIssue('language', 'must be "ar"'));
    }

    final rawEntries = json['entries'];
    if (rawEntries is! List<Object?> || rawEntries.isEmpty) {
      issues.add(const ContentIssue('entries', 'must be a non-empty list'));
    } else {
      final seenIds = <String>{};
      final labelOwner = <String, String>{};
      for (var i = 0; i < rawEntries.length; i++) {
        final entry = _validateEntry(rawEntries[i], 'entries[$i]', issues);
        if (entry == null) continue;

        if (!seenIds.add(entry.id)) {
          issues.add(
            ContentIssue('entries[$i].id', 'duplicate id ${entry.id}'),
          );
          continue;
        }
        var labelClash = false;
        for (final label in entry.visionLabels) {
          final owner = labelOwner[label];
          if (owner != null) {
            issues.add(
              ContentIssue(
                'entries[$i].visionLabels',
                '"$label" already belongs to $owner',
              ),
            );
            labelClash = true;
          } else {
            labelOwner[label] = entry.id;
          }
        }
        if (!labelClash) entries.add(entry);
      }
    }

    return ValidationResult(
      packId: packId is String ? packId : null,
      entries: List.unmodifiable(entries),
      issues: List.unmodifiable(issues),
    );
  }

  static LexiconEntry? _validateEntry(
    Object? raw,
    String path,
    List<ContentIssue> issues,
  ) {
    if (raw is! Map<String, Object?>) {
      issues.add(ContentIssue(path, 'entry must be a JSON object'));
      return null;
    }
    final before = issues.length;
    _rejectUnknownKeys(raw, _entryKeys, path, issues);

    final id = raw['id'];
    if (id is! String || !_slug.hasMatch(id)) {
      issues.add(ContentIssue('$path.id', 'must be a lowercase slug'));
    }

    final visionLabels = _stringList(raw['visionLabels']);
    if (visionLabels == null || visionLabels.isEmpty) {
      issues.add(
        ContentIssue(
          '$path.visionLabels',
          'must be a non-empty list of strings',
        ),
      );
    } else {
      for (final label in visionLabels) {
        if (!_visionLabel.hasMatch(label)) {
          issues.add(
            ContentIssue(
              '$path.visionLabels',
              '"$label" must be lowercase letters, digits and spaces',
            ),
          );
        }
        if (SafetyPolicy.blockedVisionLabels.contains(label)) {
          issues.add(
            ContentIssue(
              '$path.visionLabels',
              '"$label" is blocked by the safety policy',
            ),
          );
        }
      }
      if (visionLabels.toSet().length != visionLabels.length) {
        issues.add(ContentIssue('$path.visionLabels', 'duplicate label'));
      }
    }

    final arabic = raw['arabic'];
    if (arabic is! String) {
      issues.add(ContentIssue('$path.arabic', 'must be a string'));
    } else {
      _checkArabic(arabic, '$path.arabic', issues);
    }

    final rawRoot = raw['root'];
    List<String>? root;
    if (rawRoot != null) {
      root = _stringList(rawRoot);
      if (root == null ||
          root.length < 3 ||
          root.length > 4 ||
          !root.every(ArabicText.isSingleBareLetter)) {
        issues.add(
          ContentIssue(
            '$path.root',
            'must be 3 or 4 single Arabic letters, or absent for loanwords',
          ),
        );
      }
    }

    final rawRelated = raw['relatedWords'];
    var relatedWords = const <String>[];
    if (rawRelated != null) {
      final list = _stringList(rawRelated);
      if (list == null) {
        issues.add(
          ContentIssue('$path.relatedWords', 'must be a list of strings'),
        );
      } else {
        relatedWords = list;
        for (var j = 0; j < list.length; j++) {
          _checkArabic(list[j], '$path.relatedWords[$j]', issues);
        }
        if (list.isNotEmpty && root == null) {
          issues.add(
            ContentIssue('$path.relatedWords', 'related words need a root'),
          );
        }
      }
    }

    final sentences = _validateSentences(
      raw['sentences'],
      arabic is String ? arabic : null,
      '$path.sentences',
      issues,
    );

    final english = raw['english'];
    if (english is! String || !_english.hasMatch(english)) {
      issues.add(ContentIssue('$path.english', 'must be a short English word'));
    }

    final rawGender = raw['gender'];
    final gender = rawGender is String ? Gender.tryParse(rawGender) : null;
    if (gender == null) {
      issues.add(
        ContentIssue('$path.gender', 'must be "m" or "f" (هَذَا or هَذِهِ)'),
      );
    }

    final rawCategory = raw['category'];
    final category = rawCategory is String
        ? Category.tryParse(rawCategory)
        : null;
    if (category == null) {
      issues.add(
        ContentIssue(
          '$path.category',
          'must be one of ${Category.values.map((c) => c.name).join(', ')}',
        ),
      );
    }

    final minAge = raw['minAge'];
    if (minAge is! int || !SafetyPolicy.allowedMinAges.contains(minAge)) {
      issues.add(
        ContentIssue(
          '$path.minAge',
          'must be one of ${SafetyPolicy.allowedMinAges.join(', ')}',
        ),
      );
    }

    final audio = raw['audio'];
    if (audio != null && (audio is! String || !_audioPath.hasMatch(audio))) {
      issues.add(
        ContentIssue('$path.audio', 'must look like audio/ar/<name>.opus'),
      );
    }

    final review = _validateReview(raw['review'], '$path.review', issues);
    if (review != null &&
        review.isApproved &&
        sentences.any((s) => s.audio == null)) {
      issues.add(
        ContentIssue(
          '$path.sentences',
          'an approved entry needs a recording of every sentence',
        ),
      );
    }
    if (review != null && review.isApproved && audio == null) {
      issues.add(
        ContentIssue(
          '$path.audio',
          'an approved entry needs its recorded audio',
        ),
      );
    }

    if (issues.length != before) return null;

    return LexiconEntry(
      id: id as String,
      visionLabels: List.unmodifiable(visionLabels!),
      arabic: arabic as String,
      root: root == null ? null : List.unmodifiable(root),
      relatedWords: List.unmodifiable(relatedWords),
      sentences: List.unmodifiable(sentences),
      english: english as String,
      gender: gender!,
      category: category!,
      minAge: minAge as int,
      audio: audio as String?,
      review: review!,
    );
  }

  /// Short example sentences that use the word, for the device to say after
  /// naming it. Each is fully diacritized and must contain the word.
  static List<Sentence> _validateSentences(
    Object? raw,
    String? word,
    String path,
    List<ContentIssue> issues,
  ) {
    if (raw == null) return const [];
    if (raw is! List<Object?> || raw.length > maxSentences) {
      issues.add(
        ContentIssue(path, 'must be a list of at most $maxSentences sentences'),
      );
      return const [];
    }
    final out = <Sentence>[];
    for (var j = 0; j < raw.length; j++) {
      final item = raw[j];
      final itemPath = '$path[$j]';
      if (item is! Map<String, Object?>) {
        issues.add(ContentIssue(itemPath, 'must be a JSON object'));
        continue;
      }
      _rejectUnknownKeys(item, _sentenceKeys, itemPath, issues);
      final text = item['arabic'];
      final audio = item['audio'];
      final before = issues.length;
      if (text is! String) {
        issues.add(ContentIssue('$itemPath.arabic', 'must be a string'));
      } else {
        _checkArabic(text, '$itemPath.arabic', issues);
        if (word != null &&
            !ArabicText.stripDiacritics(
              text,
            ).contains(ArabicText.stripDiacritics(word))) {
          issues.add(
            ContentIssue('$itemPath.arabic', 'must use the word "$word"'),
          );
        }
      }
      if (audio != null && (audio is! String || !_audioPath.hasMatch(audio))) {
        issues.add(
          ContentIssue(
            '$itemPath.audio',
            'must look like audio/ar/<name>.opus',
          ),
        );
      }
      if (issues.length == before) {
        out.add(Sentence(arabic: text as String, audio: audio as String?));
      }
    }
    return out;
  }

  static Review? _validateReview(
    Object? raw,
    String path,
    List<ContentIssue> issues,
  ) {
    if (raw is! Map<String, Object?>) {
      issues.add(ContentIssue(path, 'must be a JSON object'));
      return null;
    }
    _rejectUnknownKeys(raw, _reviewKeys, path, issues);

    final rawStatus = raw['status'];
    final status = rawStatus is String
        ? ReviewStatus.tryParse(rawStatus)
        : null;
    if (status == null) {
      issues.add(ContentIssue('$path.status', 'must be draft or approved'));
      return null;
    }

    final reviewer = raw['reviewer'];
    final date = raw['date'];
    if (reviewer != null && (reviewer is! String || reviewer.trim().isEmpty)) {
      issues.add(ContentIssue('$path.reviewer', 'must be a non-empty name'));
    }
    if (date != null && (date is! String || !_isRealDate(date))) {
      issues.add(ContentIssue('$path.date', 'must be a real YYYY-MM-DD date'));
    }
    if (status == ReviewStatus.approved) {
      if (reviewer == null) {
        issues.add(
          ContentIssue('$path.reviewer', 'approved entries name a reviewer'),
        );
      }
      if (date == null) {
        issues.add(ContentIssue('$path.date', 'approved entries carry a date'));
      }
    }
    return Review(
      status: status,
      reviewer: reviewer is String ? reviewer : null,
      date: date is String ? date : null,
    );
  }

  static void _checkArabic(
    String text,
    String path,
    List<ContentIssue> issues,
  ) {
    for (final problem in ArabicText.checkFullyDiacritized(text)) {
      issues.add(ContentIssue(path, '"$text" $problem'));
    }
  }

  static bool _isRealDate(String value) {
    if (!_isoDate.hasMatch(value)) return false;
    final parsed = DateTime.tryParse(value);
    return parsed != null && parsed.toIso8601String().substring(0, 10) == value;
  }

  static List<String>? _stringList(Object? raw) {
    if (raw is! List<Object?>) return null;
    if (!raw.every((e) => e is String)) return null;
    return raw.cast<String>();
  }

  static void _rejectUnknownKeys(
    Map<String, Object?> map,
    Set<String> allowed,
    String path,
    List<ContentIssue> issues,
  ) {
    for (final key in map.keys) {
      if (!allowed.contains(key)) {
        issues.add(ContentIssue('$path.$key', 'unknown key'));
      }
    }
  }
}
