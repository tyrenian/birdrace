-- BirdRace flerspiller. Lim inn hele filen i SQL Editor i Supabase og trykk Run.
-- Filen kan kjøres flere ganger uten at noe går tapt.
--
-- Tabellene ligger i skjemaet «birdrace», som ikke er åpent utenfra. Spillet når dem bare gjennom
-- mp_-funksjonene nederst. Hver deltaker får en hemmelig nøkkel når de blir med, og funksjonene
-- sjekker den hver gang. Databasen lagrer bare en kontrollsum av nøkkelen.

create schema if not exists birdrace;
revoke all on schema birdrace from public, anon, authenticated;

create table if not exists birdrace.species (
  name text primary key,
  points int not null check (points between 0 and 100),
  sensitive boolean not null default false
);

create table if not exists birdrace.games (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  place text not null default '',
  minutes int not null check (minutes between 5 and 720),
  area_r int not null check (area_r between 100 and 20000),
  area_lat double precision,
  area_lon double precision,
  created_at timestamptz not null default now(),
  starts_at timestamptz,
  ends_at timestamptz,
  rev bigint not null default 1
);

create table if not exists birdrace.players (
  id uuid primary key default gen_random_uuid(),
  game_id uuid not null references birdrace.games on delete cascade,
  nick text not null,
  token_hash text not null unique,
  is_host boolean not null default false,
  share boolean not null default false,
  joined_at timestamptz not null default now(),
  left_at timestamptz,
  removed_at timestamptz
);
create unique index if not exists players_nick on birdrace.players (game_id, lower(nick)) where removed_at is null;

create table if not exists birdrace.finds (
  player_id uuid not null references birdrace.players on delete cascade,
  id text not null,
  name text not null,
  points int not null,
  found_at timestamptz not null,
  lat double precision,
  lon double precision,
  hidden boolean not null default false,
  unsure boolean not null default false,
  deleted_at timestamptz,
  primary key (player_id, id)
);
create unique index if not exists finds_once on birdrace.finds (player_id, lower(name)) where deleted_at is null;

alter table birdrace.species enable row level security;
alter table birdrace.games enable row level security;
alter table birdrace.players enable row level security;
alter table birdrace.finds enable row level security;
revoke all on all tables in schema birdrace from public, anon, authenticated;

