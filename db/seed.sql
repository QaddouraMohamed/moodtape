INSERT INTO playlists (name,creator_pseudo,mood,privacy,created_at)
VALUES     
    ('Lofi Beats', 'Phoenix', 'study', DEFAULT, DEFAULT),
    ('Iron Session', 'Atlas', 'gym', 'private', '2026-12-03 07:15:00'),
    ('Sunday Vibes', 'Luna', 'chill', DEFAULT, '2026-12-06 11:00:00'),
    ('Highway Anthems', 'Nomad', 'road_trip', DEFAULT, '2026-12-10 18:45:00'),
    ('Friday Night', 'Blaze', 'party', 'private', DEFAULT);

INSERT INTO tracks (title, artist, genre, duration, release_year, listens_number, date_of_add, playlist_id)
VALUES
    -- Playlist 1: Lofi Beats
    ('Paper Rain', 'Mellow Fox', 'lofi', 172, 2024, 125400, '2026-06-05', 1),
    ('Quiet Library', 'Kairo', 'lofi', 148, 2023, 98200, '2026-07-12', 1),
    ('Midnight Notes', 'The Midnight Owls', 'jazz', 236, 2022, 45100, '2026-08-20', 1),
    ('Soft Focus', 'Ivy Harlan', 'indie', 201, 2025, 31800, '2026-09-18', 1),
    -- Playlist 2: Iron Session
    ('Heavy Lungs', 'DJ Solace', 'electronic', 190, 2025, 210500, '2026-06-14', 2),
    ('Iron Pulse', 'Zed Orion', 'hip-hop', 183, 2024, 187300, '2026-07-02', 2),
    ('Last Rep', 'Static Bloom', 'rock', 215, 2023, 76400, '2026-08-09', 2),
    ('No Days Off', 'Nova Reyes', 'hip-hop', 168, 2026, DEFAULT, '2026-10-03', 2),
    -- Playlist 3: Sunday Vibes
    ('Lazy Sunday Sun', 'Luna Vega', 'pop', 204, 2024, 143700, '2026-07-21', 3),
    ('Warm Tea', 'Ivy Harlan', 'indie', 187, 2025, 62300, '2026-08-30', 3),
    ('Slow Tides', 'Rustic Tide', 'indie', 259, 2022, 38900, '2026-10-11', 3),
    ('Velvet Hours', 'The Midnight Owls', 'jazz', 244, 2023, 52600, '2026-11-04', 3),
    -- Playlist 4: Highway Anthems
    ('Open Highway', 'Static Bloom', 'rock', 227, 2024, 167800, '2026-06-28', 4),
    ('Dust and Gasoline', 'Rustic Tide', 'rock', 241, 2023, 91200, '2026-09-07', 4),
    ('Neon Mile Markers', 'Kairo', 'electronic', 198, 2026, DEFAULT, '2026-10-25', 4),
    ('Windows Down', 'Luna Vega', 'pop', 195, 2025, 176900, DEFAULT, 4),
    -- Playlist 5: Friday Night
    ('Glow Up', 'Nova Reyes', 'pop', 178, 2026, DEFAULT, '2026-09-26', 5),
    ('Bass Cathedral', 'DJ Solace', 'electronic', 212, 2025, 154600, '2026-11-22', 5),
    ('Midnight Confetti', 'Zed Orion', 'hip-hop', 173, 2024, 119300, DEFAULT, 5),
    ('Sparkle Season', 'Mellow Fox', 'pop', 165, 2026, DEFAULT, DEFAULT, 5);