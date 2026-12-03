# BADMINWOY — Supabase Integration

Release: **v26.54.0 — CONTROLLED MEMBERS MIGRATION**  
Build: `26.54.0_CONTROLLED_MEMBERS_MIGRATION-01`

## Current architecture
- GitHub stores source code, database schema/migrations, tests, and documentation.
- Google Apps Script remains the backend and enforces BADMINWOY ADMIN/MEMBER permissions.
- Google Sheets remains the production database and the source for login and every application module.
- Supabase PostgreSQL already contains the 57-table schema created by the preceding database foundation release.
- Apps Script connects to Supabase server-side using `SUPABASE_URL` and `SUPABASE_SECRET_KEY` from Script Properties.

## What this release adds
An Admin-only Members migration engine for the existing `Members` sheet → `public.members` table.

### Safety and source snapshot
- The Admin must run a fresh v26.54.0 preflight and type `IMPORT MEMBERS`.
- The backend creates an integrity-verified Drive copy before initializing the checkpoint.
- Both the live sheet and backup snapshot must match the approved keyed source fingerprint.
- Each batch is read from the immutable Drive snapshot. The live sheet is re-fingerprinted before each batch to detect source changes.
- Active migration snapshots are protected from normal backup rotation and remain as the run's audit/rollback reference after completion.

### Batch write protocol
- Batch size is fixed at 25 rows maximum.
- Each imported row receives a deterministic UUID in the existing `id` primary key. The UUID is derived from the normalized `MemberID` and the BADMINWOY table namespace.
- The server sends an upsert to `POST /rest/v1/members?on_conflict=id` with `Prefer: resolution=merge-duplicates,return=minimal`.
- After each upsert, the backend reads the batch back by UUID and compares `id` plus every source field. Member values remain server-side.
- The backend also verifies the exact Supabase row count equals the checkpoint's expected end boundary.
- Script Properties checkpoint advances only after exact read-back and exact count both pass.
- A response lost after commit is safe to retry because the same deterministic UUIDs and PIN salts reproduce the same payload.

### Checkpoint states
- `IN_PROGRESS`, `BATCH_PENDING`, `COMPLETED`
- Retryable: `PAUSED_RETRYABLE`, `PAUSED_CONNECTIVITY`, `PAUSED_VERIFY_FAILED`, `PAUSED_COUNT_MISMATCH`
- Manual reconciliation required: `PAUSED_SOURCE_CHANGED`, `PAUSED_SOURCE_INVALID`, `PAUSED_BACKUP_INVALID`, `PAUSED_CHECKPOINT_INVALID`

## Members field handling
The source schema remains the 15 fields declared by `APP.SHEETS.Members`: MemberID, Name, Username, Email, Phone, JoinDate, Status, Role, PIN, Notes, ProfilePicture, GearRacketBrand, GearRacketModel, GearShoeBrand, GearShoeModel. Supabase's existing `id uuid` primary key is populated by the migration engine.

- MemberID and Phone numeric cells use their displayed Google Sheets representation to preserve explicit leading-zero formatting; preview reports these rows for review.
- `JoinDate` is normalized as a calendar date in the spreadsheet timezone.
- Existing valid HMACSHA256 and legacy SHA256 PIN hashes are preserved.
- Legacy six-digit plaintext PINs are transformed on the Apps Script server using the BADMINWOY PIN pepper and a deterministic per-run salt. Plaintext PIN values are never sent to the browser or logged.
- Empty optional values are preserved as empty text; blank PINs become null.
- Unknown columns, duplicate canonical headers, and non-empty values under blank headers block import rather than being silently discarded.

## RLS and secret-key boundary
The current Supabase backend adapter uses the server-side secret key. Supabase secret/service keys bypass RLS. This is why the key is stored only in Apps Script Script Properties and every migration API calls the existing `requireAdmin_()` authorization guard. No secret is embedded in client HTML or checked into GitHub. Never call the privileged Data API directly from the browser.

## Current status / limitations
- The previous releases' connectivity and count-only probes were confirmed by the user.
- The user reported the v26.53.1 Members preflight as READY. **A fresh v26.54.0 preflight must be run** because this release adds stricter source-header and snapshot checks.
- No live v26.54.0 import has been executed by the build process.
- Login and all production app data reads/writes still use Google Sheets.
- No schema SQL or RLS policy changes are required by this release.

Follow `MEMBERS_MIGRATION_RUNBOOK.md` for the Admin-controlled operation.
