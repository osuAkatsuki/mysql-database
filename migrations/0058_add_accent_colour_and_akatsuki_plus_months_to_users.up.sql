-- accent_colour: the colour that a player with Akatsuki+ chose for their profile, such as "#ff66aa", or empty.
-- akatsuki_plus_months: how many months of Akatsuki+ were bought for a player in total. payments-service adds to it.
-- ALGORITHM=INSTANT only changes the table's description, and fails at once if that weren't possible.
-- The ALTER still needs the table to itself for a moment, and while it waits for that, every new query on the table
-- waits behind it, so it gives up after 10 seconds of waiting. Giving up changes nothing; golang-migrate then marks this
-- version dirty, and the deploy can be retried after forcing the version back to the previous one.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE users
    ADD COLUMN accent_colour VARCHAR(7) NOT NULL DEFAULT '',
    ADD COLUMN akatsuki_plus_months INT NOT NULL DEFAULT 0,
    ALGORITHM=INSTANT;
