-- The same column as scores got in migration 0070, added the same way.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    ADD COLUMN is_overwrite tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Made the best with !overwrite',
    ALGORITHM=INSTANT;
