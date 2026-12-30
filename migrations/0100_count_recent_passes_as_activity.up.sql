-- Players are on the global and country leaderboards of a mode for 60 days after user_stats.latest_pp_awarded. Score
-- submission moves it with every pass on a ranked, approved or loved beatmap. This moves it to the latest such pass of
-- the last 60 days, for the public players whose time is older, so that passes from before score submission did so
-- count too. It never moves a time back, so running it again is harmless.
--
-- The scores tables are written to with every submission. Under READ COMMITTED, reading them takes no locks, so
-- collecting the passes doesn't hold up score submission. They're collected into a temporary table first, as an
-- UPDATE locks the rows of every table that it joins. The UPDATE at the end only joins user_stats to that table.
SET @isolation_level_before_0100 = @@SESSION.transaction_isolation;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

CREATE TEMPORARY TABLE latest_passes (
    user_id INT NOT NULL,
    -- user_stats.mode
    mode SMALLINT NOT NULL,
    -- Unix seconds, like user_stats.latest_pp_awarded
    time INT NOT NULL,
    PRIMARY KEY (user_id, mode)
);

SET @passes_since_0100 = UNIX_TIMESTAMP() - 60 * 24 * 60 * 60;

-- completed: 2 is a pass, 3 the best pass, 4 a pass that can't be the best because of its mods. 0 and 1 are quit and
-- failed plays. beatmaps.ranked: 2 is ranked, 3 approved, 5 loved, and not 4, which is qualified. privileges & 1 is
-- public. The mode of user_stats is play_mode, plus 4 for relax and 8 for autopilot, so a play_mode outside of 0 to 3
-- would be another mode's.
INSERT INTO latest_passes (user_id, mode, time)
SELECT s.userid, s.play_mode, MAX(s.time)
FROM scores s
JOIN beatmaps b ON b.beatmap_md5 = s.beatmap_md5
JOIN users u ON u.id = s.userid
WHERE s.completed IN (2, 3, 4) AND s.time > @passes_since_0100 AND b.ranked IN (2, 3, 5) AND u.privileges & 1
    AND s.play_mode BETWEEN 0 AND 3
GROUP BY s.userid, s.play_mode;

INSERT INTO latest_passes (user_id, mode, time)
SELECT s.userid, s.play_mode + 4, MAX(s.time)
FROM scores_relax s
JOIN beatmaps b ON b.beatmap_md5 = s.beatmap_md5
JOIN users u ON u.id = s.userid
WHERE s.completed IN (2, 3, 4) AND s.time > @passes_since_0100 AND b.ranked IN (2, 3, 5) AND u.privileges & 1
    AND s.play_mode BETWEEN 0 AND 3
GROUP BY s.userid, s.play_mode;

INSERT INTO latest_passes (user_id, mode, time)
SELECT s.userid, s.play_mode + 8, MAX(s.time)
FROM scores_ap s
JOIN beatmaps b ON b.beatmap_md5 = s.beatmap_md5
JOIN users u ON u.id = s.userid
WHERE s.completed IN (2, 3, 4) AND s.time > @passes_since_0100 AND b.ranked IN (2, 3, 5) AND u.privileges & 1
    AND s.play_mode BETWEEN 0 AND 3
GROUP BY s.userid, s.play_mode;

UPDATE user_stats
JOIN latest_passes p ON p.user_id = user_stats.user_id AND p.mode = user_stats.mode
SET user_stats.latest_pp_awarded = p.time
WHERE p.time > user_stats.latest_pp_awarded;

DROP TEMPORARY TABLE latest_passes;

-- The migrations after this one run in the same session.
SET SESSION transaction_isolation = @isolation_level_before_0100;
SET @isolation_level_before_0100 = NULL, @passes_since_0100 = NULL;