-- Arter og poeng. Samme tall som SPECIES i index.html. Sensitive arter får aldri lagret funnsted:
-- listen følger vedlegg 1 i Miljødirektoratets veileder M-606 om sensitive artsdata.
insert into birdrace.species (name, points, sensitive) values
('Aftenfalk',10,false),
('Alaskasnipe',10,false),
('Alke',7,false),
('Alkekonge',10,false),
('Avosett',10,false),
('Bergand',8,false),
('Bergirisk',7,false),
('Bieter',10,false),
('Bjørkefink',3,false),
('Blåmeis',1,false),
('Blåråke',10,false),
('Blåstjert',10,false),
('Blåstrupe',7,false),
('Bokfink',1,false),
('Boltit',10,false),
('Borealvarsler',10,false),
('Brilleand',10,false),
('Brunnakke',3,false),
('Brunsisik',7,false),
('Brushane',6,true),
('Busksanger',10,false),
('Buskskvett',6,false),
('Bydue',1,false),
('Båndkorsnebb',10,false),
('Bøksanger',10,false),
('Damsnipe',10,false),
('Dobbeltbekkasin',10,true),
('Dompap',1,false),
('Duetrost',6,false),
('Dvergdykker',8,false),
('Dvergfalk',8,false),
('Dvergfluesnapper',10,false),
('Dverggås',10,true),
('Dverglo',9,false),
('Dvergmåke',10,false),
('Dvergrørdrum',10,false),
('Dvergsnipe',9,false),
('Dvergspett',7,false),
('Dvergspurv',10,false),
('Dvergsvane',10,false),
('Dvergterne',10,false),
('Egretthegre',10,false),
('Elvesanger',10,false),
('Enghauk',10,false),
('Enkeltbekkasin',4,false),
('Fasan',10,false),
('Fiskemåke',1,false),
('Fiskeørn',7,true),
('Fjellerke',10,false),
('Fjelljo',10,false),
('Fjellmyrløper',10,false),
('Fjellrype',10,false),
('Fjellvåk',7,false),
('Fjæreplytt',7,false),
('Flaggspett',1,false),
('Fossekall',6,false),
('Fuglekonge',4,false),
('Furukorsnebb',9,false),
('Gjerdesmett',2,false),
('Gjøk',6,false),
('Glente',10,false),
('Gluttsnipe',4,false),
('Grankorsnebb',6,false),
('Granmeis',3,false),
('Gransanger',2,false),
('Gravand',4,false),
('Gresshoppesanger',10,false),
('Gråfluesnapper',6,false),
('Grågås',1,false),
('Gråhegre',1,false),
('Grålire',10,false),
('Gråmåke',1,false),
('Gråsisik',3,false),
('Gråspett',8,false),
('Gråspurv',1,false),
('Gråstrupedykker',10,false),
('Gråtrost',1,false),
('Grønlandsmåke',10,false),
('Grønnfink',1,false),
('Grønnsisik',2,false),
('Grønnspett',5,false),
('Grønnstilk',6,false),
('Gulbeinmåke',10,false),
('Gulbrynsanger',10,false),
('Gulerle',6,false),
('Gulirisk',10,false),
('Gulnebblom',10,false),
('Gulsanger',8,false),
('Gulspurv',1,false),
('Hagesanger',6,false),
('Harlekinand',10,false),
('Hauksanger',10,false),
('Haukugle',9,false),
('Havelle',4,false),
('Havhest',10,false),
('Havlire',10,false),
('Havsule',6,false),
('Havsvale',10,false),
('Havørn',3,true),
('Heilo',4,false),
('Heipiplerke',2,false),
('Hettemåke',2,false),
('Horndykker',5,false),
('Hornugle',10,false),
('Hortulan',10,true),
('Hubro',10,true),
('Hvitbrystlo',10,false),
('Hvitkinngås',5,false),
('Hvitryggspett',10,false),
('Hærfugl',10,false),
('Hønsehauk',7,true),
('Isfugl',10,false),
('Islom',7,false),
('Ismåke',10,false),
('Jaktfalk',10,true),
('Jernspurv',4,false),
('Jerpe',10,false),
('Jordugle',10,false),
('Kaie',3,false),
('Kanadagås',4,false),
('Kaspimåke',10,false),
('Kattugle',6,false),
('Kirkeugle',10,false),
('Kjernebiter',5,false),
('Kjøttmeis',1,false),
('Knekkand',10,false),
('Knoppsvane',2,false),
('Kongeørn',9,true),
('Konglebit',10,false),
('Kornkråke',7,false),
('Kornspurv',10,false),
('Kortklotrekryper',10,false),
('Kortnebbgås',5,false),
('Krikkand',2,false),
('Krykkje',6,false),
('Kråke',1,false),
('Kuhegre',10,false),
('Kvartbekkasin',10,false),
('Kvinand',1,false),
('Laksand',3,false),
('Lappfiskand',9,true),
('Lappiplerke',10,false),
('Lappmeis',10,false),
('Lappsanger',10,false),
('Lappspove',7,false),
('Lappspurv',10,false),
('Lappugle',10,true),
('Lavskrike',10,false),
('Lerkefalk',10,true),
('Linerle',1,false),
('Lirype',4,false),
('Lomvi',6,false),
('Lunde',10,false),
('Låvesvale',2,false),
('Løvmeis',6,false),
('Løvsanger',2,false),
('Makrellterne',5,false),
('Mandarinand',10,false),
('Munk',3,false),
('Musvåk',3,false),
('Myrhauk',8,true),
('Myrrikse',10,false),
('Myrsanger',8,false),
('Myrsnipe',4,false),
('Måltrost',3,false),
('Møller',6,false),
('Nattergal',10,false),
('Natthegre',10,false),
('Nattravn',10,false),
('Niland',10,false),
('Nøttekråke',7,false),
('Nøtteskrike',3,false),
('Orrfugl',7,false),
('Perleugle',10,false),
('Pilfink',2,false),
('Pirol',10,false),
('Polarjo',10,false),
('Polarlomvi',10,false),
('Polarmåke',10,false),
('Polarsisik',10,false),
('Polarsnipe',8,false),
('Polarsvømmesnipe',10,false),
('Praktærfugl',10,false),
('Purpurhegre',10,false),
('Rapphøne',10,false),
('Ravn',2,false),
('Ringand',10,false),
('Ringdue',1,false),
('Ringgås',10,false),
('Ringtrost',7,false),
('Rosenfink',10,false),
('Rosenstær',10,false),
('Rovterne',10,false),
('Rugde',6,false),
('Rustand',10,false),
('Rødhodeand',10,false),
('Rødnebbterne',7,false),
('Rødstilk',3,false),
('Rødstjert',7,false),
('Rødstrupe',1,false),
('Rødtoppfuglekonge',10,false),
('Rødvingetrost',2,false),
('Rørdrum',10,false),
('Rørsanger',8,false),
('Sabinemåke',10,false),
('Sandlo',3,false),
('Sandløper',9,false),
('Sandsvale',6,false),
('Sanglerke',3,false),
('Sangsvane',2,false),
('Sidensvans',6,false),
('Siland',1,false),
('Sildemåke',3,false),
('Silkehegre',10,false),
('Sitronerle',10,false),
('Sivhauk',7,true),
('Sivhøne',8,false),
('Sivsanger',7,false),
('Sivspurv',3,false),
('Sjøorre',4,false),
('Skjeand',8,false),
('Skjeggmeis',10,false),
('Skjestork',10,false),
('Skjære',1,false),
('Skjærpiplerke',4,false),
('Skogdue',8,false),
('Skogsnipe',6,false),
('Slagugle',10,true),
('Smålom',4,false),
('Småspove',7,false),
('Snadderand',9,false),
('Snøgås',10,false),
('Snøspurv',8,false),
('Snøugle',10,true),
('Sothøne',6,false),
('Sotsnipe',10,false),
('Spettmeis',1,false),
('Splitterne',10,false),
('Spurvehauk',3,false),
('Spurveugle',10,false),
('Steinskvett',3,false),
('Steinvender',8,false),
('Stellerand',10,false),
('Steppehauk',10,false),
('Stillits',3,false),
('Stivhaleand',10,false),
('Stjertand',7,false),
('Stjertmeis',7,false),
('Stokkand',1,false),
('Storfugl',10,false),
('Storjo',10,false),
('Stork',10,false),
('Storlom',5,false),
('Stormsvale',10,false),
('Storskarv',1,false),
('Storskrikørn',10,false),
('Storspove',3,false),
('Strandsnipe',3,false),
('Stripegås',10,false),
('Stylteløper',10,false),
('Stær',1,false),
('Sumprikse',10,false),
('Sumpsanger',10,false),
('Svartand',4,false),
('Svartbak',1,false),
('Svartehavsmåke',10,false),
('Svartglente',10,false),
('Svarthalespove',9,false),
('Svarthalsdykker',10,false),
('Svarthvit fluesnapper',5,false),
('Svartkråke',8,false),
('Svartmeis',3,false),
('Svartrødstjert',10,false),
('Svartspett',6,false),
('Svartstrupe',9,false),
('Svartsvane',10,false),
('Svartterne',10,false),
('Svarttrost',1,false),
('Svømmesnipe',10,false),
('Sædgås',10,true),
('Sørnattergal',10,false),
('Taffeland',10,false),
('Taksvale',5,false),
('Tartarpiplerke',10,false),
('Teist',5,false),
('Temmincksnipe',9,false),
('Tereksnipe',10,false),
('Tjeld',1,false),
('Toppand',2,false),
('Toppdykker',5,false),
('Topplerke',10,false),
('Toppmeis',6,false),
('Toppskarv',5,false),
('Tornirisk',4,false),
('Tornsanger',5,false),
('Tornskate',9,false),
('Trane',4,false),
('Trekryper',5,false),
('Trelerke',10,false),
('Trepiplerke',6,false),
('Tretåspett',10,false),
('Triel',10,false),
('Trostesanger',10,false),
('Tundragås',9,false),
('Tundralo',9,false),
('Tundrasnipe',10,false),
('Turteldue',10,false),
('Tyrkerdue',5,false),
('Tyvjo',8,false),
('Tårnfalk',5,false),
('Tårnseiler',4,false),
('Tårnugle',10,false),
('Vaktel',10,false),
('Vandrefalk',5,true),
('Vannpiplerke',10,false),
('Vannrikse',8,false),
('Varsler',8,false),
('Vendehals',8,false),
('Vepsevåk',10,true),
('Vierspurv',10,true),
('Vintererle',5,false),
('Vipe',3,false),
('Åkerrikse',10,false),
('Ærfugl',1,false),
('Østsanger',10,false)
on conflict (name) do update set points = excluded.points, sensitive = excluded.sensitive;

