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

--level 2:
--show the tracks from the rap genre
SELECT * FROM tracks WHERE genre = 'rap';
--show the tracks that belongs to a specific artist
SELECT * FROM tracks WHERE artist = 'kairo';
--show tracks that's bigger than 4 minutes;
SELECT * FROM tracks WHERE duration > 4 * 60;
--show tracks that's release year between 2020 & 2024
SELECT * FROM tracks WHERE release_year between 2020 AND 2024;
--show tracks that contains 'night' in there title
SELECT * FROM tracks WHERE title LIKE '%night%';
--show tracks that there genre is rock or rap or pop
SELECT * FROM tracks WHERE genre = 'rock' OR genre = 'rap' OR genre = 'pop';
--show playlists by mood and privacy
SELECT * FROM playlists WHERE mood = 'study' AND privacy = 'private';
