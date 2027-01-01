-- beatmaps-service's backfill has saved these for every beatmap, and the service saves them with every new one, so a
-- beatmap without them is a mistake. This fails, and changes nothing, if there still is one.
--
-- ALGORITHM=INPLACE, LOCK=NONE copies the table, which takes minutes, while it stays readable and writable.
ALTER TABLE beatmaps
    MODIFY COLUMN difficulty_name VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
    MODIFY COLUMN cs DOUBLE NOT NULL,
    MODIFY COLUMN hp DOUBLE NOT NULL,
    MODIFY COLUMN stars DOUBLE NOT NULL,
    MODIFY COLUMN exact_bpm DOUBLE NOT NULL,
    MODIFY COLUMN osu_play_count INT NOT NULL,
    MODIFY COLUMN osu_pass_count INT NOT NULL,
    ALGORITHM=INPLACE, LOCK=NONE;
