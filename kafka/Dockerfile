# Use the official Kafka image as the base image
FROM wurstmeister/kafka:latest

# Set the working directory inside the container
WORKDIR /app

# Copy the wait-for-it.sh script to the container
COPY ./wait-for-it.sh /scripts/wait-for-it.sh

# Make sure the wait-for-it.sh script is executable
RUN chmod +x /scripts/wait-for-it.sh

# Set environment variables for Kafka
ENV KAFKA_ZOOKEEPER_CONNECT=zookeeper:2181
ENV KAFKA_LISTENERS=INSIDE://0.0.0.0:9093,OUTSIDE://0.0.0.0:9092
ENV KAFKA_ADVERTISED_LISTENERS=INSIDE://kafka:9093,OUTSIDE://localhost:9092
ENV KAFKA_LISTENER_SECURITY_PROTOCOL_MAP=INSIDE:PLAINTEXT,OUTSIDE:PLAINTEXT
ENV KAFKA_LISTENER_NAME=INSIDE
ENV KAFKA_INTER_BROKER_LISTENER_NAME=INSIDE
ENV KAFKA_CONFLUENT_SUPPORT_METRICS_ENABLE="false"
ENV KAFKA_AUTO_CREATE_TOPICS_ENABLE="true"

# Command to start Kafka, after waiting for Zookeeper to be ready
CMD sh -c "/scripts/wait-for-it.sh zookeeper:2181 -- /usr/bin/start-kafka.sh && \
           kafka-topics.sh --create --zookeeper zookeeper:2181 --replication-factor 1 --partitions 1 --topic my-topic && \
           tail -f /dev/null"
