-- Hide the beatmap indexes that the leaderboard indexes from 0050-0052 make redundant.
-- (beatmap_md5, play_mode, completed, userid, mods, pp, score, time) starts with the columns of
-- all three, so it serves every query they did. An invisible index is still maintained on
-- writes, so making it VISIBLE again restores the previous query plans at once.
-- Each ALTER needs the table to itself for a moment, and while it waits for that, every new
-- query on the table waits behind it, so it gives up after 10 seconds of waiting. Giving up
-- leaves that table's indexes visible; golang-migrate then marks this version dirty, and the
-- deploy can be retried after forcing the version back to the previous one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    ALTER INDEX beatmap_md5 INVISIBLE,
    ALTER INDEX scores_relax_idx_beatmap_md_play_mode_completed INVISIBLE,
    ALTER INDEX scores_relax_idx_beatmap_play_mo_complet_userid INVISIBLE;
ALTER TABLE scores
    ALTER INDEX beatmap_md5 INVISIBLE,
    ALTER INDEX scores_idx_beatmap_md_play_mode_completed INVISIBLE,
    ALTER INDEX scores_idx_beatmap_play_mo_complet_userid INVISIBLE;
ALTER TABLE scores_ap
    ALTER INDEX beatmap_md5 INVISIBLE,
    ALTER INDEX scores_ap_idx_beatmap_md_play_mode_completed INVISIBLE,
    ALTER INDEX scores_ap_idx_beatmap_play_mo_complet_userid INVISIBLE;
