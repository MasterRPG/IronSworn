-- Una voce del registro la elimina chi l'ha scritta (l'admin può già eliminarle tutte, 015).
create policy "ognuno elimina le proprie voci del registro" on public.rolls
  for delete to authenticated using (user_id = auth.uid());
