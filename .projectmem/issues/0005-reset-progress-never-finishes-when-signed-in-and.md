# #0005 Reset progress never finishes when signed in and offline: Firestore delete() waits for the server, so local progress stays and sync is off until restart

- 2026-12-28T04:50:03Z `issue`: Reset progress never finishes when signed in and offline: Firestore delete() waits for the server, so local progress stays and sync is off until restart [lib/infrastructure/services/sync/sync_service.dart]
- 2026-12-28T04:51:52Z `attempt`: resetProgress() no longer waits for the Firestore delete, so it finishes offline. No test yet: needs a signed-in device in airplane mode [lib/infrastructure/services/sync/sync_service.dart] (partial)
