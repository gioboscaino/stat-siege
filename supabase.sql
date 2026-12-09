-- Stat Siege: tabelle per classifica e profili su Supabase.
-- Da incollare in Supabase > SQL Editor > New query, poi Run.

create table if not exists public.classifica (
  uid uuid primary key references auth.users(id) on delete cascade,
  nome text not null check (char_length(nome) between 1 and 18),
  coppe int not null default 0 check (coppe >= 0),
  vinte int not null default 0 check (vinte >= 0),
  partite int not null default 0 check (partite >= 0),
  atto int not null default 1 check (atto between 0 and 4),
  aggiornato timestamptz not null default now()
);

create table if not exists public.profili (
  uid uuid primary key references auth.users(id) on delete cascade,
  dati jsonb not null,
  aggiornato timestamptz not null default now()
);

alter table public.classifica enable row level security;
alter table public.profili enable row level security;

-- la classifica la leggono tutti, ognuno scrive solo la propria riga
create policy "classifica: lettura per tutti" on public.classifica for select using (true);
create policy "classifica: inserisce la propria riga" on public.classifica for insert with check (auth.uid() = uid);
create policy "classifica: modifica la propria riga" on public.classifica for update using (auth.uid() = uid) with check (auth.uid() = uid);
create policy "classifica: cancella la propria riga" on public.classifica for delete using (auth.uid() = uid);

-- il profilo lo vede e lo scrive solo il suo giocatore
create policy "profili: solo il proprietario" on public.profili for all using (auth.uid() = uid) with check (auth.uid() = uid);

create index if not exists classifica_coppe on public.classifica (coppe desc);

-- permessi per l'API (il progetto non li concede in automatico alle tabelle nuove)
grant usage on schema public to anon, authenticated;
grant select on public.classifica to anon, authenticated;
grant insert, update, delete on public.classifica to authenticated;
grant select, insert, update, delete on public.profili to authenticated;
