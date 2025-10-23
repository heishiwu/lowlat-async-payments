# Fault Injection Playbook

- Bank latency spike: increase LATENCY_JITTER_MS and observe tail latency & retries
- Broker outage: stop kafka container for 30s; verify zero message loss post-recovery
- DB failover: kill Postgres for 10s; ensure outbox replay consistency
