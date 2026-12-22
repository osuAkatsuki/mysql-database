-- Let the best plays of a mode be read by their mods, such as the 50 best with HDDT. The index has them in the order
-- of their pp, and the player, so that the plays of restricted players are skipped without reading them.
-- Without it, MySQL goes through all plays with more pp, whatever their mods.
-- It takes about 1.4 GB, going by the other indexes of the table.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index is built, and fails at once if that weren't
-- possible. The ALTER still needs the table to itself for a moment, so it gives up after 10 seconds of waiting.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    ADD INDEX scores_relax_idx_top_plays (play_mode, completed, mods, pp, userid),
    ALGORITHM=INPLACE, LOCK=NONE;
