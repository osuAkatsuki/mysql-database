-- Plays that players made their best on a beatmap with !overwrite, although an earlier
-- play of theirs is worth more pp. A chosen play takes the player's earlier plays on the
-- beatmap out of the running, and a later play still replaces it by being worth more.
--
-- A choice counts for as long as its score exists, so readers join it with the scores.
CREATE TABLE chosen_bests (
  rx tinyint unsigned NOT NULL COMMENT 'The table score_id is in: 0 scores, 1 scores_relax, 2 scores_ap',
  score_id bigint NOT NULL,
  created_at datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (rx, score_id)
) DEFAULT CHARSET = utf8mb4;
