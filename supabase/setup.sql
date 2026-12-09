-- Wunschliste von Marcel: einmal im Supabase SQL-Editor ausführen.
-- Speichert nur, welcher Wunsch vergeben ist. Niemand kann die Tabelle direkt lesen oder ändern,
-- nur über die drei Funktionen unten. Freigeben geht nur mit dem Code, den der Browser beim Markieren bekommen hat.

create table if not exists public.wunsch_vergeben (
  wunsch_id   text primary key check (char_length(wunsch_id) between 1 and 60),
  code        uuid not null default gen_random_uuid(),
  vergeben_am timestamptz not null default now()
);
alter table public.wunsch_vergeben enable row level security;
revoke all on public.wunsch_vergeben from anon, authenticated;

-- Liste aller vergebenen Wünsche (ohne Codes)
create or replace function public.vergeben_liste()
returns setof text language sql security definer set search_path = public stable as $$
  select wunsch_id from public.wunsch_vergeben;
$$;

-- Wunsch als vergeben markieren. Gibt den Code zurück, oder null, wenn schon vergeben.
create or replace function public.vergeben(p_id text)
returns uuid language plpgsql security definer set search_path = public as $$
declare c uuid;
begin
  if (select count(*) from public.wunsch_vergeben) >= 200 then return null; end if;
  insert into public.wunsch_vergeben(wunsch_id) values (p_id)
  on conflict (wunsch_id) do nothing returning code into c;
  return c;
end $$;

-- Wieder freigeben, nur mit dem passenden Code
create or replace function public.freigeben(p_id text, p_code uuid)
returns boolean language plpgsql security definer set search_path = public as $$
begin
  delete from public.wunsch_vergeben where wunsch_id = p_id and code = p_code;
  return found;
end $$;

revoke all on function public.vergeben_liste(), public.vergeben(text), public.freigeben(text, uuid) from public;
grant execute on function public.vergeben_liste(), public.vergeben(text), public.freigeben(text, uuid) to anon;
