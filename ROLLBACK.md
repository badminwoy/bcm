# Rollback — BADMINWOY v26.53.0

Known-good source baseline: **v26.52.5 — Diagnostics RPC Serialization Fix**.

If the v26.53.0 deployment causes a Diagnostics, runtime, or application regression:

1. Redeploy the retained v26.52.5 Apps Script Web App deployment, or replace `Code.gs`, `index.html`, `client.html` and `styles.html` with the untouched v26.52.5 files.
2. Keep the same Apps Script project, Spreadsheet ID, Script Properties and OAuth scopes.
3. Do not rerun any SQL migration. The v26.53.0 change is read-only and does not modify the Supabase schema or records.
4. Google Sheets remains the production source of truth, so no data rollback is required.

Untouched rollback package is distributed separately as `BADMINWOY_v26.52.5_ROLLBACK_UNTOUCHED.zip`.
