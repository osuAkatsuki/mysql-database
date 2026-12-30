#!/usr/bin/env bash
# Applies every migration to an empty MySQL 8.0 database with this repository's migrations image,
# the way production's deploy runs it, and fails unless the database ends at the newest migration
# without being marked dirty. Then it checks what the triggers do, and how long migrations wait for a table.
set -euo pipefail

name="mysql-database-test-$$"
password="test"
readiness_attempts=90

cleanup() {
    docker rm -f "$name" >/dev/null 2>&1 || true
    docker network rm "$name" >/dev/null 2>&1 || true
    docker image rm "$name" >/dev/null 2>&1 || true
}
trap cleanup EXIT

wait_until_ready() {
    # The image's entrypoint first runs a temporary server without networking; the real one
    # logs that it is ready for connections on port 3306.
    for _ in $(seq 1 "$readiness_attempts"); do
        if docker logs "$name" 2>&1 | grep -q "ready for connections.*port: 3306"; then
            return 0
        fi
        sleep 2
    done
    echo "MySQL wasn't ready after $((readiness_attempts * 2)) seconds"
    docker logs "$name" 2>&1 | tail -20
    return 1
}

docker network create "$name" >/dev/null
docker run --detach --name "$name" --network "$name" -e MYSQL_ROOT_PASSWORD="$password" mysql:8.0 >/dev/null
docker build --quiet --tag "$name" . >/dev/null
wait_until_ready

run_migrations() {
    local database="$1"
    shift
    docker run --rm --network "$name" \
        -e APP_ENV=local \
        -e DB_HOST="$name" \
        -e DB_PORT=3306 \
        -e DB_USER=root \
        -e DB_PASS="$password" \
        -e DB_NAME="$database" \
        "$@" "$name"
}

run_migrations akatsuki

newest_migration=$(ls migrations | sort -n | tail -1 | cut -d_ -f1)
expected_version=$((10#$newest_migration))
read -r version dirty < <(
    docker exec "$name" mysql -uroot -p"$password" --batch --skip-column-names \
        -e "SELECT version, dirty FROM akatsuki.akatsuki_schema_migrations" 2>/dev/null
)
if [ "$version" -ne "$expected_version" ] || [ "$dirty" -ne 0 ]; then
    echo "Expected version $expected_version, not dirty; the database is at version $version, dirty $dirty"
    exit 1
fi
echo "All migrations apply to an empty database, ending at version $version"

docker exec -i "$name" mysql -uroot -p"$password" akatsuki < tests/beatmapset-play-counts.sql
echo "The play counts of beatmapsets follow every change to beatmaps"

run_migrations lock_timeout -v "$PWD/tests/lock-timeout-migrations:/srv/root/migrations:ro"
lock_timeout=$(
    docker exec "$name" mysql -uroot -p"$password" --batch --skip-column-names \
        -e "SELECT lock_wait_timeout FROM lock_timeout.recorded" 2>/dev/null
)
if [ "$lock_timeout" -ne 10 ]; then
    echo "Expected migrations to wait 10 seconds for a table, not $lock_timeout"
    exit 1
fi
echo "Migrations give up after waiting 10 seconds for a table"
