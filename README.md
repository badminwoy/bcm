# BADMINWOY v26.53.1

Members migration preflight for the staged Supabase PostgreSQL integration. Google Sheets remains the active production database.

## What is new
Run an ADMIN-only, read-only Members migration dry-run from Admin Panel → System Health & Diagnostics. The preview validates source headers, required identifiers, duplicate keys, active login readiness, PIN state, Supabase target emptiness, and a keyed dataset fingerprint. It returns aggregate counts only.

## No migration has occurred
This release does not export rows, write to Supabase, change Google Sheets, alter login, or cut over any application module.

See `SUPABASE_INTEGRATION.md`, `DEPLOYMENT.md`, `GITHUB_UPDATE.md`, `QA_REPORT.md`, and `ROLLBACK.md`.
