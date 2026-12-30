# #0012 New history code: practice logged before the first snapshot is not uploaded on the next start; History page hides load errors; quiz restart during the log write can lose missed words

- 2026-12-30T04:36:06Z `issue`: New history code: practice logged before the first snapshot is not uploaded on the next start; History page hides load errors; quiz restart during the log write can lose missed words [lib/infrastructure/services/sync/sync_service.dart]
- 2026-12-30T04:36:51Z `fix`: shouldSendBack() skips the history only when the saved copy has none; History page shows the error with a retry; _finish() reads the missed words before the first wait. Proven by progress_merge_test and history_test; all 77 tests pass. Real Firebase sync was not tried.
