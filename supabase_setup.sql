-- IHT Stranger starter schema (run only after creating a Supabase project).
-- Review and enable the policies with a trusted developer before public launch.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  institute text not null,
  department text,
  academic_year text,
  created_at timestamptz not null default now()
);

create table if not exists public.rooms (
  id text primary key,
  title text not null,
  institute text
);

insert into public.rooms(id,title,institute) values
('global','All IHT Students',null),
('kashiani','IHT Kashiani','IHT Kashiani'),
('dhaka','IHT Dhaka','IHT Dhaka'),
('rajshahi','IHT Rajshahi','IHT Rajshahi')
on conflict (id) do nothing;

create table if not exists public.messages (
  id bigint generated always as identity primary key,
  room_id text not null references public.rooms(id),
  sender_id uuid not null references public.profiles(id),
  body text not null check (char_length(body) between 1 and 1000),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.rooms enable row level security;
alter table public.messages enable row level security;

-- Basic authenticated access only. Do not expose message writes to anonymous users.
create policy "signed in users can read profiles" on public.profiles
for select to authenticated using (true);
create policy "users can create own profile" on public.profiles
for insert to authenticated with check (auth.uid() = id);
create policy "users can update own profile" on public.profiles
for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
create policy "signed in users can read rooms" on public.rooms
for select to authenticated using (true);
create policy "signed in users can read messages" on public.messages
for select to authenticated using (true);
create policy "users can send as themselves" on public.messages
for insert to authenticated with check (auth.uid() = sender_id);
