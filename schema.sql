CREATE TABLE playlists (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    creator_pseudo VARCHAR(100) NOT NULL,
    mood VARCHAR(20) CHECK (mood IN ('study', 'gym', 'chill', 'road_trip', 'party')),
    privacy VARCHAR(20) DEFAULT 'public' CHECK (privacy IN ('public', 'private')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tracks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(50) NOT NULL,
    artist VARCHAR(50) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duration INT NOT NULL CHECK ( duration > 0),
    release_year SMALLINT CHECK ( release_year >= 1990 AND release_year <= 2100),
    listens_number INT DEFAULT 0 CHECK (listens_number >= 0),
    date_of_add DATE DEFAULT (CURRENT_DATE),
    playlist_id INT NOT NULL,
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) on DELETE CASCADE
);

