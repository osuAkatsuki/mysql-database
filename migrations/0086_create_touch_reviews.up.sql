-- Questions to staff about whether a player plays on a touchscreen. Each is a message of management-discord-bot, which
-- shows some of the player's touch_detections. Its answer is about these plays only, except that a touch player also gets
-- a row in touch_players.
CREATE TABLE touch_reviews (
    id INT NOT NULL AUTO_INCREMENT,
    user_id INT NOT NULL,
    -- NULL if there's none, because it wasn't sent yet or was deleted
    discord_message_id BIGINT NULL,
    -- In UTC
    created_at DATETIME NOT NULL DEFAULT (UTC_TIMESTAMP()),
    -- The answer. NULL until there's one, and again after it was undone
    outcome ENUM('touch_player', 'some_plays', 'not_touch') NULL,
    -- users.id of the staff member, not their Discord ID
    decided_by_user_id INT NULL,
    -- In UTC
    decided_at DATETIME NULL,
    PRIMARY KEY (id),
    KEY touch_reviews_idx_user_id (user_id),
    CONSTRAINT touch_reviews_decision CHECK (
        (outcome IS NULL AND decided_by_user_id IS NULL AND decided_at IS NULL)
        OR (outcome IS NOT NULL AND decided_by_user_id IS NOT NULL AND decided_at IS NOT NULL)
    )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

ALTER TABLE touch_detections
    -- The one that showed the play to staff. NULL if none did
    ADD COLUMN review_id INT NULL,
    -- What staff answered about the play. NULL if they didn't
    ADD COLUMN is_touch TINYINT(1) NULL,
    ADD KEY touch_detections_idx_review_id (review_id),
    ADD CONSTRAINT touch_detections_review FOREIGN KEY (review_id) REFERENCES touch_reviews (id),
    ADD CONSTRAINT touch_detections_is_touch CHECK (is_touch IS NULL OR review_id IS NOT NULL);

-- users.id of the staff member, like above
ALTER TABLE touch_players RENAME COLUMN confirmed_by TO confirmed_by_user_id;