-- Hjelpefunksjoner -----------------------------------------------------------

create or replace function birdrace.clean(p text, p_max int) returns text
language sql immutable set search_path = '' as $$
  select left(btrim(regexp_replace(coalesce(p, ''), '[[:space:][:cntrl:]]+', ' ', 'g')), p_max)
$$;

-- Seks tegn uten I, O, 0 og 1: rundt én milliard mulige koder.
create or replace function birdrace.new_code() returns text
language sql volatile set search_path = '' as $$
  select string_agg(substr('ABCDEFGHJKLMNPQRSTUVWXYZ23456789', (get_byte(b, i) & 31) + 1, 1), '')
  from (select uuid_send(gen_random_uuid()) as b) x, generate_series(0, 5) i
$$;

create or replace function birdrace.hash(p text) returns text
language sql immutable set search_path = '' as $$
  select encode(sha256(convert_to(coalesce(p, ''), 'UTF8')), 'hex')
$$;

create or replace function birdrace.player(p_token text) returns birdrace.players
language plpgsql stable set search_path = '' as $$
declare v birdrace.players;
begin
  select * into v from birdrace.players where token_hash = birdrace.hash(p_token);
  if v.id is null then raise exception 'gone'; end if;
  if v.removed_at is not null then raise exception 'removed'; end if;
  return v;
