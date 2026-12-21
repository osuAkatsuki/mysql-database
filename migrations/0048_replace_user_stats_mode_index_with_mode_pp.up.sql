-- Index each mode's players by pp, in place of the index on mode alone.
-- new-cron rebuilds every mode's leaderboard every 30 minutes from:
--   FROM users LEFT JOIN user_stats ON user_stats.user_id = users.id WHERE user_stats.pp > 0 AND mode = ?
-- MySQL reads all 168,699 users for it. With this index it starts from that mode's players with pp instead, where
-- they're few: in 6 of the 8 modes, 4,000 to 15,000. In vanilla and relax standard most players have pp, so reading
-- every user stays cheaper there. The new index starts with mode, so it does what the index on mode alone did, which
-- goes, and writes to user_stats keep the same number of indexes.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.

ALTER TABLE user_stats
    ADD INDEX user_stats_idx_mode_pp (mode, pp),
    DROP INDEX mode,
    ALGORITHM=INPLACE, LOCK=NONE;
