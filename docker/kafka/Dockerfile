FROM apache/kafka:latest

ARG KAFKA_USER=appuser

USER root
RUN mkdir -p /var/lib/kafka/data && \
    chown -R "${KAFKA_USER}:${KAFKA_USER}" /var/lib/kafka

COPY server.properties /opt/kafka/config/custom-server.properties
COPY start-kafka.sh /opt/kafka/start-kafka.sh
RUN chmod +x /opt/kafka/start-kafka.sh

USER ${KAFKA_USER}
ENTRYPOINT ["/opt/kafka/start-kafka.sh"]
