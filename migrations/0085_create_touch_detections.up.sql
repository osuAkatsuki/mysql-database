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

-- What staff decided about whether a player plays on a touchscreen. Whoever they haven't decided about has no row.
CREATE TABLE touch_player_decisions (
    user_id INT NOT NULL,
    is_touch_player TINYINT(1) NOT NULL,
    -- The staff member
    decided_by INT NOT NULL,
    -- In UTC
    decided_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    PRIMARY KEY (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
