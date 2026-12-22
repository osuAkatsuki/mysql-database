-- Let the plays with the most pp be read in their order: those of a mode, and those with certain mods, such as HDDT.
-- The pp index has the plays of all modes, and those that aren't a player's best. The few of a small mode are far apart
-- in it, so finding 50 for Relax in taiko takes more than 15 seconds.
-- The indexes also have the player, so that the plays of restricted players are skipped without reading them.
-- Together they take about 2.5 GB, going by the other indexes of the table. One ALTER builds both, as it then reads the
-- table only once.
-- ALGORITHM=INPLACE, LOCK=NONE keeps the table writable while they're built, and fails at once if that weren't possible.
-- The ALTER still needs the table to itself for a moment as it starts and as it finishes, and every new query waits
-- behind it, so it gives up after 10 seconds of waiting. Giving up changes nothing; golang-migrate then marks this
-- version dirty, and the deploy can be retried after forcing the version back to the previous one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE scores_relax
    ADD INDEX scores_relax_idx_top_plays (play_mode, completed, pp, userid),
    ADD INDEX scores_relax_idx_top_plays_by_mods (play_mode, completed, mods, pp, userid),
    ALGORITHM=INPLACE, LOCK=NONE;
