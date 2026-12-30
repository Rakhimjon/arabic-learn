//
//  sync_devices_test.dart
//  arabic_learn
//
//  Created by Rakhim Abdullayev on 30.12.2026.
//
//  Devices of one account, with a pretend server: they agree and then stop
//  writing, and a reset on one reaches the others.
//

import 'dart:io';

import 'package:arabic_learn/domain/models/progress/progress_merge.dart';
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart';
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';

class _Service extends Fake implements CacheService {
  @override
  final Box appBox;

  _Service(this.appBox);
}

/// The account's document, sent to every open device after each write.
class _Server {
  ProgressJson doc = {};
  final devices = <Future<ProgressJson?> Function(ProgressJson)>[];

  /// Runs until nobody writes; returns the number of writes.
  Future<int> settle() async {
    for (var writes = 0; ; writes++) {
      expect(writes, lessThan(20), reason: 'the devices never stop writing');
      final before = doc;
      for (final device in devices) {
        doc = await device(before) ?? doc;
      }
      if (identical(doc, before)) return writes;
    }
  }
}

void main() {
  late Directory dir;
  late AppCache phone, web;
  late _Server server;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('sync_devices');
    Hive.init(dir.path);
    phone = AppCache(_Service(await Hive.openBox('phone')));
    web = AppCache(_Service(await Hive.openBox('web')));
    server = _Server();
  });

  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  Future<ProgressJson?> Function(ProgressJson) sync(
    AppCache cache, [
    String uid = 'me',
  ]) =>
      (remote) => cache.mergeRemote(uid, remote);

  /// What SyncService.resetProgress does, without Firebase.
  Future<void> reset(AppCache cache, int at) async {
    await cache.resetProgress();
    await cache.importProgress('me', {'reset_at': at});
    server.doc = {'reset_at': at};
  }

  test('another last lesson on each device does not write for ever', () async {
    server.devices.addAll([sync(phone), sync(web)]);
    await phone.saveLessonScore(1, 90);
    await phone.setLastLesson(1);
    await web.saveLessonScore(2, 80);
    await web.setLastLesson(2);
    await server.settle();
    for (final cache in [phone, web]) {
      expect((cache.lessonScore(1), cache.lessonScore(2)), (90, 80));
    }
    expect((phone.lastLessonId, web.lastLessonId), (1, 2));
  });

  test('a reset reaches a device that still has the old progress', () async {
    await phone.saveLessonScore(1, 90);
    await phone.countNotebook(1);
    await web.countTyping(1);
    server.devices.addAll([sync(phone), sync(web)]);
    await server.settle();
    expect(web.lessonScore(1), 90);

    server.devices.removeLast(); // the web app is closed
    await reset(phone, 1000);
    await server.settle();
    await phone.saveLessonScore(5, 100); // learned after the reset
    server.doc = phone.exportProgress('me');

    server.devices.add(sync(web));
    await server.settle();
    for (final cache in [phone, web]) {
      expect((cache.lessonScore(1), cache.lessonScore(5)), (null, 100));
      expect((cache.notebookTimes(1), cache.typingTimes(1)), (0, 0));
    }
    // The device that was reset late still takes part afterwards.
    await web.saveLessonScore(6, 80);
    server.doc = web.exportProgress('me');
    await server.settle();
    expect(phone.lessonScore(6), 80);
  });

  test('a late save from before the reset does not bring it back', () async {
    await phone.saveLessonScore(1, 90);
    server.devices.addAll([sync(phone), sync(web)]);
    await server.settle();
    final late = web.exportProgress('me');
    await reset(phone, 1000);
    server.doc = late;
    await server.settle();
    expect((phone.lessonScore(1), web.lessonScore(1)), (null, null));
  });

  test('a new device keeps what it learned before signing in', () async {
    await phone.saveLessonScore(1, 90);
    server.devices.add(sync(phone));
    await server.settle();
    await reset(phone, 1000);

    await web.saveLessonScore(3, 100);
    server.devices.add(sync(web));
    await server.settle();
    expect((phone.lessonScore(3), web.lessonScore(3)), (100, 100));
    // Another account's reset time says nothing about this one.
    await web.mergeRemote('other', {'reset_at': 5});
    expect(web.lessonScore(3), 100);
  });

  test('an older app version open next to this one also settles', () async {
    var old = <String, dynamic>{
      'scores': {'2': 80},
      'last_lesson': 2,
    };
    Future<ProgressJson?> oldVersion(ProgressJson remote) async {
      old = mergeProgress({...old, 'reset_at': null}, remote)
        ..remove('history')
        ..remove('reset_at');
      return sameProgress(old, remote) ? null : {...old};
    }

    await phone.saveLessonScore(1, 90);
    await phone.setLastLesson(1);
    await reset(phone, 1000);
    await phone.saveLessonScore(3, 100);
    server.devices.addAll([sync(phone), oldVersion]);
    await server.settle();
    expect((phone.lessonScore(3), phone.lessonScore(2)), (100, 80));
    expect(phone.history, isNotEmpty);
  });
}
