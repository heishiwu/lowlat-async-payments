#!/usr/bin/env bash
set -euo pipefail
echo "[wait] checking postgres..."
until nc -z localhost 5432; do sleep 1; done
echo "[wait] checking kafka..."
until nc -z localhost 9092; do sleep 1; done
echo "all core services reachable."
