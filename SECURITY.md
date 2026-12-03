# Security Notes — v26.53.1

- Supabase Secret Key and BWY_PIN_PEPPER remain server-side in Apps Script Script Properties.
- Admin authorization is checked server-side before preflight execution.
- No member row values, PINs, contact information, or profile data are returned to the browser.
- The HMAC fingerprint uses a server-only secret key and does not expose the key.
- No production data exports, local CSV files, or database dumps are included in the release.
- No Supabase writes or authentication changes are present.
