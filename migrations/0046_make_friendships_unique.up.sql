-- A row of users_relationships means that player user1 has player user2 as a friend. Nothing stops a second row for
-- the same two players: the game server adds one on every "add friend", also for a friend, and the API checks
-- before it adds, which two requests at once can both pass. 285 friendships have up to 31 rows, 320 too many, and
-- lists of friends and followers show such a player once for each row.
-- This keeps the oldest row of each friendship and deletes the others, then makes (user1, user2) unique, so that
-- MySQL refuses another. The game server and the API add friendships with INSERT IGNORE, which then adds nothing.
-- The new index starts with user1, so it does what the index on user1 alone did, which goes.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds. If a friendship gets a second row in
-- the meantime, the ALTER fails and changes nothing, and the migration is dirty: after `migrate force 45` it runs
-- again from the DELETE.

DELETE repeated
FROM users_relationships AS repeated
JOIN users_relationships AS kept
    ON kept.user1 = repeated.user1
    AND kept.user2 = repeated.user2
    AND kept.id < repeated.id;

ALTER TABLE users_relationships
    ADD UNIQUE INDEX users_relationships_unique_user1_user2 (user1, user2),
    DROP INDEX user1,
    ALGORITHM=INPLACE, LOCK=NONE;
