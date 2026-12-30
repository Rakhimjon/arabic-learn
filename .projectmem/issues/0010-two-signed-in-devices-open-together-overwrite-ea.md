# #0010 Two signed-in devices open together overwrite each other without end when their last_lesson differs: mergeProgress prefers this device's value, so each sees a difference and writes its own back

- 2026-12-30T04:36:04Z `issue`: Two signed-in devices open together overwrite each other without end when their last_lesson differs: mergeProgress prefers this device's value, so each sees a difference and writes its own back [lib/infrastructure/services/sync/sync_service.dart:150]
- 2026-12-30T04:42:09Z `fix`: shouldSendBack() no longer writes back a different last lesson alone. Proven by test/sync_devices_test.dart, which fails when the fix is switched off; not tried with real Firebase.
