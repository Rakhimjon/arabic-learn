# arabic_learn — plan

> Editable **intent** file: ideas + plans — what we *mean to do*.
> This is NOT the event log. `events.jsonl` -> `summary.md` records what
> *happened*; this file records what we *intend*. The AI reads it at
> session start and edits it directly (like `PROJECT_MAP.md`): add ideas
> and plans, check items off, move done work down to Shipped. Plans are
> never logged as events.

## Ideas
_Loose thoughts, not yet committed to._

## Active plans
_What we're working toward now. Use `- [ ]` / `- [x]` checklists._

### Full lessons, own content (no copyrighted book files)
Decided 2026-12-16: never host Madinah book PDFs, scans or text. Books page links to the
official free pages; lesson content is our own, in the books' order.
- [ ] 1. Remote content: static JSON + SVG on Cloudflare Pages (custom subdomain), app loads it and falls back to bundled assets. Check: app works offline; changing JSON on server changes the app.
- [ ] 2. Word pictures (9 done: Madinah 1 lesson 1): flat SVG illustrations (one style, 128x128, soft circle background) for concrete nouns, shown in PhraseTile. Check: Madinah 1 lesson 1 shows 9 pictures on iOS, Android, web.
- [ ] 3. Full lessons: longer explanation, Uzbek + English meanings, more examples for every Madinah 1–3 lesson. Check: each lesson has uz text.
- [x] 4. Practice: quiz screen from `quiz` in lesson JSON, best score saved, next lesson opens at 80%.
- [x] Bottom tab bar (Darslar, Takrorlash, Sozlamalar) and flashcards with Leitner boxes, ported from the iOS app.
- [ ] 5. Books page: links from books.json open in the browser.

## Next
_Queued, but not started._
- [x] Videos: show the YouTube lesson from `assets/content/videos.json` on the lesson page (matched by `lessonID`).
- [ ] Books: a page listing `assets/content/books.json` with links to open them.
- [ ] Progress: remember finished lessons in the cache and mark them in the lessons list.
- [ ] Practice: a quiz from lesson phrases (Arabic → meaning, listen → pick).

## Someday / maybe

## Shipped
_Move completed plans here so the top stays about the future._
