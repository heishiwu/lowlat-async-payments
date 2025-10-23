#!/usr/bin/env bash
set -euo pipefail
echo "Smoke: posting 20 txns"
for i in $(seq 1 20); do
  curl -s -X POST http://localhost:8080/ingest -H "Content-Type: application/json"     -d "{"txnId":"smoke-$i","amount":100,"currency":"USD"}" >/dev/null
done
echo "Smoke complete. Querying metrics..."
curl -s http://localhost:8081/metrics | head -n 50
