# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository contains MySQL database schema and migrations for the Akatsuki osu! private server. A push to `main` applies new migrations to production: CI runs this repository's migrations image once on the server.

## Migration Guidelines

### Creating New Migrations

1. **Naming Convention**: Migrations are numbered sequentially: `0001_description.up.sql`, `0002_description.up.sql`, etc.
   - Use descriptive names that clearly explain the change
   - Examples: `0024_fix_achievement_medal_filenames.up.sql`, `0023_add_cheat_analysis_column.up.sql`

2. **Up Migrations Only**: Down migrations are NOT needed or used
   - Only create `.up.sql` files
   - Do NOT create `.down.sql` files
   - The deployment system only runs forward migrations

3. **Migration Content**:
   - Include clear comments explaining the purpose of the migration
   - Use safe DDL operations: with `ALGORITHM=INSTANT`, or `ALGORITHM=INPLACE, LOCK=NONE` for an index, an `ALTER` fails instead of blocking writes for long
   - Test migrations against a local database before committing

4. **Waiting for Tables**: An `ALTER` or a `CREATE TRIGGER` needs its table to itself for a moment. While it waits for open transactions, even idle ones, every new query on the table waits behind it.
   - `scripts/entrypoint.sh` has every migration give up after 10 seconds, so migrations don't set `lock_wait_timeout` themselves
   - When one gives up, golang-migrate marks its version dirty. Force the version back to the previous one, and run the deploy again
   - Put a statement that changes an existing table in a migration of its own, so that nothing has changed when it gives up. If that isn't possible, say in the migration what to undo before trying again
   - `SET SESSION` also applies to the migrations after it in the same run. One that needs another timeout has to set it back to 10 at its end

5. **Finding the Next Migration Number**:
   ```bash
   ls -1 migrations/ | grep -E '^[0-9]+_' | sort -V | tail -1
   # Example output: 0024_fix_achievement_medal_filenames.up.sql
   # Next migration: 0025_your_description.up.sql
   ```

### Example Migration

```sql
-- Add a new column to store replay analysis results
-- This enables the cheat detection system to store JSON analysis data

ALTER TABLE scores
  ADD COLUMN replay_analysis JSON DEFAULT NULL
  COMMENT 'JSON analysis results from nachalo-konca cheat detection',
  ALGORITHM=INSTANT;
```

## Deployment

On a push to `main`, `.github/workflows/production-deploy.yml` builds the image, pushes it to `ghcr.io/osuakatsuki/mysql-database`, and runs it once on the production server. The image's entrypoint, `scripts/entrypoint.sh`:
1. Reads the database credentials from Vault when `PULL_SECRETS_FROM_VAULT=1`
2. Creates the database if it doesn't exist
3. Applies the migrations in `migrations/` that haven't run yet, in numerical order, with golang-migrate
4. Records the applied migrations in the `akatsuki_schema_migrations` table

## Testing Locally

```bash
# Check that every migration applies to an empty MySQL 8.0 database (CI runs this too)
./tests/test-migrations-apply.sh

# Apply the migrations to the database in .env (see .env.example)
make build
make run
```
