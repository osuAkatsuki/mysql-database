-- Players and plays for migration 0100, which moves user_stats.latest_pp_awarded to the latest pass of the last 60
-- days. tests/test-migrations-apply.sh runs this, then the migration, then check_recent_passes_activity, twice. The
-- procedure fails with the player and mode whose time is wrong.
SET @now = UNIX_TIMESTAMP();
SET @day = 24 * 60 * 60;
SET @long_ago = @now - 100 * @day;

-- 9001 to 9009 are public, 9010 is restricted
INSERT INTO users (id, username, username_safe, password_md5, email, register_datetime, privileges)
VALUES
    (9001, 'passes std', 'passes_std', '', 'passes-9001@example.com', 0, 3),
    (9002, 'passes all statuses', 'passes_all_statuses', '', 'passes-9002@example.com', 0, 3),
    (9003, 'only fails', 'only_fails', '', 'passes-9003@example.com', 0, 3),
    (9004, 'only unranked maps', 'only_unranked_maps', '', 'passes-9004@example.com', 0, 3),
    (9005, 'passes long ago', 'passes_long_ago', '', 'passes-9005@example.com', 0, 3),
    (9006, 'already newer', 'already_newer', '', 'passes-9006@example.com', 0, 3),
    (9007, 'passes relax', 'passes_relax', '', 'passes-9007@example.com', 0, 3),
    (9008, 'passes autopilot', 'passes_autopilot', '', 'passes-9008@example.com', 0, 3),
    (9009, 'no stats', 'no_stats', '', 'passes-9009@example.com', 0, 3),
    (9010, 'restricted', 'restricted', '', 'passes-9010@example.com', 0, 2);

-- One beatmap of each status: 0 pending, 2 ranked, 3 approved, 4 qualified, 5 loved
INSERT INTO beatmaps (
    beatmap_id, beatmapset_id, beatmap_md5, song_name, file_name, ar, od, mode, max_combo, hit_length, total_length,
    bpm, ranked, latest_update, ranked_status_freezed, playcount, passcount, rating, bancho_ranked_status,
    count_circles, count_spinners, count_sliders, bancho_creator_id, bancho_creator_name
)
VALUES
    (9100, 9100, 'pending0000000000000000000000000', 'pending', 'pending.osu', 9, 8, 0, 100, 60, 60, 180, 0, 0, 0, 0, 0, 10, 0, 50, 0, 50, 1, 'mapper'),
    (9102, 9102, 'ranked00000000000000000000000000', 'ranked', 'ranked.osu', 9, 8, 0, 100, 60, 60, 180, 2, 0, 0, 0, 0, 10, 1, 50, 0, 50, 1, 'mapper'),
    (9103, 9103, 'approved000000000000000000000000', 'approved', 'approved.osu', 9, 8, 0, 100, 60, 60, 180, 3, 0, 0, 0, 0, 10, 2, 50, 0, 50, 1, 'mapper'),
    (9104, 9104, 'qualified00000000000000000000000', 'qualified', 'qualified.osu', 9, 8, 0, 100, 60, 60, 180, 4, 0, 0, 0, 0, 10, 3, 50, 0, 50, 1, 'mapper'),
    (9105, 9105, 'loved000000000000000000000000000', 'loved', 'loved.osu', 9, 8, 0, 100, 60, 60, 180, 5, 0, 0, 0, 0, 10, 4, 50, 0, 50, 1, 'mapper');

-- completed: 0 quit, 1 failed, 2 passed, 3 best pass, 4 a pass that can't be the best because of its mods
INSERT INTO scores (beatmap_md5, userid, play_mode, completed, time)
VALUES
    -- 9001's latest pass is the one of 5 days ago; the plays after it failed or were quit
    ('ranked00000000000000000000000000', 9001, 0, 3, @now - 10 * @day),
    ('ranked00000000000000000000000000', 9001, 0, 2, @now - 5 * @day),
    ('ranked00000000000000000000000000', 9001, 0, 1, @now - 2 * @day),
    ('ranked00000000000000000000000000', 9001, 0, 0, @now - 1 * @day),
    -- Not a mode of scores, and it doesn't count for relax std either
    ('ranked00000000000000000000000000', 9001, 4, 3, @now - 1 * @day),
    -- 9002 passed an approved beatmap in taiko, a loved one in catch, and with unranked mods in mania
    ('approved000000000000000000000000', 9002, 1, 3, @now - 4 * @day),
    ('loved000000000000000000000000000', 9002, 2, 3, @now - 3 * @day),
    ('ranked00000000000000000000000000', 9002, 3, 4, @now - 2 * @day),
    ('ranked00000000000000000000000000', 9003, 0, 1, @now - 1 * @day),
    ('ranked00000000000000000000000000', 9003, 0, 0, @now - 1 * @day),
    ('qualified00000000000000000000000', 9004, 0, 3, @now - 1 * @day),
    ('pending0000000000000000000000000', 9004, 0, 3, @now - 1 * @day),
    ('ranked00000000000000000000000000', 9005, 0, 3, @now - 61 * @day),
    ('ranked00000000000000000000000000', 9006, 0, 3, @now - 5 * @day),
    ('ranked00000000000000000000000000', 9009, 0, 3, @now - 1 * @day),
    ('ranked00000000000000000000000000', 9010, 0, 3, @now - 1 * @day);

