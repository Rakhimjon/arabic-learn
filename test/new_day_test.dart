//
//  new_day_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 28.12.2026.
//
//  Words fall due while the app sleeps in the background: the review tab
//  must show them when the app is opened again.
//

import 'dart:io';

import 'package:arabic_learn/application/review/review_cubit.dart';
import 'package:arabic_learn/domain/models/progress/word_card.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _Service extends Fake implements CacheService {
  @override
  final Box appBox;

  _Service(this.appBox);
}

void main() {
  test('a new day brings the words that fell due', () async {
    final dir = Directory.systemTemp.createTempSync('new_day');
    Hive.init(dir.path);
    final cache = AppCache(_Service(await Hive.openBox('app')));
    final due = DateTime.now().add(const Duration(milliseconds: 200));
    await cache.addToDeck([
      WordCard(arabic: 'w', meaning: 'en', lessonId: 1, due: due),
    ]);
    final cubit = ReviewCubit(cache)..load();
    expect(cubit.state.due, isEmpty);

    await Future.delayed(const Duration(milliseconds: 300));
    expect(cubit.state.due, isEmpty, reason: 'nothing told it to look again');
    await cache.announceNewDay();
    await pumpEventQueue();
    expect(cubit.state.due, hasLength(1));

    await cubit.close();
    await Hive.close();
    dir.deleteSync(recursive: true);
  });
}
