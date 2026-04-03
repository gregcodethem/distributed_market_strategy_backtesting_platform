#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if [[ -f .env ]]; then
    # shellcheck disable=SC1091
    source .env
elif [[ -f .env.example ]]; then
    # shellcheck disable=SC1091
    source .env.example
fi

postgres_database_name="${POSTGRES_DATABASE_NAME:-backtesting}"
postgres_username="${POSTGRES_USERNAME:-app}"

echo "Checking postgres_service..."
docker compose exec -T postgres_service \
    pg_isready -U "$postgres_username" -d "$postgres_database_name" >/dev/null

echo "Checking rabbitmq_service..."
docker compose exec -T rabbitmq_service rabbitmq-diagnostics -q ping >/dev/null

echo "local_infra_stack is healthy."
