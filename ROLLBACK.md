# Rollback — BADMINWOY v26.54.0

## Application rollback
The untouched v26.53.1 Apps Script deployment bundle is supplied separately as `BADMINWOY_v26.53.1_ROLLBACK_UNTOUCHED.zip`.

1. Keep the current v26.54.0 deployment available while investigating.
2. If the new application code causes a production issue, extract the v26.53.1 rollback bundle.
3. Restore `Code.gs`, `index.html`, `client.html`, and `styles.html` together in the existing Apps Script project.
4. Save and create a new Web App deployment version using the prior execution identity/access configuration.
5. Verify login and critical Google Sheets workflows.

## Data rollback boundary
- Google Sheets remains the production source of truth and is not modified by the Members importer.
- A verified Google Drive pre-migration backup is created before any Supabase row is written and retained as the migration's rollback reference.
- If an import is partial, do not delete Supabase rows, clear Script Properties, or start another run. Preserve the checkpoint and target for reconciliation.
- Restoring v26.53.1 does not automatically delete or reverse any Supabase rows already imported. Supabase target cleanup, if ever needed, requires a separately reviewed and verified recovery procedure.
