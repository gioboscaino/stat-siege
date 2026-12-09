-- Stat Siege: nome + password per riprendere la partita da un altro browser.
-- Nessuna email: il nome e l'hash della password stanno in una tabella che nessuno può leggere direttamente;
-- si usa solo attraverso le due funzioni qui sotto.

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.account (
  nome_key text primary key,            -- nome in minuscolo, spazi normalizzati
  uid uuid not null unique references auth.users(id) on delete cascade,
  hash text not null,
  creato timestamptz not null default now()
);
alter table public.account enable row level security;   -- nessuna policy: dall'API non si legge né si scrive
revoke all on public.account from anon, authenticated;

-- registra o aggiorna nome e password del giocatore collegato
create or replace function public.registra(nome text, pwd text)
returns text language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(regexp_replace(btrim(nome), '\s+', ' ', 'g')); me uuid := auth.uid(); altro uuid;
begin
  if me is null then return 'non collegato'; end if;
  if char_length(k) < 2 or char_length(k) > 18 then return 'nome non valido'; end if;
  if char_length(pwd) < 4 then return 'password troppo corta'; end if;
  select uid into altro from account where nome_key = k;
  if altro is not null and altro <> me then return 'nome occupato'; end if;
  delete from account where uid = me and nome_key <> k;
  insert into account (nome_key, uid, hash) values (k, me, crypt(pwd, gen_salt('bf')))
    on conflict (nome_key) do update set hash = excluded.hash;
  return 'ok';
end $$;

-- riprende la partita: se nome e password sono giusti, profilo e riga in classifica passano al browser di ora
create or replace function public.riprendi(nome text, pwd text)
returns jsonb language plpgsql security definer set search_path = public, extensions as $$
declare k text := lower(regexp_replace(btrim(nome), '\s+', ' ', 'g')); me uuid := auth.uid(); a account%rowtype; d jsonb;
begin
  if me is null then return jsonb_build_object('esito', 'non collegato'); end if;
  select * into a from account where nome_key = k;
  if a.uid is null or a.hash <> crypt(pwd, a.hash) then
    perform pg_sleep(1);
    return jsonb_build_object('esito', 'nome o password sbagliati');
  end if;
  if a.uid <> me then
    delete from profili where uid = me;
    delete from classifica where uid = me;
    delete from account where uid = me;
    update profili set uid = me where uid = a.uid;
    update classifica set uid = me where uid = a.uid;
    update account set uid = me where nome_key = k;
  end if;
  select dati into d from profili where uid = me;
  return jsonb_build_object('esito', 'ok', 'profilo', d);
end $$;

revoke all on function public.registra(text, text) from public, anon;
revoke all on function public.riprendi(text, text) from public, anon;
grant execute on function public.registra(text, text) to authenticated;
grant execute on function public.riprendi(text, text) to authenticated;
