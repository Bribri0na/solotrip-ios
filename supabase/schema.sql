-- =========================================================
-- SoloMate database schema
-- Run this in Supabase SQL Editor to create a new database.
-- =========================================================

-- ---------- 1. Profiles ----------
create table public.profiles (
  id             uuid primary key default gen_random_uuid(),
  user_id        uuid unique references auth.users(id) on delete cascade,
  name           text not null,
  age            int  not null check (age >= 18),
  gender         text not null check (gender in ('woman', 'man', 'nonbinary')),
  visible_to     text not null default 'everyone' check (visible_to in ('women', 'everyone')),
  base_city      text not null default '',
  tagline        text not null default '',
  trip_city      text not null,
  trip_country   text not null,
  trip_start     date not null,
  trip_end       date not null,
  activities     text[] not null default '{}',
  photo_caption  text not null default '',
  photo_color    text not null default 'A3BD8E',
  verified_trips int  not null default 0,
  vouches        int
);

alter table public.profiles enable row level security;

-- Helper: the logged-in user's own profile (security definer avoids RLS recursion)
create or replace function public.my_profile()
returns public.profiles
language sql security definer stable set search_path = public
as $$
  select * from public.profiles where user_id = auth.uid();
$$;

-- Visibility rules (same logic as lib/logic/visibility.dart)
create policy "Users see profiles allowed by visibility rules"
on public.profiles for select to authenticated
using (
  user_id = auth.uid()
  or (
    (visible_to = 'everyone' or (select gender from public.my_profile()) = 'woman')
    and ((select visible_to from public.my_profile()) = 'everyone' or gender = 'woman')
  )
);

create policy "Users insert own profile"
on public.profiles for insert to authenticated
with check (user_id = auth.uid());

create policy "Users update own profile"
on public.profiles for update to authenticated
using (user_id = auth.uid());

-- Gender cannot be changed after onboarding
create or replace function public.prevent_gender_change()
returns trigger language plpgsql
as $$
begin
  if new.gender <> old.gender then
    raise exception 'Gender cannot be changed. Please contact support.';
  end if;
  return new;
end;
$$;

create trigger lock_gender
before update on public.profiles
for each row execute function public.prevent_gender_change();

-- ---------- 2. Shells ----------
create table public.shells (
  id           uuid primary key default gen_random_uuid(),
  from_profile uuid not null references public.profiles(id) on delete cascade,
  to_profile   uuid not null references public.profiles(id) on delete cascade,
  message      text not null,
  status       text not null default 'pending' check (status in ('pending', 'accepted', 'declined')),
  created_at   timestamptz not null default now()
);

alter table public.shells enable row level security;

create policy "See my own shells"
on public.shells for select to authenticated
using (
  from_profile = (select id from public.my_profile())
  or to_profile = (select id from public.my_profile())
);

-- Can only send as yourself, and only to someone you are allowed to see
create policy "Send shells as myself"
on public.shells for insert to authenticated
with check (
  from_profile = (select id from public.my_profile())
  and exists (select 1 from public.profiles p where p.id = to_profile)
);

create policy "Recipient responds"
on public.shells for update to authenticated
using (to_profile = (select id from public.my_profile()));

-- ---------- 3. Messages (chat) ----------
create table public.messages (
  id             uuid primary key default gen_random_uuid(),
  shell_id       uuid not null references public.shells(id) on delete cascade,
  sender_profile uuid not null references public.profiles(id) on delete cascade,
  body           text not null check (char_length(body) between 1 and 500),
  created_at     timestamptz not null default now()
);

alter table public.messages enable row level security;

-- Chat is only allowed between the two members of an accepted shell
create or replace function public.can_chat(p_shell_id uuid)
returns boolean
language sql security definer stable set search_path = public
as $$
  select exists (
    select 1 from public.shells s
    where s.id = p_shell_id
      and s.status = 'accepted'
      and (select id from public.my_profile()) in (s.from_profile, s.to_profile)
  );
$$;

create policy "Members read messages"
on public.messages for select to authenticated
using (public.can_chat(shell_id));

create policy "Members send messages"
on public.messages for insert to authenticated
with check (
  public.can_chat(shell_id)
  and sender_profile = (select id from public.my_profile())
);

-- Push new messages to the app in real time
alter publication supabase_realtime add table public.messages;


//不需要再次运行,只是备份口令