end $$;

-- Låser jakten mens den endres, og teller opp rev så de andre ser at noe er nytt.
create or replace function birdrace.touch(p_game uuid) returns birdrace.games
language sql volatile set search_path = '' as $$
  update birdrace.games set rev = rev + 1 where id = p_game returning *
$$;

-- Funn gjort uten dekning kan komme inn til ti minutter etter slutt. Så slettes alle posisjoner.
-- Resten slettes et døgn etter slutt.
create or replace function birdrace.purge() returns void
language plpgsql volatile set search_path = '' as $$
begin
  update birdrace.finds f set lat = null, lon = null
    from birdrace.players p join birdrace.games g on g.id = p.game_id
    where p.id = f.player_id and g.ends_at < now() - interval '10 minutes' and f.lat is not null;
  update birdrace.games set area_lat = null, area_lon = null, rev = rev + 1
    where ends_at < now() - interval '10 minutes' and area_lat is not null;
  delete from birdrace.games
    where ends_at < now() - interval '1 day' or (starts_at is null and created_at < now() - interval '1 day');
end $$;

create or replace function birdrace.add_player(p_game uuid, p_nick text, p_share boolean, p_host boolean) returns text
language plpgsql volatile set search_path = '' as $$
declare
  v_token text := replace(gen_random_uuid()::text || gen_random_uuid()::text, '-', '');
  v_nick text := birdrace.clean(p_nick, 20);
begin
  if v_nick = '' then raise exception 'nick'; end if;
  insert into birdrace.players (game_id, nick, token_hash, is_host, share)
    values (p_game, v_nick, birdrace.hash(v_token), p_host, coalesce(p_share, false));
  return v_token;
exception when unique_violation then raise exception 'taken';
end $$;

-- Funksjonene spillet bruker -------------------------------------------------

create or replace function public.mp_create(p_nick text, p_share boolean, p_place text, p_minutes int, p_r int, p_lat double precision, p_lon double precision)
returns text language plpgsql volatile security definer set search_path = '' as $$
declare v_id uuid;
begin
  perform birdrace.purge();
  if (select count(*) from birdrace.games) >= 500 then raise exception 'full'; end if;
  if p_minutes is null or p_minutes not between 5 and 720 or p_r is null or p_r not between 100 and 20000
    or p_lat is null or p_lon is null or p_lat not between -90 and 90 or p_lon not between -180 and 180
  then raise exception 'invalid'; end if;
  insert into birdrace.games (code, place, minutes, area_r, area_lat, area_lon)
    values (birdrace.new_code(), birdrace.clean(p_place, 60), p_minutes, p_r, p_lat, p_lon) returning id into v_id;
  return birdrace.add_player(v_id, p_nick, p_share, true);
end $$;

create or replace function public.mp_join(p_code text, p_nick text, p_share boolean)
returns text language plpgsql volatile security definer set search_path = '' as $$
declare g birdrace.games;
begin
  select * into g from birdrace.games where code = upper(regexp_replace(coalesce(p_code, ''), '[^A-Za-z0-9]', '', 'g'));
  if g.id is null then raise exception 'code'; end if;
  g := birdrace.touch(g.id);
  if g.ends_at <= now() then raise exception 'over'; end if;
  if (select count(*) from birdrace.players where game_id = g.id) >= 50 then raise exception 'full'; end if;
  return birdrace.add_player(g.id, p_nick, p_share, false);
end $$;

