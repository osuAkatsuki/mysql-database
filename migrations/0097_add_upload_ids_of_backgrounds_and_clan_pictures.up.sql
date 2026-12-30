-- Which uploads a player's profile background, a clan's icon and a clan's background are, or NULL if they have none.
-- assets-service sets them.
--
-- profile_backgrounds.type still says whether it's a picture or a colour.

ALTER TABLE profile_backgrounds
    ADD COLUMN upload_id CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NULL,
    ALGORITHM=INSTANT;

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
