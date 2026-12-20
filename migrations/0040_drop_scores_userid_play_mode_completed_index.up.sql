-- Drop the (userid, play_mode, completed) index, which 0039 made invisible.
-- scores_idx_userid_play_mode_completed_pp from 0036 starts with the same
-- columns and serves every query this one did.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index is dropped, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.

ALTER TABLE scores
    DROP INDEX scores_idx_userid_play_mode_completed,
    ALGORITHM=INPLACE, LOCK=NONE;
