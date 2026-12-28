# #0006 Quiz shows two right answers when two words of a lesson share a meaning (e.g. lesson 303 o'g'ri, 224 two hundred): the other one is marked wrong

- 2026-12-28T05:12:13Z `issue`: Quiz shows two right answers when two words of a lesson share a meaning (e.g. lesson 303 o'g'ri, 224 two hundred): the other one is marked wrong [lib/application/quiz/quiz_cubit.dart]
- 2026-12-28T05:13:08Z `fix`: _wrongWords() never offers two words with the same meaning; the test in quiz_exercises_test.dart builds the practice of every lesson in uz and en with 10 seeds and finds no double answer [lib/application/quiz/quiz_cubit.dart]
