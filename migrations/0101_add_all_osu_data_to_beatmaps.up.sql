-- What osu! says about each beatmap and we didn't save yet, exactly as it sends it.
-- They are NULL until beatmaps-service has saved the beatmap again, or its backfill has. Then they can be NOT NULL.

ALTER TABLE beatmaps
    -- Such as "Time to [Exit]". The artist and the title are in beatmapsets
    ADD COLUMN difficulty_name VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NULL,
    ADD COLUMN cs DOUBLE NULL,
    ADD COLUMN hp DOUBLE NULL,
    -- osu!'s star rating, without mods and in the beatmap's own mode
    ADD COLUMN stars DOUBLE NULL,
    -- bpm is this one rounded
    ADD COLUMN exact_bpm DOUBLE NULL,
    -- On osu!, unlike playcount and passcount
    ADD COLUMN osu_play_count INT NULL,
    ADD COLUMN osu_pass_count INT NULL,
    ALGORITHM=INSTANT;
