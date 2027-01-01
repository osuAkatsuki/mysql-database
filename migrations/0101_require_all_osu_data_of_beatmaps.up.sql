-- beatmaps-service saves these with every beatmap, so one without them is a mistake. This fails, and changes nothing, if
-- there still is one: run beatmaps-service's backfill first, and see to the beatmaps that it can't complete, such as those
-- that osu! no longer has but that were played here.
--
-- ALGORITHM=INPLACE, LOCK=NONE copies the table, which takes minutes, while it stays readable and writable.
ALTER TABLE beatmaps
    MODIFY COLUMN difficulty_name VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
    MODIFY COLUMN cs DOUBLE NOT NULL,
    MODIFY COLUMN hp DOUBLE NOT NULL,
    MODIFY COLUMN stars DOUBLE NOT NULL,
    MODIFY COLUMN exact_bpm DOUBLE NOT NULL,
    MODIFY COLUMN bancho_playcount INT NOT NULL,
    MODIFY COLUMN bancho_passcount INT NOT NULL,
    MODIFY COLUMN bancho_api_status TINYINT NOT NULL,
    MODIFY COLUMN artist VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
    MODIFY COLUMN title VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
    MODIFY COLUMN source VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
    MODIFY COLUMN tags TEXT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
    MODIFY COLUMN genre_id TINYINT NOT NULL,
    MODIFY COLUMN language_id TINYINT NOT NULL,
    MODIFY COLUMN has_video TINYINT(1) NOT NULL,
    MODIFY COLUMN has_storyboard TINYINT(1) NOT NULL,
    MODIFY COLUMN bancho_favourite_count INT NOT NULL,
    MODIFY COLUMN bancho_submitted_at DATETIME NOT NULL,
    MODIFY COLUMN bancho_updated_at DATETIME NOT NULL,
    ALGORITHM=INPLACE, LOCK=NONE;
