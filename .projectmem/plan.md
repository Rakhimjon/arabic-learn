# arabic_learn — plan

> Editable **intent** file: ideas + plans — what we *mean to do*.
> This is NOT the event log. `events.jsonl` -> `summary.md` records what
> *happened*; this file records what we *intend*. The AI reads it at
> session start and edits it directly (like `PROJECT_MAP.md`): add ideas
> and plans, check items off, move done work down to Shipped. Plans are
> never logged as events.

## Ideas
_Loose thoughts, not yet committed to._

Research 2026-12-25 (speakdrills.com drills, eunicelabs.com voice fine-tuning, Arabic TTS models). The owner approved the first four and the voice comparison on 2026-12-25, one stage at a time:
- [x] Stage 1, Speak tab: "Listen and say" and "Say it in Arabic" in rounds of 10, rated Hard / OK / Easy into the review boxes. Left: try the mic on a real iPhone.
- [ ] Stage 4, join two sentences: built. 15 sentences of our own (lessons 217, 218, 221, 312, 314; field `joins` with `parts`) replace the "put in order" sentences in those lessons. Left: the owner checks the Arabic, then more lessons.
- [ ] Stage 2, tutor role-play: built (4 scenes with a goal, rules and page tested with scripted answers). Left: one real conversation with Gemini that reaches its goal, on a real iPhone or the live site (reCAPTCHA refuses localhost).
- Not chosen: one mixed "guided round" button (due words, speaking, one grammar question).
- [ ] Stage 3, same voice on every device: pre-generate audio for all 7804 unique Arabic strings (168,041 characters) instead of the device voice.
  The owner likes Gemini TTS (gemini-3.8-flash-tts, voice Kore). The app plays assets/audio when index.json lists the text, else the device voice; Madinah 1 lessons 1-7 are recorded (2026-12-30) except 16 lines of lessons 4-7 that did not pass the check; lessons 8-23 are left. The Speak tab's "Savolga javob" sentences for the words of lessons 1-7 are recorded too, 174 of 222: python3 ~/tts-lab/make_audio.py answers 7 goes on with the rest, then answers 23. 473 recordings in the app.
  The owner approved lesson 1 on the phone on 2026-12-29. Next: python3 ~/tts-lab/make_audio.py madinah1 8 9 (it records, checks and exports), up to lesson 23; then an Arabic speaker listens to all of it before release. Other books after that, downloaded per lesson instead of bundled (all audio is 50-100 MB).
  Owner's idea, 2026-12-25: make audio every day within the free limit and let the app play it from a cache. Order: lesson 1 by hand on 2026-12-26; if the cuts are clean, a daily job on the owner's Mac (ask first); once there is too much audio to bundle, host the files and let the app download and cache them on first play (just_audio has LockCachingAudioSource). The app itself must not call Gemini TTS: the 10 requests a day are shared by all users.
  Fine-tuning a voice only makes sense later, with a native speaker's consent and 10–25 minutes of recordings.

Speaking and writing, agreed with the owner on 2026-12-29, one at a time in this order:
- [x] Notebook task at the end of a lesson, on paper: 5 words copied and written from memory, 3 sentences by ear, 2 sentences of your own; each time goes on to the next words. Built 2026-12-29, tried on the web build. Left: try it on the iPhone.
- [x] Hear yourself: record your own voice and play it after the Gemini recording, to compare. Built 2026-12-29 in the Speak tab, next to the rating (package record); tried on the web build with a fake microphone. Left: try it on the iPhone, also with headphones and right after the speech check.
- [x] Type in Arabic: 5 words and 3 sentences of a lesson typed with the page's own keys or a computer's keyboard (by key position, no Arabic layout needed), checked letter by letter without vowel marks. Paper stays the main way to write. Built 2026-12-29, tried on the web build at desktop and phone size. Left: try it on the iPhone.
- [x] Swap the word, built 2026-12-29 as a question in the Speak tab: hear "Is this a book?", see a picture, answer "No, this is a pen". Words come from the review deck, 76 hand-picked things with their gender (picture_questions.dart). Left: an Arabic speaker checks the gender list; the sentences use the device voice.
- [ ] About 78 of the 436 words of Madinah 1 are in no example sentence: write examples, an Arabic speaker checks them.

## Active plans
_What we're working toward now. Use `- [ ]` / `- [x]` checklists._

Owner decided 2026-12-24: the app teaches the Arabic language only. Quran mentions already in the Madinah and Bayna lessons stay; do not add more (the owner has a separate Quran app).

