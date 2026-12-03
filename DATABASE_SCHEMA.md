# BADMINWOY Database Table Inventory — v26.52.3

Generated from the actual `Code.gs` source. This inventory covers 57 tables: 20 core `APP.SHEETS` tabs plus 37 lazily-created module tables. Source column spelling is retained in SQL for easier CSV import. PostgreSQL table names are lowercase snake_case.

## Naming map and columns
### `AcademyProgress` → `public.academy_progress`

`ProgressID`, `MemberID`, `LessonID`, `Status`, `StartedAt`, `CompletedAt`, `LastViewedAt`, `UpdatedAt`

### `AcademyQuizAttempts` → `public.academy_quiz_attempts`

`AttemptID`, `MemberID`, `LessonID`, `Score`, `TotalQuestions`, `CorrectAnswers`, `Passed`, `AttemptAt`

### `AcademyTrainingLogs` → `public.academy_training_logs`

`TrainingID`, `MemberID`, `DrillID`, `DrillName`, `CompletedSteps`, `TotalSteps`, `CompletedAt`

### `ActivityLogs` → `public.activity_logs`

`LogID`, `DateTime`, `ActorID`, `ActorName`, `Action`, `Module`, `TargetID`, `Details`

### `ArcadeScores` → `public.arcade_scores`

`AttemptID`, `MemberID`, `MemberName`, `Level`, `Pairs`, `Moves`, `DurationSeconds`, `Score`, `CreatedAt`, `GameID`, `Lines`

### `Attendance` → `public.attendance`

`AttendanceID`, `SessionID`, `MemberID`, `MemberName`, `Response`, `ActualStatus`, `Fee`, `PaymentStatus`, `UpdatedAt`, `CourtFee`, `ShuttleFee`, `AdminFee`, `PaidAmount`, `SponsorPartner`, `PartnerPaymentID`, `BillEmailSentAt`, `BillEmailStatus`, `BillEmailAttempts`

### `BWY_BWFWorldRankings` → `public.bwy_bwf_world_rankings`

`Discipline`, `Rank`, `Player`, `Country`, `Points`, `RankingDate`, `Source`, `SourceUrl`, `UpdatedAt`, `UpdatedBy`

### `BWY_CoachDrillLogs` → `public.bwy_coach_drill_logs`

`ExecutionID`, `PlanID`, `SessionID`, `BlockIndex`, `BlockType`, `BlockTitle`, `LessonID`, `DrillID`, `PlannedMinutes`, `ActualMinutes`, `ParticipantCount`, `Status`, `Notes`, `IdempotencyKey`, `ExecutedAt`, `RecordedBy`

### `BWY_CoachSessionPlans` → `public.bwy_coach_session_plans`

`PlanID`, `SessionID`, `Status`, `FocusSkillsJSON`, `BlocksJSON`, `CoachNotes`, `CreatedAt`, `UpdatedAt`, `CreatedBy`, `ApprovedAt`, `ApprovedBy`, `CompletedAt`, `ReviewPresentCount`, `ReviewAbsentCount`, `ReviewUnmarkedCount`, `ReviewCompletedBlocks`, `ReviewTotalBlocks`, `CoachRating`, `ReviewNotes`, `NextFocus`, `ReviewedAt`, `ReviewedBy`

### `BWY_CoachingCycleFeedback` → `public.bwy_coaching_cycle_feedback`

`FeedbackID`, `CycleID`, `MemberID`, `Rating`, `Strengths`, `NextFocus`, `Summary`, `CoachID`, `CoachName`, `CreatedAt`, `UpdatedAt`

### `BWY_CoachingCycles` → `public.bwy_coaching_cycles`

`CycleID`, `Title`, `FocusSkill`, `StartDate`, `EndDate`, `TargetSessions`, `Status`, `CoachNotes`, `SessionIDsJSON`, `MemberIDsJSON`, `CreatedAt`, `UpdatedAt`, `CreatedBy`, `ActivatedAt`, `CompletedAt`, `ArchivedAt`

### `BWY_PlayerDevelopmentPrefs` → `public.bwy_player_development_prefs`

`MemberID`, `InAppEnabled`, `EmailEnabled`, `ReassessmentEnabled`, `CoachingFollowupEnabled`, `GoalDueEnabled`, `AcademyProgressEnabled`, `TrainingCheckinEnabled`, `MonthlyDigestEnabled`, `UpdatedAt`

