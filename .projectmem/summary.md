# projectmem - arabic_learn

_Last updated: 2026-12-25_

## Project purpose
Production-ready Flutter template - DDD (Domain-Driven Design) va Clean Architecture asosida.

## Recent issues
- [OPEN] #0002 Online tutor gives no answer on a real iPhone SE (release build, iOS 27.2.1): the chat shows "Javob kelmadi. Internetni tekshirib, qayta so'rang". Same message for any Gemini error, so the real cause is hidden. [lib/application/tutor/tutor_cubit.dart] (open)
  - Partial attempt: Found the cause of the silent tutor on iPhone: exchangeRecaptchaEnterpriseToken returns 403 "App attestation failed". reCAPTCHA scored today's request 0.1 (0.9 on 24 Dec), the App Check threshold is 0.5 by default. Same 403 in the simulator. Moved _activateAppCheck() before the auth listener, because Firestore asked for a DeviceCheck token first (400 App not registered); that is a separate bug and does not raise the score. [lib/infrastructure/services/sync/sync_service.dart]
  - Partial attempt: Debug token from .env.local.json (git-ignored, --dart-define-from-file) makes Gemini answer: two role-plays reached their goal in the iOS simulator. Installed on the iPhone SE, not confirmed there yet. The start-up DeviceCheck 400 comes from the SDK's own token refresher, not from our order of calls. [lib/infrastructure/services/sync/sync_service.dart]
- [DONE] #0001 Progress (scores, review deck, streak) is stored in the temporary directory, so iOS/Android can delete it when storage is low [lib/infrastructure/services/cache/cache_service.dart:14] -> CacheService opens Hive in the application support directory and moves app.hive/secure.hive there once; test/cache_service_test.dart passes and the iOS simulator showed old progress (2/23 lessons, lesson 3) after the move and after a restart [lib/infrastructure/services/cache/cache_service.dart] (fixed)

