-- How many keys a mania map has, for the 4K and 7K leaderboards. It's NULL for the maps of other modes, and for mania
-- maps that beatmaps-service hasn't fetched since it fills this in.
--
-- ALGORITHM=INSTANT only changes the table's definition, and fails rather than rewrite the table.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every new
-- query on the table waits behind it, so it gives up after 10 seconds. golang-migrate then marks
-- this version dirty, and the deploy can be retried after forcing the version back to the previous
-- one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps
    ADD COLUMN key_count tinyint unsigned NULL,
    ALGORITHM=INSTANT;
