-- Changes beatmaps in every way that something changes them, and compares beatmapset_play_counts with them after each.
-- tests/test-migrations-apply.sh runs it. The procedure fails with the name of the step.
DELIMITER //
CREATE PROCEDURE check_play_counts(step VARCHAR(100), wanted_rows INT)
BEGIN
    DECLARE problem VARCHAR(128);
    DECLARE differences INT;
    WITH counted AS (
        SELECT mode, ranked = 5 AS is_loved, beatmapset_id, SUM(playcount) AS play_count, COUNT(*) AS beatmap_count
        FROM beatmaps
        WHERE ranked IN (2, 3, 5)
        GROUP BY mode, ranked = 5, beatmapset_id
    ),
    either AS (
        SELECT mode, is_loved, beatmapset_id, play_count, beatmap_count FROM counted
        UNION ALL
        SELECT mode, is_loved, beatmapset_id, play_count, beatmap_count FROM beatmapset_play_counts
    ),
    unmatched AS (
        SELECT 1 FROM either
        GROUP BY mode, is_loved, beatmapset_id, play_count, beatmap_count
        HAVING COUNT(*) <> 2
    )
    SELECT COUNT(*) INTO differences FROM unmatched;
    IF differences > 0 OR (SELECT COUNT(*) FROM beatmapset_play_counts) <> wanted_rows THEN
        SET problem = CONCAT('The play counts are wrong after: ', step);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = problem;
    END IF;
END//

CREATE PROCEDURE add_beatmap(id INT, set_id INT, in_mode INT, status INT, plays INT)
BEGIN
    REPLACE INTO beatmaps
        (beatmap_id, beatmapset_id, beatmap_md5, song_name, file_name, ar, od, mode, max_combo, hit_length,
        total_length, bpm, ranked, latest_update, ranked_status_freezed, playcount, passcount, rating,
        bancho_ranked_status, count_circles, count_spinners, count_sliders, bancho_creator_id,
        bancho_creator_name, difficulty_name, cs, hp, stars, exact_bpm, bancho_playcount, bancho_passcount,
        bancho_api_status, artist, title, source, tags, genre_id, language_id, has_video, has_storyboard,
        bancho_favourite_count, bancho_submitted_at, bancho_updated_at)
    VALUES (id, set_id, MD5(id), 'a', 'a', 9, 9, in_mode, 1, 1, 1, 180, status, 0, 0, plays, 0, 10, 0, 0, 0, 0, 0, 'a',
        'a', 4, 5, 1, 180, 0, 0, 0, 'a', 'a', '', '', 1, 1, 0, 0, 0, NOW(), NOW());
END//
DELIMITER ;

CALL add_beatmap(1, 10, 0, 2, 100);
CALL add_beatmap(2, 10, 0, 3, 20);
CALL add_beatmap(3, 10, 3, 2, 7);
CALL add_beatmap(4, 10, 0, 5, 3);
CALL add_beatmap(5, 11, 0, 0, 50);
CALL check_play_counts('adding a set with two modes and a loved beatmap, and an unranked set', 3);

UPDATE beatmaps SET passcount = passcount + 1, playcount = playcount + 1 WHERE beatmap_md5 = MD5(1);
UPDATE beatmaps SET passcount = passcount + 0, playcount = playcount + 1 WHERE beatmap_md5 = MD5(5);
CALL check_play_counts('playing a ranked and an unranked beatmap', 3);

UPDATE beatmaps SET rating = 5 WHERE beatmap_md5 = MD5(1);
CALL check_play_counts('rating a beatmap', 3);

UPDATE beatmaps SET ranked = 5, ranked_status_freezed = 1 WHERE beatmap_id = 1;
CALL check_play_counts('loving one of two ranked beatmaps', 3);
UPDATE beatmaps SET ranked = 5, ranked_status_freezed = 1 WHERE beatmap_id = 2;
CALL check_play_counts('loving the other one too', 2);
UPDATE beatmaps SET ranked = 2, ranked_status_freezed = 1 WHERE beatmapset_id = 10;
CALL check_play_counts('ranking a whole set', 2);
UPDATE beatmaps SET ranked = 0, ranked_status_freezed = 0, latest_update = 0 WHERE beatmapset_id = 10;
CALL check_play_counts('unranking a whole set', 0);
UPDATE beatmaps SET ranked = 2 WHERE beatmap_id IN (1, 2, 3, 4, 5);
CALL check_play_counts('ranking beatmaps of several sets at once', 3);

CALL add_beatmap(1, 10, 0, 2, 101);
CALL check_play_counts('replacing a beatmap with itself', 3);
CALL add_beatmap(1, 10, 0, 0, 0);
CALL check_play_counts('replacing a ranked beatmap with an unranked version', 3);
CALL add_beatmap(1, 12, 1, 2, 9);
CALL check_play_counts('replacing it with one of another set and mode', 4);

UPDATE beatmaps SET beatmapset_id = 11, mode = 2, playcount = 60 WHERE beatmap_id = 5;
CALL check_play_counts('changing the mode and the plays together', 4);
UPDATE beatmaps SET beatmapset_id = 13 WHERE beatmap_id = 5;
CALL check_play_counts('moving a beatmap to another set', 4);

START TRANSACTION;
UPDATE beatmaps SET playcount = playcount + 5 WHERE beatmap_id = 2;
DELETE FROM beatmaps WHERE beatmap_id = 5;
ROLLBACK;
CALL check_play_counts('taking changes back', 4);

DELETE FROM beatmaps WHERE beatmap_md5 = MD5(2);
CALL check_play_counts('deleting one of a set', 4);
DELETE FROM beatmaps;
CALL check_play_counts('deleting all', 0);

-- Before the table is filled, or if it's wrong, beatmaps can still be changed.
CALL add_beatmap(1, 10, 0, 2, 100);
CALL add_beatmap(2, 10, 0, 2, 100);
DELETE FROM beatmapset_play_counts;
UPDATE beatmaps SET playcount = playcount + 1 WHERE beatmap_id = 1;
CALL add_beatmap(3, 10, 0, 2, 5);
DELETE FROM beatmaps WHERE beatmap_id IN (1, 2);
DELETE FROM beatmaps;

DROP PROCEDURE check_play_counts;
DROP PROCEDURE add_beatmap;
