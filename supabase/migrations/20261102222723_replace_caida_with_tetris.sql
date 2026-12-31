-- SPEC 07: the simulated `caida` entry becomes the real game `tetris`.
-- Its simulated scores measured patience, not skill, so they are deleted
-- (irreversible) together with its games row; the catalog row is re-added
-- under the new id.
delete from public.scores where game_id = 'caida';
delete from public.games where id = 'caida';
insert into public.games (id, title) values ('tetris', 'TETRIS');
