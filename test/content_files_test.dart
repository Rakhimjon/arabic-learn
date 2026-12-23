//
//  content_files_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 21.12.2026.
//
//  Guards the lesson JSON that agents and people edit by hand: every course
//  file loads, lesson ids are unique, every word picture exists, quiz
//  answers point at an option, and every lesson has its Uzbek text.
//

import 'dart:convert';
import 'dart:io';

import 'package:arabic_learn/domain/models/content/book_pages_model.dart';
import 'package:arabic_learn/domain/models/content/lesson_model.dart';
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
}
