-- Index the time of each player's last pp gain, which decides who is active.
-- new-cron counts active players per country every 30 minutes, with:
--   WHERE ... AND latest_pp_awarded > (UNIX_TIMESTAMP() - 60 * 24 * 60 * 60)
-- MySQL reads every user and their 8 stats rows for it, about a million rows, to find about 8,400 that gained pp in
-- the last 60 days. With this index it reads those only.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index builds, and
-- makes the statement fail at once rather than lock the table if that weren't possible.
-- One ALTER per migration: when it fails, the migration has changed nothing.

ALTER TABLE user_stats
    ADD INDEX user_stats_idx_latest_pp_awarded (latest_pp_awarded),
    ALGORITHM=INPLACE, LOCK=NONE;
