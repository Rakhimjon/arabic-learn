# projectmem - arabic_learn

_Last updated: 2026-12-16_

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

## Notes
- Start from ddd_clean_template: go_router, uz/en, web-safe deps, Arabic TTS spike
- New feature: Add courses, lessons and lesson pages with Listen [lib/application/courses/courses_cubit.dart]
- Merge: Merge GitHub initial commit
- New feature: add working [lib/application/lesson/lesson_cubit.dart]
- gotcha: Flutter CupertinoSliverNavigationBar shows the large title only in portrait; in landscape (wide web window) it shows a small middle title and keeps the first one, so IosPage keys the bar by title. [lib/presentation/widgets/ios_page.dart]
- New feature: Add SectionFooter widget and update UI components for consistency [lib/presentation/pages/lessons/lessons_page.dart]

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
