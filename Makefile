.PHONY: build up down smoke bench-k6 bench-locust test

build:
	docker compose -f infra/docker-compose.yml --profile all build

up:
	docker compose -f infra/docker-compose.yml --profile all up -d

down:
	docker compose -f infra/docker-compose.yml --profile all down -v

smoke:
	bash scripts/smoke.sh

bench-k6:
	node benchmarks/k6/run_k6.js

bench-locust:
	bash benchmarks/locust/run.sh

test:
	bash scripts/run-tests.sh