-- Hele jakten slik den er nå. Er ingenting nytt siden p_rev, kommer bare klokken og rev.
create or replace function public.mp_state(p_token text, p_rev bigint default null)
returns json language plpgsql stable security definer set search_path = '' as $$
declare
  me birdrace.players := birdrace.player(p_token);
  g birdrace.games;
  v_final boolean;
begin
  select * into g from birdrace.games where id = me.game_id;
  v_final := coalesce(g.ends_at < now() - interval '10 minutes', false);
  if g.rev = p_rev then
    return json_build_object('now', floor(extract(epoch from now()) * 1000), 'rev', g.rev, 'final', v_final);
  end if;
  return json_build_object(
    'now', floor(extract(epoch from now()) * 1000), 'rev', g.rev, 'final', v_final,
    'id', g.id, 'code', g.code, 'place', g.place, 'minutes', g.minutes,
    'start', floor(extract(epoch from g.starts_at) * 1000), 'end', floor(extract(epoch from g.ends_at) * 1000),
    'area', case when v_final or g.area_lat is null then json_build_object('r', g.area_r)
      else json_build_object('r', g.area_r, 'lat', g.area_lat, 'lon', g.area_lon) end,
    'me', me.id, 'host', me.is_host,
    'players', (select coalesce(json_agg(json_build_object('id', p.id, 'nick', p.nick, 'host', p.is_host, 'left', p.left_at is not null) order by p.joined_at), '[]'::json)
      from birdrace.players p where p.game_id = g.id and p.removed_at is null),
    'finds', (select coalesce(json_agg(json_build_object('p', f.player_id, 'id', f.id, 'name', f.name, 'pts', f.points,
        't', floor(extract(epoch from f.found_at) * 1000),
        'lat', case when v_final then null else f.lat end, 'lon', case when v_final then null else f.lon end,
        'hidden', f.hidden, 'unsure', f.unsure) order by f.found_at, f.id), '[]'::json)
      from birdrace.finds f join birdrace.players p on p.id = f.player_id
      where p.game_id = g.id and p.removed_at is null and f.deleted_at is null));
end $$;

create or replace function public.mp_start(p_token text)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare me birdrace.players := birdrace.player(p_token);
begin
  if not me.is_host then raise exception 'host'; end if;
  perform birdrace.touch(me.game_id);
  update birdrace.games set starts_at = now(), ends_at = now() + make_interval(mins => minutes)
    where id = me.game_id and starts_at is null;
end $$;

create or replace function public.mp_end(p_token text)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare me birdrace.players := birdrace.player(p_token);
begin
  if not me.is_host then raise exception 'host'; end if;
  perform birdrace.touch(me.game_id);
  update birdrace.games set ends_at = now() where id = me.game_id and ends_at > now();
end $$;

-- Går spillederen før start, avlyses jakten. Går en deltaker underveis, blir artene stående uten sted.
create or replace function public.mp_leave(p_token text)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare me birdrace.players := birdrace.player(p_token); g birdrace.games;
begin
  g := birdrace.touch(me.game_id);
  if g.starts_at is null then
    if me.is_host then delete from birdrace.games where id = g.id;
    else delete from birdrace.players where id = me.id; end if;
  else
    update birdrace.players set left_at = now() where id = me.id;
    update birdrace.finds set lat = null, lon = null where player_id = me.id;
  end if;
end $$;

-- Kan sendes på nytt uten at arten telles to ganger. Poengene settes her, ikke i nettleseren.
create or replace function public.mp_log(p_token text, p_id text, p_name text, p_at bigint, p_lat double precision default null, p_lon double precision default null, p_unsure boolean default false)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare
  me birdrace.players := birdrace.player(p_token);
  g birdrace.games;
  s birdrace.species;
  f birdrace.finds;
  v_name text := birdrace.clean(p_name, 60);
  v_at timestamptz;
  v_where boolean;
