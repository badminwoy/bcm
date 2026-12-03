# BADMINWOY v26.53.0 Deployment

## Matched source files

Deploy all four files together from this release:

- `Code.gs`
- `index.html`
- `client.html`
- `styles.html`

Do not mix files across release versions.

## Deployment sequence

1. Keep the known-good v26.52.5 deployment available as rollback.
2. Open the exact Apps Script project used by the BADMINWOY Web App.
3. Replace the four source files with the matching v26.53.0 files.
4. Preserve existing Script Properties `SUPABASE_URL` and `SUPABASE_SECRET_KEY`.
5. Preserve the existing `appsscript.json` manifest and all current OAuth scopes. If `oauthScopes` is explicit, make sure `https://www.googleapis.com/auth/script.external_request` is included; do not remove existing scopes.
6. Save and create a new Web App deployment version, preserving the prior execution identity and access settings.
7. Open the new deployment URL and confirm the server/client version is `26.53.0` with build `26.53.0_SUPABASE_MEMBERS_SHADOW_READ-01`.
8. Sign in as ADMIN and open Admin Panel → System Diagnostics → Run Diagnostics.
9. Review both `Supabase database connectivity` and `Supabase shadow read · Members`.

## Expected results before data migration

- Connectivity: `PASS`, normally HTTP 200.
- Shadow read: `INFO` if Google Sheets has member rows and Supabase `members` remains empty. This is expected; no migration has been performed.
- Shadow read: `PASS` if counts match. This is count-only and does not prove field-by-field parity.
- Shadow read: `WARNING` if the counts differ after there are rows in both systems. Do not cut over.

No new SQL migration is required. Do not rerun `database/schema.sql` or the initial migration. This release does not create, update or delete data in Supabase.

## Rollback

If any regression appears, redeploy the retained v26.52.5 deployment or replace the four source files with the untouched v26.52.5 files. Google Sheets is still the production source, so rollback does not require reverse data migration.
