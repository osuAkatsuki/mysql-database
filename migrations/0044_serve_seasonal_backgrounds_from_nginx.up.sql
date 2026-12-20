-- The game's main menu backgrounds were pictures of the old website, which is gone. nginx serves them now, as JPEGs
-- of at most 3840 pixels wide, under the same addresses with .jpg at the end.

START TRANSACTION;

UPDATE seasonal_bg
SET url = REGEXP_REPLACE(url, '\\.png$', '.jpg')
WHERE url LIKE 'https://akatsuki.gg/static/images/seasonal/%.png';

COMMIT;
