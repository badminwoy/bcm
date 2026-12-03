# Security Notes — BADMINWOY v26.54.0

- Store `SUPABASE_URL`, `SUPABASE_SECRET_KEY`, and `BWY_PIN_PEPPER` only in Google Apps Script Script Properties.
- Never commit secrets, `.env`, `.clasp.json`, spreadsheet exports, backup files, member records, or PIN data to GitHub.
- Treat the Supabase secret key as privileged: it bypasses RLS. The Data API is called only from Apps Script after `requireAdmin_()`.
- Migration preview, status, initialization, and batch APIs are ADMIN-only.
- The browser receives only aggregate preview results and non-sensitive checkpoint/progress metadata. It never receives member rows, hashes, plaintext PINs, or the Supabase key.
- PIN transformation occurs server-side. Existing valid HMACSHA256 and legacy SHA256 values are preserved; six-digit plaintext PINs are re-hashed using the app's pepper. Plaintext values are not logged.
- Use a Private GitHub repository unless the project is intentionally open-source. Check Git history before changing a public repository to private; deleting a file in a later commit does not erase its prior history.
- The migration snapshot is a verified Drive copy. Keep access restricted to authorized club administrators.
