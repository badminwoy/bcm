# Security Notes — BADMINWOY v26.52.4

- Keep this repository private unless the owner intentionally publishes the source.
- Never commit `.clasprc.json`, `.clasp.json` if it contains project-specific private bindings, local environment files, API keys, database passwords, PINs, member exports, or production backups.
- `SUPABASE_SECRET_KEY` belongs only in Apps Script Script Properties. It must never appear in `.gs`, HTML, SQL, documentation, browser requests, or GitHub Actions logs.
- Supabase secret keys act as `service_role` and bypass RLS. The current adapter calls them only from server-side Apps Script after `requireAdmin_(token)` in the Admin Diagnostics workflow.
- The current probe is `GET /rest/v1/members?select=id&limit=0`; it requests zero data rows and never writes to Supabase.
- No ordinary member-facing API uses the Supabase secret key. Do not add browser-callable arbitrary table/query endpoints.
- Existing Google Sheets authentication and role checks remain in effect. Supabase Auth, user-scoped RLS policies and application data routing are not part of v26.52.4.
- If a key is exposed, rotate it in Supabase immediately and replace the corresponding Script Property.
