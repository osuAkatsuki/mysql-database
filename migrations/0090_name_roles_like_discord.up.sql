-- Badges, and the groups in the admin panel, have the names of the roles on Discord.
UPDATE badges SET name = 'Community Manager' WHERE id = 97;
UPDATE badges SET name = 'Social Media Manager' WHERE id = 86;
UPDATE badges SET name = 'Designer' WHERE id = 101;
UPDATE privileges_groups SET name = 'Beatmap Nominator' WHERE name = 'Beatmap Nomination Team';
UPDATE privileges_groups SET name = 'Community Manager' WHERE name = 'Community Management Team';
UPDATE privileges_groups SET name = 'Community Support' WHERE name = 'Community Support Team';
UPDATE privileges_groups SET name = 'Account Manager' WHERE name = 'Account Management Team';
UPDATE privileges_groups SET name = 'Developer' WHERE name = 'Development Team';
UPDATE privileges_groups SET name = 'Designer' WHERE name = 'Product Designer';

-- Those who vote on the videos for our YouTube channel, and upload them. akatsuki-api and the website know it by its id.
INSERT INTO badges (id, name, icon, colour) VALUES (104, 'Scorewatch', 'fa-film', '#e07fc4');

START TRANSACTION;
-- Two of the social media managers (86) aren't on the team anymore, and become alumni (43). Two others only have their
-- other roles now.
UPDATE user_badges SET badge = 43 WHERE badge = 86 AND user IN (3192, 37848);
DELETE FROM user_badges WHERE badge = 86 AND user IN (5037, 44928);

-- Translators (98) and designers (101) aren't active anymore, and become alumni too. Of their permissions, they keep
-- those of a normal account (1 | 2) and of Akatsuki+ (4 | 8388608).
UPDATE users
JOIN user_badges ON user_badges.user = users.id
SET users.privileges = users.privileges & (1 | 2 | 4 | 8388608)
WHERE user_badges.badge IN (98, 101);
UPDATE user_badges SET badge = 43 WHERE badge IN (98, 101);
COMMIT;
