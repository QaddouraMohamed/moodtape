--insert new track in playlist
INSERT INTO tracks (title, artist, genre, duration, release_year, listens_number, date_of_add, playlist_id)
VALUES ('Quiet Place', 'Kairo', 'lofi', 148, 2023, 423543, DEFAULT, 1);
--show the table of tracks after and before the insertion
select * FROM tracks WHERE playlist_id = 1;


--increase the number of listens on a track
UPDATE tracks SET listens_number = listens_number + 1 WHERE id = 21;
--show the updated track after and before the modification
select * FROM tracks WHERE id = 21;

--delete a track from playlist
DELETE FROM tracks where id = 21;
--show the table of tracks after and before the deletion
select * FROM tracks WHERE playlist_id = 1;