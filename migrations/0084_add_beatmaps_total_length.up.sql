-- Seconds from the start of the song to a beatmap's last object. hit_length leaves out the breaks, and the intro before the
-- first object.
-- NULL until it's filled in for the beatmaps we already have.
--
-- ALGORITHM=INSTANT only changes the table's definition. See 0081 for the timeout, and what to do if it runs out.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps
    ADD COLUMN total_length int NULL AFTER hit_length,
    ALGORITHM=INSTANT;
