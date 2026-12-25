//
//  cache_service_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 25.12.2026.
//
//  Progress saved in the old temporary directory survives the move.
//

import 'dart:io';

import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

void main() {
  late Directory from;
  late Directory to;

  setUp(() {
    from = Directory.systemTemp.createTempSync('old');
    to = Directory.systemTemp.createTempSync('new');
  });

  tearDown(() async {
    await Hive.close();
    from.deleteSync(recursive: true);
    to.deleteSync(recursive: true);
  });

  Future<void> write(Directory dir, int score) async {
    Hive.init(dir.path);
    final box = await Hive.openBox('app');
    await box.put('score_1', score);
    await box.close();
  }

  Future<Object?> readMoved() async {
    await CacheService.moveBoxes(from: from, to: to);
    Hive.init(to.path);
    return (await Hive.openBox('app')).get('score_1');
  }

  test('old progress is moved to the new directory', () async {
    await write(from, 90);
    expect(await readMoved(), 90);
    expect(File('${from.path}/app.hive').existsSync(), isFalse);
  });

  test('progress already in the new directory is kept', () async {
    await write(from, 50);
    await write(to, 100);
    expect(await readMoved(), 100);
  });

  test('first install has nothing to move', () async {
    expect(await readMoved(), isNull);
  });
}
