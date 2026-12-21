-- Drop the beatmap indexes that 0054 made invisible.
-- scores_relax_idx_leaderboard from 0050-0052, (beatmap_md5, play_mode, completed, userid, mods, pp,
-- score, time), starts with the columns of all three and serves every query they did.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the indexes are dropped, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every
-- new query on the table waits behind it, so it gives up after 10 seconds of waiting. Giving up
-- changes nothing; golang-migrate then marks this version dirty, and the deploy can be retried
-- after forcing the version back to the previous one.
-- One ALTER per migration: when it fails, the migration has changed nothing.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    DROP INDEX beatmap_md5,
    DROP INDEX scores_relax_idx_beatmap_md_play_mode_completed,
    DROP INDEX scores_relax_idx_beatmap_play_mo_complet_userid,
    ALGORITHM=INPLACE, LOCK=NONE;
