-- BADMINWOY v26.52.3 database foundation
-- Generated from the actual Code.gs APP.SHEETS and ensureClubSheet_ declarations.
-- Supabase / PostgreSQL. This is a schema-only migration; it does not import data.
-- Safe to run on a new project. It never drops tables or deletes data.
-- Source fields are TEXT intentionally for a loss-minimizing first migration from Sheets.
-- Normalize types and add FK/unique constraints only after auditing real production data.

begin;

create table if not exists public."academy_progress" (
  id uuid primary key default gen_random_uuid(),
  "ProgressID" text,
  "MemberID" text,
  "LessonID" text,
  "Status" text,
  "StartedAt" text,
  "CompletedAt" text,
  "LastViewedAt" text,
  "UpdatedAt" text
);
comment on table public."academy_progress" is 'BADMINWOY Google Sheets source sheet: AcademyProgress. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."academy_quiz_attempts" (
  id uuid primary key default gen_random_uuid(),
  "AttemptID" text,
  "MemberID" text,
  "LessonID" text,
  "Score" text,
  "TotalQuestions" text,
  "CorrectAnswers" text,
  "Passed" text,
  "AttemptAt" text
);
comment on table public."academy_quiz_attempts" is 'BADMINWOY Google Sheets source sheet: AcademyQuizAttempts. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."academy_training_logs" (
  id uuid primary key default gen_random_uuid(),
  "TrainingID" text,
  "MemberID" text,
  "DrillID" text,
  "DrillName" text,
  "CompletedSteps" text,
  "TotalSteps" text,
  "CompletedAt" text
);
comment on table public."academy_training_logs" is 'BADMINWOY Google Sheets source sheet: AcademyTrainingLogs. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."activity_logs" (
  id uuid primary key default gen_random_uuid(),
  "LogID" text,
  "DateTime" text,
  "ActorID" text,
  "ActorName" text,
  "Action" text,
  "Module" text,
  "TargetID" text,
  "Details" text
);
comment on table public."activity_logs" is 'BADMINWOY Google Sheets source sheet: ActivityLogs. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."arcade_scores" (
  id uuid primary key default gen_random_uuid(),
  "AttemptID" text,
  "MemberID" text,
  "MemberName" text,
  "Level" text,
  "Pairs" text,
  "Moves" text,
  "DurationSeconds" text,
  "Score" text,
  "CreatedAt" text,
  "GameID" text,
  "Lines" text
);
comment on table public."arcade_scores" is 'BADMINWOY Google Sheets source sheet: ArcadeScores. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."attendance" (
  id uuid primary key default gen_random_uuid(),
  "AttendanceID" text,
  "SessionID" text,
  "MemberID" text,
  "MemberName" text,
  "Response" text,
  "ActualStatus" text,
  "Fee" text,
  "PaymentStatus" text,
  "UpdatedAt" text,
  "CourtFee" text,
  "ShuttleFee" text,
  "AdminFee" text,
  "PaidAmount" text,
  "SponsorPartner" text,
  "PartnerPaymentID" text,
  "BillEmailSentAt" text,
  "BillEmailStatus" text,
  "BillEmailAttempts" text
);
comment on table public."attendance" is 'BADMINWOY Google Sheets source sheet: Attendance. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_bwf_world_rankings" (
  id uuid primary key default gen_random_uuid(),
  "Discipline" text,
  "Rank" text,
  "Player" text,
  "Country" text,
  "Points" text,
  "RankingDate" text,
  "Source" text,
  "SourceUrl" text,
  "UpdatedAt" text,
  "UpdatedBy" text
);
comment on table public."bwy_bwf_world_rankings" is 'BADMINWOY Google Sheets source sheet: BWY_BWFWorldRankings. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_coach_drill_logs" (
  id uuid primary key default gen_random_uuid(),
  "ExecutionID" text,
  "PlanID" text,
  "SessionID" text,
  "BlockIndex" text,
  "BlockType" text,
  "BlockTitle" text,
  "LessonID" text,
  "DrillID" text,
  "PlannedMinutes" text,
  "ActualMinutes" text,
  "ParticipantCount" text,
  "Status" text,
  "Notes" text,
  "IdempotencyKey" text,
  "ExecutedAt" text,
  "RecordedBy" text
);
comment on table public."bwy_coach_drill_logs" is 'BADMINWOY Google Sheets source sheet: BWY_CoachDrillLogs. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_coach_session_plans" (
  id uuid primary key default gen_random_uuid(),
  "PlanID" text,
  "SessionID" text,
  "Status" text,
  "FocusSkillsJSON" text,
  "BlocksJSON" text,
  "CoachNotes" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "CreatedBy" text,
  "ApprovedAt" text,
  "ApprovedBy" text,
  "CompletedAt" text,
  "ReviewPresentCount" text,
  "ReviewAbsentCount" text,
  "ReviewUnmarkedCount" text,
  "ReviewCompletedBlocks" text,
  "ReviewTotalBlocks" text,
  "CoachRating" text,
  "ReviewNotes" text,
  "NextFocus" text,
  "ReviewedAt" text,
  "ReviewedBy" text
);
comment on table public."bwy_coach_session_plans" is 'BADMINWOY Google Sheets source sheet: BWY_CoachSessionPlans. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_coaching_cycle_feedback" (
  id uuid primary key default gen_random_uuid(),
  "FeedbackID" text,
  "CycleID" text,
  "MemberID" text,
  "Rating" text,
  "Strengths" text,
  "NextFocus" text,
  "Summary" text,
  "CoachID" text,
  "CoachName" text,
  "CreatedAt" text,
  "UpdatedAt" text
);
comment on table public."bwy_coaching_cycle_feedback" is 'BADMINWOY Google Sheets source sheet: BWY_CoachingCycleFeedback. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_coaching_cycles" (
  id uuid primary key default gen_random_uuid(),
  "CycleID" text,
  "Title" text,
  "FocusSkill" text,
  "StartDate" text,
  "EndDate" text,
  "TargetSessions" text,
  "Status" text,
  "CoachNotes" text,
  "SessionIDsJSON" text,
  "MemberIDsJSON" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "CreatedBy" text,
  "ActivatedAt" text,
  "CompletedAt" text,
  "ArchivedAt" text
);
comment on table public."bwy_coaching_cycles" is 'BADMINWOY Google Sheets source sheet: BWY_CoachingCycles. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_player_development_prefs" (
  id uuid primary key default gen_random_uuid(),
  "MemberID" text,
  "InAppEnabled" text,
  "EmailEnabled" text,
  "ReassessmentEnabled" text,
  "CoachingFollowupEnabled" text,
  "GoalDueEnabled" text,
  "AcademyProgressEnabled" text,
  "TrainingCheckinEnabled" text,
  "MonthlyDigestEnabled" text,
  "UpdatedAt" text
);
comment on table public."bwy_player_development_prefs" is 'BADMINWOY Google Sheets source sheet: BWY_PlayerDevelopmentPrefs. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."bwy_player_reminder_state" (
  id uuid primary key default gen_random_uuid(),
  "ReminderKey" text,
  "MemberID" text,
  "ReminderType" text,
  "RelatedID" text,
  "InAppSentAt" text,
  "EmailSentAt" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "LastError" text
);
comment on table public."bwy_player_reminder_state" is 'BADMINWOY Google Sheets source sheet: BWY_PlayerReminderState. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."chess_rooms" (
  id uuid primary key default gen_random_uuid(),
  "RoomID" text,
  "RoomCode" text,
  "Status" text,
  "WhiteMemberID" text,
  "WhiteName" text,
  "BlackMemberID" text,
  "BlackName" text,
  "Fen" text,
  "Ply" text,
  "LastMove" text,
  "WinnerMemberID" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "ExpiresAt" text
);
comment on table public."chess_rooms" is 'BADMINWOY Google Sheets source sheet: ChessRooms. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_awards" (
  id uuid primary key default gen_random_uuid(),
  "AwardID" text,
  "Month" text,
  "MemberID" text,
  "Category" text,
  "Score" text,
  "Notes" text,
  "CreatedBy" text,
  "CreatedAt" text
);
comment on table public."club_awards" is 'BADMINWOY Google Sheets source sheet: ClubAwards. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_badges" (
  id uuid primary key default gen_random_uuid(),
  "BadgeID" text,
  "Title" text,
  "Description" text,
  "Metric" text,
  "Threshold" text,
  "Enabled" text
);
comment on table public."club_badges" is 'BADMINWOY Google Sheets source sheet: ClubBadges. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_bank_accounts" (
  id uuid primary key default gen_random_uuid(),
  "BankAccountID" text,
  "BankName" text,
  "AccountNumber" text,
  "AccountHolder" text,
  "AccountLabel" text,
  "Active" text,
  "IsDefault" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "UpdatedBy" text
);
comment on table public."club_bank_accounts" is 'BADMINWOY Google Sheets source sheet: ClubBankAccounts. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_feed_attachments" (
  id uuid primary key default gen_random_uuid(),
  "AttachmentID" text,
  "PostID" text,
  "MemberID" text,
  "DriveFileID" text,
  "OriginalFileName" text,
  "MimeType" text,
  "FileSize" text,
  "Caption" text,
  "CreatedAt" text,
  "Status" text,
  "UploadKey" text
);
comment on table public."club_feed_attachments" is 'BADMINWOY Google Sheets source sheet: ClubFeedAttachments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_feed_comments" (
  id uuid primary key default gen_random_uuid(),
  "CommentID" text,
  "PostID" text,
  "MemberID" text,
  "MemberName" text,
  "Comment" text,
  "CreatedAt" text,
  "Status" text,
  "ParentCommentID" text,
  "ThreadID" text,
  "AIReplyToID" text
);
comment on table public."club_feed_comments" is 'BADMINWOY Google Sheets source sheet: ClubFeedComments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_feed_posts" (
  id uuid primary key default gen_random_uuid(),
  "PostID" text,
  "DateTime" text,
  "MemberID" text,
  "MemberName" text,
  "Message" text,
  "Status" text,
  "DeletedAt" text,
  "DeletedBy" text,
  "VideoURL" text,
  "YouTubeVideoID" text,
  "PostType" text
);
comment on table public."club_feed_posts" is 'BADMINWOY Google Sheets source sheet: ClubFeedPosts. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_feed_reactions" (
  id uuid primary key default gen_random_uuid(),
  "ReactionID" text,
  "PostID" text,
  "MemberID" text,
  "MemberName" text,
  "Reaction" text,
  "CreatedAt" text
);
comment on table public."club_feed_reactions" is 'BADMINWOY Google Sheets source sheet: ClubFeedReactions. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_feed_saves" (
  id uuid primary key default gen_random_uuid(),
  "SaveID" text,
  "PostID" text,
  "MemberID" text,
  "CreatedAt" text
);
comment on table public."club_feed_saves" is 'BADMINWOY Google Sheets source sheet: ClubFeedSaves. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_season_standings" (
  id uuid primary key default gen_random_uuid(),
  "SnapshotID" text,
  "SeasonID" text,
  "Pool" text,
  "MemberID" text,
  "MemberName" text,
  "Rank" text,
  "Division" text,
  "Matches" text,
  "Wins" text,
  "Draws" text,
  "Losses" text,
  "LeaguePoints" text,
  "PointsFor" text,
  "PointsAgainst" text,
  "PointDiff" text,
  "WinRate" text,
  "Movement" text,
  "PreviousDivision" text,
  "CreatedAt" text
);
comment on table public."club_season_standings" is 'BADMINWOY Google Sheets source sheet: ClubSeasonStandings. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_seasons" (
  id uuid primary key default gen_random_uuid(),
  "SeasonID" text,
  "Title" text,
  "StartDate" text,
  "EndDate" text,
  "Status" text,
  "CreatedAt" text
);
comment on table public."club_seasons" is 'BADMINWOY Google Sheets source sheet: ClubSeasons. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_stories" (
  id uuid primary key default gen_random_uuid(),
  "StoryID" text,
  "MemberID" text,
  "MemberName" text,
  "Text" text,
  "AttachmentID" text,
  "CreatedAt" text,
  "ExpiresAt" text,
  "Status" text,
  "Theme" text
);
comment on table public."club_stories" is 'BADMINWOY Google Sheets source sheet: ClubStories. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_story_attachments" (
  id uuid primary key default gen_random_uuid(),
  "AttachmentID" text,
  "StoryID" text,
  "MemberID" text,
  "DriveFileID" text,
  "OriginalFileName" text,
  "MimeType" text,
  "FileSize" text,
  "CreatedAt" text,
  "Status" text,
  "UploadKey" text
);
comment on table public."club_story_attachments" is 'BADMINWOY Google Sheets source sheet: ClubStoryAttachments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_story_reactions" (
  id uuid primary key default gen_random_uuid(),
  "ReactionID" text,
  "StoryID" text,
  "MemberID" text,
  "MemberName" text,
  "Reaction" text,
  "CreatedAt" text,
  "UpdatedAt" text
);
comment on table public."club_story_reactions" is 'BADMINWOY Google Sheets source sheet: ClubStoryReactions. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."club_story_views" (
  id uuid primary key default gen_random_uuid(),
  "ViewID" text,
  "StoryID" text,
  "MemberID" text,
  "MemberName" text,
  "ViewedAt" text
);
comment on table public."club_story_views" is 'BADMINWOY Google Sheets source sheet: ClubStoryViews. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."community_chat_attachments" (
  id uuid primary key default gen_random_uuid(),
  "AttachmentID" text,
  "MessageID" text,
  "MemberID" text,
  "DriveFileID" text,
  "OriginalFileName" text,
  "MimeType" text,
  "FileSize" text,
  "Caption" text,
  "CreatedAt" text,
  "Status" text,
  "UploadKey" text
);
comment on table public."community_chat_attachments" is 'BADMINWOY Google Sheets source sheet: CommunityChatAttachments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."community_comments" (
  id uuid primary key default gen_random_uuid(),
  "CommentID" text,
  "MessageID" text,
  "MemberID" text,
  "MemberName" text,
  "Comment" text,
  "CreatedAt" text,
  "Status" text
);
comment on table public."community_comments" is 'BADMINWOY Google Sheets source sheet: CommunityComments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."community_reactions" (
  id uuid primary key default gen_random_uuid(),
  "ReactionID" text,
  "MessageID" text,
  "MemberID" text,
  "MemberName" text,
  "Reaction" text,
  "CreatedAt" text
);
comment on table public."community_reactions" is 'BADMINWOY Google Sheets source sheet: CommunityReactions. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."direct_messages" (
  id uuid primary key default gen_random_uuid(),
  "MessageID" text,
  "ConversationID" text,
  "SenderID" text,
  "SenderName" text,
  "ReceiverID" text,
  "ReceiverName" text,
  "Message" text,
  "CreatedAt" text,
  "ReadAt" text,
  "Status" text
);
comment on table public."direct_messages" is 'BADMINWOY Google Sheets source sheet: DirectMessages. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."exp_recalc_logs" (
  id uuid primary key default gen_random_uuid(),
  "RunID" text,
  "RecalculatedAt" text,
  "MemberID" text,
  "MemberName" text,
  "AttendanceXP" text,
  "MatchXP" text,
  "WinBonusXP" text,
  "ExpAdjustment" text,
  "TotalEXP" text,
  "AttendanceSources" text,
  "MatchSources" text,
  "TriggeredBy" text
);
comment on table public."exp_recalc_logs" is 'BADMINWOY Google Sheets source sheet: ExpRecalcLogs. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."expenses" (
  id uuid primary key default gen_random_uuid(),
  "ExpenseID" text,
  "Date" text,
  "Category" text,
  "Description" text,
  "Amount" text,
  "SessionID" text,
  "PaidBy" text,
  "MemberID" text,
  "Notes" text,
  "Status" text,
  "IdempotencyKey" text
);
comment on table public."expenses" is 'BADMINWOY Google Sheets source sheet: Expenses. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."forum_messages" (
  id uuid primary key default gen_random_uuid(),
  "MessageID" text,
  "DateTime" text,
  "MemberID" text,
  "MemberName" text,
  "Message" text,
  "AIReplyToID" text
);
comment on table public."forum_messages" is 'BADMINWOY Google Sheets source sheet: ForumMessages. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."forum_read_state" (
  id uuid primary key default gen_random_uuid(),
  "MemberID" text,
  "LastReadMessageID" text,
  "LastReadAt" text,
  "UpdatedAt" text
);
comment on table public."forum_read_state" is 'BADMINWOY Google Sheets source sheet: ForumReadState. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."game_events" (
  id uuid primary key default gen_random_uuid(),
  "EventID" text,
  "GameMatchID" text,
  "SessionID" text,
  "PointNo" text,
  "WinnerTeam" text,
  "ScoreA" text,
  "ScoreB" text,
  "ServingTeam" text,
  "ServerID" text,
  "ServerName" text,
  "ServePosition" text,
  "CreatedAt" text
);
comment on table public."game_events" is 'BADMINWOY Google Sheets source sheet: GameEvents. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."game_matches" (
  id uuid primary key default gen_random_uuid(),
  "GameMatchID" text,
  "SessionID" text,
  "Date" text,
  "Venue" text,
  "CourtNo" text,
  "Format" text,
  "TeamA" text,
  "TeamB" text,
  "ScoreA" text,
  "ScoreB" text,
  "PointSequence" text,
  "ServeTeam" text,
  "ServePlayerID" text,
  "ServeReceiverID" text,
  "ServeTimeline" text,
  "Status" text,
  "MatchID" text,
  "CreatedAt" text,
  "StartedAt" text,
  "EndedAt" text,
  "Notes" text,
  "ServeSelectionSavedAt" text,
  "IntervalReachedAt" text,
  "IntervalEndsAt" text,
  "DurationMinutes" text
);
comment on table public."game_matches" is 'BADMINWOY Google Sheets source sheet: GameMatches. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."game_queue" (
  id uuid primary key default gen_random_uuid(),
  "QueueID" text,
  "SessionID" text,
  "MemberID" text,
  "MemberName" text,
  "QueueStatus" text,
  "MatchCount" text,
  "LastPlayedAt" text,
  "QueuedAt" text,
  "CurrentGameMatchID" text,
  "CourtNo" text,
  "UpdatedAt" text
);
comment on table public."game_queue" is 'BADMINWOY Google Sheets source sheet: GameQueue. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."matches" (
  id uuid primary key default gen_random_uuid(),
  "MatchID" text,
  "Date" text,
  "SessionID" text,
  "Venue" text,
  "Format" text,
  "TeamA" text,
  "TeamB" text,
  "ScoreA" text,
  "ScoreB" text,
  "Winner" text,
  "PlayerIDs" text,
  "Notes" text,
  "ServeTeam" text,
  "ServePlayerID" text,
  "ServePosition" text,
  "ServeReceiverID" text,
  "ServeTimeline" text,
  "DurationMinutes" text
);
comment on table public."matches" is 'BADMINWOY Google Sheets source sheet: Matches. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."member_kudos" (
  id uuid primary key default gen_random_uuid(),
  "KudosID" text,
  "FromMemberID" text,
  "FromMemberName" text,
  "ToMemberID" text,
  "ToMemberName" text,
  "Category" text,
  "Message" text,
  "CreatedAt" text,
  "Status" text
);
comment on table public."member_kudos" is 'BADMINWOY Google Sheets source sheet: MemberKudos. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."member_kudos_responses" (
  id uuid primary key default gen_random_uuid(),
  "ResponseID" text,
  "KudosID" text,
  "FromMemberID" text,
  "FromMemberName" text,
  "ToMemberID" text,
  "Message" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "Status" text
);
comment on table public."member_kudos_responses" is 'BADMINWOY Google Sheets source sheet: MemberKudosResponses. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."members" (
  id uuid primary key default gen_random_uuid(),
  "MemberID" text,
  "Name" text,
  "Username" text,
  "Email" text,
  "Phone" text,
  "JoinDate" text,
  "Status" text,
  "Role" text,
  "PIN" text,
  "Notes" text,
  "ProfilePicture" text,
  "GearRacketBrand" text,
  "GearRacketModel" text,
  "GearShoeBrand" text,
  "GearShoeModel" text
);
comment on table public."members" is 'BADMINWOY Google Sheets source sheet: Members. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."merchandise" (
  id uuid primary key default gen_random_uuid(),
  "ProductID" text,
  "Name" text,
  "ProductType" text,
  "Status" text,
  "Price" text,
  "ImageIDs" text,
  "Active" text,
  "CreatedAt" text,
  "UpdatedAt" text,
  "UpdatedBy" text
);
comment on table public."merchandise" is 'BADMINWOY Google Sheets source sheet: Merchandise. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."notifications" (
  id uuid primary key default gen_random_uuid(),
  "NotificationID" text,
  "DateTime" text,
  "Recipient" text,
  "Type" text,
  "Subject" text,
  "Message" text,
  "Status" text,
  "RelatedID" text
);
comment on table public."notifications" is 'BADMINWOY Google Sheets source sheet: Notifications. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."payments" (
  id uuid primary key default gen_random_uuid(),
  "PaymentID" text,
  "Date" text,
  "MemberID" text,
  "MemberName" text,
  "SessionID" text,
  "Amount" text,
  "Method" text,
  "Status" text,
  "Reference" text,
  "Notes" text,
  "IdempotencyKey" text,
  "Source" text,
  "Category" text,
  "Description" text,
  "CreatedBy" text
);
comment on table public."payments" is 'BADMINWOY Google Sheets source sheet: Payments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."player_adjustments" (
  id uuid primary key default gen_random_uuid(),
  "MemberID" text,
  "MatchesAdj" text,
  "WinsAdj" text,
  "LossesAdj" text,
  "DrawsAdj" text,
  "PointsForAdj" text,
  "PointsAgainstAdj" text,
  "AttendanceAdj" text,
  "ExpAdj" text,
  "Notes" text,
  "UpdatedAt" text
);
comment on table public."player_adjustments" is 'BADMINWOY Google Sheets source sheet: PlayerAdjustments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."player_assessments" (
  id uuid primary key default gen_random_uuid(),
  "AssessmentID" text,
  "MemberID" text,
  "AssessmentDate" text,
  "Attack" text,
  "Defense" text,
  "Placement" text,
  "Consistency" text,
  "Footwork" text,
  "TacticalAwareness" text,
  "AssessorID" text,
  "Notes" text,
  "CreatedAt" text
);
comment on table public."player_assessments" is 'BADMINWOY Google Sheets source sheet: PlayerAssessments. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."player_goals" (
  id uuid primary key default gen_random_uuid(),
  "GoalID" text,
  "MemberID" text,
  "Title" text,
  "Metric" text,
  "TargetValue" text,
  "CurrentValue" text,
  "StartDate" text,
  "DueDate" text,
  "Status" text,
  "CreatedAt" text,
  "UpdatedAt" text
);
comment on table public."player_goals" is 'BADMINWOY Google Sheets source sheet: PlayerGoals. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."player_presence" (
  id uuid primary key default gen_random_uuid(),
  "UserID" text,
  "PlayerName" text,
  "SessionRefHash" text,
  "Status" text,
  "LastHeartbeat" text,
  "LastSeen" text,
  "DeviceType" text,
  "UpdatedAt" text
);
comment on table public."player_presence" is 'BADMINWOY Google Sheets source sheet: PlayerPresence. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."sessions" (
  id uuid primary key default gen_random_uuid(),
  "SessionID" text,
  "Date" text,
  "StartTime" text,
  "EndTime" text,
  "DurationHours" text,
  "Venue" text,
  "Address" text,
  "PIC" text,
  "Sponsor" text,
  "SponsorID" text,
  "SponsorExpenseID" text,
  "SponsorNotes" text,
  "TransferBankAccountID" text,
  "CourtCount" text,
  "CourtPrice" text,
  "ShuttleQty" text,
  "ShuttlePieceQty" text,
  "ShuttlePrice" text,
  "ShuttleType" text,
  "ShuttlePcsPerSlop" text,
  "ShuttleSlopPrice" text,
  "ShuttleSlopQty" text,
  "AdminFee" text,
  "VenueID" text,
  "ShuttleID" text,
  "Capacity" text,
  "Status" text,
  "Notes" text,
  "CreatedAt" text,
  "CompletedAt" text
);
comment on table public."sessions" is 'BADMINWOY Google Sheets source sheet: Sessions. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."settings" (
  id uuid primary key default gen_random_uuid(),
  "Key" text,
  "Value" text
);
comment on table public."settings" is 'BADMINWOY Google Sheets source sheet: Settings. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."shuttle_catalog" (
  id uuid primary key default gen_random_uuid(),
  "ShuttleID" text,
  "ShuttleType" text,
  "PcsPerSlop" text,
  "PricePerSlop" text,
  "Active" text,
  "Notes" text
);
comment on table public."shuttle_catalog" is 'BADMINWOY Google Sheets source sheet: ShuttleCatalog. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."system_errors" (
  id uuid primary key default gen_random_uuid(),
  "ErrorID" text,
  "DateTime" text,
  "Stage" text,
  "Message" text,
  "Stack" text,
  "Build" text,
  "Source" text,
  "UserID" text,
  "Page" text,
  "UserAgent" text
);
comment on table public."system_errors" is 'BADMINWOY Google Sheets source sheet: SystemErrors. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."training_logs" (
  id uuid primary key default gen_random_uuid(),
  "TrainingID" text,
  "MemberID" text,
  "TrainingDate" text,
  "Drill" text,
  "DurationMinutes" text,
  "FocusSkill" text,
  "ResultNotes" text,
  "RatingBefore" text,
  "RatingAfter" text,
  "CreatedAt" text
);
comment on table public."training_logs" is 'BADMINWOY Google Sheets source sheet: TrainingLogs. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."venues" (
  id uuid primary key default gen_random_uuid(),
  "VenueID" text,
  "VenueName" text,
  "Address" text,
  "CourtPricePerHour" text,
  "Active" text,
  "Notes" text
);
comment on table public."venues" is 'BADMINWOY Google Sheets source sheet: Venues. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

