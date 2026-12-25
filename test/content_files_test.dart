//
//  content_files_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 21.12.2026.
//
//  Guards the lesson JSON that agents and people edit by hand: every course
//  file loads, lesson ids are unique, every word picture exists, quiz
//  answers point at an option, every lesson has its Uzbek text, and every
//  listed recording has its file.
//

import 'dart:convert';
import 'dart:io';

import 'package:arabic_learn/domain/models/content/book_pages_model.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
import 'package:arabic_learn/domain/models/content/minute_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final courses =
      (jsonDecode(File('assets/content/courses.json').readAsStringSync())
              as List)
          .cast<Map<String, dynamic>>();
  final ids = <int>{};

  for (final course in courses) {
    final file = 'assets/content/${course['file']}.json';
    test('$file is complete and consistent', () {
      final lessons = [
        for (final j in jsonDecode(File(file).readAsStringSync()) as List)
          LessonModel.fromJson(j as Map<String, dynamic>),
      ];
      expect(lessons, isNotEmpty);
      // The app counts progress and finds a lesson's file from these two.
      final first = course['firstId'] as int;
      expect(
        [for (final l in lessons) l.id],
        [for (var i = 0; i < (course['lessonCount'] as int); i++) first + i],
      );
      final problems = <String>[];
      for (final l in lessons) {
        if (!ids.add(l.id)) problems.add('${l.id}: duplicate id');
        if (l.topicUz == null || l.explanationUz == null) {
          problems.add('${l.id}: no Uzbek topic or explanation');
        }
        for (final w in l.words) {
          final image = w.image;
          if (image != null &&
              !File('assets/images/words/$image.svg').existsSync()) {
            problems.add('${l.id}: ${w.arabic} has missing picture $image');
          }
        }
        for (final j in l.joins) {
          final words = j.arabic.split(' ').length;
          if (j.parts.length != 2 ||
              j.uzbek == null ||
              words < 3 ||
              words > 7) {
            problems.add('${l.id}: "${j.arabic}" is not a sentence to join');
          }
        }
        for (final q in l.quiz) {
          if (q.answerIndex < 0 || q.answerIndex >= q.options.length) {
            problems.add('${l.id}: "${q.question}" answer out of range');
          }
          final uz = q.optionsUz;
          if (uz != null && uz.length != q.options.length) {
            problems.add('${l.id}: "${q.question}" Uzbek options differ');
          }
        }
      }
      expect(problems, isEmpty);
    });
  }

  test('every scanned book page belongs to a Madinah lesson', () {
    final pages = [
      for (final j
          in jsonDecode(
                File('assets/content/book_pages.json').readAsStringSync(),
              )
              as List)
        BookPagesModel.fromJson(j as Map<String, dynamic>),
    ];
    final lessonIds = [
      for (final n in [1, 2, 3])
        for (final j
            in jsonDecode(
                  File('assets/content/madinah$n.json').readAsStringSync(),
                )
                as List)
          (j as Map<String, dynamic>)['id'] as int,
    ];
    expect(pages.map((p) => p.lessonId), lessonIds);

    final used = {
      for (final p in pages)
        for (final part in [p.text, p.key, p.answers]) ...p.images(part),
    };
    final files = {
      for (final f in Directory('assets/books').listSync(recursive: true))
        if (f.path.endsWith('.webp')) f.path,
    };
    expect(files, hasLength(1322));
    expect(used, files);
  });

  test('one-minute texts are translated and their answers in range', () {
    final texts = [
      for (final j
          in jsonDecode(File('assets/content/minutes.json').readAsStringSync())
              as List)
        MinuteModel.fromJson(j as Map<String, dynamic>),
    ];
    expect(texts, isNotEmpty);
    // Scores share the lesson score keys, so the ids must not meet.
    expect({for (final t in texts) t.id}, hasLength(texts.length));
    expect(ids.intersection({for (final t in texts) t.id}), isEmpty);
    for (final t in texts) {
      expect(t.lines.every((l) => l.uzbek != null), isTrue, reason: '${t.id}');
      expect(t.quiz, isNotEmpty, reason: '${t.id}');
      for (final q in t.quiz) {
        expect(q.answerIndex, inInclusiveRange(0, q.options.length - 1));
        expect(q.optionsUz, hasLength(q.options.length));
      }
    }
  });

  test('every recording in the index has its file, and no file is extra', () {
    final index =
        jsonDecode(File('assets/audio/index.json').readAsStringSync()) as Map;
    expect(index, isNotEmpty);
    expect(
      {
        for (final f in Directory('assets/audio').listSync())
          if (!f.path.endsWith('index.json')) f.path,
      },
      {for (final name in index.values) 'assets/audio/$name.m4a'},
    );
  });
}
