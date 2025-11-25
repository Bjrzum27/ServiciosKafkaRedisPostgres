#!/bin/bash
set -euo pipefail

CONFIG_FILE="/opt/kafka/config/custom-server.properties"
DEFAULT_PROTOCOL_MAP="PLAINTEXT:PLAINTEXT,CONTROLLER:PLAINTEXT"
DEFAULT_LOG_DIRS="${KAFKA_LOG_DIRS:-/var/lib/kafka/data}"

cat >"${CONFIG_FILE}" <<EOF
process.roles=${KAFKA_PROCESS_ROLES}
node.id=${KAFKA_NODE_ID}
controller.quorum.voters=${KAFKA_CONTROLLER_QUORUM_VOTERS}
listeners=${KAFKA_LISTENERS}
advertised.listeners=${KAFKA_ADVERTISED_LISTENERS}
listener.security.protocol.map=${KAFKA_LISTENER_SECURITY_PROTOCOL_MAP:-${DEFAULT_PROTOCOL_MAP}}
controller.listener.names=${KAFKA_CONTROLLER_LISTENER_NAMES}
inter.broker.listener.name=${KAFKA_INTER_BROKER_LISTENER_NAME:-PLAINTEXT}
log.dirs=${DEFAULT_LOG_DIRS}
auto.create.topics.enable=${KAFKA_AUTO_CREATE_TOPICS_ENABLE:-true}
group.initial.rebalance.delay.ms=0
offsets.topic.replication.factor=${KAFKA_OFFSETS_TOPIC_REPLICATION_FACTOR:-1}
transaction.state.log.replication.factor=${KAFKA_TRANSACTION_STATE_LOG_REPLICATION_FACTOR:-1}
transaction.state.log.min.isr=${KAFKA_TRANSACTION_STATE_LOG_MIN_ISR:-1}
num.network.threads=3
num.io.threads=8
socket.send.buffer.bytes=102400
socket.receive.buffer.bytes=102400
socket.request.max.bytes=104857600
EOF

mkdir -p "${DEFAULT_LOG_DIRS}"
if [ ! -f "${DEFAULT_LOG_DIRS}/meta.properties" ]; then
  /opt/kafka/bin/kafka-storage.sh format --config "${CONFIG_FILE}" --cluster-id "${KAFKA_CLUSTER_ID}" --ignore-formatted
fi

exec /opt/kafka/bin/kafka-server-start.sh "${CONFIG_FILE}"
