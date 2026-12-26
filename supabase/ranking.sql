-- Ranking por nível do Twins Game.
-- Como instalar: no painel do Supabase, abre "SQL Editor", cola este ficheiro todo e carrega em "Run".
-- Pode correr-se outra vez sem perder dados.
--
-- Os jogadores não têm acesso direto à tabela: só às três funções abaixo.
-- O identificador de cada jogador é secreto (fica no navegador dele) e nunca é devolvido a ninguém.

create table if not exists public.scores (
  player     uuid        not null,
  rev        smallint    not null check (rev between 1 and 999),      -- muda quando os níveis mudam de desenho
  level      smallint    not null check (level between 1 and 75),
  name       text        not null check (char_length(name) between 1 and 14),
  chr        text        not null check (chr ~ '^[a-z0-9]{1,20}$'),
  ms         integer     not null check (ms between 1 and 3600000),
  updated_at timestamptz not null default now(),
  primary key (player, rev, level)
);
create index if not exists scores_top on public.scores (rev, level, ms, updated_at);

alter table public.scores enable row level security;   -- sem regras: ninguém lê nem escreve diretamente
revoke all on public.scores from public, anon, authenticated;

-- Filtro de palavrões, igual ao isBad de index.html: mudar sempre os dois.
create or replace function public.is_bad_name(p_name text)
returns boolean language sql immutable set search_path = '' as $$
  with a as (select lower(regexp_replace(normalize(coalesce(p_name, ''), NFKD), '[\u0300-\u036f]', '', 'g')) as low),
  b as (select low, translate(low, '034578@$€', 'oeastbase') as leet from a),
  v as (select low as x from b union select translate(leet, '1!|', 'iii') from b union select translate(leet, '1!|', 'lll') from b),
  t as (select btrim(regexp_replace(x, '[^a-z]+', ' ', 'g')) as x from v),
  w as (select unnest(string_to_array(x, ' ')) as x from t union select replace(x, ' ', '') from t),
  y as (select x from w union select regexp_replace(x, '(.)\1\1+', '\1\1', 'g') from w union select regexp_replace(x, '(.)\1+', '\1', 'g') from w)
  select coalesce(bool_or(x ~ '^(cu|cuz(ao|inho|oes)|conas?|pilas?|pichas?|mamadas?|fufas?|maricas|cornos?|cornud[oa]|vadias?|fdp|pqp|vtnc|vsf|crl|tesao|sex|sexo|sexy|penis|nazis?|cag(a|ar|ao|ada|alh.*)|shit|shits|shitty|niggas?|ass|dicks?|cocks?|cunts?|sluts?|rape|rapist|fags?|porn|cum|boobs?|tits)$|^(fod|put(a|edo|inha|ain)|porra)|daputa|mefod|caralh|karalh|merda|merde|mierda|cabrao|cabroes|paneleir|panasca|punhet|bucet|boceta|piroca|arrombad|vagina|esperma|pedofil|violador|porno|hitler|fuck|bitch|whore|nigger|asshole|bullshit|pussy|dildo|faggot|cumshot|gilipollas|pendejo|connard|salope'), false) from y
$$;

-- Guarda um tempo, se for melhor do que o anterior do mesmo jogador.
create or replace function public.submit_score(p_player uuid, p_rev int, p_level int, p_name text, p_chr text, p_ms int)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_name text := left(btrim(regexp_replace(coalesce(p_name, ''), '[[:cntrl:]]', '', 'g')), 14);
  v_min  int  := 3000;
begin
  if p_player is null or p_level is null or p_ms is null or p_level not between 1 and 75 or v_name = '' then
    raise exception 'dados inválidos';
  end if;
  if (public.is_bad_name(v_name)) then raise exception 'nome impróprio'; end if;
  -- numa queda ninguém passa dos 61,2 m por segundo; tempos impossíveis são recusados
  if (p_level - 1) % 3 = 0 then
    v_min := floor((500 + 50 * ((p_level - 1) / 3)) / 61.2 * 1000);
  end if;
  if p_ms < v_min then raise exception 'tempo impossível'; end if;

  insert into public.scores as s (player, rev, level, name, chr, ms)
  values (p_player, p_rev, p_level, v_name, p_chr, p_ms)
  on conflict (player, rev, level) do update
    set ms = excluded.ms, chr = excluded.chr, updated_at = now()
    where excluded.ms < s.ms;
  update public.scores set name = v_name where player = p_player and name <> v_name;
end $$;

-- Os 10 melhores de um nível, mais a linha de quem pergunta, se já tiver um tempo.
create or replace function public.top_scores(p_rev int, p_level int, p_player uuid default null)
returns table (pos bigint, name text, chr text, ms int, me boolean)
language sql stable security definer set search_path = '' as $$
  with r as (
    select row_number() over (order by s.ms, s.updated_at, s.player) as pos, s.name, s.chr, s.ms,
           coalesce(s.player = p_player, false) as me
    from public.scores s where s.rev = p_rev and s.level = p_level
  )
  select r.pos, r.name, r.chr, r.ms, r.me from r where r.pos <= 10 or r.me order by r.pos
$$;

-- Apaga todos os tempos de um jogador (botão "Sair do ranking").
create or replace function public.delete_scores(p_player uuid)
returns void language sql security definer set search_path = '' as $$
  delete from public.scores where player = p_player
$$;

revoke all on function public.is_bad_name(text) from public, anon, authenticated;
revoke all on function public.submit_score(uuid, int, int, text, text, int) from public;
revoke all on function public.top_scores(int, int, uuid) from public;
revoke all on function public.delete_scores(uuid) from public;
grant execute on function public.submit_score(uuid, int, int, text, text, int) to anon, authenticated;
grant execute on function public.top_scores(int, int, uuid) to anon, authenticated;
grant execute on function public.delete_scores(uuid) to anon, authenticated;

-- Para apagar um nome impróprio, corre no SQL Editor:
--   delete from public.scores where name = 'o nome';
