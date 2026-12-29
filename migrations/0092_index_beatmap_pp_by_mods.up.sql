-- For the website's search. beatmap_pp has 13.7 million rows, 18 for each beatmap and playstyle, and most of them aren't
-- in memory. Each of these keeps what a search needs next to each other, which is about 10 MB, and has every column of
-- it. The primary key's columns, such as the mods, are part of every index.
--
-- beatmap_pp_idx_with_mods and beatmap_pp_idx_with_usual_mods look up beatmaps with the chosen mods, or with those that
-- most players use. beatmap_pp_idx_farmed finds the ones that somebody farms, about 43,000 rows. performance-service also
-- reads those when it counts who does.
--
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the indexes are built, about 2.2 GB of them. The ALTER
-- still needs the table to itself for a moment, and every new query waits behind it, so it gives up after 10 seconds of
-- waiting. Then nothing has changed.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmap_pp
    ADD INDEX beatmap_pp_idx_with_mods (playstyle, mods, beatmap_id, best_plays, pp, popularity, stars),
    ADD INDEX beatmap_pp_idx_with_usual_mods
        (is_usual, playstyle, beatmap_id, mods, best_plays, pp, popularity, stars),
    ADD INDEX beatmap_pp_idx_farmed (mode, playstyle, best_plays, is_usual, pp, popularity, stars),
    ALGORITHM=INPLACE, LOCK=NONE;
