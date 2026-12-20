-- Pulsform: privata progressbilder i Supabase Storage.
-- Bucketen är privat (public = false). Varje användare kan bara läsa, ladda upp,
-- ändra och ta bort filer i sin egen mapp: progress/<user_id>/...

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('progress', 'progress', false, 5242880, array['image/jpeg'])
on conflict (id) do update set public = false, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "progress_select_own" on storage.objects;
create policy "progress_select_own" on storage.objects
  for select to authenticated
  using (bucket_id = 'progress' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "progress_insert_own" on storage.objects;
create policy "progress_insert_own" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'progress' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "progress_update_own" on storage.objects;
create policy "progress_update_own" on storage.objects
  for update to authenticated
  using (bucket_id = 'progress' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'progress' and (storage.foldername(name))[1] = auth.uid()::text);

drop policy if exists "progress_delete_own" on storage.objects;
create policy "progress_delete_own" on storage.objects
  for delete to authenticated
  using (bucket_id = 'progress' and (storage.foldername(name))[1] = auth.uid()::text);