## Decisions
- ...4 earlier decisions not shown (`pjm search`, or `search_events(query)` via MCP)
- Lessons are 4 steps (words, explanation, examples, practice), step saved as step_<id>. Practice is generated from lesson words (meaning/arabic/listen) + JSON quiz (shuffled, Uzbek via questionUz/optionsUz) + up to 2 build-the-sentence. Wrong words go back to review due now. Uzbek fields: topicUz, explanationUz, uzbek on words/examples, shown when locale is uz. (recorded 2026-12-18) [lib/application/quiz/quiz_cubit.dart]
- Bayna Yadayk 1A = 32 app lessons (ids 1001-1032): each book unit (9 book lessons) becomes 4 app lessons: own dialogue, words 1, grammar, words 2 + numbers. Word pool from the book's per-unit vocabulary index; dialogues and sentences are our own. (recorded 2026-12-18) [assets/content/bayna1.json]
- Practice ends with a speak exercise (speech_to_text, right when 80% of the target's words are heard; plainArabic drops harakat and letter variants; "Can't speak now" removes the exercise) and a write exercise (trace the faded word on a canvas, or write it in a notebook from memory, then self-check). Tutor answers have a listen button that reads only the Arabic parts. (recorded 2026-12-18) [lib/presentation/pages/quiz/widgets/speak_write.dart]
- iOS plugins use Swift Package Manager for this project only (pubspec flutter.config.enable-swift-package-manager: true; global flutter config stays off). flutter_gemma, flutter_tts and large_file_handler have no SPM support and still come from CocoaPods. (recorded 2026-12-18) [pubspec.yaml]
- Firebase sync and Google sign-in now run on web, Android and iOS. iOS app 1:929398579537:ios:21aac41fed72c4e67af370 (bundle uz.arabiclearn.arabicLearn) options live in lib/firebase_options.dart; Info.plist has the reversed client ID and encoded app ID URL schemes. No GoogleService-Info.plist. (recorded 2026-12-18) [lib/firebase_options.dart]
- Madinah 1 is rebuilt to follow the book lesson by lesson: every word and grammar point from the English KEY (audit in scratchpad book1/audit.json: 432 words, 124 grammar points; old app had 85 words in the right lesson). Lesson ids 1-23 stay the same. Explanations, examples and quizzes are our own writing; no book sentences, dialogues or exercises are copied. (recorded 2026-12-18) [assets/content/madinah1.json]
- Listening practice (route /lessons/:id/listen) reuses QuizPage/QuizCubit with listening=true: Arabic-only exercises (picture, look, listen, build by ear, speak), auto-play audio, Arabic instructions and feedback. It does not save the lesson score or unlock lessons; missed words still go to review. (recorded 2026-12-21) [lib/application/quiz/quiz_cubit.dart]
- Madinah 2-3 content was compared with the book scans (rendered with PDFKit, read by 8 read-only agents): 1308 missing words and grammar paragraphs for 62 lessons were added in our own words; no book sentences copied. Tutor now gets the last lesson's title/words in its system prompt, has an Arabic-only mode (answers read aloud) and a mic (speech_to_text). (recorded 2026-12-21) [assets/content/madinah2.json]
- Words have an optional Arabic `plural` field shown under the word in every language; do not write "(pl. X)" inside the English meaning any more, because Uzbek users never saw it. (recorded 2026-12-23) [lib/domain/models/content/lesson_model.dart]
- Owner decided on 2026-12-23 to bundle the scanned Madinah book pages (text, key, answers) in the app for personal use; the owner states the author permits downloading and using them. Lessons link to their pages through assets/content/book_pages.json. (recorded 2026-12-23) [assets/books/]
- One-minute Arabic listening (after ELLLO's One Minute English): 20 own texts in assets/content/minutes.json, ids 9001+ so best scores reuse the score_ keys. Opened from the courses page, not a sixth tab. Device TTS sentence by sentence with a 1 s pause; about 67 words lasts about 60 s at speed 0.85. (recorded 2026-12-23) [lib/presentation/pages/minutes/minute_page.dart]
- Owner decided on 2026-12-24 that the app teaches the Arabic language only: do not add Quran or religious features. (recorded 2026-12-24)
- Progress lives in Hive appBox, in the application support directory since 2026-12-25 (CacheService.moveBoxes moves the old boxes from the temporary directory once): score_<lessonId> (best quiz %), step_<lessonId>, deck (arabic -> WordCard, 8 Leitner boxes up to 120 days, 10 new words a day), days (streak), last_lesson. Next lesson opens at 80%. Word pictures are SVGs in assets/images/words named by the optional "image" field. [lib/infrastructure/services/cache/cache_service.dart]
- Speak tab becomes active recall in rounds of 10 lines: "Listen and say" (listen without text, read, say from memory) and "Say it in Arabic" (only the meaning), then the learner rates Hard/OK/Easy. Hard sends the word back to today's review and repeats the line in the round; Easy moves a card up only when it is due; sentences have no cards. The phone recognizer drops harakat, so the final rating is the learner's. [lib/application/speak/speak_cubit.dart]
- Tutor role-play: TutorScene (bookshop, directions, new student, doctor) holds the model's role and goal in English; the page has its own translated titles and goals. The student greets first so the tutor answers in its role. Only answer lines without Latin letters are read aloud, because the closing notes quote the student's mistakes. The rules tell the model never to call missing harakat a mistake: typed and recognized Arabic has none. [lib/application/tutor/tutor_cubit.dart]

## Notes
- Arabic TTS: Kokoro-82M and Qwen3-TTS have no Arabic (checked model cards 2026-12-17). Chatterbox Multilingual (MIT) supports ar and keeps harakat as tokens; it runs in ~/tts-lab/.venv-cb (needs setuptools<81 for perth's pkg_resources, device passed as a string 'mps'). It takes 15–55 s per line on an M1 Pro, so it is for offline pre-generation only. Output is in ~/tts-lab/compare_chatterbox.m4a. (recorded 2026-12-17) [~/tts-lab/run_chatterbox.py]
- gotcha: book PDFs in ~/Downloads are scans (no text layer, >100MB so Read refuses). Render pages with PDFKit Swift tool (scratchpad tools/pdftext png). Bayna 1A: book page N = PDF page N+22, unit vocab index at PDF p257-258. res_generator 'continue' key breaks Words (reserved word). (recorded 2026-12-18)
- gotcha: after adding a web plugin (speech_to_text), flutter build web kept a stale .dart_tool/flutter_build/<hash>/web_plugin_registrant.dart without it (MissingPluginException on web). Delete that .dart_tool/flutter_build/<hash> dir and rebuild. (recorded 2026-12-18) [.dart_tool/flutter_build]
- gotcha: WordPicture has its own GestureDetector (bounce on tap); inside a tappable button wrap it in IgnorePointer or it swallows the tap. Madinah Book2/3A/3B PDFs are image scans (no text layer, over 100MB), so content cannot be extracted without OCR. (recorded 2026-12-21) [lib/presentation/widgets/word_picture.dart]
- Madinah 1-3 were checked against OCR of Book1, Book2, Book3A and Book3B and the books' own topic index (Book2 PDF p220-222, Book3B PDF p178-179); 20 grammar gaps and 55 words were added in our own words. Remaining OCR misses are mostly names, exercise terms and OCR errors. (recorded 2026-12-23) [assets/content/madinah3.json]
- gotcha: .projectmem/events.jsonl was git-ignored until 2026-12-24, so when the local file was lost the summary was rebuilt almost empty. 24 entries were restored on 2026-12-25 from session records; the log is now tracked in git, keep it that way. [.projectmem/events.jsonl]
- gotcha: after adding Firebase packages, a release web build showed a blank page (PlatformException channel-error firebase_core initializeCore: web plugin not registered). flutter clean + rebuild fixed it. (recorded 2026-12-18) [lib/main.dart]
- gotcha: a local release web build cannot reach the online tutor (app-check/recaptcha-error on 127.0.0.1). To check the tutor page locally, build a temporary entry point with a scripted TutorService; to check Gemini itself, use a real iPhone, the live site or a debug token the owner allows. [lib/infrastructure/services/sync/sync_service.dart]
- New feature: feat: document issue #0002 regarding silent online tutor on iPhone and update sync service initialization [lib/infrastructure/services/sync/sync_service.dart]
- New feature: feat: add .env.local.json to .gitignore and document debug token for app check [lib/infrastructure/services/sync/sync_service.dart]

## Key files
- `lib/application/tutor/tutor_cubit.dart`
- `.claude/skills/verify/SKILL.md`
- `.env.dev.json`
- `.env.prod.json`
- `Makefile`
- `README.md`
- `android/.kotlin/sessions/kotlin-compiler-16319195018353899141.salive`
- `assets/tr/en-US.json`
- `assets/tr/uz-UZ.json`
- `ios/Runner.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`
- `ios/Runner.xcworkspace/xcshareddata/swiftpm/Package.resolved`
- `.projectmem/events.jsonl`
- `.projectmem/summary.md`
- `lib/presentation/pages/lesson/widgets/phrase_tile.dart`
- `assets/content/madinah1.json`
- `LessonModel.id`
- `CupertinoListSection.insetGrouped`
- `colors.dart/dark_colors.dart`
- `0.85`
- `0.7x`

## Open questions
- None logged yet.
