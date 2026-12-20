# 🎧 Moodtape Database

> Don't search for a song. Pick a **mood**.

Moodtape is a young start-up where users choose a mood (**Study, Gym, Chill, Road trip, Party**) instead of looking for a specific track. This repository contains the **MySQL 8 database** behind it: the model (ERD), the schema, the test data, the CRUD operations and every query the team needs.

Everything runs in a **Docker container** and is done **from the terminal only**. No graphical interface (phpMyAdmin, Adminer, Workbench...) is used to run SQL. The ERD was drawn with [dbdiagram.io](https://dbdiagram.io).

---

## 📑 Table of contents

1. [Project overview](#-project-overview)
2. [Repository structure](#-repository-structure)
3. [Getting started](#-getting-started)
4. [Data model (ERD)](#-data-model-erd)
5. [Business rules and constraints](#-business-rules-and-constraints)
6. [Running the scripts](#-running-the-scripts)
7. [Script contents](#-script-contents)
8. [Query catalogue](#-query-catalogue)
9. [Screenshots](#-screenshots)
10. [Bonus: a track in several playlists](#-bonus-a-track-in-several-playlists)
11. [Command cheat sheet](#-command-cheat-sheet)
12. [Git workflow](#-git-workflow)
13. [Troubleshooting](#-troubleshooting)

---

## 🎯 Project overview

**Mission:** as the back-end developer, design, create and fill the playlists database, then write the queries the team needs.

**Scope of this first version:** a playlist contains several tracks, and each track belongs to **one** playlist (relationship **1:N**).

| Topic           | Choice                                                         |
| --------------- | -------------------------------------------------------------- |
| Database engine | MySQL 8                                                        |
| Container       | Docker, container name `moodtape-db`                           |
| Database name   | `moodtape`                                                     |
| Tables          | `playlists`, `tracks` (the brief calls it _morceaux_)          |
| Naming          | `snake_case` for tables and columns, SQL keywords in UPPERCASE |
| Tooling         | Terminal only (`docker exec` + `mysql` client)                 |

---

## 📁 Repository structure

```
moodtape-db/
├── readme.md
├── db/
│   ├── schema.sql              # database structure: tables, keys, constraints
│   ├── seed.sql                # test data: playlists and tracks
│   ├── crud.sql                # INSERT / UPDATE / DELETE examples
│   ├── queries.sql             # reading queries, levels 1 to 5
│   └── bonus_jointures.sql     # bonus: queries with JOIN
└── captures/                   # terminal screenshots
    ├── database_and_tables_creation.png
    ├── alter_table_playlists.png
    ├── erd/                    # ERD screenshots (DBML code + diagram)
    ├── crud/                   # INSERT / UPDATE / DELETE
    ├── queries/                # levels 1 to 5
    └── bonus/                  # JOIN queries
```

---

## 🚀 Getting started

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/) installed and running
- A terminal
- Git

### 1. Clone the repository

```bash
git clone <repository-url> moodtape-db
cd moodtape-db
```

All the commands below are run from the **root of the repository**.

### 2. Start the MySQL container

```bash
docker run --name moodtape-db \
  -e MYSQL_ROOT_PASSWORD=change_me \
  -p 3306:3306 \
  -d mysql:8
```

Check that it is running:

```bash
docker ps
```

### 3. Connect to MySQL

```bash
docker exec -it moodtape-db mysql -u root -p
```

Type the root password (nothing is displayed while you type). You get the `mysql>` prompt.

### 4. Create the database

```sql
CREATE DATABASE moodtape;
SHOW DATABASES;
USE moodtape;
```

Leave the MySQL shell with `exit`. The container keeps running.

---

## 🗺 Data model (ERD)

The ERD was written in DBML and drawn with dbdiagram.io. The screenshot shows the DBML code on the left and the diagram on the right.

![ERD of the Moodtape database](captures/erd/entity_relationship_diagram.png)

The same model in text form (rendered automatically by GitHub):

```mermaid
erDiagram
    playlists ||--o{ tracks : contains

    playlists {
        INT id PK
        VARCHAR(50) name
        VARCHAR(100) creator_pseudo
        VARCHAR(20) mood
        VARCHAR(20) privacy
        TIMESTAMP created_at
    }

    tracks {
        INT id PK
        VARCHAR(50) title
        VARCHAR(50) artist
        VARCHAR(50) genre
        INT duration
        SMALLINT release_year
        INT listens_number
        DATE date_of_add
        INT playlist_id FK
    }
```

**Cardinality:** one playlist contains **0 to many** tracks, and a track belongs to **exactly one** playlist (`1:N`). A playlist can be empty, but a track can never exist without a playlist.

> ℹ️ In the ERD, `mood` and `privacy` use the DBML enums `mood_opt` and `privacy_opt` to show the allowed values. In MySQL they are implemented as `VARCHAR(20)` columns with a `CHECK ... IN (...)` constraint.

### Table `playlists`

| Column           | Type           | Constraints                                              | Description            |
| ---------------- | -------------- | -------------------------------------------------------- | ---------------------- |
| `id`             | `INT`          | `PRIMARY KEY`, `AUTO_INCREMENT`                          | Unique identifier      |
| `name`           | `VARCHAR(50)`  | `NOT NULL`                                               | Playlist name          |
| `creator_pseudo` | `VARCHAR(100)` | `NOT NULL`                                               | Creator's pseudonym    |
| `mood`           | `VARCHAR(20)`  | `CHECK` in `study`, `gym`, `chill`, `road_trip`, `party` | Mood of the playlist   |
| `privacy`        | `VARCHAR(20)`  | `DEFAULT 'public'`, `CHECK` in `public`, `private`       | Public or private      |
| `created_at`     | `TIMESTAMP`    | `DEFAULT CURRENT_TIMESTAMP`                              | Creation date and time |

### Table `tracks`

| Column           | Type          | Constraints                                                     | Description                             |
| ---------------- | ------------- | --------------------------------------------------------------- | --------------------------------------- |
| `id`             | `INT`         | `PRIMARY KEY`, `AUTO_INCREMENT`                                 | Unique identifier                       |
| `title`          | `VARCHAR(50)` | `NOT NULL`                                                      | Track title                             |
| `artist`         | `VARCHAR(50)` | `NOT NULL`                                                      | Artist name                             |
| `genre`          | `VARCHAR(50)` | `NOT NULL`                                                      | Genre (Rap, Pop, Raï, Gnaoua, Lo-fi...) |
| `duration`       | `INT`         | `NOT NULL`, `CHECK (duration > 0)`                              | Duration **in seconds**                 |
| `release_year`   | `SMALLINT`    | `CHECK` between 1990 and 2100                                   | Year of release (optional)              |
| `listens_number` | `INT`         | `DEFAULT 0`, `CHECK (listens_number >= 0)`                      | Number of listens                       |
| `date_of_add`    | `DATE`        | `DEFAULT (CURRENT_DATE)`                                        | Date the track was added                |
| `playlist_id`    | `INT`         | `NOT NULL`, `FOREIGN KEY` → `playlists(id)` `ON DELETE CASCADE` | Playlist the track belongs to           |

### Data type choices

- **`INT` + `AUTO_INCREMENT`** for identifiers: simple, fast, generated by MySQL.
- **`VARCHAR` + `CHECK ... IN (...)`** for `mood` and `privacy`: the list of allowed values is readable in the schema and easy to change with `ALTER TABLE`.
- **`INT` in seconds** for `duration`: easy to sum and average, and converted to minutes only when displayed.
- **`SMALLINT`** for `release_year`: a year fits comfortably (max 32767).
- **`TIMESTAMP`** for `created_at` (date and time of creation) and **`DATE`** for `date_of_add` (the day is enough).

---

## 📏 Business rules and constraints

| Product Owner rule                         | SQL translation                                                   |
| ------------------------------------------ | ----------------------------------------------------------------- |
| A playlist has a name and a creator        | `NOT NULL` on `name` and `creator_pseudo`                         |
| Mood is one of 5 values                    | `CHECK (mood IN ('study', 'gym', 'chill', 'road_trip', 'party'))` |
| Public or private, public by default       | `DEFAULT 'public'` + `CHECK (privacy IN ('public', 'private'))`   |
| Creation date is today by default          | `DEFAULT CURRENT_TIMESTAMP`                                       |
| A track has a title, an artist and a genre | `NOT NULL` on `title`, `artist`, `genre`                          |
| Duration is mandatory and greater than 0   | `NOT NULL` + `CHECK (duration > 0)`                               |
| Listens start at 0 and are never negative  | `DEFAULT 0` + `CHECK (listens_number >= 0)`                       |
| Date added is today by default             | `DEFAULT (CURRENT_DATE)`                                          |
| A track always belongs to a playlist       | `playlist_id INT NOT NULL` + `FOREIGN KEY`                        |
| A track is deleted with its playlist       | `ON DELETE CASCADE`                                               |

> ℹ️ `CHECK` constraints are only enforced from **MySQL 8.0.16**. The `mysql:8` image is fine.

---

## ▶️ Running the scripts

Run the scripts **in this order**, on an empty `moodtape` database:

| #   | Script                   | Purpose                                     |
| --- | ------------------------ | ------------------------------------------- |
| 1   | `db/schema.sql`          | Creates the tables and all constraints      |
| 2   | `db/seed.sql`            | Inserts the playlists and tracks            |
| 3   | `db/crud.sql`            | Runs the INSERT, UPDATE and DELETE examples |
| 4   | `db/queries.sql`         | Runs the reading queries (levels 1 to 5)    |
| 5   | `db/bonus_jointures.sql` | Runs the JOIN queries                       |

### Run one script

```bash
docker exec -i moodtape-db sh -c 'mysql --table --default-character-set=utf8mb4 -u root -p"$MYSQL_ROOT_PASSWORD" moodtape' < db/schema.sql
```

How it works:

- `-i` (without `-t`) lets the file be sent to the container as input.
- `sh -c '... "$MYSQL_ROOT_PASSWORD" ...'` reads the password from the container's own environment variable, so you don't type it and it doesn't end up in your shell history.
- `--table` keeps the readable table format for query results.
- `--default-character-set=utf8mb4` keeps accents correct (Raï, Chaâbi, Électro).

### Reset and run everything

```bash
# 1. Drop and recreate an empty database
docker exec -i moodtape-db sh -c 'mysql -u root -p"$MYSQL_ROOT_PASSWORD" -e "DROP DATABASE IF EXISTS moodtape; CREATE DATABASE moodtape;"'

# 2. Run all scripts in order, stop at the first error
for script in schema seed crud queries bonus_jointures; do
  echo ">>> $script.sql"
  docker exec -i moodtape-db sh -c 'mysql --table --default-character-set=utf8mb4 -u root -p"$MYSQL_ROOT_PASSWORD" moodtape' < "db/$script.sql" || break
done
```

### Check the structure

```sql
USE moodtape;
SHOW TABLES;
DESCRIBE playlists;
DESCRIBE tracks;
```

---

## 📜 Script contents

### `db/schema.sql`

Creates `playlists`, then `tracks` (the foreign key needs `playlists` to exist first), with every constraint listed above.

### `db/seed.sql`

| Requirement               | What the data contains                   |
| ------------------------- | ---------------------------------------- |
| At least 5 playlists      | 6 playlists, covering all 5 moods        |
| One private playlist      | Yes (`Iron Session`, `Friday Night`)     |
| One empty playlist        | Yes (`Rainy Mornings`, no tracks)        |
| At least 20 tracks        | 20 tracks, 4 per filled playlist         |
| At least 8 artists        | 10 invented artists                      |
| At least 5 genres         | 7 genres                                 |
| Added over several months | `date_of_add` from June to December 2026 |

All titles and artists are fictional. Some values use the `DEFAULT` keyword (listens, date added) to show the defaults working.

### `db/crud.sql`

Each `UPDATE` and `DELETE` has a `WHERE` clause and is **preceded by a `SELECT`** that shows which row will be affected.

```sql
-- CREATE: a creator adds a track to their playlist
INSERT INTO tracks (title, artist, genre, duration, release_year, playlist_id)
VALUES ('Grey Window', 'Mellow Fox', 'lofi', 190, 2026, 1);

-- READ: check the track before updating it
SELECT id, title, listens_number FROM tracks WHERE id = 3;

-- UPDATE: a user listens to the track, listens increase by 1
UPDATE tracks SET listens_number = listens_number + 1 WHERE id = 3;

-- READ: check the track before deleting it
SELECT id, title, playlist_id FROM tracks WHERE id = 21;

-- DELETE: the creator removes the track from the playlist
DELETE FROM tracks WHERE id = 21;
```

### `db/queries.sql` and `db/bonus_jointures.sql`

A comment precedes every query. See the catalogue below.

---

## 🔎 Query catalogue

| Level                 | Goal                                                                                                                        | SQL concepts                                 |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------- |
| **1. Read**           | Whole catalogue, title and artist, playlists with mood, distinct genres                                                     | `SELECT`, `DISTINCT`                         |
| **2. Filter**         | Rap tracks, one artist, over 4 minutes, 2020–2024, titles containing "nuit", Raï + Gnaoua + Chaâbi, private study playlists | `WHERE`, `AND`, `BETWEEN`, `LIKE`, `IN`      |
| **3. Sort and limit** | Newest first, Top 5 listened, 3 shortest, by genre then title, 10 latest added                                              | `ORDER BY`, `LIMIT`                          |
| **4. Calculate**      | Total tracks, average duration, longest and shortest, total listens, total duration, tracks in playlist 1                   | `COUNT`, `AVG`, `ROUND`, `MAX`, `MIN`, `SUM` |
| **5. Group**          | Tracks per genre, listens per artist, genres with 3+ tracks, tracks per playlist, playlists with 5+ tracks                  | `GROUP BY`, `HAVING`                         |
| **Bonus**             | Tracks with playlist name and mood, duration per playlist, empty playlists, tracks per mood                                 | `INNER JOIN`, `LEFT JOIN`                    |

### Highlighted queries

```sql
-- Top 5 most listened tracks
SELECT *
FROM tracks
ORDER BY listens_number DESC
LIMIT 5;
```

```sql
-- Average duration in seconds, then in rounded minutes
SELECT
    AVG(duration) AS average_in_seconds,
    ROUND(AVG(duration) / 60) AS average_in_minutes
FROM tracks;
```

```sql
-- Listens per artist, most listened first
SELECT artist, SUM(listens_number) AS total_listens
FROM tracks
GROUP BY artist
ORDER BY total_listens DESC;
```

```sql
-- Genres with at least 3 tracks
SELECT genre, COUNT(*) AS tracks_count
FROM tracks
GROUP BY genre
HAVING COUNT(*) >= 3;
```

```sql
-- Total duration of each playlist, with its name
SELECT p.name, SUM(t.duration) AS total_duration_seconds
FROM tracks t
INNER JOIN playlists p ON t.playlist_id = p.id
GROUP BY p.id, p.name;
```

```sql
-- Empty playlists
SELECT p.name
FROM playlists p
LEFT JOIN tracks t ON t.playlist_id = p.id
WHERE t.id IS NULL;
```

> 💡 **`WHERE` vs `HAVING`:** `WHERE` filters rows _before_ grouping, `HAVING` filters groups _after_ `GROUP BY`. That is why an aggregate such as `COUNT(*)` can only be used in `HAVING`.

---

## 📸 Screenshots

All screenshots are taken in the terminal and stored in [`captures/`](captures/). The INSERT, UPDATE and DELETE captures are in [`captures/crud/`](captures/crud/).

### Environment and schema

Creation of the database and the two tables, then the structure shown with `DESCRIBE`:

![Database and tables creation](captures/database_and_tables_creation.png)

Adjusting a column with `ALTER TABLE` (default value of `privacy`):

![ALTER TABLE on playlists](captures/alter_table_playlists.png)

### Level 2: Filter

![Tracks filtered by genre](captures/queries/select_tracks_by_genre.png)
![Playlists filtered by mood and privacy](captures/queries/select_playlists_by_mood_and_privacy.png)

### Level 3: Sort and limit

![Tracks sorted by release year](captures/queries/select_tracks_order_by_release_year.png)
![Top 5 most listened tracks](captures/queries/select_tracks_top_5_most_listened.png)
![The 3 shortest tracks](captures/queries/select_tracks_3_shortest.png)
![Tracks sorted by genre, then title](captures/queries/select_tracks_order_by_genre_title.png)
![The 10 most recently added tracks](captures/queries/select_tracks_10_most_recently_added.png)

### Level 4: Calculate

![Total number of tracks](captures/queries/select_count_tracks.png)
![Average duration in seconds and minutes](captures/queries/select_avg_duration_seconds_minutes.png)
![Longest and shortest durations](captures/queries/select_max_min_duration.png)
![Total number of listens](captures/queries/select_sum_listens.png)
![Total duration in minutes](captures/queries/select_total_duration_minutes.png)
![Number of tracks in playlist 1](captures/queries/select_count_tracks_playlist_1.png)

### Level 5: Group

![Number of tracks per genre](captures/queries/select_count_tracks_by_genre.png)
![Number of tracks per playlist](captures/queries/select_count_tracks_by_playlist.png)
![Playlists with at least 3 and at least 5 tracks](captures/queries/select_playlists_having_count.png)

### Bonus: Joins

![Tracks with the mood of their playlist](captures/bonus/select_tracks_mood_inner_join.png)
![Total duration of each playlist](captures/bonus/select_playlist_total_duration.png)
![Playlists without tracks](captures/bonus/select_playlists_without_tracks.png)
![Number of tracks per mood](captures/bonus/select_count_tracks_by_mood.png)

---

## 🔁 Bonus: a track in several playlists

In version 1, `tracks.playlist_id` forces a track into **one** playlist. In real life, the same song can live in a "Gym" playlist **and** a "Party" playlist. That is a **many-to-many (N:N)** relationship, which a relational database models with a **junction table**, here called `containment`.

![Bonus ERD: many-to-many](captures/erd/playlist_tracks_many_to_many_erd.png)

```mermaid
erDiagram
    playlists ||--o{ containment : has
    tracks ||--o{ containment : appears_in

    playlists {
        INT id PK
        VARCHAR(50) name
        VARCHAR(100) creator_pseudo
        VARCHAR(20) mood
        VARCHAR(20) privacy
        TIMESTAMP created_at
    }

    tracks {
        INT id PK
        VARCHAR(50) title
        VARCHAR(50) artist
        VARCHAR(50) genre
        INT duration
        SMALLINT release_year
        INT listens_number
        DATE date_of_add
    }

    containment {
        INT playlist_id PK, FK
        INT track_id PK, FK
    }
```

**What changes:**

- `tracks` **no longer has `playlist_id`**: a track exists on its own and is no longer tied to one playlist.
- A new table `containment` links playlists and tracks. Each row means "this track is in this playlist".
- Its **composite primary key** `(playlist_id, track_id)` prevents adding the same track twice to the same playlist.
- Both foreign keys use `ON DELETE CASCADE`. Deleting a playlist removes only its _links_, and the tracks stay available for other playlists. Deleting a track removes it from every playlist.
- Cardinality: one playlist has 0 to many rows in `containment`, and one track has 0 to many rows in `containment`. Together that gives **N:N** between `playlists` and `tracks`.

```sql
CREATE TABLE containment (
    playlist_id INT NOT NULL,
    track_id INT NOT NULL,
    PRIMARY KEY (playlist_id, track_id),
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE,
    FOREIGN KEY (track_id) REFERENCES tracks(id) ON DELETE CASCADE
);
```

> 💡 **Design note:** in this ERD, `date_of_add` stays on `tracks`, so it means "when the track entered the catalogue". If the team needs "when the track was added to _this_ playlist", the column would move to `containment`.

---

## 🧰 Command cheat sheet

### Docker

| Command                    | Description                                 |
| -------------------------- | ------------------------------------------- |
| `docker ps`                | List running containers                     |
| `docker ps -a`             | List all containers, including stopped ones |
| `docker start moodtape-db` | Start the container                         |
| `docker stop moodtape-db`  | Stop the container                          |
| `docker logs moodtape-db`  | Show the container logs                     |
| `docker rm -f moodtape-db` | Delete the container (data is lost)         |

### MySQL

| Command                     | Description                                          |
| --------------------------- | ---------------------------------------------------- |
| `SHOW DATABASES;`           | List databases                                       |
| `USE moodtape;`             | Select the database                                  |
| `SELECT DATABASE();`        | Show the current database                            |
| `SHOW TABLES;`              | List tables                                          |
| `DESCRIBE tracks;`          | Show a table's structure                             |
| `SHOW CREATE TABLE tracks;` | Show the full `CREATE TABLE` (with constraint names) |
| `exit`                      | Leave the MySQL shell                                |

---

## 🌿 Git workflow

At least one commit per day, using [Conventional Commits](https://www.conventionalcommits.org/):

```
feat(db): add playlists and tracks tables
feat(db): add seed data for 6 playlists and 20 tracks
feat(queries): add level 4 aggregate queries
fix(db): set cascade delete on tracks.playlist_id
docs(readme): add ERD and Docker commands
```

| Type       | Use                       |
| ---------- | ------------------------- |
| `feat`     | New table, data or query  |
| `fix`      | Correction of a mistake   |
| `refactor` | Renaming or restructuring |
| `docs`     | README, ERD, captures     |
| `chore`    | Tooling and housekeeping  |

---

## 🩺 Troubleshooting

| Problem                                                            | Cause and fix                                                                                                                     |
| ------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------- |
| `Column count doesn't match value count`                           | Each row in `VALUES` needs as many values as the listed columns. Use the `DEFAULT` keyword (no quotes) to use a column's default. |
| `Cannot add or update a child row: a foreign key constraint fails` | The `playlist_id` doesn't exist yet. Run the playlists part of `seed.sql` first.                                                  |
| `Check constraint ... is violated`                                 | A value breaks a rule (mood not in the list, `duration <= 0`, negative listens...).                                               |
| `Table ... already exists`                                         | Reset the database (see [Reset and run everything](#reset-and-run-everything)).                                                   |
| `Access denied for user 'root'`                                    | Wrong password. It is the `MYSQL_ROOT_PASSWORD` set in `docker run`.                                                              |
| `Can't connect to local MySQL server`                              | The container isn't running. Check with `docker ps`, then `docker start moodtape-db`.                                             |
| Accents are garbled (`RaÃ¯`)                                       | Add `--default-character-set=utf8mb4` to the `mysql` command.                                                                     |

---

## 👤 Author

**Mohamed Qaddoura**: Back-End Developer in training
Brief launched on 14/12/2026, delivered by 18/12/2026.

---

<p align="center">Made with 🎶 and a lot of <code>SELECT</code>s.</p>
