# QA Report — BADMINWOY v26.53.0

Date: 2026-12-03  
Build: `26.53.0_SUPABASE_MEMBERS_SHADOW_READ-01`

## Verification completed

| Check | Result | Notes |
|---|---|---|
| Backend JavaScript syntax | PASS | `node --check` via stdin |
| Client JavaScript syntax | PASS | `node --check` via stdin |
| Existing Diagnostics RPC serialization tests | PASS | 11 assertions |
| Supabase shadow-read regression tests | PASS | 17 assertions |
| Backend function declarations | PASS | 545 declarations; no duplicate names |
| Frontend literal API calls | PASS | 166 references; all match backend declarations |
| Frontend/backend release pairing | PASS | Both version `26.53.0`, build signature matches exactly |
| Static HTML ID uniqueness | PASS | 135 IDs; no duplicates |
| Database schema preservation | PASS | `database/schema.sql` SHA-256 unchanged from v26.52.5 |
| Secret exposure scan | PASS | No configured secret value included in source/docs/build artifacts; test uses dummy-only key |
| Supabase write paths in new adapter | PASS | New adapter sends GET only; no Supabase POST/PATCH/PUT/DELETE |
| Archive integrity | PASS | Both release ZIPs tested after creation |

## Shadow-read regression cases (17)

1. HTTP 200 and `Content-Range: */14` returns exact count 14.
2. HTTP 206 and range `0-0/9` returns exact count 9.
3. Empty table `*/0` returns exact count 0.
4. Missing Content-Range never claims a successful count.
5. Malformed Content-Range never claims a successful count.
6. HTTP 403 is classified FAIL.
7. HTTP 404 is classified FAIL.
8. HTTP 503 is classified WARNING.
9. Network exception is isolated as WARNING.
10. Empty Supabase before migration is INFO.
11. Equal counts are PASS with an explicit count-only caveat.
12. Different counts are WARNING with a no-cutover message.
13. Failed Supabase count is never reported as PASS.
14. Unavailable Google Sheets count is SKIPPED.
15. Missing Script Properties is SKIPPED without a network request.
16. Diagnostics result contains no secret key.
17. Existing connectivity helper delegates to the new count-only probe.

## Exact behavior of the new shadow read

The only Supabase request added is:

```http
GET /rest/v1/members?select=id&limit=0
Prefer: count=exact
```

The function reads only the numeric total in the `Content-Range` response header. `limit=0` returns no member rows. The table and selected column are fixed in server code; callers cannot supply arbitrary identifiers or filters.

The Google Sheets side counts non-empty `MemberID` rows. The comparison result is aggregate-only and includes no member IDs or personal fields.

## Not tested / deployment verification required

- The user previously confirmed the v26.52.5 connectivity check returned `PASS | HTTP: 200`. That is not evidence that the new `count=exact` shadow probe has run live.
- Live Apps Script deployment of v26.53.0 was not possible from this build environment.
- Live Supabase `Content-Range` count response was not called from the user's project in this environment.
- Browser/mobile end-to-end tests were not run.
- No field-level row parity or data migration has been performed.

## Safety conclusions

Google Sheets remains the production source of truth. No Supabase data writes, schema migrations, record transfer, member authentication changes, role changes, finance changes, attendance changes, match changes, EXP recalculation or ELO recalculation are included. Do not cut over based on a row-count match alone.
