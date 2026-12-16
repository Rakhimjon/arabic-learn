---
name: verify
description: Build, run and drive arabic_learn (Flutter) to verify a change in the real app.
---

# Verify arabic_learn

## Web (fastest, drivable from Chrome)
1. `flutter build web --dart-define-from-file=.env.dev.json` (about 1-2 min).
2. `cd build/web && python3 -m http.server 8791 --bind 127.0.0.1` (port 8787 is taken by another service).
3. Open http://127.0.0.1:8791/ in Chrome. The window is wide, so large titles show inline (Flutter shows large titles only in portrait).
4. Stop the server afterwards: `pkill -f "http.server 8791"`.

## iOS simulator
- The user usually has the app running on the iPhone 18 Pro simulator. Connect the Dart MCP to its DTD, then hot_restart / get_runtime_errors.
- Screenshot: `xcrun simctl io booted screenshot <file>`, then `sips -Z 900 <file>`.
- App icon or native changes need a full `flutter run`, not a hot restart.

## Flows worth driving
- Courses > Madinah Book 1 > tap locked lesson 2 (dialog) > lesson 1 > quiz.
- Lesson 1 quiz answers (madinah1.json): a book, كُرْسِيٌّ, What is this?, yes, مَسْجِدٌ. Below 80% keeps lesson 2 locked; 100% gives 3 stars and opens it.
- Review tab: flip card, Yana / Bildim; due count and tab badge drop by one.
- Settings: theme, language, voice, "Reset all progress" (action sheet; Cancel keeps data). Web progress lives in browser storage, separate from the simulator.
