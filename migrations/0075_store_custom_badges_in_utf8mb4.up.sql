-- latin1 has no Chinese, Japanese or Korean characters, for example, so saving a badge with them fails.
--
-- This copies the table, because MySQL can't change the character set of a column in place. Until it's done, players can
-- be read, but not written.
-- The ALTER also needs the table to itself for a moment, and every new query waits behind it, so it gives up after 10
-- seconds of waiting. Giving up changes nothing; golang-migrate then marks this version dirty, and the deploy can be
-- retried after forcing the version back to the previous one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE users
    MODIFY custom_badge_name varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
    MODIFY custom_badge_icon varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL DEFAULT '',
    ALGORITHM = COPY,
    LOCK = SHARED;
