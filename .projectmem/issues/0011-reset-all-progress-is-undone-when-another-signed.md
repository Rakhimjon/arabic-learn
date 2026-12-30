# #0011 Reset all progress is undone when another signed-in device still has the progress: it takes the deleted document as empty and uploads everything again

- 2026-12-30T04:36:05Z `issue`: Reset all progress is undone when another signed-in device still has the progress: it takes the deleted document as empty and uploads everything again [lib/infrastructure/services/sync/sync_service.dart:142]
- 2026-12-30T04:42:09Z `fix`: A reset saves reset_at in the account, and other synced devices then clear their old progress. Proven by test/sync_devices_test.dart, which fails when the fix is switched off; not tried with real Firebase. Every device must have opened this version once before the reset.
