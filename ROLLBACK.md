# Rollback Instructions — BADMINWOY v26.52.3

## Preserved baseline
The immediately previous release is `BADMINWOY_v26.52.2_MOTION_SYSTEM.zip`; an identical rollback copy is included separately as `BADMINWOY_v26.52.2_ROLLBACK_UNTOUCHED.zip`. The earlier v26.52.0 source and v26.52.1/v26.52.2 releases remain unchanged.

## Rollback procedure
1. In Apps Script, open Deploy → Manage deployments and identify the previous known-good deployment.
2. Revert the Web App deployment to the previous version where possible.
3. If source files were replaced, restore Code.gs, index.html, client.html and styles.html together from the v26.52.2 rollback ZIP.
4. Save and deploy a new Web App version using the restored source set.
5. Verify the expected server/client build pairing, log in, and check Community, My Profile and Dashboard.

## Data/schema note
This release may append one `PostType` column to `ClubFeedPosts` when the feed is initialized. The column is non-destructive and existing records remain unchanged; blank values are interpreted as Regular Posts. Rolling the application code back does not require deleting that column. Do not restore or replace the production spreadsheet to roll back this UI/API release.
