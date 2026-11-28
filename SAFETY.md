# Safety rules — قواعد الأمان

These rules are requirements, not guidelines. Code that breaks one does not ship. Each rule names
where it is enforced and which tests prove it. A rule marked *planned* is not enforced yet; the step
that will enforce it is named.

| # | Rule | Enforced in | Proof |
|---|------|-------------|-------|
| 1 | **Closed content.** The child only ever hears or sees words from the reviewed lexicon. Nothing is generated at runtime: no LLM, no free text, no open chat. | `Lexicon.approvedForLabel` returns only entries from the loaded pack. `TutorSession` only shows `ShowWord` (a lexicon entry) or `ShowPhrase` (a fixed phrase). | `lexicon_test.dart`, `tutor_session_test.dart` (every test asserts only allowed audio is played) |
| 2 | **No guessing.** Below a confidence threshold, when the two best guesses are close, when a blocked object is anywhere in view, or for any object not on the allow-list, the device says a fixed, friendly "let's try another one". | `SafetyGate.decide`, fed by `DetectionFocus`, which keeps only objects under the centre of the picture but keeps blocked objects anywhere. Floors in `SafetyPolicy` (confidence ≥ 0.6, margin ≥ 0.1) that `TutorConfig` cannot go below. Blocked labels are also rejected by the content validator. | `safety_gate_test.dart`, `detection_focus_test.dart`, `content_validator_test.dart` |
| 3 | **Images and audio stay in memory.** Camera frames and microphone audio are never written to storage and are wiped after each word. | `Frame.wipe` runs right after recognition, before anything is said, and again on every exit path. `Listener` returns only whether the child spoke, never audio. Adapters must not write to storage: *checked in steps 3–4*. | `tutor_session_test.dart` (every test asserts frames are wiped before speaking) |
| 4 | **No network while a child is using it.** No accounts, ads, third-party analytics or in-app purchases. | The engine package has no network dependency. App-level: *planned, step 5*. | `pubspec.yaml` has no runtime dependencies |
| 5 | **Minimal progress data.** Progress stores word id, attempts and stars only. Never the child's name, face or voice. | `WordProgress` has only those three fields. | `tutor_session_test.dart` |
| 6 | **Always encouraging.** No "wrong" for a 3-year-old. The worst outcome is "let's say it together". | `SafePhrase`: four fixed, diacritized, gender-neutral phrases. Silence leads to "let's say it together" and the word again. | `safe_phrase_test.dart`, `tutor_session_test.dart` |
| 7 | **Time and volume limits.** 15-minute sessions by default, a daily limit set by parents, volume capped at a safe level. | Session limit: `TutorSession` says "time for a break" and ends; `TutorConfig` caps it at 30 minutes. Daily limit and volume: *planned, step 5*. | `tutor_session_test.dart` |
| 8 | **Parent gate.** Settings and content updates sit behind a parent check. | *planned, step 5*. | — |
| 9 | **Only reviewed, signed content.** An entry is served only when a named Arabic reviewer approved it. Content packs will be signed so nobody can slip in foreign content. | Review: `ReviewStatus.approved` + reviewer + date, checked by the validator and by `approvedForLabel`. Signing: *planned*. | `content_validator_test.dart`, `lexicon_test.dart` |

## Content rules checked by the validator

- Every Arabic word is fully diacritized (تشكيل كامل). Exceptions: long-vowel letters (ا ى آ, و after
  ḍamma, ي after kasra), the silent ل of a sun-letter الـ, and the last letter of a word (pausal form).
- Only Arabic letters, diacritics and single spaces in Arabic fields.
- A root (جذر) has 3 or 4 Arabic letters, or is absent for loanwords.
- Every vision label maps to exactly one entry, and no blocked label (person, knife, scissors,
  wine glass…) appears.
- Every entry has a category, an English word and a minimum age of 3 or 6.
- An approved entry names its reviewer and review date.

## Seed content status

The words in `content/lexicon.json` were drafted by Claude and are all marked `draft`. **None of them
is served to a child until an Arabic teacher reviews the diacritics, the root and the related words
and marks the entry `approved`.**
