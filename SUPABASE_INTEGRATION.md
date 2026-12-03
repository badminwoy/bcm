# BADMINWOY — Supabase Integration

Release: **v26.53.1 — MEMBERS MIGRATION PREFLIGHT**  
Build: `26.53.1_MEMBERS_MIGRATION_PREFLIGHT-01`

## Current state
- Supabase PostgreSQL schema exists and the preceding v26.52.5/v26.53.0 connectivity and count-only probes were confirmed by the user.
- Google Sheets remains the active production source of truth.
- All user-facing reads/writes and authentication remain on the existing Apps Script + Google Sheets path.

## New Members preflight
An ADMIN-only action appears in Admin Panel → System Health → Members migration readiness → Run dry-run preview.

It checks the `Members` sheet against the `public.members` target without transferring row values. It reports only aggregate counts and a server-side HMAC-SHA256 fingerprint.

Checks include: expected headers and unmapped source columns; source row and import-candidate counts; missing MemberID rows; duplicate MemberID groups; duplicate active usernames/emails; active records missing login identifiers or PINs; PIN classification (HMAC-SHA256, legacy SHA256, legacy six-digit plaintext, empty, invalid); and current Supabase target count.

### Expected outcomes
- `READY`: preflight blockers are absent and the Supabase target is empty. This does not start migration.
- `BLOCKED`: one or more blockers exist, or the Supabase target is non-empty/unavailable. Resolve findings and rerun preflight.
- Warnings identify data cleanup or a safe server-side transformation such as re-hashing legacy plaintext PINs during a future import.

## PIN handling
The source Members sheet includes `PIN`. The current app verifies HMACSHA256 PINs using `BWY_PIN_PEPPER` in Script Properties. A future import must preserve existing HMAC/legacy SHA256 values exactly, while converting legacy plaintext six-digit PINs to HMACSHA256 on the Apps Script server using the existing application pepper. It must never send plaintext PINs to the browser, logs, GitHub, CSV exports, or chat. If HMAC PIN records exist but the pepper property is missing, preflight blocks.

## Fingerprint
The fingerprint is HMAC-SHA256 over canonicalized Members source rows and header order. The HMAC key is selected server-side from `BWY_PIN_PEPPER`, falling back to `SUPABASE_SECRET_KEY`. The key and row values are never returned. Rotating the selected key changes the fingerprint even if source rows remain unchanged.

## Safety boundaries
- Preview is read-only.
- No member data is returned to client. `recordsReturnedToClient=0`.
- No Supabase writes, table DDL, or exports are performed. `writesPerformed=0`.
- No login/authentication logic is changed.
- A non-empty Supabase target blocks first-time import; no implicit upsert/merge is attempted.

## Next gate
Only after the preview is inspected should a separate, explicit migration release implement server-side batched import, idempotency, checksums, checkpoint/resume, rollback and post-import row/field reconciliation.
