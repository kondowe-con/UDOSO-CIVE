-- Endesha faili hili lote kwenye Supabase -> SQL Editor (kwa project mpya)

create table if not exists public.entries (
  id         uuid primary key default gen_random_uuid(),
  person_id  smallint not null check (person_id between 1 and 11),
  name       text not null check (char_length(name)   between 2 and 120),
  phone      text not null check (char_length(phone)  between 9 and 20),
  course     text not null check (char_length(course) between 1 and 120),
  block      text not null check (char_length(block)  between 1 and 120),
  created_at timestamptz not null default now()
);

create index if not exists entries_person_idx on public.entries (person_id);

alter table public.entries enable row level security;

create policy "entries_read"   on public.entries for select to anon, authenticated using (true);
create policy "entries_insert" on public.entries for insert to anon, authenticated with check (true);
create policy "entries_update" on public.entries for update to anon, authenticated using (true) with check (true);
create policy "entries_delete" on public.entries for delete to anon, authenticated using (true);

alter publication supabase_realtime add table public.entries;
