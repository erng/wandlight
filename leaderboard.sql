-- Run this once in the Supabase SQL Editor to create Wandlight's shared leaderboard.
create table public.wandlight_players (
  id uuid primary key,
  name text not null check (char_length(name) between 1 and 20),
  floor int not null default 0 check (floor between 0 and 20),
  avatar text not null default '00000' check (avatar ~ '^[0-7]{5}$'),
  reached_at timestamptz not null default now()
);

-- Nobody can read or change the table directly. The game uses the two functions below.
alter table public.wandlight_players enable row level security;
revoke all on public.wandlight_players from anon, authenticated;

create function public.wandlight_save(p_id uuid, p_name text, p_floor int, p_avatar text)
returns void language sql security definer set search_path = '' as $$
  insert into public.wandlight_players as w (id, name, floor, avatar)
  values (p_id, trim(p_name), p_floor, p_avatar)
  on conflict (id) do update set
    name = excluded.name,
    avatar = excluded.avatar,
    reached_at = case when excluded.floor > w.floor then now() else w.reached_at end,
    floor = greatest(w.floor, excluded.floor);
$$;

create function public.wandlight_board(p_id uuid)
returns table (name text, avatar text, floor int, me boolean)
language sql stable security definer set search_path = '' as $$
  select w.name, w.avatar, w.floor, w.id is not distinct from p_id
  from public.wandlight_players w
  order by w.floor desc, w.reached_at
  limit 100;
$$;

revoke execute on function public.wandlight_save(uuid, text, int, text) from public;
revoke execute on function public.wandlight_board(uuid) from public;
grant execute on function public.wandlight_save(uuid, text, int, text) to anon, authenticated;
grant execute on function public.wandlight_board(uuid) to anon, authenticated;

-- Read only: gives back one climber to whoever holds their private id (the comeback link).
create function public.wandlight_load(p_id uuid)
returns table (name text, avatar text, floor int)
language sql stable security definer set search_path = '' as $$
  select w.name, w.avatar, w.floor from public.wandlight_players w where w.id = p_id;
$$;
revoke execute on function public.wandlight_load(uuid) from public;
grant execute on function public.wandlight_load(uuid) to anon, authenticated;
