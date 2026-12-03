# BADMINWOY v26.52.5 Deployment

## Replace source files as a matched set
Use the four files in this release's Apps Script deployment ZIP:

- `Code.gs`
- `index.html`
- `client.html`
- `styles.html`

Do not mix source files across versions. `styles.html` is included even though the Diagnostics serialization repair does not change its styling.

## Deployment sequence
1. Keep the v26.52.4 deployment available as rollback.
2. Open the exact Apps Script project used by the current BADMINWOY Web App.
3. Replace the four files above with the v26.52.5 files. Preserve any separately configured manifest file and existing OAuth scopes.
4. Ensure the existing Script Properties remain present: `SUPABASE_URL` and `SUPABASE_SECRET_KEY`. Do not paste the key into source code or chat.
5. If the manifest contains an explicit `oauthScopes` list, ensure it includes `https://www.googleapis.com/auth/script.external_request` without removing existing scopes.
6. Save the project and create a new Web App deployment version, keeping the same execution identity and access settings.
7. Open the new deployment URL, sign in as ADMIN, and confirm the server/client build shows `26.52.5`.
8. Run Admin Panel → System Diagnostics.
9. Confirm the complete health report renders, including Recent application errors and Supabase database connectivity.

## Expected behavior
Recent `SystemErrors.DateTime` values are returned as ISO strings. The full diagnostics payload is sanitized to RPC-safe values. A response contract mismatch now gives more precise details instead of the previous generic invalid-report message.

## Rollback
If any new issue appears, redeploy the retained v26.52.4 deployment. This release does not migrate or write application records to Supabase and does not alter the Google Sheets schema.
