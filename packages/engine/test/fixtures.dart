/// Builders for small content packs used across tests.
library;

Map<String, Object?> entry({
  String id = 'cup',
  List<String> visionLabels = const ['cup'],
  String arabic = 'كُوب',
  List<String>? root = const ['ك', 'و', 'ب'],
  List<String>? relatedWords,
  String english = 'cup',
  String gender = 'm',
  String category = 'household',
  int minAge = 3,
  String? audio = 'audio/ar/cup.opus',
  Map<String, Object?>? review,
}) => {
  'id': id,
  'visionLabels': visionLabels,
  'arabic': arabic,
  'root': ?root,
  'relatedWords': ?relatedWords,
  'english': english,
  'gender': gender,
  'category': category,
  'minAge': minAge,
  'audio': ?audio,
  'review': review ?? approvedReview,
};

const Map<String, Object?> approvedReview = {
  'status': 'approved',
  'reviewer': 'Test Reviewer',
  'date': '2026-11-28',
};

const Map<String, Object?> draftReview = {'status': 'draft'};

Map<String, Object?> pack(List<Map<String, Object?>> entries) => {
  'schemaVersion': 1,
  'packId': 'test_pack',
  'language': 'ar',
  'entries': entries,
};
