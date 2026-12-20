-- Kwa database ILIYOKWISHA kuundwa: ondoa muda wa mwisho na badilisha idadi ya majina kuwa 11.
-- Endesha lote kwenye Supabase -> SQL Editor.

-- Futa taarifa za zamani (ni za orodha ya majina ya awali, hazihusiani na orodha mpya)
delete from public.entries;

alter table public.entries drop constraint if exists entries_person_id_check;
alter table public.entries add constraint entries_person_id_check check (person_id between 1 and 11);

drop policy if exists "entries_insert_before_deadline" on public.entries;
drop policy if exists "entries_update_before_deadline" on public.entries;
drop policy if exists "entries_delete_before_deadline" on public.entries;

create policy "entries_insert" on public.entries for insert to anon, authenticated with check (true);
create policy "entries_update" on public.entries for update to anon, authenticated using (true) with check (true);
create policy "entries_delete" on public.entries for delete to anon, authenticated using (true);
