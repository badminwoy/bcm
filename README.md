# BADMINWOY v26.54.0

**Controlled Members Migration — Google Sheets to Supabase**

This release adds an ADMIN-only, explicitly confirmed, resumable migration engine for the `Members` sheet and the existing Supabase `public.members` table.

## Production safety
- Google Sheets remains the application's production source of truth.
- Login and all application reads/writes remain unchanged.
- Migration starts only after a fresh preflight, an exact `IMPORT MEMBERS` confirmation, and a verified Google Drive backup.
- Each Admin click imports at most 25 rows from that immutable backup.
- Every batch is upserted idempotently, read back field-by-field, and checked against the exact Supabase row count before its checkpoint advances.
- No member row values or PINs are returned to the browser.
- No live production rows were imported during local build and QA.

## Source files
- `Code.gs` — Apps Script backend and migration engine.
- `index.html`, `client.html`, `styles.html` — matching frontend resources.
- `database/` — existing PostgreSQL schema and verification scripts; unchanged in this release.
- `supabase/migrations/` — original schema migration; unchanged in this release.
- `tests/` — isolated regression tests runnable with Node.js.

## Deployment
Read `DEPLOYMENT.md` and `MEMBERS_MIGRATION_RUNBOOK.md` before deploying or starting a migration. Deploy the four application files from the same ZIP. Do not rerun `database/schema.sql`.

## Repository workflow
See `GITHUB_UPDATE.md`. Keep repository Private unless the project is intentionally open source. Never commit Apps Script Script Properties, Supabase secret keys, exported production data, or Drive backup files.

## Important
The READY result previously observed in v26.53.1 must not be reused as authorization. Deploy v26.54.0, run a fresh Members dry-run, review all warnings, and verify the new fingerprint before starting the migration.

## Local regression tests
From the repository root with Node.js installed:

```bash
node tests/test_diagnostics_serialization.js
node tests/test_supabase_shadow_read.js
node tests/test_members_migration_preflight.js
node tests/test_members_migration_source_reader.js
node tests/test_controlled_members_migration.js
```

These are isolated mocked-service tests, not a substitute for a live Apps Script deployment or a real Supabase migration.
