-- Table des avis de la famille : tout le monde peut lire et ajouter, personne ne peut modifier ni supprimer
-- (sauf Stef depuis le tableau de bord Supabase).
create table public.avis (
  id uuid primary key default gen_random_uuid(),
  recette text not null check (char_length(recette) between 1 and 80),
  nom text not null check (char_length(nom) between 1 and 40),
  note smallint not null check (note between 1 and 5),
  texte text not null default '' check (char_length(texte) <= 600),
  cree timestamptz not null default now()
);

alter table public.avis enable row level security;

create policy "Tout le monde peut lire les avis"
  on public.avis for select to anon using (true);

create policy "Tout le monde peut ajouter un avis"
  on public.avis for insert to anon with check (true);

grant select, insert on public.avis to anon;
