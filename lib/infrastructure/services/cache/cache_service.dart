import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:path_provider/path_provider.dart';

@Singleton()
class CacheService {
  late Box _appBox;
  late Box _secureBox;
  var _isInitialized = false;

  @PostConstruct(preResolve: true)
  Future<void> init() async {
    if (kIsWeb) {
      Hive.init('/');
    } else {
      final dir = await getApplicationSupportDirectory();
      await moveBoxes(from: await getTemporaryDirectory(), to: dir);
      Hive.init(dir.path);
    }

    _appBox = await Hive.openBox('app');
    _secureBox = await Hive.openBox('secure');
    _isInitialized = true;
  }

  /// Until 25.12.2026 the boxes were in the temporary directory, which the
  /// system may clear. Moves them once; boxes already in [to] are kept.
  @visibleForTesting
  static Future<void> moveBoxes({
    required Directory from,
    required Directory to,
  }) async {
    for (final name in const ['app.hive', 'secure.hive']) {
      final old = File('${from.path}/$name');
      final target = File('${to.path}/$name');
      if (await old.exists() && !await target.exists()) {
        await old.rename(target.path);
      }
    }
  }

  Box get appBox => _appBox;

  Box get secureBox => _secureBox;

  bool get isInitialized => _isInitialized;
}