### `BWY_PlayerReminderState` → `public.bwy_player_reminder_state`

`ReminderKey`, `MemberID`, `ReminderType`, `RelatedID`, `InAppSentAt`, `EmailSentAt`, `CreatedAt`, `UpdatedAt`, `LastError`

### `ChessRooms` → `public.chess_rooms`

`RoomID`, `RoomCode`, `Status`, `WhiteMemberID`, `WhiteName`, `BlackMemberID`, `BlackName`, `Fen`, `Ply`, `LastMove`, `WinnerMemberID`, `CreatedAt`, `UpdatedAt`, `ExpiresAt`

### `ClubAwards` → `public.club_awards`

`AwardID`, `Month`, `MemberID`, `Category`, `Score`, `Notes`, `CreatedBy`, `CreatedAt`

### `ClubBadges` → `public.club_badges`

`BadgeID`, `Title`, `Description`, `Metric`, `Threshold`, `Enabled`

### `ClubBankAccounts` → `public.club_bank_accounts`

`BankAccountID`, `BankName`, `AccountNumber`, `AccountHolder`, `AccountLabel`, `Active`, `IsDefault`, `CreatedAt`, `UpdatedAt`, `UpdatedBy`

### `ClubFeedAttachments` → `public.club_feed_attachments`

`AttachmentID`, `PostID`, `MemberID`, `DriveFileID`, `OriginalFileName`, `MimeType`, `FileSize`, `Caption`, `CreatedAt`, `Status`, `UploadKey`

### `ClubFeedComments` → `public.club_feed_comments`

`CommentID`, `PostID`, `MemberID`, `MemberName`, `Comment`, `CreatedAt`, `Status`, `ParentCommentID`, `ThreadID`, `AIReplyToID`

### `ClubFeedPosts` → `public.club_feed_posts`

`PostID`, `DateTime`, `MemberID`, `MemberName`, `Message`, `Status`, `DeletedAt`, `DeletedBy`, `VideoURL`, `YouTubeVideoID`, `PostType`

### `ClubFeedReactions` → `public.club_feed_reactions`

`ReactionID`, `PostID`, `MemberID`, `MemberName`, `Reaction`, `CreatedAt`

### `ClubFeedSaves` → `public.club_feed_saves`

`SaveID`, `PostID`, `MemberID`, `CreatedAt`

### `ClubSeasonStandings` → `public.club_season_standings`

`SnapshotID`, `SeasonID`, `Pool`, `MemberID`, `MemberName`, `Rank`, `Division`, `Matches`, `Wins`, `Draws`, `Losses`, `LeaguePoints`, `PointsFor`, `PointsAgainst`, `PointDiff`, `WinRate`, `Movement`, `PreviousDivision`, `CreatedAt`

### `ClubSeasons` → `public.club_seasons`

`SeasonID`, `Title`, `StartDate`, `EndDate`, `Status`, `CreatedAt`

### `ClubStories` → `public.club_stories`

`StoryID`, `MemberID`, `MemberName`, `Text`, `AttachmentID`, `CreatedAt`, `ExpiresAt`, `Status`, `Theme`

### `ClubStoryAttachments` → `public.club_story_attachments`

`AttachmentID`, `StoryID`, `MemberID`, `DriveFileID`, `OriginalFileName`, `MimeType`, `FileSize`, `CreatedAt`, `Status`, `UploadKey`

### `ClubStoryReactions` → `public.club_story_reactions`

`ReactionID`, `StoryID`, `MemberID`, `MemberName`, `Reaction`, `CreatedAt`, `UpdatedAt`

### `ClubStoryViews` → `public.club_story_views`

`ViewID`, `StoryID`, `MemberID`, `MemberName`, `ViewedAt`

### `CommunityChatAttachments` → `public.community_chat_attachments`

`AttachmentID`, `MessageID`, `MemberID`, `DriveFileID`, `OriginalFileName`, `MimeType`, `FileSize`, `Caption`, `CreatedAt`, `Status`, `UploadKey`

### `CommunityComments` → `public.community_comments`

`CommentID`, `MessageID`, `MemberID`, `MemberName`, `Comment`, `CreatedAt`, `Status`

