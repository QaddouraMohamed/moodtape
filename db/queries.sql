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

--level 3:
--select tracks order by release year
SELECT * FROM tracks ORDER BY release_year ASC;
--select top 5 most listened tracks
SELECT * FROM tracks ORDER BY listens_number DESC LIMIT 5;
--select 3 shortest tracks
SELECT * FROM tracks ORDER BY duration ASC LIMIT 3;
--select tracks order by genre title
SELECT * FROM tracks ORDER BY genre ASC, title ASC;
--select tracks 10 most recently added
SELECT * FROM tracks ORDER BY date_of_add desc limit 10;

--level 4:
--select count tracks
SELECT COUNT(*) as total_tracks from tracks;
--select avg duration in seconds and minutes
SELECT AVG(duration) AS Average_in_seconds, ROUND(AVG(duration) / 60) as Average_in_minutes FROM tracks;
--select_max_min_duration
SELECT MAX(duration) AS Longest_track, MIN(duration) AS Shortest_track FROM tracks;
--select_sum_listens
SELECT SUM(listens_number) AS Listens_sum from tracks;
--select_total_duration_minutes
SELECT SUM(duration) / 60 AS Total_duration FROM tracks;
--select_count_tracks_playlist_1
SELECT COUNT(*) AS Playlist1_tracks FROM tracks WHERE playlist_id = 1;

--level 5:
--select_count_tracks_by_genre
SELECT genre, COUNT(*) AS Tracks_count FROM tracks GROUP BY genre;
--select_sum_listens_by_artist
SELECT artist, SUM(listens_number) AS Listens_number FROM tracks GROUP BY artist ORDER BY Listens_number DESC;
--select_genres_having_count
SELECT genre FROM tracks GROUP BY genre HAVING COUNT(*) >= 3;
--select_count_tracks_by_playlist
SELECT playlist_id, COUNT(*) AS tracks_count FROM tracks GROUP BY playlist_id;
--select_playlists_having_count
SELECT playlist_id FROM tracks GROUP BY playlist_id HAVING COUNT(*) >= 5;
