# QA Report — BADMINWOY v26.52.3

Scope: static source validation and isolated mock tests of the v26.52.3 patch, based directly on the v26.52.2 Premium Motion System release. Live Apps Script and browser sessions were not available.

## Static checks — PASS

- `Code.gs`, `client.html` and `styles.html` pass Node.js v22 syntax parsing.
- Backend/frontend version pairing is consistent: `26.52.3` / `26.52.3_COMMUNITY_NAV-01`.
- All 166 literal frontend RPC calls have corresponding backend function declarations.
- 539 backend function declarations have no duplicate names; 200 declared API functions were detected.
- Static `index.html` has 135 unique IDs and no duplicates.
- My Profile contains six tabs and six matching panels: About, Photos, Statistics, My Journey, Kudos and Membership. Timeline tab/panel references have been removed; About is the default.
- New additive CSS patch parses successfully with `tinycss2` (20 top-level CSS rules).
- Source contains the sticky desktop sidebar rules, full-width Community overrides, initial hydration spinner rotation, progress shimmer, and `prefers-reduced-motion` overrides.
- The new Club Feed PostType field uses the existing `ensureClubSheet_` header extension path, which appends missing headers rather than rewriting existing columns.

## Isolated mock tests — PASS (not live Apps Script tests)

- ADMIN composer render includes the `Post Type` selector and both `Regular Post` and `ADMIN ANNOUNCEMENT` choices.
- MEMBER composer render does not include the selector.
- ADMIN can call the typed media endpoint and the persisted test row contains `PostType: ADMIN_ANNOUNCEMENT`.
- MEMBER request for `ADMIN_ANNOUNCEMENT` is rejected before a row is written.
- The original four-argument `apiCreateClubFeedPostWithMedia(message, attachmentIds, youtubeUrl, token)` contract remains present and creates a regular `POST` in the isolated test.
- Manual/typed feed writers and automatic-match feed writer set the PostType field.
- Feed card and detail templates display the announcement badge; feed render keys include `PostType`.

## Release packaging checks

PASS: SHA-256 manifest covers and verifies the nine other release files (manifest self-excluded, as in previous releases). PASS: `ZipFile.testzip()` reports no corruption; every embedded SHA-256 entry matches the corresponding archived bytes. PASS: all ten required release files are present.

## Not tested / deployment acceptance required

- Live Apps Script deployment, authorization and real Google Sheets schema extension/write behavior.
- Real ADMIN and MEMBER accounts and direct malicious RPC request against the deployed service. The role restriction was checked only with isolated mocked services.
- Real desktop scrolling/sticky behavior and nav inner scrolling.
- Visual width/alignment on desktop, tablet and mobile Community page.
- Live My Profile tab switching and Photos, Statistics, My Journey, Kudos and Membership regression.
- Visual confirmation that initial login hydration spinner rotates and progress bar shimmers; real frame-rate/performance.
- End-to-end regression for login/logout, account switching, sessions, attendance, Game Day/referee scoring, match save, EXP/ELO, finance, community, notifications, Academy, Arcade and Merchandise.
- Physical touch-device behavior, small viewport and operating-system reduced-motion settings.

## Deployment test sequence

1. Deploy all four source files together to a test Web App connected to a copy of the spreadsheet.
2. As ADMIN, publish both a Regular Post and an ADMIN ANNOUNCEMENT; verify badges on Dashboard, Community feed and post detail.
3. As MEMBER, verify the selector is absent and that a forged `ADMIN_ANNOUNCEMENT` RPC is rejected without creating a record.
4. Verify pre-existing Club Feed rows with blank PostType appear as regular posts.
5. Scroll long desktop pages and verify sidebar behavior; verify mobile bottom navigation is unchanged.
6. Verify the Community content frame and all feed elements align with the page title edges at desktop and mobile widths.
7. Verify My Profile opens on About, Timeline is absent, and all six remaining tabs still work.
8. Sign in and confirm the spinner rotates while the progress bar animates until full-data hydration completes; repeat with reduced motion enabled.
9. Complete the critical application workflow regression before promoting to production.

## Test honesty

A static or mocked test is not evidence of a successful production deployment. No live Apps Script request, real spreadsheet row, browser-rendered visual result or production business workflow is marked as tested here.


## Database foundation QA (schema generation only)

- **Table inventory:** PASS — 57 tables extracted from actual v26.52.3 `Code.gs` schema declarations.
- **Column inventory:** PASS — exact source header names retained, including `AIReplyToID` in `ForumMessages` and `ClubFeedComments`; full 10-field `SystemErrors` schema used.
- **Schema posture:** PASS — one generated UUID primary key per table, compatibility-first TEXT fields, non-unique lookup indexes, RLS enabled and browser-role grants revoked.
- **Sensitive data handling:** PASS — `Members.PIN` and `Settings.Value` are marked for restricted migration.
- **SQL execution:** NOT RUN — requires a Supabase project controlled by the repository owner.
- **Live database connection:** NOT IMPLEMENTED — current application continues to use Google Apps Script and Google Sheets.
- **Production data migration:** NOT RUN — no spreadsheet data was accessed or copied.

This is a database-schema foundation only, not proof of a live Supabase deployment or app integration.