### `CommunityReactions` → `public.community_reactions`

`ReactionID`, `MessageID`, `MemberID`, `MemberName`, `Reaction`, `CreatedAt`

### `DirectMessages` → `public.direct_messages`

`MessageID`, `ConversationID`, `SenderID`, `SenderName`, `ReceiverID`, `ReceiverName`, `Message`, `CreatedAt`, `ReadAt`, `Status`

### `ExpRecalcLogs` → `public.exp_recalc_logs`

`RunID`, `RecalculatedAt`, `MemberID`, `MemberName`, `AttendanceXP`, `MatchXP`, `WinBonusXP`, `ExpAdjustment`, `TotalEXP`, `AttendanceSources`, `MatchSources`, `TriggeredBy`

### `Expenses` → `public.expenses`

`ExpenseID`, `Date`, `Category`, `Description`, `Amount`, `SessionID`, `PaidBy`, `MemberID`, `Notes`, `Status`, `IdempotencyKey`

### `ForumMessages` → `public.forum_messages`

`MessageID`, `DateTime`, `MemberID`, `MemberName`, `Message`, `AIReplyToID`

### `ForumReadState` → `public.forum_read_state`

`MemberID`, `LastReadMessageID`, `LastReadAt`, `UpdatedAt`

### `GameEvents` → `public.game_events`

`EventID`, `GameMatchID`, `SessionID`, `PointNo`, `WinnerTeam`, `ScoreA`, `ScoreB`, `ServingTeam`, `ServerID`, `ServerName`, `ServePosition`, `CreatedAt`

### `GameMatches` → `public.game_matches`

`GameMatchID`, `SessionID`, `Date`, `Venue`, `CourtNo`, `Format`, `TeamA`, `TeamB`, `ScoreA`, `ScoreB`, `PointSequence`, `ServeTeam`, `ServePlayerID`, `ServeReceiverID`, `ServeTimeline`, `Status`, `MatchID`, `CreatedAt`, `StartedAt`, `EndedAt`, `Notes`, `ServeSelectionSavedAt`, `IntervalReachedAt`, `IntervalEndsAt`, `DurationMinutes`

### `GameQueue` → `public.game_queue`

`QueueID`, `SessionID`, `MemberID`, `MemberName`, `QueueStatus`, `MatchCount`, `LastPlayedAt`, `QueuedAt`, `CurrentGameMatchID`, `CourtNo`, `UpdatedAt`

### `Matches` → `public.matches`

`MatchID`, `Date`, `SessionID`, `Venue`, `Format`, `TeamA`, `TeamB`, `ScoreA`, `ScoreB`, `Winner`, `PlayerIDs`, `Notes`, `ServeTeam`, `ServePlayerID`, `ServePosition`, `ServeReceiverID`, `ServeTimeline`, `DurationMinutes`

### `MemberKudos` → `public.member_kudos`

`KudosID`, `FromMemberID`, `FromMemberName`, `ToMemberID`, `ToMemberName`, `Category`, `Message`, `CreatedAt`, `Status`

### `MemberKudosResponses` → `public.member_kudos_responses`

`ResponseID`, `KudosID`, `FromMemberID`, `FromMemberName`, `ToMemberID`, `Message`, `CreatedAt`, `UpdatedAt`, `Status`

### `Members` → `public.members`

`MemberID`, `Name`, `Username`, `Email`, `Phone`, `JoinDate`, `Status`, `Role`, `PIN`, `Notes`, `ProfilePicture`, `GearRacketBrand`, `GearRacketModel`, `GearShoeBrand`, `GearShoeModel`

### `Merchandise` → `public.merchandise`

`ProductID`, `Name`, `ProductType`, `Status`, `Price`, `ImageIDs`, `Active`, `CreatedAt`, `UpdatedAt`, `UpdatedBy`

### `Notifications` → `public.notifications`

`NotificationID`, `DateTime`, `Recipient`, `Type`, `Subject`, `Message`, `Status`, `RelatedID`

### `Payments` → `public.payments`

`PaymentID`, `Date`, `MemberID`, `MemberName`, `SessionID`, `Amount`, `Method`, `Status`, `Reference`, `Notes`, `IdempotencyKey`, `Source`, `Category`, `Description`, `CreatedBy`

