-- beatmap_pp has the star rating of each ranked, approved and loved beatmap, for each playstyle and mods. That's all the
-- beatmap search needs, so nothing reads this column.
--
-- beatmaps-service must no longer write it when this runs, or it can't save any beatmaps.
--
-- ALGORITHM=INSTANT only changes the table's definition, and fails rather than rewrite the table.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every new
-- query on the table waits behind it, so it gives up after 10 seconds. golang-migrate then marks
-- this version dirty, and the deploy can be retried after forcing the version back to the previous
-- one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps
    DROP COLUMN star_rating,
    ALGORITHM=INSTANT;
