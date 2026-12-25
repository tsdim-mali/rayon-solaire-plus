create table produits (
  id bigint generated always as identity primary key,
  nom text not null, "desc" text default '', cat text not null,
  prix integer check (prix >= 0), photo text not null
);
alter table produits enable row level security;
grant select on produits to anon, authenticated;
grant insert, update, delete on produits to authenticated;
create policy "lecture" on produits for select using (true);
create policy "admin" on produits for all to authenticated
  using ((auth.jwt()->>'email') = 'rayonsolaire2024@gmail.com')
  with check ((auth.jwt()->>'email') = 'rayonsolaire2024@gmail.com');
