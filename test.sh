set -eu
worker(){ docker compose exec -T worker dr "$@"; }
test "$(worker age 120 90)" = 30
if worker age 1 4; then exit 1; fi
sql(){ docker compose exec -T db psql -U postgres -At -v ON_ERROR_STOP=1 "$@"; }
sql -c 'create table if not exists probe as select 42 as value'
id=$(worker backup)
result=$(worker restore "$id")
echo "$result"
db=$(echo "$result"|sed -n 's/^database=\([^ ]*\).*/\1/p')
test "$(sql -d "$db" -c 'select value from probe')" = 42
docker compose exec -T db dropdb -U postgres "$db"
