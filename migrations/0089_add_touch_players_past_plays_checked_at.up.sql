-- When nachalo-konca finished looking through the plays that the player made before staff confirmed them, in UTC. NULL
-- until then.
ALTER TABLE touch_players ADD COLUMN past_plays_checked_at DATETIME NULL;
