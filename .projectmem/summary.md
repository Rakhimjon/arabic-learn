# projectmem - arabic_learn

_Last updated: 2026-12-18_

## Project purpose
Production-ready Flutter template - DDD (Domain-Driven Design) va Clean Architecture asosida.

## Recent issues
- No issues logged yet.

## Decisions
- Lesson videos open on YouTube through url_launcher (thumbnail card), not an embedded player: no new dependency. Videos are matched by lessonID == LessonModel.id. [lib/presentation/pages/lesson/widgets/video_card.dart]
- Never host Madinah book PDFs, scans or book text (copyright). Books page links to official free pages; lesson content, explanations and word pictures are our own, following the books' order.
- Progress lives in Hive appBox: score_<lessonId> (best quiz %) and 'deck' (map arabic -> WordCard, Leitner boxes 1-5, intervals 1/2/4/7/14 days, ported from the iOS app). Next lesson opens at 80%. Word pictures are SVGs in assets/images/words, named by the optional "image" field in lesson JSON. [lib/infrastructure/services/cache/app_cache.dart]
- Refactor: Refactor app to adopt iOS design principles [lib/application/courses/courses_cubit.dart]
- UI is Cupertino on every platform: IosPage (large or inline nav bar), CupertinoListSection.insetGrouped with SectionHeader/SectionFooter, iOS system colors in colors.dart/dark_colors.dart, Cupertino page transitions for all platforms, quiz as fullscreen CupertinoPage sheet. [lib/presentation/widgets/ios_page.dart]
- Arabic TTS picks the saved voice, else the best quality one (iOS premium/enhanced, Android very high/high, web Google/Natural); iOS audio category is playback so the silent switch does not mute it; default speed 0.85, long press on listen plays at 0.7x. [lib/infrastructure/services/speech/speech_service.dart]
- Responsive web layout: at width >= 1024 (context.isDesktop) MainPage shows a 240px left sidebar (Material ListTile: hover, click cursor, keyboard focus) instead of CupertinoTabBar. IosPage centres content in a 720px column (IosPage.maxContentWidth) through SliverPadding, so bars and backgrounds fill the full window; the global 720px box in main.dart is gone. Landscape or wide windows get the inline nav bar instead of the large title. [lib/presentation/pages/main/main_page.dart]
- Lessons are 4 steps (words, explanation, examples, practice), step saved as step_<id>. Practice is generated from lesson words (meaning/arabic/listen) + JSON quiz (shuffled, Uzbek via questionUz/optionsUz) + up to 2 build-the-sentence. Wrong words go back to review due now. Uzbek fields: topicUz, explanationUz, uzbek on words/examples, shown when locale is uz. [lib/application/quiz/quiz_cubit.dart]
- Bayna Yadayk 1A = 32 app lessons (ids 1001-1032): each book unit (9 book lessons) becomes 4 app lessons: own dialogue, words 1, grammar, words 2 + numbers. Word pool from the book's per-unit vocabulary index; dialogues and sentences are our own. [assets/content/bayna1.json]

## Notes
- New feature: add working [lib/application/lesson/lesson_cubit.dart]
- gotcha: Flutter CupertinoSliverNavigationBar shows the large title only in portrait; in landscape (wide web window) it shows a small middle title and keeps the first one, so IosPage keys the bar by title. [lib/presentation/widgets/ios_page.dart]
- New feature: Add SectionFooter widget and update UI components for consistency [lib/presentation/pages/lessons/lessons_page.dart]
- TTS lab lives in ~/tts-lab (uv venv, Python 3.12). Findings: facebook/mms-tts-ara has no harakat in its vocab (ignores tanween); Piper ar_JO-kareem reads harakat via espeak but uses pausal forms (بَيْتٌ -> bayt); ArTST (MBZUAI) is trained without diacritics, CC-BY-NC. XTTS-v2 needs CPML acceptance. [~/tts-lab]
- gotcha: flutter_gemma web needs web/cache_api.js and web/opfs_helper.js (not shipped in the pub package; vendored from flutter_gemma@0.12.7 web/). The 2 GB Gemma 4 E2B web model fails in the Claude Chrome profile with QuotaExceededError in both Cache API and OPFS (streaming) modes, although the disk has 140 GB free. [web/index.html]
- New feature: Add OPFS helper for large model storage and update dependencies [lib/infrastructure/services/tutor/tutor_service.dart]
- New feature: Add OPFS helper for large model storage and update dependencies
- New feature: Add OPFS helper for large model storage and update dependencies
- Arabic TTS: Kokoro-82M and Qwen3-TTS have no Arabic (checked model cards 2026-12-17). Chatterbox Multilingual (MIT) supports ar and keeps harakat as tokens; it runs in ~/tts-lab/.venv-cb (needs setuptools<81 for perth's pkg_resources, device passed as a string 'mps'). It takes 15–55 s per line on an M1 Pro, so it is for offline pre-generation only. Output is in ~/tts-lab/compare_chatterbox.m4a. [~/tts-lab/run_chatterbox.py]
- gotcha: book PDFs in ~/Downloads are scans (no text layer, >100MB so Read refuses). Render pages with PDFKit Swift tool (scratchpad tools/pdftext png). Bayna 1A: book page N = PDF page N+22, unit vocab index at PDF p257-258. res_generator 'continue' key breaks Words (reserved word).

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
