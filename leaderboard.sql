-- Run this once in the Supabase SQL Editor to create Wandlight's shared leaderboard.
create table public.wandlight_players (
  id uuid primary key,
  name text not null check (char_length(name) between 1 and 20),
  floor int not null default 0 check (floor between 0 and 10),
  reached_at timestamptz not null default now()
);

-- Nobody can read or change the table directly. The game uses the two functions below.
alter table public.wandlight_players enable row level security;
revoke all on public.wandlight_players from anon, authenticated;

create function public.wandlight_save(p_id uuid, p_name text, p_floor int)
returns void language sql security definer set search_path = '' as $$
  insert into public.wandlight_players as w (id, name, floor)
  values (p_id, trim(p_name), p_floor)
  on conflict (id) do update set
    name = excluded.name,
    reached_at = case when excluded.floor > w.floor then now() else w.reached_at end,
    floor = greatest(w.floor, excluded.floor);
$$;

create function public.wandlight_board(p_id uuid)
returns table (name text, floor int, me boolean)
language sql stable security definer set search_path = '' as $$
  select w.name, w.floor, w.id is not distinct from p_id
  from public.wandlight_players w
  order by w.floor desc, w.reached_at
  limit 100;
$$;

revoke execute on function public.wandlight_save(uuid, text, int) from public;
revoke execute on function public.wandlight_board(uuid) from public;
grant execute on function public.wandlight_save(uuid, text, int) to anon, authenticated;
grant execute on function public.wandlight_board(uuid) to anon, authenticated;
