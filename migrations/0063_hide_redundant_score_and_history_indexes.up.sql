-- Hide the indexes of the score tables and of the profile history that nothing needs anymore.
-- - score and mods: no query filters or sorts by them alone.
-- - userid and user_id: other indexes, and the primary key of the history, start with the same column.
-- - scores_idx_userid_playmode_id_desc: InnoDB adds the id to the end of every index, so
--   scores_idx_userid_play_mode has the same columns and can be read backwards.
-- An invisible index is still maintained on writes, so making it VISIBLE again restores the
-- previous query plans at once.
-- Without userid, MySQL would sort all scores of a player to list the last ones. akatsuki-api
-- uses FORCE INDEX (scores_idx_userid_play_mode) for that, so that index has to stay.
-- Each ALTER needs the table to itself for a moment, and while it waits for that, every new
-- query on the table waits behind it, so it gives up after 10 seconds of waiting. Giving up
-- leaves that table's indexes visible; golang-migrate then marks this version dirty, and the
-- deploy can be retried after forcing the version back to the previous one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    ALTER INDEX score INVISIBLE,
    ALTER INDEX mods INVISIBLE,
    ALTER INDEX userid INVISIBLE;
ALTER TABLE scores
    ALTER INDEX score INVISIBLE,
    ALTER INDEX mods INVISIBLE,
    ALTER INDEX userid INVISIBLE,
    ALTER INDEX scores_idx_userid_playmode_id_desc INVISIBLE;
ALTER TABLE user_profile_history
    ALTER INDEX user_id INVISIBLE;
