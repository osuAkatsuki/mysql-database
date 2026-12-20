-- akatsuki.pw isn't ours anymore: somebody else registered it in March 2026. Links to it in what players
-- wrote now lead to them, so they lead to akatsuki.gg instead.
-- relax.akatsuki.gg doesn't exist. Its profiles are /rx/u/<id> on akatsuki.gg, and the rest of it is akatsuki.gg.
-- Players wrote it in any case, as in "Akatsuki.PW", so the patterns ignore case.
-- One transaction, so that all of it changes or nothing.

START TRANSACTION;

UPDATE users
SET userpage_content =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(userpage_content, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/', 'akatsuki.gg/rx/u/', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
        'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE userpage_content LIKE '%akatsuki.pw%';

UPDATE users
SET custom_badge_name =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(custom_badge_name, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/', 'akatsuki.gg/rx/u/', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
        'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE custom_badge_name LIKE '%akatsuki.pw%';

UPDATE clans
SET description =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(description, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/', 'akatsuki.gg/rx/u/', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
        'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE description LIKE '%akatsuki.pw%';

UPDATE clans
SET icon =
    REGEXP_REPLACE(
        REGEXP_REPLACE(
            REGEXP_REPLACE(
                REGEXP_REPLACE(icon, 'a\\.relax\\.akatsuki\\.pw\\b', 'a.akatsuki.gg', 1, 0, 'i'),
                'relax\\.akatsuki\\.pw/u/', 'akatsuki.gg/rx/u/', 1, 0, 'i'),
            'relax\\.akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i'),
        'akatsuki\\.pw\\b', 'akatsuki.gg', 1, 0, 'i')
WHERE icon LIKE '%akatsuki.pw%';

COMMIT;
