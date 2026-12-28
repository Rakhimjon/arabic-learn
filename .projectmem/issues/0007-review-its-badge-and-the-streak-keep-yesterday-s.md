# #0007 Review, its badge and the streak keep yesterday's state when the app stays open in the background overnight: they reload only when the deck changes, so due words do not show up

- 2026-12-28T05:12:17Z `issue`: Review, its badge and the streak keep yesterday's state when the app stays open in the background overnight: they reload only when the deck changes, so due words do not show up [lib/presentation/pages/main/main_page.dart]
- 2026-12-28T05:14:55Z `fix`: MainPage listens for app resume and, on a new day, AppCache.announceNewDay() saves the deck again so review, badge and streak reload. test/new_day_test.dart proves the reload; the resume after midnight itself was not tried on a device [lib/presentation/pages/main/main_page.dart]
