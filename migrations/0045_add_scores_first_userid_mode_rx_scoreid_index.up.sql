-- Add a composite index for a player's first places in one mode, newest first.
-- The profile counts and lists them with:
--   WHERE userid = ? AND mode = ? AND rx = ?
--   WHERE userid = ? AND mode = ? AND rx = ? ORDER BY scoreid DESC LIMIT n
-- With this index MySQL counts a player's first places within the index, and
-- reads only the page it needs, instead of scanning every player's first places.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.

ALTER TABLE scores_first
    ADD INDEX scores_first_idx_userid_mode_rx_scoreid (userid, mode, rx, scoreid),
    ALGORITHM=INPLACE, LOCK=NONE;
