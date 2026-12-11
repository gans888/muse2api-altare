#!/bin/sh
# Altare App Hosting passes the public port in $SERVER_PORT.
PORT="${SERVER_PORT:-18610}"
export MUSE2API_PORT="$PORT"
export MUSE2API_HOST="0.0.0.0"
exec python -m uvicorn app:app --host 0.0.0.0 --port "$PORT"
