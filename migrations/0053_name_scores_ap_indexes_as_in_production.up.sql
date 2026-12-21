-- Give three scores_ap indexes the names production uses, where they still have other names.
-- 0001 created them as scores_idx_beatmap_md_play_mode_completed,
-- scores_idx_beatmap_play_mo_complet_userid and userid_2, while production names them
-- scores_ap_idx_beatmap_md_play_mode_completed, scores_ap_idx_beatmap_play_mo_complet_userid and
-- scores_ap_idx_userid_play_mode. Migrations that name these indexes then fail on one or the
-- other. Production already has these names, so there this migration changes nothing.

SET @rename_scores_ap_indexes = IF(
    EXISTS(
        SELECT 1 FROM information_schema.statistics
        WHERE table_schema = DATABASE()
            AND table_name = 'scores_ap'
            AND index_name = 'scores_idx_beatmap_md_play_mode_completed'
    ),
    'ALTER TABLE scores_ap
        RENAME INDEX scores_idx_beatmap_md_play_mode_completed TO scores_ap_idx_beatmap_md_play_mode_completed,
        RENAME INDEX scores_idx_beatmap_play_mo_complet_userid TO scores_ap_idx_beatmap_play_mo_complet_userid,
        RENAME INDEX userid_2 TO scores_ap_idx_userid_play_mode',
    'DO 0'
);
PREPARE rename_scores_ap_indexes FROM @rename_scores_ap_indexes;
EXECUTE rename_scores_ap_indexes;
DEALLOCATE PREPARE rename_scores_ap_indexes;
