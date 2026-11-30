-- TUFFEST: the fried 🌿 and lit 🥂 meters. Run this ONCE in Supabase -> SQL Editor -> New query -> Run.
-- (Run the earlier setup files first.) Safe to run again.
--
--   meters     each person's scores for the vibe, out of 10:  { "<user id>": { "fried": 7, "lit": 4 } }
--   meter_ask  when one person has asked the other for a score:  { "by": "<user id>", "fried": true, "lit": false }
-- Both of you can already edit every vibe in the space, so no new policy is needed.

alter table public.vibes add column if not exists meters jsonb not null default '{}';
alter table public.vibes add column if not exists meter_ask jsonb;
