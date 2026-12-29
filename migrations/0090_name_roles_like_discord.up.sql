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
