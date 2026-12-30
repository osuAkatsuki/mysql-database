-- A clan's pictures are uploads. clans.icon_upload_id and clans.background_upload_id say which ones.
ALTER TABLE clans
    DROP COLUMN icon,
    DROP COLUMN background,
    ALGORITHM=INSTANT;
