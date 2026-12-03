BADMINWOY v26.52.3 — COMMUNITY & NAVIGATION REFINEMENT
Build signature: 26.52.3_COMMUNITY_NAV-01

SOURCE BASELINE
Continues directly from BADMINWOY v26.52.2 Premium Motion System. The uploaded v26.52.0 baseline and all intervening release ZIPs remain preserved; this release does not replace them.

PATCH SCOPE
- Adds Admin-only Post Type selection to Share a club update: Regular Post or ADMIN ANNOUNCEMENT.
- Enforces ADMIN ANNOUNCEMENT authorization in the server API; the client selector is not treated as a security boundary.
- Adds PostType to ClubFeedPosts through the existing non-destructive header extension path. Existing rows without PostType are treated as regular posts.
- Displays an ADMIN ANNOUNCEMENT badge on shared Club Feed cards in Community, Dashboard and full-feed surfaces.
- Makes the desktop sidebar sticky during document scrolling while keeping its navigation list independently scrollable. Existing mobile navigation is unchanged.
- Expands the Community hub, toolbar, composer and Club Feed timeline to the full content width so the left and right edges align with the page title frame.
- Removes the My Profile Timeline tab and its initial wall preload; About becomes the default profile tab. Existing community posts and wall APIs/data are not deleted.
- Restores a rotating hydration spinner and progress-bar shimmer during the initial post-login club-data load; reduced-motion preferences disable decorative movement.
- Retains all v26.52.1 Diagnostics/Merchandise hardening and v26.52.2 motion improvements.

DEPLOYMENT
1. Back up the active Apps Script project and database before deploying.
2. Replace Code.gs, index.html, client.html and styles.html together from this ZIP.
3. Save all files and deploy a NEW Apps Script Web App version.
4. Verify the displayed server version and signature: 26.52.3 / 26.52.3_COMMUNITY_NAV-01.
5. Test as ADMIN: publish a Regular Post and an ADMIN ANNOUNCEMENT; verify the badge appears on Dashboard and Community.
6. Test as MEMBER: verify the post-type selector is absent and direct attempts to submit ADMIN_ANNOUNCEMENT are rejected by the server.
7. Verify sticky desktop navigation while scrolling to the bottom of long pages, full-width Community alignment, My Profile tabs, and initial hydration motion.
8. Run the remaining regression list in QA_REPORT.md against a TEST spreadsheet before promoting to production.

IMPORTANT LIMITATIONS
Static checks do not replace a live Apps Script deployment, browser-based role tests, or desktop/mobile visual regression. These require the deployed application and an isolated test spreadsheet.
