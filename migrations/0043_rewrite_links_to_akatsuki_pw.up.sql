-- akatsuki.pw isn't ours anymore: somebody else registered it in March 2026. Links to it in what players and staff
-- wrote, and in the game's menu icon, now lead to them, so they lead to akatsuki.gg instead.
-- Profiles of relax are /u/<id or name>?rx=1 on akatsuki.gg, also those that were /rx/u/ or on relax.akatsuki.pw, which
-- doesn't exist as relax.akatsuki.gg. The rest of relax.akatsuki.pw is akatsuki.gg.
-- It's written in any case, as in "Akatsuki.PW", so the patterns ignore case. userpage_content is a BLOB, which LIKE
-- compares byte by byte, so it's converted to find every one.
-- One transaction, so that all of it changes or nothing.

START TRANSACTION;

UPDATE users
SET userpage_content =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(userpage_content, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE LOWER(CONVERT(userpage_content USING utf8mb4)) LIKE '%akatsuki.pw%';

UPDATE users
SET custom_badge_name =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(custom_badge_name, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE custom_badge_name LIKE '%akatsuki.pw%';

UPDATE clans
SET description =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(description, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE description LIKE '%akatsuki.pw%';

UPDATE clans
SET icon =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(icon, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE icon LIKE '%akatsuki.pw%';

UPDATE clans
SET background =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(background, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE background LIKE '%akatsuki.pw%';

-- The icon in the game's main menu, and where it leads
UPDATE bancho_settings
SET value_string =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(value_string, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE value_string LIKE '%akatsuki.pw%';

-- The chat bot's answers. Two of their pages have another address on the new website.
UPDATE faq
SET callback =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(
                    REGEXP_REPLACE(
                        REGEXP_REPLACE(
                            REGEXP_REPLACE(
                                REGEXP_REPLACE(
                                    REGEXP_REPLACE(callback, 'akatsuki\\.pw/doc/rules/?', 'akatsuki.gg/doc/tos', 1, 0, 'i'),
                                'akatsuki\\.pw/donate', 'akatsuki.gg/premium', 1, 0, 'i'),
                            'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                        '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
                    '(?:relax\\.|www\\.)?akatsuki\\.pw/rx/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)\\?', 'akatsuki.gg/u/$1?rx=1&', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw/u/([A-Za-z0-9_%-]+)', 'akatsuki.gg/u/$1?rx=1', 1, 0, 'i'),
        'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
    'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE callback LIKE '%akatsuki.pw%';

COMMIT;
