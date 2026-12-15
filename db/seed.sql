INSERT INTO users (name, email, password_hash) VALUES
  ('Михаил',    'mikhail@player.local', '$2b$10$placeholderhash000000000000000000000000000000000000'),
  ('Данил',     'danil@player.local',   '$2b$10$placeholderhash000000000000000000000000000000000000');

INSERT INTO artists (name, country) VALUES
  ('The Midnight', 'USA'),
  ('Кино',         'Россия'),
  ('Daft Punk',    'Франция');

INSERT INTO tracks (title, duration_sec, file_url, artist_id, uploaded_by) VALUES
  ('Vampires',        253, '/audio/vampires.mp3',  1, 1),
  ('Группа крови',    240, '/audio/gruppa-krovi.mp3', 2, 1),
  ('Instant Crush',   337, '/audio/instant-crush.mp3', 3, 2),
  ('Sunset',          299, '/audio/sunset.mp3',    1, 2),
  ('Весна',           210, '/audio/vesna.mp3',     2, NULL);

INSERT INTO playlists (title, is_public, user_id) VALUES
  ('Вечерний плейлист', TRUE, 1),
  ('Для тренировки',    FALSE, 2);

INSERT INTO playlist_tracks (playlist_id, track_id, position) VALUES
  (1, 1, 1), (1, 2, 2), (1, 4, 3),
  (2, 3, 1), (2, 5, 2);
