-- Add a covering index for beatmap leaderboards.
-- score-service-rs ranks every player's best score on a beatmap with:
--   WHERE beatmap_md5 = ? AND play_mode = ? AND completed {= 3 | IN (2, 3)} [AND mods = ?]
--   ROW_NUMBER() OVER (PARTITION BY userid ORDER BY {pp | score} DESC, time ASC)
-- With every column that ranking reads in the index, MySQL ranks from the index alone and
-- reads full rows only for the page it returns. Before, it read every candidate row from the
-- table, which takes seconds for a popular beatmap whose rows aren't in memory.
-- The index starts with (beatmap_md5, play_mode, completed, userid), so it also serves
-- every query that the shorter beatmap indexes on this table serve.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.
-- The ALTER still needs the table to itself for a moment as it starts and as it finishes, and
-- while it waits for that, every new query on the table waits behind it. A long transaction on
-- the table would stall leaderboards and score submission, so the ALTER gives up after 10 seconds
-- of waiting. Giving up changes nothing; golang-migrate then marks this version dirty, and the
-- deploy can be retried after forcing the version back to the previous one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    ADD INDEX scores_relax_idx_leaderboard (beatmap_md5, play_mode, completed, userid, mods, pp, score, time),
    ALGORITHM=INPLACE, LOCK=NONE;
