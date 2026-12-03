# Security notes

- Keep API keys and secrets in Google Apps Script **Project Settings → Script Properties**, not in source files or GitHub.
- The application source references `BWY_GEMINI_API_KEY` as a Script Properties value. Do not replace that reference with a hard-coded key.
- Never commit `.clasprc.json`, `.clasp.json`, OAuth tokens, `.env` files, private keys, production spreadsheet exports, member records, or deployment credentials.
- Use a private GitHub repository by default until the repository owner has reviewed the source and explicitly chosen public distribution.
- If a credential is accidentally committed, removing it from the latest commit is not enough. Revoke/rotate it at its issuing service and follow GitHub's guidance for removing exposed secrets from repository history.

A source scan was performed while preparing this bundle for common literal API-key, GitHub-token, AWS-key, private-key, and URL-userinfo patterns. No matches for those token formats were detected. This is a limited pattern scan, not a guarantee that the repository contains no sensitive information; review the files before making the repository public.


## Supabase database security

- The initial BADMINWOY schema enables RLS on every table and creates no public policies. It revokes grants from `anon` and `authenticated`; only trusted server-side `service_role` operations are intended.
- Never expose a Supabase secret key (`sb_secret_...`) or legacy service-role key in browser files, GitHub, chat, or application HTML.
- Do not import plaintext member PINs. The `Members.PIN` database field is sensitive and may contain legacy plaintext in an old spreadsheet; import only values verified as secure existing hashes.
- Do not import secret `Settings.Value` entries such as setup keys, API credentials, or tokens.
- The SQL package contains no production data.
