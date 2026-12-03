# Rollback — BADMINWOY v26.52.5

Keep the existing **v26.52.4** Apps Script deployment available before installing v26.52.5.

If the new release fails:
1. Open Apps Script → Deploy → Manage deployments.
2. Select the previous deployment configuration and deploy the previous v26.52.4 version, or create a new deployment using the retained v26.52.4 source pairing.
3. Do not delete or alter Google Sheets or Supabase tables. This release does not migrate data or write to Supabase.
4. Keep `SUPABASE_URL` and `SUPABASE_SECRET_KEY` Script Properties unchanged while diagnosing the issue.

The rollback changes only the deployed application source version. It does not require a database rollback.