create table if not exists public."wallet_ledger" (
  id uuid primary key default gen_random_uuid(),
  "LedgerID" text,
  "DateTime" text,
  "MemberID" text,
  "MemberName" text,
  "EntryType" text,
  "Amount" text,
  "Category" text,
  "Reference" text,
  "Notes" text,
  "CreatedBy" text,
  "SessionID" text,
  "RelatedPaymentID" text,
  "IdempotencyKey" text
);
comment on table public."wallet_ledger" is 'BADMINWOY Google Sheets source sheet: WalletLedger. Columns mirror v26.52.3 headers; all source values use TEXT initially.';

-- Security: no anon/authenticated access until reviewed RLS policies are added.
-- The service_role is intended for trusted server-side code only and bypasses RLS.
alter table public."academy_progress" enable row level security;
revoke all on table public."academy_progress" from public, anon, authenticated;
grant all privileges on table public."academy_progress" to service_role;
alter table public."academy_quiz_attempts" enable row level security;
revoke all on table public."academy_quiz_attempts" from public, anon, authenticated;
grant all privileges on table public."academy_quiz_attempts" to service_role;
alter table public."academy_training_logs" enable row level security;
revoke all on table public."academy_training_logs" from public, anon, authenticated;
grant all privileges on table public."academy_training_logs" to service_role;
alter table public."activity_logs" enable row level security;
revoke all on table public."activity_logs" from public, anon, authenticated;
grant all privileges on table public."activity_logs" to service_role;
alter table public."arcade_scores" enable row level security;
revoke all on table public."arcade_scores" from public, anon, authenticated;
grant all privileges on table public."arcade_scores" to service_role;
alter table public."attendance" enable row level security;
revoke all on table public."attendance" from public, anon, authenticated;
grant all privileges on table public."attendance" to service_role;
alter table public."bwy_bwf_world_rankings" enable row level security;
revoke all on table public."bwy_bwf_world_rankings" from public, anon, authenticated;
grant all privileges on table public."bwy_bwf_world_rankings" to service_role;
alter table public."bwy_coach_drill_logs" enable row level security;
revoke all on table public."bwy_coach_drill_logs" from public, anon, authenticated;
grant all privileges on table public."bwy_coach_drill_logs" to service_role;
alter table public."bwy_coach_session_plans" enable row level security;
revoke all on table public."bwy_coach_session_plans" from public, anon, authenticated;
grant all privileges on table public."bwy_coach_session_plans" to service_role;
alter table public."bwy_coaching_cycle_feedback" enable row level security;
revoke all on table public."bwy_coaching_cycle_feedback" from public, anon, authenticated;
grant all privileges on table public."bwy_coaching_cycle_feedback" to service_role;
alter table public."bwy_coaching_cycles" enable row level security;
revoke all on table public."bwy_coaching_cycles" from public, anon, authenticated;
grant all privileges on table public."bwy_coaching_cycles" to service_role;
alter table public."bwy_player_development_prefs" enable row level security;
revoke all on table public."bwy_player_development_prefs" from public, anon, authenticated;
grant all privileges on table public."bwy_player_development_prefs" to service_role;
alter table public."bwy_player_reminder_state" enable row level security;
revoke all on table public."bwy_player_reminder_state" from public, anon, authenticated;
grant all privileges on table public."bwy_player_reminder_state" to service_role;
alter table public."chess_rooms" enable row level security;
revoke all on table public."chess_rooms" from public, anon, authenticated;
grant all privileges on table public."chess_rooms" to service_role;
alter table public."club_awards" enable row level security;
revoke all on table public."club_awards" from public, anon, authenticated;
grant all privileges on table public."club_awards" to service_role;
alter table public."club_badges" enable row level security;
revoke all on table public."club_badges" from public, anon, authenticated;
grant all privileges on table public."club_badges" to service_role;
alter table public."club_bank_accounts" enable row level security;
revoke all on table public."club_bank_accounts" from public, anon, authenticated;
grant all privileges on table public."club_bank_accounts" to service_role;
alter table public."club_feed_attachments" enable row level security;
revoke all on table public."club_feed_attachments" from public, anon, authenticated;
grant all privileges on table public."club_feed_attachments" to service_role;
alter table public."club_feed_comments" enable row level security;
revoke all on table public."club_feed_comments" from public, anon, authenticated;
grant all privileges on table public."club_feed_comments" to service_role;
alter table public."club_feed_posts" enable row level security;
revoke all on table public."club_feed_posts" from public, anon, authenticated;
grant all privileges on table public."club_feed_posts" to service_role;
alter table public."club_feed_reactions" enable row level security;
revoke all on table public."club_feed_reactions" from public, anon, authenticated;
grant all privileges on table public."club_feed_reactions" to service_role;
alter table public."club_feed_saves" enable row level security;
revoke all on table public."club_feed_saves" from public, anon, authenticated;
grant all privileges on table public."club_feed_saves" to service_role;
alter table public."club_season_standings" enable row level security;
revoke all on table public."club_season_standings" from public, anon, authenticated;
grant all privileges on table public."club_season_standings" to service_role;
alter table public."club_seasons" enable row level security;
revoke all on table public."club_seasons" from public, anon, authenticated;
grant all privileges on table public."club_seasons" to service_role;
alter table public."club_stories" enable row level security;
revoke all on table public."club_stories" from public, anon, authenticated;
grant all privileges on table public."club_stories" to service_role;
alter table public."club_story_attachments" enable row level security;
revoke all on table public."club_story_attachments" from public, anon, authenticated;
grant all privileges on table public."club_story_attachments" to service_role;
alter table public."club_story_reactions" enable row level security;
revoke all on table public."club_story_reactions" from public, anon, authenticated;
grant all privileges on table public."club_story_reactions" to service_role;
alter table public."club_story_views" enable row level security;
revoke all on table public."club_story_views" from public, anon, authenticated;
grant all privileges on table public."club_story_views" to service_role;
alter table public."community_chat_attachments" enable row level security;
revoke all on table public."community_chat_attachments" from public, anon, authenticated;
grant all privileges on table public."community_chat_attachments" to service_role;
alter table public."community_comments" enable row level security;
revoke all on table public."community_comments" from public, anon, authenticated;
grant all privileges on table public."community_comments" to service_role;
alter table public."community_reactions" enable row level security;
revoke all on table public."community_reactions" from public, anon, authenticated;
grant all privileges on table public."community_reactions" to service_role;
alter table public."direct_messages" enable row level security;
revoke all on table public."direct_messages" from public, anon, authenticated;
grant all privileges on table public."direct_messages" to service_role;
alter table public."exp_recalc_logs" enable row level security;
revoke all on table public."exp_recalc_logs" from public, anon, authenticated;
grant all privileges on table public."exp_recalc_logs" to service_role;
alter table public."expenses" enable row level security;
revoke all on table public."expenses" from public, anon, authenticated;
grant all privileges on table public."expenses" to service_role;
alter table public."forum_messages" enable row level security;
revoke all on table public."forum_messages" from public, anon, authenticated;
grant all privileges on table public."forum_messages" to service_role;
alter table public."forum_read_state" enable row level security;
revoke all on table public."forum_read_state" from public, anon, authenticated;
grant all privileges on table public."forum_read_state" to service_role;
alter table public."game_events" enable row level security;
revoke all on table public."game_events" from public, anon, authenticated;
grant all privileges on table public."game_events" to service_role;
alter table public."game_matches" enable row level security;
revoke all on table public."game_matches" from public, anon, authenticated;
grant all privileges on table public."game_matches" to service_role;
alter table public."game_queue" enable row level security;
revoke all on table public."game_queue" from public, anon, authenticated;
grant all privileges on table public."game_queue" to service_role;
alter table public."matches" enable row level security;
revoke all on table public."matches" from public, anon, authenticated;
grant all privileges on table public."matches" to service_role;
alter table public."member_kudos" enable row level security;
revoke all on table public."member_kudos" from public, anon, authenticated;
grant all privileges on table public."member_kudos" to service_role;
alter table public."member_kudos_responses" enable row level security;
revoke all on table public."member_kudos_responses" from public, anon, authenticated;
grant all privileges on table public."member_kudos_responses" to service_role;
alter table public."members" enable row level security;
revoke all on table public."members" from public, anon, authenticated;
grant all privileges on table public."members" to service_role;
alter table public."merchandise" enable row level security;
revoke all on table public."merchandise" from public, anon, authenticated;
grant all privileges on table public."merchandise" to service_role;
alter table public."notifications" enable row level security;
revoke all on table public."notifications" from public, anon, authenticated;
grant all privileges on table public."notifications" to service_role;
alter table public."payments" enable row level security;
revoke all on table public."payments" from public, anon, authenticated;
grant all privileges on table public."payments" to service_role;
alter table public."player_adjustments" enable row level security;
revoke all on table public."player_adjustments" from public, anon, authenticated;
grant all privileges on table public."player_adjustments" to service_role;
alter table public."player_assessments" enable row level security;
revoke all on table public."player_assessments" from public, anon, authenticated;
grant all privileges on table public."player_assessments" to service_role;
alter table public."player_goals" enable row level security;
revoke all on table public."player_goals" from public, anon, authenticated;
grant all privileges on table public."player_goals" to service_role;
alter table public."player_presence" enable row level security;
revoke all on table public."player_presence" from public, anon, authenticated;
grant all privileges on table public."player_presence" to service_role;
alter table public."sessions" enable row level security;
revoke all on table public."sessions" from public, anon, authenticated;
grant all privileges on table public."sessions" to service_role;
alter table public."settings" enable row level security;
revoke all on table public."settings" from public, anon, authenticated;
grant all privileges on table public."settings" to service_role;
alter table public."shuttle_catalog" enable row level security;
revoke all on table public."shuttle_catalog" from public, anon, authenticated;
grant all privileges on table public."shuttle_catalog" to service_role;
alter table public."system_errors" enable row level security;
revoke all on table public."system_errors" from public, anon, authenticated;
grant all privileges on table public."system_errors" to service_role;
alter table public."training_logs" enable row level security;
revoke all on table public."training_logs" from public, anon, authenticated;
grant all privileges on table public."training_logs" to service_role;
alter table public."venues" enable row level security;
revoke all on table public."venues" from public, anon, authenticated;
grant all privileges on table public."venues" to service_role;
alter table public."wallet_ledger" enable row level security;
revoke all on table public."wallet_ledger" from public, anon, authenticated;
grant all privileges on table public."wallet_ledger" to service_role;