INSERT INTO scores_relax (beatmap_md5, userid, play_mode, completed, time)
VALUES
    ('ranked00000000000000000000000000', 9007, 0, 3, @now - 7 * @day),
    ('loved000000000000000000000000000', 9007, 1, 2, @now - 6 * @day),
    ('ranked00000000000000000000000000', 9007, 2, 1, @now - 1 * @day);

INSERT INTO scores_ap (beatmap_md5, userid, play_mode, completed, time)
VALUES
    ('approved000000000000000000000000', 9008, 0, 3, @now - 8 * @day);

CREATE TABLE expected_latest_pp_awarded (
    user_id INT NOT NULL,
    mode SMALLINT NOT NULL,
    latest_pp_awarded INT UNSIGNED NOT NULL,
    PRIMARY KEY (user_id, mode)
);

INSERT INTO user_stats (user_id, mode, latest_pp_awarded)
VALUES
    (9001, 0, @long_ago), (9001, 4, @long_ago), (9001, 8, @long_ago),
    (9002, 1, @long_ago), (9002, 2, @long_ago), (9002, 3, @long_ago),
    (9003, 0, @long_ago),
    (9004, 0, @long_ago),
    (9005, 0, @long_ago),
    (9006, 0, @now - 1 * @day),
    (9007, 0, @long_ago), (9007, 4, @long_ago), (9007, 5, @long_ago), (9007, 6, @long_ago),
    (9008, 0, @long_ago), (9008, 4, @long_ago), (9008, 8, @long_ago),
    (9010, 0, @long_ago);

INSERT INTO expected_latest_pp_awarded (user_id, mode, latest_pp_awarded)
VALUES
    (9001, 0, @now - 5 * @day), (9001, 4, @long_ago), (9001, 8, @long_ago),
    (9002, 1, @now - 4 * @day), (9002, 2, @now - 3 * @day), (9002, 3, @now - 2 * @day),
    (9003, 0, @long_ago),
    (9004, 0, @long_ago),
    (9005, 0, @long_ago),
    (9006, 0, @now - 1 * @day),
    (9007, 0, @long_ago), (9007, 4, @now - 7 * @day), (9007, 5, @now - 6 * @day), (9007, 6, @long_ago),
    (9008, 0, @long_ago), (9008, 4, @long_ago), (9008, 8, @now - 8 * @day),
    (9010, 0, @long_ago);

DELIMITER //
CREATE PROCEDURE check_recent_passes_activity()
BEGIN
    DECLARE problem VARCHAR(128);
    DECLARE wrong_user_id INT;
    DECLARE wrong_mode SMALLINT;
    SELECT e.user_id, e.mode INTO wrong_user_id, wrong_mode
    FROM expected_latest_pp_awarded e
    LEFT JOIN user_stats s ON s.user_id = e.user_id AND s.mode = e.mode
    WHERE NOT s.latest_pp_awarded <=> e.latest_pp_awarded
    LIMIT 1;
    IF wrong_user_id IS NOT NULL THEN
        SET problem = CONCAT('Wrong latest_pp_awarded of user ', wrong_user_id, ' in mode ', wrong_mode);
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = problem;
    END IF;
    IF (SELECT COUNT(*) FROM user_stats WHERE user_id = 9009) <> 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Created stats for a player who had none';
    END IF;
    IF @@SESSION.transaction_isolation <> 'REPEATABLE-READ' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Left the session in another isolation level';
    END IF;
END//
DELIMITER ;
