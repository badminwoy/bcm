# BADMINWOY v26.52.5

**Diagnostics RPC Serialization Fix**  
Build signature: `26.52.5_DIAGNOSTICS_RPC_SERIALIZATION_FIX-01`

BADMINWOY is a badminton club management application built with Google Apps Script, Google Sheets, Google Drive, and an HTML/CSS/JavaScript frontend.

This release fixes a concrete Diagnostics response serialization hazard: raw Date objects from the `SystemErrors` sheet could be included in a `google.script.run` return payload. The backend now converts those timestamps to ISO strings and sanitizes the complete report; the frontend validates and normalizes supported response envelopes.

## Preserved application behavior
- v26.52.3 Community announcement, navigation, My Profile and login loading refinements.
- v26.52.2 motion and transition improvements.
- v26.52.1 Merchandise and Diagnostics stability hardening.
- v26.52.4 server-side Supabase read-only connectivity adapter.
- Google Sheets remains the active production data source; no application records are migrated or written to Supabase.

## Supabase status
The repository retains the 57-table SQL schema and initial migration. Supabase is only used by the Admin-gated read-only connectivity check (`GET /rest/v1/members?select=id&limit=0`). Do not disable Google Sheets or import production data as part of this release.

## Repository layout
- `Code.gs`, `index.html`, `client.html`, `styles.html` — application source.
- `database/schema.sql`, `database/verify_schema.sql` — schema creation and verification.
- `supabase/migrations/` — initial SQL migration.
- `tests/test_diagnostics_serialization.js` — local Node.js regression tests.
- `DATABASE_SCHEMA.md`, `DATABASE_SETUP.md`, `SUPABASE_INTEGRATION.md` — database documentation.
- `QA_REPORT.md`, `CHANGELOG.md`, `DEPLOYMENT.md`, `ROLLBACK.md`, `SECURITY.md` — release documentation.

## Run local regression test

```bash
node tests/test_diagnostics_serialization.js
```

## Deploy
Replace all four application source files together in the existing Apps Script project, preserve Script Properties and existing manifest scopes, save, then create a new Web App deployment version. See `DEPLOYMENT.md`.
