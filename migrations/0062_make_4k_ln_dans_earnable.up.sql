-- _underjoy's courses need 97% accuracy with ScoreV2. Until score-service checks for
-- ScoreV2, it would give these dans for easier clears without it.
UPDATE dans SET min_accuracy = 97 WHERE ladder = '4k_ln';
