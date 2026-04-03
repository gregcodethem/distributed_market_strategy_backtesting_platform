# Distributed Market Strategy Backtesting Platform

This repository currently contains the Week 1 local development stack for the
planned distributed backtesting platform. The goal of this first slice is to
make PostgreSQL and RabbitMQ available locally with a repeatable startup flow
and a documented configuration contract for the future `api_service` and
`worker_service`.

## Prerequisites

- Docker Engine or Docker Desktop
- Docker Compose v2

## Local Infrastructure Stack

The root `docker-compose.yml` starts two services:

- `postgres_service` on `localhost:5432` by default, configurable via `POSTGRES_PORT`
- `rabbitmq_service` on `localhost:5672` by default, configurable via `RABBITMQ_AMQP_PORT`

The RabbitMQ management UI is available on `http://localhost:15672` by default,
configurable via `RABBITMQ_MANAGEMENT_PORT`.

## Quick Start

1. Copy the example environment file:

```bash
cp .env.example .env
```

2. Start the local infrastructure:

```bash
docker compose up -d
```

3. Confirm the containers are healthy:

```bash
docker compose ps
./scripts/check_local_infra.sh
```

## Stop And Reset

Stop the running services but keep the data volumes:

```bash
docker compose stop
```

Stop and remove the containers:

```bash
docker compose down
```

Reset the local infrastructure to a clean state, including persisted data:

```bash
docker compose down -v --remove-orphans
```

## Inspect The Stack

Use the standard Compose commands during development:

```bash
docker compose ps
docker compose logs postgres_service
docker compose logs rabbitmq_service
```

## Connection Contract

The future `api_service` and `worker_service` should use the following
application-facing environment variables:

| Environment Variable | Host-Run Services | Compose-Run Services |
|---|---|---|
| `POSTGRES_CONNECTION_URL` | `postgresql://app:app@localhost:5432/backtesting` | `postgresql://app:app@postgres_service:5432/backtesting` |
| `RABBITMQ_CONNECTION_URL` | `amqp://app:app@localhost:5672/` | `amqp://app:app@rabbitmq_service:5672/` |

Supporting configuration values are defined in `.env.example`:

- `POSTGRES_DATABASE_NAME`
- `POSTGRES_USERNAME`
- `POSTGRES_PASSWORD`
- `POSTGRES_PORT`
- `RABBITMQ_USERNAME`
- `RABBITMQ_PASSWORD`
- `RABBITMQ_AMQP_PORT`
- `RABBITMQ_MANAGEMENT_PORT`

No application containers are part of this stack yet. This repository slice is
intentionally limited to the local dependencies and the configuration contract
that Week 2 will build on.
