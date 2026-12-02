BEGIN;

INSERT INTO public.title_games (id, game_name, created_at)
VALUES (
  '01M8V05DGDHAAXJHCTT7N5TAWE',
  'Space Invaders',
  now()
)
ON CONFLICT (id) DO UPDATE
SET game_name = EXCLUDED.game_name;

COMMIT;
