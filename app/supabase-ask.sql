-- TUFFEST: "ask my person to add to this vibe". Run this ONCE in Supabase -> SQL Editor -> New query -> Run.
-- (Run the earlier setup files first.) Safe to run again.
--
-- A vibe can be marked as waiting on the other person:
--   ask_by    who asked (null = nobody is waiting on anyone)
--   ask_note  a short note shown to the person being asked
--   reply     what the other person wrote, kept apart from the original caption (same format as caption)
--   reply_by  who wrote the reply
-- Both of you are already allowed to edit every vibe in the space, so no new policy is needed.

alter table public.vibes add column if not exists ask_by uuid;
alter table public.vibes add column if not exists ask_note text not null default '';
alter table public.vibes add column if not exists reply jsonb not null default '[]';
alter table public.vibes add column if not exists reply_by uuid;
