# projectmem - arabic_learn

_Last updated: 2026-12-29_

## Project purpose
Production-ready Flutter template - DDD (Domain-Driven Design) va Clean Architecture asosida.

## Recent issues
- [OPEN] #0008 Mic does not start in the iOS simulator and the learner gets no message: speech_to_text 7.5.0 "Format mismatch: input hw 44100 Hz, client format 48000 Hz". A Bluetooth headset was the Mac's audio device (suspected, not confirmed); not tried on a real iPhone [lib/presentation/pages/quiz/widgets/speak_write.dart] (open)
  - Partial attempt: Speaker now shows mic_failed when a try ends in an error with nothing heard; proven in test/voice_and_mic_test.dart. Why the mic does not start in the simulator is still open [lib/presentation/pages/quiz/widgets/speak_write.dart]
- [OPEN] #0005 Reset progress never finishes when signed in and offline: Firestore delete() waits for the server, so local progress stays and sync is off until restart [lib/infrastructure/services/sync/sync_service.dart] (open)
  - Partial attempt: resetProgress() no longer waits for the Firestore delete, so it finishes offline. No test yet: needs a signed-in device in airplane mode [lib/infrastructure/services/sync/sync_service.dart]
- [OPEN] #0002 Online tutor gives no answer on a real iPhone SE (release build, iOS 27.2.1): the chat shows "Javob kelmadi. Internetni tekshirib, qayta so'rang". Same message for any Gemini error, so the real cause is hidden. [lib/application/tutor/tutor_cubit.dart] (open)
  - Partial attempt: Found the cause of the silent tutor on iPhone: exchangeRecaptchaEnterpriseToken returns 403 "App attestation failed". reCAPTCHA scored today's request 0.1 (0.9 on 24 Dec), the App Check threshold is 0.5 by default. Same 403 in the simulator. Moved _activateAppCheck() before the auth listener, because Firestore asked for a DeviceCheck token first (400 App not registered); that is a separate bug and does not raise the score. [lib/infrastructure/services/sync/sync_service.dart]
  - Partial attempt: Debug token from .env.local.json (git-ignored, --dart-define-from-file) makes Gemini answer: two role-plays reached their goal in the iOS simulator. Installed on the iPhone SE, not confirmed there yet. The start-up DeviceCheck 400 comes from the SDK's own token refresher, not from our order of calls. [lib/infrastructure/services/sync/sync_service.dart]
- [DONE] #0007 Review, its badge and the streak keep yesterday's state when the app stays open in the background overnight: they reload only when the deck changes, so due words do not show up [lib/presentation/pages/main/main_page.dart] -> MainPage listens for app resume and, on a new day, AppCache.announceNewDay() saves the deck again so review, badge and streak reload. test/new_day_test.dart proves the reload; the resume after midnight itself was not tried on a device [lib/presentation/pages/main/main_page.dart] (fixed)
- [DONE] #0006 Quiz shows two right answers when two words of a lesson share a meaning (e.g. lesson 303 o'g'ri, 224 two hundred): the other one is marked wrong [lib/application/quiz/quiz_cubit.dart] -> _wrongWords() never offers two words with the same meaning; the test in quiz_exercises_test.dart builds the practice of every lesson in uz and en with 10 seeds and finds no double answer [lib/application/quiz/quiz_cubit.dart] (fixed)
- [DONE] #0004 Mic button stays red or gives no score from the second mic screen on: SpeechToText is one shared object and initialize() keeps the first screen's onStatus/onError; the mic also hears the app's own voice, and setState runs after dispose [lib/presentation/pages/quiz/widgets/speak_write.dart] -> Speaker and the tutor chat set statusListener/errorListener on every listen, stop the app's voice before the mic opens, and check mounted after waits. The Speaker is proven by test/voice_and_mic_test.dart; the tutor chat has the same change without its own test [lib/presentation/pages/quiz/widgets/speak_write.dart] (fixed)
- [DONE] #0003 Tutor stays locked (mic and send disabled) on iOS: SpeechService.speak() never completes after stop(), because flutter_tts does not finish the speak call on didCancel; TutorCubit.ask waits for it [lib/infrastructure/services/speech/speech_service.dart] -> SpeechService.stop() now completes the running speak(); online tutor answers time out after 30 seconds without a new piece (StreamIterator, because cancelling a hanging async* stream hangs too). Proven by test/voice_and_mic_test.dart and test/tutor_scene_test.dart, not yet on a real iPhone [lib/infrastructure/services/speech/speech_service.dart] (fixed)
- [DONE] #0001 Progress (scores, review deck, streak) is stored in the temporary directory, so iOS/Android can delete it when storage is low [lib/infrastructure/services/cache/cache_service.dart:14] -> CacheService opens Hive in the application support directory and moves app.hive/secure.hive there once; test/cache_service_test.dart passes and the iOS simulator showed old progress (2/23 lessons, lesson 3) after the move and after a restart [lib/infrastructure/services/cache/cache_service.dart] (fixed)

