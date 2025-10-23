# Low-Latency Asynchronous Processing for High-Throughput Payment Transactions

**Short description:** Reference implementation and research artifacts for a payment-notification pipeline that sustains 1,500+ TPS with P99 latency < 180 ms under fault-injection and bank variability, using Spring Boot, PostgreSQL, Kafka (optional), and polyglot POS/SDK shims.

> Anchored in real-world experience from POS/payment gateway engineering, this repo provides runnable microservices, infra manifests, benchmarking plans, and a paper-style **whitepaper** in `/docs`.

---

## Highlights
- Event-driven, idempotent pipeline with write-ahead durability and **zero message loss** guarantees.
- Tunable **back-pressure**, **adaptive batching**, and **hedged requests** toward slower acquirers.
- Polyglot SDK adapters (Java, Node.js, .NET stub) to mirror real POS integration surfaces.
- **Observability** with OpenTelemetry traces + Prometheus + Grafana dashboards.
- Reproducible **benchmarks** (k6 + Locust) and failure-mode experiments.
- **Kubernetes** and **Docker Compose** for local/cluster deployment.
- Security and compliance **checklists** aligned with PCI DSS scoping (non-binding, for research).

## System Map
```mermaid
flowchart LR
  POS[POS / SDK Client] -->|txn msg| GW[Ingest API (Spring Boot)]
  GW --> MQ[(Queue/Kafka)]
  MQ --> PROC[Notification Worker (Spring Boot)]
  PROC --> DB[(PostgreSQL)]
  PROC --> OBS[OTel Exporter]
  PROC --> BANK1[Acquirer A]
  PROC --> BANK2[Acquirer B]
  PROC --> BANK3[Acquirer C]
  DB --> API[Query API (Spring Boot)]
  API --> Dashboard[(Grafana/Custom UI)]
```
- The queue is pluggable: Kafka / RabbitMQ / in-memory disruptor; default is **Kafka** via docker-compose profile.
- **Idempotency keys** and **exactly-once semantics** simulated via outbox pattern + atomic DB writes.

## Getting Started (Local)
```bash
# 1) Start infra + services
docker compose -f infra/docker-compose.yml --profile all up -d --build

# 2) Seed configuration and readiness checks
./scripts/wait-for-services.sh

# 3) Run a smoke test
make smoke

# 4) Run a standard benchmark
make bench-k6
```

## Repo Layout
```
.
├─ services/
│  ├─ transaction-notify/         # Spring Boot app: ingest, workers, outbox, idempotency
│  ├─ api-query/                  # Spring Boot app: query/metrics APIs
│  ├─ mock-acquirer/              # Node.js mock acquiring bank(s) with variable latency
│  ├─ sdk-adapters/
│  │  ├─ java/                    # Java SDK shim
│  │  ├─ node/                    # Node.js SDK shim
│  │  └─ dotnet/                  # .NET stub
├─ infra/
│  ├─ docker-compose.yml
│  ├─ k8s/                        # K8s manifests
│  └─ grafana/
├─ benchmarks/
│  ├─ k6/                         # HTTP/kafka load scenarios
│  └─ locust/                     # Python-based scenarios
├─ docs/
│  ├─ whitepaper.md               # Paper-style writeup
│  ├─ adr/                        # Architecture Decision Records
│  ├─ experiments/                # Failure-mode playbooks
│  ├─ diagrams/                   # Mermaid/PlantUML sources
│  └─ checklists/                 # Reliability & PCI scoping checklists
├─ .github/workflows/ci.yml
├─ SECURITY.md
├─ CONTRIBUTING.md
├─ CODE_OF_CONDUCT.md
├─ CHANGELOG.md
├─ LICENSE
└─ Makefile
```

## Baseline Targets
- **Throughput:** ≥ 1,500 TPS sustained (single node), horizontally scalable.
- **Latency:** P99 \< 180 ms end-to-end during steady-state; degraded gracefully under bank slowness.
- **Reliability:** Zero message loss under crash/restart (validated by fault-injection tests).
- **Reproducibility:** `make bench-*` produces CSV/JSON with summary plots under `/benchmarks/results`.

See **/docs/whitepaper.md** for methodology, metrics, and reproducible experiment design.

---

## Citations / Further Reading
See `/docs/whitepaper.md` for references and related work.
