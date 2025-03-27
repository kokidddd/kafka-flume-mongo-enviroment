#!/bin/bash

AGENT_NAME=$1  # Get agent name from argument
CONF_FILE="/opt/flume/conf/agents/${AGENT_NAME}.conf"

if [ -f "$CONF_FILE" ]; then
    echo "Starting Flume with agent: $AGENT_NAME"
    exec flume-ng agent -n $AGENT_NAME -c /opt/flume/conf -f "$CONF_FILE" -Dflume.root.logger=INFO,console
else
    echo "ERROR: Configuration file $CONF_FILE not found!"
    exit 1
fi
