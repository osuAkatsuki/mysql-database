-- Add a composite index for the newest first places of one mode.
-- new-cron caches them for the homepage every 30 minutes, for each mode, with:
--   WHERE sf.rx = ? AND sf.mode = ? AND (u.privileges & 3) = 3 ORDER BY sf.scoreid DESC LIMIT 10
-- Without it MySQL walks the scoreid index backwards over every mode's first places and skips the other modes. Score
-- ids come from three tables with their own ranges: autopilot's are near 6.1e18, vanilla's near 557 million and
-- relax's near 103 million. So relax walks past every autopilot and vanilla first place, 328,191 rows a run on
-- average, and vanilla past autopilot's, 43,777. With this index MySQL reads that mode's newest rows only.
-- The clan ranking by first places (WHERE scores_first.mode = ? AND scores_first.rx = ?) reads that mode's rows
-- instead of the whole table, too.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.

ALTER TABLE scores_first
    ADD INDEX scores_first_idx_mode_rx_scoreid (mode, rx, scoreid),
    ALGORITHM=INPLACE, LOCK=NONE;
