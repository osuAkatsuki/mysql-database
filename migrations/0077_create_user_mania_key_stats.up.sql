-- What a player's plays on ranked 4K and 7K mania maps are worth, for a leaderboard of each. Like on the official
-- servers, maps of other modes that were converted to mania count towards neither. Who has no such play has no row.
CREATE TABLE user_mania_key_stats (
    user_id INT NOT NULL,
    -- beatmaps.key_count
    key_count TINYINT UNSIGNED NOT NULL,
    -- Weighted like user_stats.pp and user_stats.avg_accuracy
    pp INT UNSIGNED NOT NULL,
    avg_accuracy DOUBLE NOT NULL,
    -- When a play with this many keys last raised pp. The leaderboards leave out who hasn't gained any for 60 days.
    latest_pp_awarded INT UNSIGNED NOT NULL,
    PRIMARY KEY (user_id, key_count),
    KEY user_mania_key_stats_idx_key_count_pp (key_count, pp),
    CONSTRAINT user_mania_key_stats_key_count CHECK (key_count IN (4, 7))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
