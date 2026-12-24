-- Every beatmap has a total length: beatmaps-service writes it with each beatmap, and the older ones were filled in.
-- INPLACE rebuilds the table, about 1.1 GB, and LOCK=NONE keeps it writable meanwhile. It fails and changes nothing if a
-- NULL is left. See 0081 for the timeout, and what to do if it runs out.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps
    MODIFY COLUMN total_length int NOT NULL,
    ALGORITHM=INPLACE, LOCK=NONE;
