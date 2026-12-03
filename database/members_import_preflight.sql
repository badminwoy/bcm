-- Optional safety gate for a future first Members import.
-- Run ONLY after the v26.53.1 migration preflight reports zero duplicate MemberID groups
-- and the Supabase public.members table is empty. This script never deletes or updates rows.
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM public.members
    WHERE "MemberID" IS NULL OR btrim("MemberID") = ''
  ) THEN
    RAISE NOTICE 'Skipped unique MemberID index: blank MemberID rows exist. Resolve source data first.';
  ELSIF EXISTS (
    SELECT 1 FROM public.members
    GROUP BY "MemberID" HAVING COUNT(*) > 1
  ) THEN
    RAISE NOTICE 'Skipped unique MemberID index: duplicate MemberID values exist.';
  ELSE
    CREATE UNIQUE INDEX IF NOT EXISTS ux_members_memberid
      ON public.members ("MemberID");
    RAISE NOTICE 'Unique MemberID index is present.';
  END IF;
END $$;
