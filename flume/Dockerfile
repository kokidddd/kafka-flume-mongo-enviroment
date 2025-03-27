FROM openjdk:8-jdk-alpine

# Set environment variables for Flume
ENV FLUME_VERSION=1.11.0
ENV FLUME_HOME=/opt/flume



# Install necessary tools and download Flume
RUN apk update && apk add --no-cache wget tar bash \
    && wget https://downloads.apache.org/flume/${FLUME_VERSION}/apache-flume-${FLUME_VERSION}-bin.tar.gz \
    && mkdir -p $FLUME_HOME \
    && tar -xzvf apache-flume-${FLUME_VERSION}-bin.tar.gz -C /opt \
    && mv /opt/apache-flume-${FLUME_VERSION}-bin/* $FLUME_HOME \
    && rm -rf apache-flume-${FLUME_VERSION}-bin.tar.gz

# Create directory for Flume agent configuration
RUN mkdir -p /opt/flume/conf/agents

# Copy the Flume startup script
COPY scripts/start-flume.sh /opt/flume/start-flume.sh
RUN chmod +x /opt/flume/start-flume.sh

# Add Flume binaries to PATH
ENV PATH=$FLUME_HOME/bin:$PATH

WORKDIR $FLUME_HOME

# Default command to start Flume
CMD ["flume/scripts/start-flume.sh"]