-- Sensitive data handling notes.
comment on column public.members."PIN" is 'Sensitive authentication data. Never store a plaintext PIN. Only import a verified existing BADMINWOY hash; otherwise leave NULL and implement a new secure credential migration.';
comment on column public.settings."Value" is 'May contain sensitive application settings. Import only reviewed non-secret settings; do not import setup keys, API tokens, or credentials.';

create index if not exists "idx_members_member_id" on public."members" ("MemberID");
create index if not exists "idx_members_username" on public."members" ("Username");
create index if not exists "idx_members_email" on public."members" ("Email");
create index if not exists "idx_members_status" on public."members" ("Status");
create index if not exists "idx_members_role" on public."members" ("Role");
create index if not exists "idx_sessions_session_id" on public."sessions" ("SessionID");
create index if not exists "idx_sessions_date" on public."sessions" ("Date");
create index if not exists "idx_sessions_status" on public."sessions" ("Status");
create index if not exists "idx_attendance_session_id" on public."attendance" ("SessionID");
create index if not exists "idx_attendance_member_id" on public."attendance" ("MemberID");
create index if not exists "idx_attendance_payment_status" on public."attendance" ("PaymentStatus");
create index if not exists "idx_matches_session_id" on public."matches" ("SessionID");
create index if not exists "idx_matches_date" on public."matches" ("Date");
create index if not exists "idx_payments_member_id" on public."payments" ("MemberID");
create index if not exists "idx_payments_session_id" on public."payments" ("SessionID");
create index if not exists "idx_payments_status" on public."payments" ("Status");
create index if not exists "idx_payments_idempotency_key" on public."payments" ("IdempotencyKey");
create index if not exists "idx_expenses_session_id" on public."expenses" ("SessionID");
create index if not exists "idx_expenses_member_id" on public."expenses" ("MemberID");
create index if not exists "idx_expenses_idempotency_key" on public."expenses" ("IdempotencyKey");
create index if not exists "idx_notifications_recipient" on public."notifications" ("Recipient");
create index if not exists "idx_notifications_status" on public."notifications" ("Status");
create index if not exists "idx_notifications_date_time" on public."notifications" ("DateTime");
create index if not exists "idx_merchandise_active" on public."merchandise" ("Active");
create index if not exists "idx_club_feed_posts_date_time" on public."club_feed_posts" ("DateTime");
create index if not exists "idx_club_feed_posts_status" on public."club_feed_posts" ("Status");
create index if not exists "idx_club_feed_posts_post_type" on public."club_feed_posts" ("PostType");
create index if not exists "idx_club_feed_comments_post_id" on public."club_feed_comments" ("PostID");
create index if not exists "idx_club_feed_comments_parent_comment_id" on public."club_feed_comments" ("ParentCommentID");
create index if not exists "idx_club_feed_attachments_post_id" on public."club_feed_attachments" ("PostID");
create index if not exists "idx_club_feed_attachments_upload_key" on public."club_feed_attachments" ("UploadKey");
create index if not exists "idx_direct_messages_conversation_id" on public."direct_messages" ("ConversationID");
create index if not exists "idx_direct_messages_sender_id" on public."direct_messages" ("SenderID");
create index if not exists "idx_direct_messages_receiver_id" on public."direct_messages" ("ReceiverID");
create index if not exists "idx_direct_messages_created_at" on public."direct_messages" ("CreatedAt");
create index if not exists "idx_game_matches_session_id" on public."game_matches" ("SessionID");
create index if not exists "idx_game_matches_status" on public."game_matches" ("Status");
create index if not exists "idx_game_matches_date" on public."game_matches" ("Date");
create index if not exists "idx_game_events_game_match_id" on public."game_events" ("GameMatchID");
create index if not exists "idx_game_events_session_id" on public."game_events" ("SessionID");
create index if not exists "idx_wallet_ledger_member_id" on public."wallet_ledger" ("MemberID");
create index if not exists "idx_wallet_ledger_session_id" on public."wallet_ledger" ("SessionID");
create index if not exists "idx_wallet_ledger_idempotency_key" on public."wallet_ledger" ("IdempotencyKey");
create index if not exists "idx_club_stories_member_id" on public."club_stories" ("MemberID");
create index if not exists "idx_club_stories_expires_at" on public."club_stories" ("ExpiresAt");
create index if not exists "idx_academy_progress_member_id" on public."academy_progress" ("MemberID");
create index if not exists "idx_academy_progress_lesson_id" on public."academy_progress" ("LessonID");
create index if not exists "idx_academy_quiz_attempts_member_id" on public."academy_quiz_attempts" ("MemberID");
create index if not exists "idx_academy_quiz_attempts_lesson_id" on public."academy_quiz_attempts" ("LessonID");

commit;