## Decisions
- ...8 earlier decisions not shown (`pjm search`, or `search_events(query)` via MCP)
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
- Stage 3 voices: SILMA TTS v1 is out, the owner finds its 2.5 GB model too big (nothing was downloaded). Next candidate is Google Gemini TTS, then Chirp 3 HD. A voice passes only if بَيْتٌ is read "baytun" and the owner likes it; otherwise keep the device voice. [~/tts-lab/words.py]
- Stage 3: the owner listened and likes the Gemini TTS voice. Pilot with gemini-3.8-flash-tts (voice Kore) on Madinah 1 lesson 1 (24 words + 12 examples): ready audio plays when it exists, otherwise the device voice. One audio player package is approved. Full audio (7804 strings) only after the owner likes the pilot. [lib/infrastructure/services/speech/speech_service.dart]
- Join-two-sentences exercise reuses the sentence builder (ExerciseKind.build): LessonModel.joins holds ExampleModels with two `parts`. A lesson with joins asks up to 2 of them instead of the "put in order" sentences, so practice keeps its length. Sentences are our own, 3 to 7 words, with one clear word order. [lib/application/quiz/quiz_cubit.dart]
- tinyasr (github.com/dkaraush/tinyasr) is not used: it is speech recognition, not a voice; code and model are GPL-3.0, so the whole app would have to be GPL; it does not hear harakat or shadda. Tried on 2026-12-29 on a Mac: 24 of 24 Gemini recordings read correctly, no human voice tested. Look again only if the current mic often rejects correct words on a real iPhone. [lib/presentation/pages/quiz/widgets/speak_write.dart]

## Notes
- ~/tts-lab/make_audio.py now sends up to 30 texts in one Gemini TTS request with <long pause> between them, cuts the recording at the pauses (cut.py, self-check: python3 cut.py) and lets another Gemini model write what it hears. Documented limit: 16,384 output tokens a request (about 11 minutes). Not yet tried with a real batch: the daily limit was used up on 2026-12-25. First run: python3 ~/tts-lab/make_audio.py madinah1 1 [~/tts-lab/make_audio.py]
- New feature: feat: add functionality for joining sentences in lessons [lib/application/quiz/quiz_cubit.dart]
- gotcha: speech_to_text is one shared object; initialize() ignores onStatus/onError after the first success. Set statusListener and errorListener before every listen() [speech_to_text]
- New feature: feat: update project summary with recent issues and fixes [lib/application/lesson/lesson_cubit.dart]
- Merge: fix: score speaking at once and turn the mic off when it is not needed
- Gemini TTS batch works: 30 words in one request are cut cleanly, and 60 texts took 3 of the 10 free requests a day. gotcha: the voice also pauses inside a sentence at ؟ and ،, as long as between sentences, so cut.py cuts at every phrase and joins the phrases of one text; make_audio.py uses a kept raw recording again instead of a new request. [~/tts-lab/make_audio.py]
- gotcha: a letters-only check misses dropped case endings in Gemini TTS audio (3 plurals of Madinah 1 lesson 1 had no clear final -u), and asking Gemini to transcribe the sounds does not work: it writes "baytun" for a spoken "bayt". facebook/wav2vec2-lv-60-espeak-cv-ft does: compare the CTC score of the text with and without its ending. Ask for 3-4 takes of a weak word and keep the best. Lesson 1 redone this way on 2026-12-29; no Arabic speaker has listened yet, أَطِبَّاءُ is the least certain. [assets/audio/index.json]
- make_audio.py now reads each text twice in one request, finds the texts in the recording by their sounds (sounds.py, not by counting pauses: the voice skips some comma pauses), keeps the best reading and leaves texts that fail the check out of the app. Lesson 2 of Madinah 1 took 1 request (38 readings, 108 s), all 19 texts passed. Phoneme model: ~/tts-lab/phonemes (1.2 GB, not in the app). [~/tts-lab/sounds.py]
- make_audio.py now needs two offline checks before a recording enters the app: sounds.py (case endings, shadda) and tinyasr/hear.js (exact letters; sounds.py cannot tell س/ص, ت/ط, د/ض, ذ/ظ, ه/ح). tinyasr is a Mac tool only and is not shipped, so the decision not to put it in the app stands. --no-requests chooses again from old readings. The free 10 TTS requests of 2026-12-29 are used up; run make_audio.py madinah1 1 2 3 4 after the reset, and read أَطِبَّاءُ again (weak ending). [~/tts-lab/make_audio.py]
- Notebook task (/lessons/:id/notebook, tile in the Practice step): 5 words, 3 dictation sentences, 2 own sentences, done on paper and rated by the learner. notebook_<lessonId> counts finished rounds and picks the next words; it stays on this device and is not synced. A wrong word goes back to today's review. [lib/application/notebook/notebook_cubit.dart]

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
