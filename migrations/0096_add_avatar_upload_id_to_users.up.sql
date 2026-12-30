-- Which upload a player's avatar is, or NULL if they have none. assets-service sets it, and everything that shows
-- players can read it together with their names.
--
-- It isn't a foreign key: adding one rebuilds the table, which blocks writes to it.

ALTER TABLE users
    ADD COLUMN avatar_upload_id CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
    ALGORITHM=INSTANT;