### Full lessons, own content (no copyrighted book files)
Decided 2026-12-16: never host Madinah book PDFs, scans or text. Books page links to the
official free pages; lesson content is our own, in the books' order.
Changed 2026-12-23 by the owner: for personal use, all 1322 scanned pages of Madinah Books 1–3 are bundled in
assets/books (46 MB) and open from each lesson ("Kitob sahifalari": text, key, answers).
- [ ] 1. Remote content: static JSON + SVG on Cloudflare Pages (custom subdomain), app loads it and falls back to bundled assets. Check: app works offline; changing JSON on server changes the app.
- [ ] 2. Word pictures (2026-12-25: 200 pictures on 848 words; Bayna 2–4 have only 62): flat SVG illustrations (one style, 128x128, soft circle background) for concrete nouns, shown in PhraseTile. Check: Madinah 1 lesson 1 shows 9 pictures on iOS, Android, web.
- [ ] 3. Full lessons: longer explanation, Uzbek + English meanings, more examples for every Madinah 1–3 lesson. Check: each lesson has uz text. Done: Madinah 1 (uz + gaps vs Book1.pdf), Bayna 1A (32 lessons, uz). Madinah 2–3 have uz too.
  Madinah 1–3 checked against OCR of all four book PDFs and the books' own topic index; gaps filled, words have plurals.
  Bayna Yadayk 1 (1A + 1B, units 1–16) done: 64 lessons, ids 1001–1064.
  Bayna Yadayk 2–4 done 2026-12-23: 64 + 48 + 48 lessons, ids 2001–2064, 3001–3048, 4001–4048.
  A new course needs firstId and lessonCount in courses.json.
  Bayna OCR: Apple Vision (VNRecognizeTextRequest, ar-SA) on PDFKit pages at 1.5x reads the
  scans in ~/Downloads well. 1B: unit 9 starts at PDF page 24, unit word index at PDF p259–260.
  Use OCR for topics, words and grammar only; dialogues and sentences stay our own.
- [x] 4. Practice: quiz screen from `quiz` in lesson JSON, best score saved, next lesson opens at 80%.
- [x] Bottom tab bar (Darslar, Takrorlash, Sozlamalar) and flashcards with Leitner boxes, ported from the iOS app.
- [ ] 5. Books page: links from books.json open in the browser.

## Next
- [x] Lesson steps (words, explanation, examples, practice) with saved step.
- [x] Practice: listen, pick, build-the-sentence; missed words back to review.
- [x] Continue card, day streak, due count on the first tab.
- [x] History (2026-12-30): what was practised each day, newest first, opened from the first tab; synced between devices. Tried on the web build. Left: try it on the iPhone, and sync between two signed-in devices.
- [x] One-minute Arabic: 20 listening texts in 3 levels with text, translation and questions (assets/content/minutes.json).
- [x] Review: 10 new words a day, two-way cards (even boxes show the meaning first), 8 boxes up to 120 days, sync keeps the latest answer.
- [ ] Root families: link words with the same root.
- [ ] Match pairs and harakah exercises.
- [ ] Pictures for Bayna 2–4 nouns (119 of their 160 lessons have none), then Madinah 3.
- [ ] Polish: bigger Arabic text option, VoiceOver labels, dark mode contrast check.
_Queued, but not started._
- [x] Videos: show the YouTube lesson from `assets/content/videos.json` on the lesson page (matched by `lessonID`).
- [x] Progress: remember finished lessons in the cache and mark them in the lessons list.
- [x] Practice: a quiz from lesson phrases (Arabic → meaning, listen → pick).
- [x] Progress storage: moved from the temporary to the application support directory, old progress kept.
- [ ] Tutor on the live site: first real run of reCAPTCHA / App Check. Check: a question gets an answer.
- [ ] Tutor on a real Android phone (App Check rejects the emulator).

## Someday / maybe

Owner's idea, 2026-12-29: learn Arabic with the app first, then share it, then a paid Pro version.
- [ ] Admin panel as a separate web app (FastAPI, Postgres), in its own private repository: an Arabic speaker checks lessons and audio, the owner edits texts, sounds and pictures. It publishes static files that the app reads, so lessons work when the server is down. Sign-in and progress stay in Firebase.
- [ ] Pro after that. Before sharing the app: remove the Madinah book scans from the app and the public repository's history, or get permission.

## Shipped
_Move completed plans here so the top stays about the future._