begin
  if coalesce(p_id, '') !~ '^[a-z0-9]{6,40}$' or v_name = '' or p_at is null then raise exception 'invalid'; end if;
  g := birdrace.touch(me.game_id);
  if g.starts_at is null then raise exception 'invalid'; end if;
  if g.ends_at < now() - interval '10 minutes' then raise exception 'final'; end if;
  v_at := greatest(g.starts_at, least(now(), to_timestamp(p_at / 1000.0)));
  if v_at > g.ends_at then raise exception 'over'; end if;

  select * into s from birdrace.species where lower(name) = lower(v_name);
  -- Bare kjente arter som ikke er sensitive får lagret sted, og bare når deltakeren har sagt ja.
  v_where := me.share and me.left_at is null and s.name is not null and not s.sensitive
    and p_lat between -90 and 90 and p_lon between -180 and 180;
  v_where := coalesce(v_where, false);

  select * into f from birdrace.finds where player_id = me.id and id = p_id;
  if f.id is not null then
    if f.deleted_at is null and f.unsure and not coalesce(p_unsure, false) and lower(f.name) = lower(v_name) then
      update birdrace.finds set unsure = false, lat = case when v_where then p_lat end, lon = case when v_where then p_lon end
        where player_id = me.id and id = p_id;
    end if;
    return;
  end if;
  if (select count(*) from birdrace.finds where player_id = me.id) >= 600 then raise exception 'full'; end if;
  insert into birdrace.finds (player_id, id, name, points, found_at, lat, lon, hidden, unsure)
    values (me.id, p_id, coalesce(s.name, v_name), coalesce(s.points, 1), v_at,
      case when v_where then p_lat end, case when v_where then p_lon end,
      s.name is null or s.sensitive, coalesce(p_unsure, false))
    on conflict do nothing;
end $$;

-- Deltakere kan slette egne funn. Spillederen kan slette alles (p_player).
create or replace function public.mp_delete(p_token text, p_id text, p_player uuid default null)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare me birdrace.players := birdrace.player(p_token); g birdrace.games; v_owner uuid := coalesce(p_player, me.id);
begin
  if v_owner <> me.id and not (me.is_host and exists (select 1 from birdrace.players where id = v_owner and game_id = me.game_id))
  then raise exception 'host'; end if;
  g := birdrace.touch(me.game_id);
  if g.ends_at < now() - interval '10 minutes' then raise exception 'final'; end if;
  update birdrace.finds set deleted_at = now(), lat = null, lon = null
    where player_id = v_owner and id = p_id and deleted_at is null;
end $$;

create or replace function public.mp_fix(p_token text, p_player uuid, p_id text, p_name text)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare me birdrace.players := birdrace.player(p_token); g birdrace.games; s birdrace.species; v_name text := birdrace.clean(p_name, 60);
begin
  if not me.is_host or not exists (select 1 from birdrace.players where id = p_player and game_id = me.game_id)
  then raise exception 'host'; end if;
  if v_name = '' then raise exception 'invalid'; end if;
  g := birdrace.touch(me.game_id);
  if g.ends_at < now() - interval '10 minutes' then raise exception 'final'; end if;
  select * into s from birdrace.species where lower(name) = lower(v_name);
  update birdrace.finds set name = coalesce(s.name, v_name), points = coalesce(s.points, 1),
      hidden = s.name is null or s.sensitive,
      lat = case when s.name is null or s.sensitive then null else lat end,
      lon = case when s.name is null or s.sensitive then null else lon end
    where player_id = p_player and id = p_id and deleted_at is null;
exception when unique_violation then raise exception 'duplicate';
end $$;

-- Den som fjernes, mister funnene sine i jakten.
create or replace function public.mp_kick(p_token text, p_player uuid)
returns void language plpgsql volatile security definer set search_path = '' as $$
declare me birdrace.players := birdrace.player(p_token);
begin
  if not me.is_host or p_player = me.id then raise exception 'host'; end if;
  perform birdrace.touch(me.game_id);
  update birdrace.players set removed_at = now() where id = p_player and game_id = me.game_id;
  delete from birdrace.finds f using birdrace.players p where p.id = f.player_id and p.id = p_player and p.game_id = me.game_id;
end $$;

-- Tilgang: bare mp_-funksjonene kan kalles utenfra.
revoke all on all functions in schema birdrace from public, anon, authenticated;
do $$
declare f regprocedure;
begin
  for f in select p.oid::regprocedure from pg_catalog.pg_proc p
    where p.pronamespace = 'public'::regnamespace
      and p.proname in ('mp_create','mp_join','mp_state','mp_start','mp_end','mp_leave','mp_log','mp_delete','mp_fix','mp_kick')
  loop
    execute format('revoke all on function %s from public', f);
    execute format('grant execute on function %s to anon, authenticated', f);
  end loop;
end $$;

-- Opprydding hvert femte minutt.
create extension if not exists pg_cron;
select cron.schedule('birdrace-rydd', '*/5 * * * *', 'select birdrace.purge()');

notify pgrst, 'reload schema';
select 'Ferdig. ' || count(*) || ' arter er lagt inn.' as birdrace from birdrace.species;
