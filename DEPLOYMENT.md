# Deployment guide — v26.52.3

## Before deployment

1. Back up the active Apps Script project and the connected spreadsheet.
2. Use a test deployment connected to a copy of the production spreadsheet.
3. Confirm the four application source files in this repository belong to the same release: `26.52.3` / `26.52.3_COMMUNITY_NAV-01`.

## Deploy to the existing Apps Script project

Replace the corresponding source files in the existing Apps Script project together:

1. `Code.gs`
2. `index.html`
3. `client.html`
4. `styles.html`

Save the project and create a **new** Apps Script Web App deployment version. Do not mix source files from different BADMINWOY releases.

If using `clasp`, first clone or otherwise obtain the existing Apps Script project's real manifest (`appsscript.json`) and project binding locally. The manifest and local authentication files are intentionally not fabricated or included in this repository package. Keep local clasp credentials out of Git.

## Acceptance checks

1. Confirm the deployed server/client version is `26.52.3` and build signature is `26.52.3_COMMUNITY_NAV-01`.
2. As ADMIN, publish a Regular Post and an ADMIN ANNOUNCEMENT. Verify the announcement badge in supported Dashboard and Community feed surfaces and the post detail.
3. As MEMBER, verify the post-type selector is absent and direct attempts to publish `ADMIN_ANNOUNCEMENT` are rejected by the server without creating a row.
4. Confirm legacy Club Feed records with blank `PostType` still render as regular posts.
5. Test sticky desktop navigation on long pages and confirm the navigation list itself remains scrollable.
6. Confirm Community content aligns with the page-title frame on desktop and mobile.
7. Confirm My Profile opens on About, Timeline is absent, and the remaining profile tabs work.
8. Confirm initial login hydration animation works and respects the operating system's reduced-motion setting.
9. Complete the critical regression suite in `QA_REPORT.md` before production promotion.

## Rollback

Use the matching untouched v26.52.2 backup and restore all four application source files together. Follow `ROLLBACK.md` and verify the server/client version pairing after redeployment.
