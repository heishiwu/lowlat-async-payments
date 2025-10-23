# ADR-0001: Message Queue Choice

- **Status:** Accepted
- **Context:** Need scalable, durable event transport
- **Decision:** Use Kafka for baseline; keep interface pluggable
- **Consequences:** Ops complexity increases; gains in throughput & durability
