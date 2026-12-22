-- Marks a play that the player made their best with !overwrite, although an earlier play of theirs on
-- the beatmap is worth more pp. It takes the player's earlier plays on the beatmap out of the
-- running, and a later play still replaces it by being worth more.
--
-- ALGORITHM=INSTANT only changes the table's definition, and fails rather than rewrite the table.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every new
-- query on the table waits behind it, so it gives up after 10 seconds. golang-migrate then marks
-- this version dirty, and the deploy can be retried after forcing the version back to the previous
-- one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores
    ADD COLUMN is_overwrite tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Made the best with !overwrite',
    ALGORITHM=INSTANT;
