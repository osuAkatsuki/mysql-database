-- What osu! says about each beatmapset, exactly as it sends it, so that a beatmap's page doesn't have to ask anyone.
-- beatmaps-service writes it.
--
-- A set only has a row once all of its beatmaps are in beatmaps with theirs, so whoever finds one has the whole set.
-- When it was last compared with osu! is in beatmaps.latest_update.
CREATE TABLE beatmapsets (
    beatmapset_id INT NOT NULL,
    artist VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL,
    -- In their own script, such as Japanese. If osu! doesn't have them, as for many old sets, they are NULL, or the same
    -- as the ones above, which is how osu!'s newer API and its mirrors send that
    artist_unicode VARCHAR(255) NULL,
    title_unicode VARCHAR(255) NULL,
    creator_id INT NOT NULL,
    creator_name VARCHAR(255) NOT NULL,
    -- What the song is from, such as a game. Empty if the creator named nothing
    source VARCHAR(255) NOT NULL,
    -- Separated by spaces
    tags TEXT NOT NULL,
    -- osu!'s numbers for them
    genre_id TINYINT NOT NULL,
    language_id TINYINT NOT NULL,
    has_video TINYINT(1) NOT NULL,
    has_storyboard TINYINT(1) NOT NULL,
    favourite_count INT NOT NULL,
    -- osu!'s number: -2 graveyard, -1 work in progress, 0 pending, 1 ranked, 2 approved, 3 qualified, 4 loved. That's
    -- not ours, which are in beatmaps.ranked
    osu_status TINYINT NOT NULL,
    -- In UTC
    submitted_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    -- When it was ranked, approved, qualified or loved. NULL if it wasn't
    ranked_at DATETIME NULL,
    PRIMARY KEY (beatmapset_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
