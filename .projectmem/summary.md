# projectmem - arabic_learn

_Last updated: 2026-12-18_

## Project purpose
Production-ready Flutter template - DDD (Domain-Driven Design) va Clean Architecture asosida.

## Recent issues
- No issues logged yet.

## Decisions
- Lesson videos open on YouTube through url_launcher (thumbnail card), not an embedded player: no new dependency. Videos are matched by lessonID == LessonModel.id. [lib/presentation/pages/lesson/widgets/video_card.dart]
- Never host Madinah book PDFs, scans or book text (copyright). Books page links to official free pages; lesson content, explanations and word pictures are our own, following the books' order.
- Refactor: Refactor app to adopt iOS design principles [lib/application/courses/courses_cubit.dart]
- UI is Cupertino on every platform: IosPage (large or inline nav bar), CupertinoListSection.insetGrouped with SectionHeader/SectionFooter, iOS system colors in colors.dart/dark_colors.dart, Cupertino page transitions for all platforms, quiz as fullscreen CupertinoPage sheet. [lib/presentation/widgets/ios_page.dart]
- Arabic TTS picks the saved voice, else the best quality one (iOS premium/enhanced, Android very high/high, web Google/Natural); iOS audio category is playback so the silent switch does not mute it; default speed 0.85, long press on listen plays at 0.7x. [lib/infrastructure/services/speech/speech_service.dart]
- Responsive web layout: at width >= 1024 (context.isDesktop) MainPage shows a 240px left sidebar (Material ListTile: hover, click cursor, keyboard focus) instead of CupertinoTabBar. IosPage centres content in a 720px column (IosPage.maxContentWidth) through SliverPadding, so bars and backgrounds fill the full window; the global 720px box in main.dart is gone. Landscape or wide windows get the inline nav bar instead of the large title. [lib/presentation/pages/main/main_page.dart]
- Lessons are 4 steps (words, explanation, examples, practice), step saved as step_<id>. Practice is generated from lesson words (meaning/arabic/listen) + JSON quiz (shuffled, Uzbek via questionUz/optionsUz) + up to 2 build-the-sentence. Wrong words go back to review due now. Uzbek fields: topicUz, explanationUz, uzbek on words/examples, shown when locale is uz. [lib/application/quiz/quiz_cubit.dart]
- Bayna Yadayk 1A = 32 app lessons (ids 1001-1032): each book unit (9 book lessons) becomes 4 app lessons: own dialogue, words 1, grammar, words 2 + numbers. Word pool from the book's per-unit vocabulary index; dialogues and sentences are our own. [assets/content/bayna1.json]
- Progress lives in Hive appBox: score_<lessonId> (best quiz %), step_<lessonId> (open lesson step), deck (map arabic -> WordCard with meaning + meaningUz, Leitner boxes 1-5, intervals 1/2/4/7/14 days), days (active day keys for the streak), last_lesson (Continue card). Next lesson opens at 80%. Word pictures are SVGs in assets/images/words named by the optional "image" field. [lib/infrastructure/services/cache/app_cache.dart]
- Practice ends with a speak exercise (speech_to_text, right when 80% of the target's words are heard; plainArabic drops harakat and letter variants; "Can't speak now" removes the exercise) and a write exercise (trace the faded word on a canvas, or write it in a notebook from memory, then self-check). Tutor answers have a listen button that reads only the Arabic parts. [lib/presentation/pages/quiz/widgets/speak_write.dart]
- iOS plugins use Swift Package Manager for this project only (pubspec flutter.config.enable-swift-package-manager: true; global flutter config stays off). flutter_gemma, flutter_tts and large_file_handler have no SPM support and still come from CocoaPods. [pubspec.yaml]
- Firebase sync and Google sign-in now run on web, Android and iOS. iOS app 1:929398579537:ios:21aac41fed72c4e67af370 (bundle uz.arabiclearn.arabicLearn) options live in lib/firebase_options.dart; Info.plist has the reversed client ID and encoded app ID URL schemes. No GoogleService-Info.plist. [lib/firebase_options.dart]

## Notes
- New feature: Add OPFS helper for large model storage and update dependencies
- Arabic TTS: Kokoro-82M and Qwen3-TTS have no Arabic (checked model cards 2026-12-17). Chatterbox Multilingual (MIT) supports ar and keeps harakat as tokens; it runs in ~/tts-lab/.venv-cb (needs setuptools<81 for perth's pkg_resources, device passed as a string 'mps'). It takes 15–55 s per line on an M1 Pro, so it is for offline pre-generation only. Output is in ~/tts-lab/compare_chatterbox.m4a. [~/tts-lab/run_chatterbox.py]
- gotcha: book PDFs in ~/Downloads are scans (no text layer, >100MB so Read refuses). Render pages with PDFKit Swift tool (scratchpad tools/pdftext png). Bayna 1A: book page N = PDF page N+22, unit vocab index at PDF p257-258. res_generator 'continue' key breaks Words (reserved word).
- New feature: Add lesson steps, new exercises, Uzbek text and full Bayna Yadayk 1A [lib/application/courses/courses_cubit.dart]
- Merge: Merge pull request #1 from Rakhimjon/feat/lesson-steps-bayna-uzbek
- New feature: Add Uzbek and missing grammar points to Madinah 2 and 3 [assets/content/madinah2.json]
- gotcha: after adding Firebase packages, a release web build showed a blank page (PlatformException channel-error firebase_core initializeCore: web plugin not registered). flutter clean + rebuild fixed it. Firebase is set up for web and Android only (lib/firebase_options.dart written by hand); iOS skips Firebase in main.dart. [lib/main.dart]
- gotcha: after adding a web plugin (speech_to_text), flutter build web kept a stale .dart_tool/flutter_build/<hash>/web_plugin_registrant.dart without it (MissingPluginException on web). Delete that .dart_tool/flutter_build/<hash> dir and rebuild. [.dart_tool/flutter_build]
- New feature: Add speaking and writing practice, read tutor answers aloud [lib/application/quiz/quiz_cubit.dart]
- New feature: Add animations: step slide, answer pop and shake, card flip, confetti [lib/presentation/pages/lesson/lesson_page.dart]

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
