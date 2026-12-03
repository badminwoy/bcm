# BADMINWOY v26.53.0 — Supabase Members Shadow Read

**Build:** `26.53.0_SUPABASE_MEMBERS_SHADOW_READ-01`

This release adds the first safe Supabase shadow-read checkpoint for BADMINWOY. Admin System Diagnostics obtains the exact row count of `public.members` through PostgREST count metadata using `limit=0`. It compares that count with the number of non-empty `MemberID` rows in the existing Google Sheets `Members` sheet.

No member rows are returned from Supabase. No personal data, PIN, or member identifiers are read from Supabase. No Supabase writes or data migration are included.

## Production data source

**Google Sheets remains the production source of truth.** All current authentication, role checks, member data, sessions, attendance, matches, EXP/ELO, finance, community, merchandise and other features continue using the existing Google Apps Script + Google Sheets backend.

## Repository structure

- `Code.gs`, `index.html`, `client.html`, `styles.html` — matching Apps Script application source.
- `database/schema.sql` — initial 57-table PostgreSQL schema (already applied by the owner; do not rerun unnecessarily).
- `database/verify_schema.sql` — schema verification query.
- `supabase/migrations/` — migration-form copy of the initial schema.
- `DATABASE_SCHEMA.md` — table/column inventory.
- `SUPABASE_INTEGRATION.md` — current database stage and safety limits.
- `DEPLOYMENT.md` — Apps Script deployment steps.
- `QA_REPORT.md` — tests and limitations.
- `tests/` — local mocked regression tests.

## Supabase result interpretation

| Status | Meaning |
|---|---|
| `INFO` | Sheets contains members while Supabase is empty before migration. |
| `PASS` | Row counts match; this is count-only, not field-level parity. |
| `WARNING` | Counts differ or count metadata is unavailable. Investigate before cutover. |
| `FAIL` | Invalid configuration, permission denial or missing endpoint. |
| `SKIPPED` | A prerequisite was unavailable. |

## Local regression tests

Run with Node.js:

```bash
node tests/test_diagnostics_serialization.js
node tests/test_supabase_shadow_read.js
```

## Deployment

Deploy `Code.gs`, `index.html`, `client.html` and `styles.html` together as one new Apps Script Web App version. Preserve the existing Script Properties and explicit OAuth scopes. Do not commit Supabase Secret Keys, appsscript local credentials, or production data exports.

See [DEPLOYMENT.md](DEPLOYMENT.md), [SUPABASE_INTEGRATION.md](SUPABASE_INTEGRATION.md), [DATABASE_SETUP.md](DATABASE_SETUP.md), [SECURITY.md](SECURITY.md), and [QA_REPORT.md](QA_REPORT.md).
