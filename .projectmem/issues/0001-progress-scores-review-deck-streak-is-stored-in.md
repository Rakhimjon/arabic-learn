# #0001 Progress (scores, review deck, streak) is stored in the temporary directory, so iOS/Android can delete it when storage is low

- 2026-12-25T10:04:13Z `issue`: Progress (scores, review deck, streak) is stored in the temporary directory, so iOS/Android can delete it when storage is low [lib/infrastructure/services/cache/cache_service.dart:14]
- 2026-12-25T10:10:12Z `fix`: CacheService opens Hive in the application support directory and moves app.hive/secure.hive there once; test/cache_service_test.dart passes and the iOS simulator showed old progress (2/23 lessons, lesson 3) after the move and after a restart [lib/infrastructure/services/cache/cache_service.dart]
