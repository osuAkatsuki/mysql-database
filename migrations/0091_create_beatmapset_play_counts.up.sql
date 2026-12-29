-- How often each beatmapset was played, for the website's search: it reads the sets in the order of newest or most
-- played, and stops after a page of those that fit. Sorting all of them for every search took most of a second.
--
-- A set has a row for each mode that it has ranked, approved or loved beatmaps in, and one more if some of these are
-- loved and others aren't.
--
-- The triggers below keep it the same as beatmaps, whoever writes to that, also by hand. It starts empty, and until
-- performance-service's repair_play_counts filled it, it only has what changed since. That also corrects it if it ever
-- differs, such as after a restore from a backup, which copies the tables one after the other.
CREATE TABLE beatmapset_play_counts (
    -- beatmaps.mode
    mode TINYINT NOT NULL,
    -- Whether it's of the loved beatmaps (beatmaps.ranked is 5) or of the ranked and approved ones (2 and 3)
    is_loved TINYINT(1) NOT NULL,
    beatmapset_id INT NOT NULL,
    -- The sum of their beatmaps.playcount
    play_count INT NOT NULL,
    -- How many they are. The row is deleted with the last one.
    beatmap_count INT NOT NULL,
    PRIMARY KEY (mode, is_loved, beatmapset_id),
    KEY beatmapset_play_counts_idx_plays (mode, is_loved, play_count, beatmapset_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- The triggers run with the rights of the user that creates them here. If that user is deleted, or can't write to both
-- tables any more, then every write to beatmaps fails.
--
-- Creating a trigger needs beatmaps to itself for a moment. See 0081 for the timeout, and what to do if it runs out;
-- here, the table and the triggers that were already created have to be dropped too.
SET SESSION lock_wait_timeout = 10;

CREATE TRIGGER beatmaps_after_insert AFTER INSERT ON beatmaps FOR EACH ROW
BEGIN
    IF NEW.ranked IN (2, 3, 5) THEN
        INSERT INTO beatmapset_play_counts (mode, is_loved, beatmapset_id, play_count, beatmap_count)
        VALUES (NEW.mode, NEW.ranked = 5, NEW.beatmapset_id, NEW.playcount, 1) AS added
        ON DUPLICATE KEY UPDATE
            play_count = beatmapset_play_counts.play_count + added.play_count,
            beatmap_count = beatmapset_play_counts.beatmap_count + 1;
    END IF;
END;

-- REPLACE INTO deletes the old row and inserts the new one, so it runs this one and the one above.
CREATE TRIGGER beatmaps_after_delete AFTER DELETE ON beatmaps FOR EACH ROW
BEGIN
    IF OLD.ranked IN (2, 3, 5) THEN
        UPDATE beatmapset_play_counts
        SET play_count = play_count - OLD.playcount, beatmap_count = beatmap_count - 1
        WHERE mode = OLD.mode AND is_loved = (OLD.ranked = 5) AND beatmapset_id = OLD.beatmapset_id;

        DELETE FROM beatmapset_play_counts
        WHERE mode = OLD.mode AND is_loved = (OLD.ranked = 5) AND beatmapset_id = OLD.beatmapset_id
            AND beatmap_count <= 0;
    END IF;
END;

CREATE TRIGGER beatmaps_after_update AFTER UPDATE ON beatmaps FOR EACH ROW
BEGIN
    IF OLD.ranked IN (2, 3, 5) AND NEW.ranked IN (2, 3, 5) AND (OLD.ranked = 5) = (NEW.ranked = 5)
        AND OLD.mode = NEW.mode AND OLD.beatmapset_id = NEW.beatmapset_id
    THEN
        -- Nearly every update is this one: somebody played it, or beatmaps-service refreshed it.
        IF OLD.playcount <> NEW.playcount THEN
            UPDATE beatmapset_play_counts
            SET play_count = play_count + NEW.playcount - OLD.playcount
            WHERE mode = NEW.mode AND is_loved = (NEW.ranked = 5) AND beatmapset_id = NEW.beatmapset_id;
        END IF;
    ELSE
        IF OLD.ranked IN (2, 3, 5) THEN
            UPDATE beatmapset_play_counts
            SET play_count = play_count - OLD.playcount, beatmap_count = beatmap_count - 1
            WHERE mode = OLD.mode AND is_loved = (OLD.ranked = 5) AND beatmapset_id = OLD.beatmapset_id;

            DELETE FROM beatmapset_play_counts
            WHERE mode = OLD.mode AND is_loved = (OLD.ranked = 5) AND beatmapset_id = OLD.beatmapset_id
                AND beatmap_count <= 0;
        END IF;
        IF NEW.ranked IN (2, 3, 5) THEN
            INSERT INTO beatmapset_play_counts (mode, is_loved, beatmapset_id, play_count, beatmap_count)
            VALUES (NEW.mode, NEW.ranked = 5, NEW.beatmapset_id, NEW.playcount, 1) AS added
            ON DUPLICATE KEY UPDATE
                play_count = beatmapset_play_counts.play_count + added.play_count,
                beatmap_count = beatmapset_play_counts.beatmap_count + 1;
        END IF;
    END IF;
END;
