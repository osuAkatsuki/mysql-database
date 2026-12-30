-- Every picture that a player uploaded, such as avatars. assets-service writes a row for each file it receives, so the
-- same picture uploaded twice has two rows. Rows stay after the picture was replaced or removed, for reports of abuse.
--
-- What a player or a clan currently shows isn't here. Their own tables refer to the upload.
CREATE TABLE uploads (
    -- A random UUID, and part of the pictures' addresses: a.akatsuki.gg/uploads/<id>/<size>.webp
    id CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
    type ENUM('avatar', 'clan_icon', 'clan_background', 'profile_background') NOT NULL,
    -- NULL if it was backfilled and nobody knows
    uploaded_by_user_id INT NULL,
    -- In UTC. For backfilled ones, when the file was last changed
    uploaded_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    ip_address VARCHAR(45) CHARACTER SET ascii NULL,
    user_agent VARCHAR(512) NULL,
    -- Whether it's from before this table. The original is then the file that was stored at the time, which may be a
    -- smaller copy of what the player sent.
    is_backfilled TINYINT(1) NOT NULL DEFAULT 0,

    -- The file as it was sent is stored as originals/<original_name>. It can tell where a photo was taken, so its name
    -- is another random UUID, which must not be shown to players.
    original_name CHAR(36) CHARACTER SET ascii COLLATE ascii_general_ci NOT NULL,
    original_sha256 BINARY(32) NOT NULL,
    original_format ENUM('png', 'jpeg', 'gif', 'webp') NOT NULL,
    original_bytes INT NOT NULL,
    original_width INT NOT NULL,
    original_height INT NOT NULL,

    -- In UTC. NULL unless staff removed it. A replaced picture isn't removed.
    removed_at DATETIME NULL,
    -- The staff member
    removed_by_user_id INT NULL,
    removal_reason VARCHAR(255) NULL,

    PRIMARY KEY (id),
    KEY uploads_idx_uploaded_by_user_id (uploaded_by_user_id, uploaded_at),
    -- Finds every upload of the same file
    KEY uploads_idx_original_sha256 (original_sha256),
    CONSTRAINT uploads_uploader CHECK (
        is_backfilled = 1
        OR (uploaded_by_user_id IS NOT NULL AND ip_address IS NOT NULL AND user_agent IS NOT NULL)
    ),
    CONSTRAINT uploads_removal CHECK (
        (removed_at IS NULL AND removed_by_user_id IS NULL AND removal_reason IS NULL)
        OR (removed_at IS NOT NULL AND removed_by_user_id IS NOT NULL AND removal_reason IS NOT NULL)
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
