# BADMINWOY v26.53.0 — Supabase Members Shadow Read

## Changes

- Adds an Admin-gated, server-side, read-only count probe against `public.members`.
- Uses PostgREST `Prefer: count=exact` and `limit=0`; only `Content-Range` metadata is consumed, and zero member rows are returned.
- Compares the count of non-empty `MemberID` rows in the existing Google Sheets `Members` sheet with the Supabase `members` table count.
- Reports `INFO` while Supabase is empty before migration, `PASS` when row counts match, and `WARNING` when counts differ or count metadata is unavailable.
- Preserves the existing `Supabase database connectivity` Diagnostics check name for compatibility and adds `Supabase shadow read · Members` as a separate result.
- Keeps Google Sheets as the production source of truth. No Supabase write operations, member data transfer, schema changes, authentication changes, or finance/attendance/match/EXP/ELO business-logic changes are included.

## Files changed

- `Code.gs`: count-only probe, comparison contract, Diagnostics integration, release identifiers.
- `index.html`: matching frontend release/build identifiers.
- `client.html`: release history entry.
- `BUILD_REPORT.json`, `README.md`, `README.txt`, `SUPABASE_INTEGRATION.md`, `DEPLOYMENT.md`, `QA_REPORT.md`, `ROLLBACK.md`: release documentation.
- `tests/test_supabase_shadow_read.js`: new mocked regression suite.
