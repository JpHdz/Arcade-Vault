-- Align the database with the current code (specs 06 to 09).
-- Nothing is lost: every previous row is copied to the private `archive` schema.

-- 1. Full backup, in a schema that is not exposed through the API.
create schema archive;
revoke all on schema archive from public, anon, authenticated;
create table archive.games_v05 as table public.games;
create table archive.scores_v05 as table public.scores;
alter table archive.games_v05 enable row level security;
alter table archive.scores_v05 enable row level security;
revoke all on archive.games_v05, archive.scores_v05 from public, anon, authenticated;

-- 2. Catalog columns read by the app.
alter table public.games
  add column short text,
  add column long text,
  add column cat text,
  add column cover text,
  add column color text;

-- 3. The four implemented games. Tetris already exists, so it is updated.
insert into public.games (id, title, short, long, cat, cover, color, created_at)
values
  ('asteroids', 'ASTEROIDS', 'Pulveriza rocas en gravedad cero.',
   'Tu nave triangular flota en vacío absoluto. Dispara y rota para dividir rocas en fragmentos cada vez más pequeños. Supera niveles y acumula puntos antes de que los asteroides te alcancen.',
   'SHOOTER', 'cover-rocas', 'yellow',
   (select created_at from public.games where id = 'asteroides')),
  ('tetris', 'TETRIS', 'Apila tetrominos antes de que el techo te aplaste.',
   'Siete piezas, diez columnas, una sola regla: no dejes que el tablero llegue arriba. Gira y encaja tetrominos para completar líneas y ganar puntos; cada nivel te las acelera un poco más.',
   'PUZZLE', 'cover-tetro', 'cyan', now()),
  ('arkanoid', 'ARKANOID', 'Rompe todos los bloques antes de perder tus 3 vidas.',
   'Controla la paleta y rebota la pelota para destruir todos los bloques. Cinco niveles con patrones distintos y velocidad creciente ponen a prueba tus reflejos. Completa el nivel 5 sin agotar tus vidas para ganar.',
   'ARCADE', 'cover-bricks', 'cyan', now()),
  ('snake', 'SNAKE', 'Come frutas, crece y no te muerdas la cola.',
   'Guía a la serpiente por el tablero comiendo frutas que aparecen aleatoriamente. Cada fruta que comes hace crecer tu cuerpo y sube tu puntuación. La partida termina si chocas contra una pared o contra ti mismo.',
   'ARCADE', 'cover-snake', 'green', now() + interval '1 second')
on conflict (id) do update set
  title = excluded.title,
  short = excluded.short,
  long = excluded.long,
  cat = excluded.cat,
  cover = excluded.cover,
  color = excluded.color;

-- 4. Keep the Asteroids leaderboard under the new id, then retire old games.
update public.scores set game_id = 'asteroids' where game_id = 'asteroides';
delete from public.scores
  where game_id not in ('asteroids', 'tetris', 'arkanoid', 'snake');
delete from public.games
  where id not in ('asteroids', 'tetris', 'arkanoid', 'snake');

-- 5. Enforce the values allowed by GameRow in lib/supabase/types.ts.
alter table public.games
  alter column short set not null,
  alter column long set not null,
  alter column cat set not null,
  alter column cover set not null,
  alter column color set not null,
  add constraint games_cat_check check (cat in ('ARCADE', 'PUZZLE', 'SHOOTER')),
  add constraint games_color_check check (color in ('cyan', 'magenta', 'yellow', 'green'));

-- 6. Match ScoreRow: uuid id and nullable user_id. The view depends on the id
-- column, so it is recreated unchanged.
drop view public.game_stats;
alter table public.scores alter column id drop identity;
alter table public.scores alter column id type uuid using gen_random_uuid();
alter table public.scores alter column id set default gen_random_uuid();
alter table public.scores add column user_id uuid;

create view public.game_stats with (security_invoker = true) as
  select g.id as game_id, max(s.score) as best, count(s.id) as plays
  from public.games g
  left join public.scores s on s.game_id = g.id
  group by g.id;
revoke all on public.game_stats from anon, authenticated;
grant select on public.game_stats to anon, authenticated;

-- 7. The name field accepts any character, up to 10.
alter table public.scores drop constraint scores_player_name_check;
alter table public.scores add constraint scores_player_name_check
  check (char_length(player_name) between 1 and 10);

-- 8. The browser saves scores directly. It can only insert, and it cannot set
-- the id, the date or a user.
grant insert (game_id, player_name, score, user_id)
  on public.scores to anon, authenticated;
create policy "Anyone can submit an anonymous score"
  on public.scores for insert
  to anon, authenticated
  with check (user_id is null);

-- 9. Abort the whole migration if anything does not add up.
do $$
begin
  if (select count(*) from public.games) <> 4 then
    raise exception 'expected exactly 4 games';
  end if;
  if (select count(*) from public.scores) <>
     (select count(*) from archive.scores_v05 where game_id in ('asteroides', 'tetris')) then
    raise exception 'asteroids or tetris scores were lost';
  end if;
end $$;
