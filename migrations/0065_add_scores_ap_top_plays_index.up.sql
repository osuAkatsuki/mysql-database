-- What 0063 does for scores_relax, for scores_ap.
-- It takes about 40 MB, going by the other indexes of the table.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index is built, and fails at once if that weren't
-- possible. The ALTER still needs the table to itself for a moment, so it gives up after 10 seconds of waiting.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_ap
    ADD INDEX scores_ap_idx_top_plays (play_mode, completed, mods, pp, userid),
    ALGORITHM=INPLACE, LOCK=NONE;
