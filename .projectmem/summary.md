# projectmem - arabic_learn

_Last updated: 2026-12-23_

## Project purpose
Production-ready Flutter template - DDD (Domain-Driven Design) va Clean Architecture asosida.

## Recent issues
- [DONE] #0001 Lesson explanation: an Arabic word ending a sentence and an Arabic word starting the next one swap places on screen (bidi), 102 of 152 lessons [lib/presentation/pages/lesson/lesson_page.dart] -> Insert a left to right mark after Latin punctuation that follows Arabic in the explanation text; checked on screen in lesson 1055 [lib/presentation/pages/lesson/lesson_page.dart] (fixed)

## Decisions
- ...2 earlier decisions not shown (`pjm search`, or `search_events(query)` via MCP)
- UI is Cupertino on every platform: IosPage (large or inline nav bar), CupertinoListSection.insetGrouped with SectionHeader/SectionFooter, iOS system colors in colors.dart/dark_colors.dart, Cupertino page transitions for all platforms, quiz as fullscreen CupertinoPage sheet. [lib/presentation/widgets/ios_page.dart]
- Arabic TTS picks the saved voice, else the best quality one (iOS premium/enhanced, Android very high/high, web Google/Natural); iOS audio category is playback so the silent switch does not mute it; default speed 0.85, long press on listen plays at 0.7x. [lib/infrastructure/services/speech/speech_service.dart]
- Responsive web layout: at width >= 1024 (context.isDesktop) MainPage shows a 240px left sidebar (Material ListTile: hover, click cursor, keyboard focus) instead of CupertinoTabBar. IosPage centres content in a 720px column (IosPage.maxContentWidth) through SliverPadding, so bars and backgrounds fill the full window; the global 720px box in main.dart is gone. Landscape or wide windows get the inline nav bar instead of the large title. [lib/presentation/pages/main/main_page.dart]
- Lessons are 4 steps (words, explanation, examples, practice), step saved as step_<id>. Practice is generated from lesson words (meaning/arabic/listen) + JSON quiz (shuffled, Uzbek via questionUz/optionsUz) + up to 2 build-the-sentence. Wrong words go back to review due now. Uzbek fields: topicUz, explanationUz, uzbek on words/examples, shown when locale is uz. [lib/application/quiz/quiz_cubit.dart]
- Bayna Yadayk 1A = 32 app lessons (ids 1001-1032): each book unit (9 book lessons) becomes 4 app lessons: own dialogue, words 1, grammar, words 2 + numbers. Word pool from the book's per-unit vocabulary index; dialogues and sentences are our own. [assets/content/bayna1.json]
- Progress lives in Hive appBox: score_<lessonId> (best quiz %), step_<lessonId> (open lesson step), deck (map arabic -> WordCard with meaning + meaningUz, Leitner boxes 1-5, intervals 1/2/4/7/14 days), days (active day keys for the streak), last_lesson (Continue card). Next lesson opens at 80%. Word pictures are SVGs in assets/images/words named by the optional "image" field. [lib/infrastructure/services/cache/app_cache.dart]
- Practice ends with a speak exercise (speech_to_text, right when 80% of the target's words are heard; plainArabic drops harakat and letter variants; "Can't speak now" removes the exercise) and a write exercise (trace the faded word on a canvas, or write it in a notebook from memory, then self-check). Tutor answers have a listen button that reads only the Arabic parts. [lib/presentation/pages/quiz/widgets/speak_write.dart]
- iOS plugins use Swift Package Manager for this project only (pubspec flutter.config.enable-swift-package-manager: true; global flutter config stays off). flutter_gemma, flutter_tts and large_file_handler have no SPM support and still come from CocoaPods. [pubspec.yaml]
- Firebase sync and Google sign-in now run on web, Android and iOS. iOS app 1:929398579537:ios:21aac41fed72c4e67af370 (bundle uz.arabiclearn.arabicLearn) options live in lib/firebase_options.dart; Info.plist has the reversed client ID and encoded app ID URL schemes. No GoogleService-Info.plist. [lib/firebase_options.dart]
- Madinah 1 is rebuilt to follow the book lesson by lesson: every word and grammar point from the English KEY (audit in scratchpad book1/audit.json: 432 words, 124 grammar points; old app had 85 words in the right lesson). Lesson ids 1-23 stay the same. Explanations, examples and quizzes are our own writing; no book sentences, dialogues or exercises are copied. [assets/content/madinah1.json]
- Listening practice (route /lessons/:id/listen) reuses QuizPage/QuizCubit with listening=true: Arabic-only exercises (picture, look, listen, build by ear, speak), auto-play audio, Arabic instructions and feedback. It does not save the lesson score or unlock lessons; missed words still go to review. [lib/application/quiz/quiz_cubit.dart]
- Madinah 2-3 content was compared with the book scans (rendered with PDFKit, read by 8 read-only agents): 1308 missing words and grammar paragraphs for 62 lessons were added in our own words; no book sentences copied. Tutor now gets the last lesson's title/words in its system prompt, has an Arabic-only mode (answers read aloud) and a mic (speech_to_text). [assets/content/madinah2.json]
- Words have an optional Arabic `plural` field shown under the word in every language; do not write "(pl. X)" inside the English meaning any more, because Uzbek users never saw it. [lib/domain/models/content/lesson_model.dart]
- Owner decided on 2026-12-23 to bundle the scanned Madinah book pages (text, key, answers) in the app for personal use; the owner states the author permits downloading and using them. Lessons link to their pages through assets/content/book_pages.json. [assets/books/]
- One-minute Arabic listening (after ELLLO's One Minute English): 20 own texts in assets/content/minutes.json, ids 9001+ so best scores reuse the score_ keys. Opened from the courses page, not a sixth tab. Device TTS sentence by sentence with a 1 s pause; about 67 words lasts about 60 s at speed 0.85. [lib/presentation/pages/minutes/minute_page.dart]

## Notes
- New feature: Add Speak tab: say the last lesson's words and sentences [lib/common/words/words.res.dart]
- New feature: Add 41 word pictures and link them in all courses; animate pictures [lib/presentation/widgets/word_picture.dart]
- New feature: Add Arabic-only listening practice and 30 word pictures [lib/application/quiz/quiz_cubit.dart]
- gotcha: WordPicture has its own GestureDetector (bounce on tap); inside a tappable button wrap it in IgnorePointer or it swallows the tap. Madinah Book2/3A/3B PDFs are image scans (no text layer, over 100MB), so content cannot be extracted without OCR. [lib/presentation/widgets/word_picture.dart]
- New feature: Add zone map for agents and a test guarding all lesson content [test/content_files_test.dart]
- New feature: Add 120 word pictures and link 401 more words [assets/content/bayna1.json]
- New feature: Add 1308 words from Madinah Books 2 and 3, lesson by lesson [assets/content/madinah2.json]
- New feature: Add grammar from Madinah Books 2 and 3 to 62 lessons [assets/content/madinah2.json]
- Madinah 1-3 were checked against OCR of Book1, Book2, Book3A and Book3B and the books' own topic index (Book2 PDF p220-222, Book3B PDF p178-179); 20 grammar gaps and 55 words were added in our own words. Remaining OCR misses are mostly names, exercise terms and OCR errors. [assets/content/madinah3.json]
- New feature: feat: add minute model and related pages for one-minute listening texts [lib/common/words/words.res.dart]

## Key files
- `.env.dev.json`
- `.env.prod.json`
- `.gitignore`
- `.metadata`
- `Makefile`
- `README.md`
- `analysis_options.yaml`
- `android/.gitignore`
- `android/app/build.gradle.kts`
- `android/app/src/debug/AndroidManifest.xml`
- `android/app/src/main/AndroidManifest.xml`
- `android/app/src/main/kotlin/uz/arabiclearn/arabic_learn/MainActivity.kt`
- `android/app/src/main/res/drawable-v21/launch_background.xml`
- `android/app/src/main/res/drawable/launch_background.xml`
- `android/app/src/main/res/mipmap-hdpi/ic_launcher.png`
- `android/app/src/main/res/mipmap-mdpi/ic_launcher.png`
- `android/app/src/main/res/mipmap-xhdpi/ic_launcher.png`
- `android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png`
- `android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png`
- `android/app/src/main/res/values-night/styles.xml`

## Open questions
- None logged yet.
