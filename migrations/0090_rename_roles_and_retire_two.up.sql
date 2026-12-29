-- Groups in the admin panel have the names of the badges.
UPDATE privileges_groups SET name = 'Beatmap Nominator' WHERE name = 'Beatmap Nomination Team';
UPDATE privileges_groups SET name = 'Community Management' WHERE name = 'Community Management Team';
UPDATE privileges_groups SET name = 'Community Support' WHERE name = 'Community Support Team';
UPDATE privileges_groups SET name = 'Account Manager' WHERE name = 'Account Management Team';
UPDATE privileges_groups SET name = 'Developer' WHERE name = 'Development Team';
UPDATE privileges_groups SET name = 'Designer' WHERE name = 'Product Designer';
UPDATE badges SET name = 'Designer' WHERE id = 101 AND name = 'Product Design';

-- Translators (98) and designers (101) aren't active anymore, and become alumni (43). Of their permissions, they keep
-- those of a normal account (1 | 2) and of Akatsuki+ (4 | 8388608).
START TRANSACTION;
UPDATE users
JOIN user_badges ON user_badges.user = users.id
SET users.privileges = users.privileges & (1 | 2 | 4 | 8388608)
WHERE user_badges.badge IN (98, 101);
UPDATE user_badges SET badge = 43 WHERE badge IN (98, 101);
COMMIT;
