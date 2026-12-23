-- Every beatmap has a mapper and object counts: beatmaps-service writes them with each beatmap, and the older ones were
-- filled in. The key count stays nullable, because only mania beatmaps have one.
-- INPLACE rebuilds the table, about 1.1 GB, once for all columns, and LOCK=NONE keeps it writable meanwhile. It fails and
-- changes nothing if a NULL is left.
-- It still needs the table to itself for a moment, and every new query waits behind it, so it gives up after 10 seconds
-- of waiting. That changes nothing either; see 0056 for how to try again.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps
    MODIFY COLUMN count_circles int unsigned NOT NULL,
    MODIFY COLUMN count_spinners int unsigned NOT NULL,
    MODIFY COLUMN count_sliders int unsigned NOT NULL,
    MODIFY COLUMN bancho_creator_id int NOT NULL,
    MODIFY COLUMN bancho_creator_name text NOT NULL,
    ALGORITHM=INPLACE, LOCK=NONE;
