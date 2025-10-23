# Contributing

## Development Quickstart
- Install Docker & Docker Compose
- Java 21, Node 20, Go or Python 3.11
- `docker compose -f infra/docker-compose.yml --profile all up -d --build`

## Style
- Java: Google Java Style; Spotless config TBD.
- Node: ESLint w/ recommended + security plugins.

## Tests
- `make test` runs unit + integration suites.
