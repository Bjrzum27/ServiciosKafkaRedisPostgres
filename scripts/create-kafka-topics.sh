#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT_DIR}"

BOOTSTRAP_SERVER="${BOOTSTRAP_SERVER:-kafka:9092}"
KAFKA_BIN="/opt/kafka/bin/kafka-topics.sh"

readarray -t TOPICS <<'EOF'
gps-tcp.raw-events:3
gps-tcp.processed-events:3
gps-tcp.operational-map:2
gps-tcp.itinerary-execution:2
gps-tcp.temperature:2
gps-tcp.alerts.panic:1
gps-tcp.alerts.habits:1
EOF

for entry in "${TOPICS[@]}"; do
  IFS=':' read -r NAME PARTITIONS <<<"${entry}"
  docker compose exec kafka "${KAFKA_BIN}" --create --if-not-exists --topic "${NAME}" --bootstrap-server "${BOOTSTRAP_SERVER}" --partitions "${PARTITIONS}" --replication-factor 1
done
