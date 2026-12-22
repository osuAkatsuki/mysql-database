-- Drop the indexes of scores that 0063 made invisible.
-- No query filters or sorts by score or mods alone, and other indexes start with userid.
-- scores_idx_userid_play_mode has the same columns as scores_idx_userid_playmode_id_desc, as
-- InnoDB adds the id to the end of every index.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the indexes are dropped, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every
-- new query on the table waits behind it, so it gives up after 10 seconds of waiting. Giving up
-- changes nothing; golang-migrate then marks this version dirty, and the deploy can be retried
-- after forcing the version back to the previous one.
-- One ALTER per migration: when it fails, the migration has changed nothing.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores
    DROP INDEX score,
    DROP INDEX mods,
    DROP INDEX userid,
    DROP INDEX scores_idx_userid_playmode_id_desc,
    ALGORITHM=INPLACE, LOCK=NONE;
