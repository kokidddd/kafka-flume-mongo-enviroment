#!/bin/bash
# wait-for-it.sh
# This script waits for a service to be available.

host="$1"
shift
port="$1"
shift

while ! nc -z "$host" "$port"; do
  echo "Waiting for $host:$port to be ready..."
  sleep 2
done

echo "$host:$port is available!"
exec "$@"
