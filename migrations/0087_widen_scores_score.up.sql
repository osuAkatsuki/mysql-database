-- Store total scores over 2,147,483,647, which the longest osu!standard plays reach.
-- Only this table needs it: relax and autopilot plays have no combo bonus, so they stay far below that.
-- It is signed because some stored scores are negative, and because sqlx doesn't read unsigned columns into signed
-- integers.
--
-- Changing the type copies the whole table and blocks score submission until it is done. A table with scores in it is
-- therefore converted beforehand with pt-online-schema-change, which copies it while it stays writable:
--   pt-online-schema-change --alter "MODIFY score bigint NOT NULL DEFAULT '0'" --chunk-time 0.1
--     --set-vars lock_wait_timeout=5,innodb_lock_wait_timeout=1 --no-drop-old-table --execute D=akatsuki,t=scores
-- After that, INSTANT has nothing to change. Without it, INSTANT fails at once and changes nothing; golang-migrate then
-- marks this version dirty, and the deploy can be retried after forcing the version back to the previous one.
-- An empty table, as on a new database, is changed directly.

SET SESSION lock_wait_timeout = 10;

SET @widen_scores_score = IF(
    EXISTS (SELECT 1 FROM scores),
    'ALTER TABLE scores MODIFY COLUMN score bigint NOT NULL DEFAULT 0, ALGORITHM=INSTANT',
    'ALTER TABLE scores MODIFY COLUMN score bigint NOT NULL DEFAULT 0'
);
PREPARE widen_scores_score FROM @widen_scores_score;
EXECUTE widen_scores_score;
DEALLOCATE PREPARE widen_scores_score;
