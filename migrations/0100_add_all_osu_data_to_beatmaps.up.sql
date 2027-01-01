-- What osu! says about each beatmap and we didn't save yet, exactly as it sends it, so that a beatmap's page doesn't
-- have to ask anyone. beatmaps-service writes it.
--
-- The columns are NULL until beatmaps-service has saved the beatmap again, or its backfill has. Then all of them but the
-- three that can really be missing can be NOT NULL.
ALTER TABLE beatmaps
    -- Such as "Time to [Exit]"
    ADD COLUMN difficulty_name VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    ADD COLUMN cs DOUBLE NULL,
    ADD COLUMN hp DOUBLE NULL,
    -- osu!'s star rating, without mods and in the beatmap's own mode
    ADD COLUMN stars DOUBLE NULL,
    -- bpm is this one rounded
    ADD COLUMN exact_bpm DOUBLE NULL,
    -- On osu!, unlike playcount and passcount
    ADD COLUMN bancho_playcount INT NULL,
    ADD COLUMN bancho_passcount INT NULL,
    -- osu!'s own number: -2 graveyard, -1 work in progress, 0 pending, 1 ranked, 2 approved, 3 qualified, 4 loved.
    -- bancho_ranked_status is the same in our numbers, which have no graveyard or work in progress
    ADD COLUMN bancho_api_status TINYINT NULL,

    -- The rest is about the beatmapset, and the same for all of its beatmaps.
    ADD COLUMN artist VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    ADD COLUMN title VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    -- In their own script, such as Japanese. If osu! doesn't have them, as for many old sets, they are NULL, or the same
    -- as the ones above, which is how osu!'s newer API and its mirrors send that
    ADD COLUMN artist_unicode VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    ADD COLUMN title_unicode VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    -- What the song is from, such as a game. Empty if the creator named nothing
    ADD COLUMN source VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    -- Separated by spaces
    ADD COLUMN tags TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    -- osu!'s numbers for them
    ADD COLUMN genre_id TINYINT NULL,
    ADD COLUMN language_id TINYINT NULL,
    ADD COLUMN has_video TINYINT(1) NULL,
    ADD COLUMN has_storyboard TINYINT(1) NULL,
    ADD COLUMN bancho_favourite_count INT NULL,
    -- In UTC
    ADD COLUMN bancho_submitted_at DATETIME NULL,
    ADD COLUMN bancho_updated_at DATETIME NULL,
    -- When it was ranked, approved, qualified or loved. NULL if it wasn't
    ADD COLUMN bancho_ranked_at DATETIME NULL,

    -- Whether all beatmaps that osu! has in this set are saved, with everything above
    ADD COLUMN is_set_complete TINYINT(1) NOT NULL DEFAULT 0,
    ALGORITHM=INSTANT;
