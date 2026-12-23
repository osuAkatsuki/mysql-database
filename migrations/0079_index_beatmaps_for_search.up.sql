-- For the website's search for beatmaps, which can read all ranked, approved and loved ones of a mode. The index has
-- every column that it needs, so it never has to read the rows themselves, which takes seconds.
-- search_text is the song's name with the difficulty, and the creator. It's VIRTUAL, so only the index stores it. Its
-- collation ignores case and accents. The creator's name is a text, of which an index could only have a part. The
-- longest one has 39 characters.
-- ALGORITHM=INSTANT only changes the table's definition, and fails if that weren't possible.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while the index is built, about 135 MB of it.
-- Both ALTERs still need the table to themselves for a moment, and every new query waits behind them, so they give up
-- after 10 seconds of waiting. If the second one gives up, the column is already there: drop it before trying again.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE beatmaps
    ADD COLUMN search_text varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci
        GENERATED ALWAYS AS (CONCAT(song_name, ' ', LEFT(COALESCE(bancho_creator_name, ''), 100))) VIRTUAL,
    ALGORITHM=INSTANT;

ALTER TABLE beatmaps
    ADD INDEX beatmaps_idx_search
        (mode, ranked, beatmapset_id, bancho_ranked_status, playcount, hit_length, bpm, search_text),
    ALGORITHM=INPLACE, LOCK=NONE;
