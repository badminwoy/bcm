# Security Notes — BADMINWOY v26.52.5

- Never commit Google Apps Script Script Properties, OAuth tokens, PINs, passwords, Supabase secret keys, service-role JWTs, or private key files.
- `SUPABASE_SECRET_KEY` belongs only in Apps Script Script Properties. It must never be delivered to the browser or stored in GitHub.
- Supabase Secret Keys bypass RLS. The v26.52.5 application uses the key only in the server-side Admin-gated read-only diagnostics probe.
- Do not expose arbitrary table names, SQL, or privileged Supabase requests through browser-callable server APIs.
- Keep the GitHub repository private unless the source has been deliberately reviewed for public release.
- Google Sheets remains the active source of production data. No migration or Supabase write path is included.
- `diagnosticsRpcSafeValue_` sanitizes the Diagnostics response for browser transport; it is not a general data-export or credential-scrubbing boundary for unrelated APIs.
