-- beatmap_status_changes has who gave a beatmap its status, for every change and not only the last one.
-- INSTANT fails instead of rebuilding the table, which would block writes to it for minutes.
-- While the ALTER waits for running queries on the table, new ones wait behind it, so it gives up after
-- 10 seconds. That changes nothing; see 0056 for how to try again.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps DROP COLUMN rankedby, ALGORITHM=INSTANT;
