-- akatsuki-api finds beatmaps with the indexes of 0092 instead. It must do that when this runs, or its search reads the
-- whole table.
--
-- ALGORITHM=INPLACE, LOCK=NONE only changes the table's definition. The ALTER still needs the table to itself for a
-- moment, and every new query waits behind it, so it gives up after 10 seconds of waiting. Then nothing has changed.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmap_pp
    DROP INDEX beatmap_pp_idx_usual,
    DROP INDEX beatmap_pp_idx_mods,
    ALGORITHM=INPLACE, LOCK=NONE;
