-- Plays that were probably made on a touchscreen, although osu! didn't give them the TD mod. nachalo-konca writes them. A
-- row changes nothing about its score.
CREATE TABLE touch_detections (
    -- 0 is vanilla (scores) and 1 relax (scores_relax). Each table has its own score ids.
    playstyle TINYINT NOT NULL,
    score_id INT NOT NULL,
    -- nachalo-konca counts it up when it changes how it detects touch, so that older rows can be told apart
    rule_version SMALLINT NOT NULL,
    -- How many signs of touch the play has. What a sign is depends on rule_version.
    signs INT NOT NULL,
    -- In UTC
    detected_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    PRIMARY KEY (playstyle, score_id),
    CONSTRAINT touch_detections_playstyle CHECK (playstyle IN (0, 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Players who staff confirmed play on a touchscreen. Others may too, without anyone having confirmed it. This is about
-- the player and not about any play: these players can also play with a mouse.
CREATE TABLE touch_players (
    user_id INT NOT NULL,
    -- The staff member
    confirmed_by INT NOT NULL,
    -- In UTC
    confirmed_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    PRIMARY KEY (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
