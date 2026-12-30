-- What's behind a player's name on their profile: an upload, a colour, or nothing if both are NULL. Never both, so
-- whoever sets one has to clear the other. A check would rebuild the table, which blocks writes to it.
--
-- They replace the table profile_backgrounds.
ALTER TABLE users
    ADD COLUMN profile_background_upload_id CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
    -- Such as #ff66aa or #f6a
    ADD COLUMN profile_background_colour VARCHAR(7) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
    ALGORITHM=INSTANT;

-- Which uploads a clan's icon and background are, or NULL if it has none.
ALTER TABLE clans
    ADD COLUMN icon_upload_id CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
    ADD COLUMN background_upload_id CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
    ALGORITHM=INSTANT;

-- The clan that a picture was uploaded for, or NULL for pictures of players. A clan's uploads can be from several players,
-- and removing a clan's picture also takes down those from before it.
ALTER TABLE uploads
    ADD COLUMN clan_id INT NULL AFTER uploaded_by_user_id,
    ADD KEY uploads_idx_clan_id (clan_id),
    ADD CONSTRAINT uploads_clan CHECK ((clan_id IS NOT NULL) = (type IN ('clan_icon', 'clan_background')));
