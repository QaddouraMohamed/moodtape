--select_tracks_mood_inner_join
SELECT tracks.title, playlists.mood
FROM tracks
INNER JOIN playlists ON tracks.playlist_id = playlists.id;
--select_playlist_total_duration
SELECT playlists.name, SUM(tracks.duration) AS Tracks_Duration
FROM tracks
INNER JOIN playlists ON tracks.playlist_id = playlists.id
GROUP BY tracks.playlist_id;
--select_playlists_without_tracks
--using right join
SELECT playlists.name, COUNT(tracks.id) AS Tracks_count
FROM tracks
RIGHT JOIN playlists ON tracks.playlist_id = playlists.id
GROUP BY playlists.id
HAVING COUNT(tracks.id) = 0;
--using left join
SELECT playlists.name, COUNT(tracks.id) AS Tracks_count
FROM playlists
LEFT JOIN tracks ON tracks.playlist_id = playlists.id
GROUP BY playlists.id
HAVING COUNT(tracks.id) = 0;
--using left join in cleaner way
SELECT playlists.name
FROM playlists
LEFT JOIN tracks ON tracks.playlist_id = playlists.id
WHERE tracks.id IS NULL;
--select_count_tracks_by_mood
SELECT playlists.mood, count(tracks.title)
from tracks
LEFT JOIN playlists ON tracks.playlist_id = playlists.id
GROUP BY playlists.mood;