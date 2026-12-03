# BADMINWOY v26.54.0 Deployment

## Before deploying
1. Confirm the v26.53.1 Apps Script deployment remains available for rollback.
2. Confirm Script Properties still contain `SUPABASE_URL`, `SUPABASE_SECRET_KEY`, and (when existing HMAC PINs are present) `BWY_PIN_PEPPER`.
3. Preserve the existing OAuth scopes. If `appsscript.json` explicitly declares `oauthScopes`, retain every existing scope and ensure `https://www.googleapis.com/auth/script.external_request` is present. Do not replace the manifest wholesale.
4. Keep the deployment execution identity and access configuration unchanged.

## Deploy Apps Script
1. Extract `BADMINWOY_v26.54.0_APPS_SCRIPT_DEPLOYMENT.zip`.
2. In the existing Apps Script project, replace all four matching application files together: `Code.gs`, `index.html`, `client.html`, and `styles.html`.
3. Save the project.
4. Create a new Web App deployment version. Do not overwrite or delete the old deployment version.
5. Confirm the server reports version `26.54.0` and build `26.54.0_CONTROLLED_MEMBERS_MIGRATION-01`.
6. Log in with an ADMIN account and run System Diagnostics.
7. Run a fresh Members migration dry-run. A READY result from v26.53.1 is not a substitute for this new preflight.

## Do not
- Do not rerun `database/schema.sql` or the initial Supabase migration; the schema is unchanged.
- Do not delete or rename the Google Sheets Members sheet.
- Do not edit the Members source sheet during an active migration.
- Do not place Supabase keys in source files, HTML, GitHub, or chat.

## Import
Follow `MEMBERS_MIGRATION_RUNBOOK.md`. A new Admin confirmation creates a verified Drive backup and checkpoint. Each subsequent click imports only one batch of up to 25 rows from the backup, then performs exact field and row-count verification. Google Sheets remains production source even after the migration reaches COMPLETED.

## Live testing boundary
Local QA uses mocked Apps Script and PostgREST services. Actual Drive backup creation, Script Properties, deployment authorization, Supabase writes, and browser behavior must be validated in the user's deployment before production cutover.
