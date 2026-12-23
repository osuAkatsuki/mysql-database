-- For the website's search for beatmaps: what they give for a good play, how many players farm them, and what players on
-- osu! say they're like. All of it can be calculated or fetched again.

-- What a play without misses and with 98% accuracy gives on each ranked, approved or loved beatmap in its own mode.
-- performance-service writes it.
CREATE TABLE beatmap_pp (
    beatmap_id INT NOT NULL,
    -- beatmaps.mode
    mode TINYINT NOT NULL,
    -- 0 is vanilla, 1 relax and 2 autopilot
    playstyle TINYINT NOT NULL,
    -- 0 for none, or 16 (HR), 64 (DT) or 72 (HDDT)
    mods SMALLINT NOT NULL,
    -- NULL if it gives none because it's loved, or if it couldn't be calculated
    pp FLOAT NULL,
    -- With the mods. NULL if they couldn't be calculated
    stars FLOAT NULL,
    -- How many of the active players who are looked at have it among their 50 best plays with these mods, and as a share
    -- of these players
    best_plays INT NOT NULL,
    popularity FLOAT NOT NULL,
    -- Whether these are the mods that most of them play it with. Without any such play, that's none.
    is_usual TINYINT(1) NOT NULL,
    PRIMARY KEY (beatmap_id, playstyle, mods),
    KEY beatmap_pp_idx_usual (mode, playstyle, is_usual, best_plays, pp, popularity, stars),
    -- MySQL also takes this one for the usual mods at times, which is slow without is_usual.
    KEY beatmap_pp_idx_mods (mode, playstyle, mods, best_plays, pp, popularity, stars, is_usual)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- What the rows of a beatmap in beatmap_pp were calculated from, to only calculate them again when that changes.
CREATE TABLE beatmap_pp_calculations (
    beatmap_id INT NOT NULL,
    -- beatmaps.beatmap_md5 and beatmaps.ranked as they were
    beatmap_md5 CHAR(32) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
    ranked TINYINT NOT NULL,
    -- performance-service counts it up when its formulas change
    formula_version SMALLINT NOT NULL,
    -- In UTC, if there was no file of this version to calculate them from. NULL if there was one.
    try_again_at DATETIME NULL,
    PRIMARY KEY (beatmap_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- The tags that players on osu! can vote for on a beatmap. beatmaps-service writes both tables.
CREATE TABLE osu_tags (
    -- osu!'s
    id INT NOT NULL,
    -- Starts with a group, as in "skillset/tech". Some modes have their own tag with the same name.
    name VARCHAR(100) NOT NULL,
    description VARCHAR(1000) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE beatmap_tags (
    beatmap_id INT NOT NULL,
    tag_id INT NOT NULL,
    votes INT NOT NULL,
    -- How well it describes the beatmap, to sort by: the votes, times their share of those for its most voted tag
    strength FLOAT NOT NULL,
    PRIMARY KEY (beatmap_id, tag_id),
    KEY beatmap_tags_idx_tag (tag_id, votes, strength)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
