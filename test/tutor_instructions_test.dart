//
//  tutor_instructions_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 21.12.2026.
//
//  The tutor's rules: app language or Arabic only, and the lesson it practises.
//

import 'package:arabic_learn/application/tutor/tutor_cubit.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const lesson = LessonModel(
    id: 205,
    title: 'فَتَحَ',
    topic: 'Subject and object',
    explanation: '',
    words: [WordModel(arabic: 'خُبْزٌ', english: 'bread')],
  );

  test('app language by default, Arabic only when asked', () {
    final normal = TutorCubit.instructions('Uzbek');
    expect(normal, contains('simple Uzbek'));
    expect(normal, contains('هٰذَا'));
    final arabic = TutorCubit.instructions('Uzbek', arabicOnly: true);
    expect(arabic, contains('ONLY in very simple Arabic'));
    expect(arabic, isNot(contains('Uzbek')));
  });

  test('with a lesson, it practises that lesson and its words', () {
    final text = TutorCubit.instructions('English', lesson: lesson);
    expect(text, contains('فَتَحَ'));
    expect(text, contains('خُبْزٌ = bread'));
    expect(text, contains('ONE short question at a time'));
    // Book 1 lesson 1 grammar limit does not apply to later lessons.
    expect(text, isNot(contains('أَيْنَ')));
  });
}
