-- Who gave a beatmap another ranked status on Akatsuki, and when. One row per difficulty and change.
-- beatmaps.ranked is the status that a beatmap has now, and this is how it came to be.
-- A change with a higher id is a later one, also if its time isn't known. The first 100,000 ids are for the changes from
-- before this table.
CREATE TABLE beatmap_status_changes (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    beatmap_id INT NOT NULL,
    user_id INT NOT NULL,
    -- The values of beatmaps.ranked. NULL if it isn't known what the status was before.
    previous_status TINYINT NULL,
    status TINYINT NOT NULL,
    -- NULL for changes from before their time was recorded.
    created_at DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY beatmap_status_changes_user_id (user_id),
    KEY beatmap_status_changes_beatmap_id (beatmap_id)
) ENGINE=InnoDB AUTO_INCREMENT=100001 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
