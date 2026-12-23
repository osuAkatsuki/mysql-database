-- Every beatmap has osu!'s status, so what differs from it can be compared without looking for NULL.
-- It's -1 for those that osu! no longer has.
-- Only COPY and INPLACE can do this. INPLACE rebuilds the table, about 1.1 GB, which takes less than a minute, and
-- LOCK=NONE keeps it writable meanwhile. It fails and changes nothing if a NULL is left.
-- It still needs the table to itself for a moment, and every new query waits behind it, so it gives up after 10 seconds
-- of waiting. That changes nothing either; see 0056 for how to try again.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps MODIFY COLUMN bancho_ranked_status smallint NOT NULL, ALGORITHM=INPLACE, LOCK=NONE;
