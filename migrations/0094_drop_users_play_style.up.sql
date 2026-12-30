-- What a player plays with, such as a mouse or a tablet. Nothing shows it or decides anything with it.
--
-- akatsuki-api, bancho-service-rs and users-service must no longer select this column when this runs, or
-- players can't log in and the website can't load profiles.
--
-- ALGORITHM=INSTANT only changes the table's definition, and fails rather than rewrite the table.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every new
-- query on the table waits behind it, so it gives up after 10 seconds. golang-migrate then marks
-- this version dirty, and the deploy can be retried after forcing the version back to the previous
-- one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE users
    DROP COLUMN play_style,
    ALGORITHM=INSTANT;
