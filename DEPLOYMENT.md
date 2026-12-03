# BADMINWOY v26.53.1 Deployment

Deploy matching `Code.gs`, `index.html`, `client.html`, and `styles.html` from this release. Keep the v26.53.0 deployment available for rollback.

1. Open the existing BADMINWOY Apps Script project.
2. Replace the four application source files from this ZIP.
3. Preserve Script Properties `SUPABASE_URL`, `SUPABASE_SECRET_KEY`, and `BWY_PIN_PEPPER`; never put their values into source/GitHub.
4. Preserve the existing OAuth scopes. `https://www.googleapis.com/auth/script.external_request` must remain present when explicit scopes are configured.
5. Save and create a New Web App deployment version with the same execution identity and access configuration.
6. Confirm frontend/backend version `26.53.1` and build `26.53.1_MEMBERS_MIGRATION_PREFLIGHT-01`.
7. Open Admin Panel → System Health & Diagnostics → Members migration readiness → Run dry-run preview.
8. Review blockers and warnings. This action is read-only and does not import data.

No SQL rerun or new Supabase schema migration is required. Do not delete Google Sheets.