### `PlayerAdjustments` → `public.player_adjustments`

`MemberID`, `MatchesAdj`, `WinsAdj`, `LossesAdj`, `DrawsAdj`, `PointsForAdj`, `PointsAgainstAdj`, `AttendanceAdj`, `ExpAdj`, `Notes`, `UpdatedAt`

### `PlayerAssessments` → `public.player_assessments`

`AssessmentID`, `MemberID`, `AssessmentDate`, `Attack`, `Defense`, `Placement`, `Consistency`, `Footwork`, `TacticalAwareness`, `AssessorID`, `Notes`, `CreatedAt`

### `PlayerGoals` → `public.player_goals`

`GoalID`, `MemberID`, `Title`, `Metric`, `TargetValue`, `CurrentValue`, `StartDate`, `DueDate`, `Status`, `CreatedAt`, `UpdatedAt`

### `PlayerPresence` → `public.player_presence`

`UserID`, `PlayerName`, `SessionRefHash`, `Status`, `LastHeartbeat`, `LastSeen`, `DeviceType`, `UpdatedAt`

### `Sessions` → `public.sessions`

`SessionID`, `Date`, `StartTime`, `EndTime`, `DurationHours`, `Venue`, `Address`, `PIC`, `Sponsor`, `SponsorID`, `SponsorExpenseID`, `SponsorNotes`, `TransferBankAccountID`, `CourtCount`, `CourtPrice`, `ShuttleQty`, `ShuttlePieceQty`, `ShuttlePrice`, `ShuttleType`, `ShuttlePcsPerSlop`, `ShuttleSlopPrice`, `ShuttleSlopQty`, `AdminFee`, `VenueID`, `ShuttleID`, `Capacity`, `Status`, `Notes`, `CreatedAt`, `CompletedAt`

### `Settings` → `public.settings`

`Key`, `Value`

### `ShuttleCatalog` → `public.shuttle_catalog`

`ShuttleID`, `ShuttleType`, `PcsPerSlop`, `PricePerSlop`, `Active`, `Notes`

### `SystemErrors` → `public.system_errors`

`ErrorID`, `DateTime`, `Stage`, `Message`, `Stack`, `Build`, `Source`, `UserID`, `Page`, `UserAgent`

### `TrainingLogs` → `public.training_logs`

`TrainingID`, `MemberID`, `TrainingDate`, `Drill`, `DurationMinutes`, `FocusSkill`, `ResultNotes`, `RatingBefore`, `RatingAfter`, `CreatedAt`

### `Venues` → `public.venues`

`VenueID`, `VenueName`, `Address`, `CourtPricePerHour`, `Active`, `Notes`

### `WalletLedger` → `public.wallet_ledger`

`LedgerID`, `DateTime`, `MemberID`, `MemberName`, `EntryType`, `Amount`, `Category`, `Reference`, `Notes`, `CreatedBy`, `SessionID`, `RelatedPaymentID`, `IdempotencyKey`

## Schema design decisions

- Every table has an additional generated `id UUID PRIMARY KEY` column. This is a database row identifier and is not a Google Sheets source column.
- All source columns are initially `TEXT`. This intentionally preserves the original spreadsheet cell representation during the first migration and avoids failing on blank cells or mixed date/number formats.
- No foreign keys or uniqueness constraints are asserted yet. The actual production spreadsheet has not been inspected; orphan records and historical duplicates must be audited before relational constraints are added.
- Common lookup columns have non-unique indexes.
- Row Level Security (RLS) is enabled for all 57 tables, and grants for `anon` and `authenticated` are revoked. No public policies are created. Only trusted server-side `service_role` has table grants; do not expose its API secret in a browser or GitHub.
- `Members.PIN` must never contain a plaintext PIN. Import only verified existing hash values; otherwise omit/leave it NULL until credential migration is implemented.
- Import only non-secret `Settings.Value` rows. Exclude setup keys, API keys, tokens, and credentials.
- Media files are not moved by this schema. Current source rows may store Google Drive file IDs; those files need a separate storage migration if leaving Google Drive.

## Not database tables

Apps Script Script Properties, CacheService, LockService state, Google Drive binary files, OAuth/deployment credentials, and execution logs outside `SystemErrors` are not Sheets tables and are not recreated by this schema.
