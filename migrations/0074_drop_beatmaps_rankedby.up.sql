-- beatmap_status_changes has who gave a beatmap its status, for every change and not only the last one.
-- INSTANT fails instead of rebuilding the table, which would block writes to it for minutes.
ALTER TABLE beatmaps DROP COLUMN rankedby, ALGORITHM=INSTANT;
