--level 1:
--show the catalogue
SELECT * FROM playlists;
SELECT * FROM tracks;
--select title and artist for each track
SELECT title, artist FROM tracks;
--select name and mood for each playlist
SELECT name, mood FROM playlists;
--show genres without repetition
SELECT DISTINCT genre FROM tracks;