#!/usr/bin/env bash
set -e

# Basic health check (give the server a moment to start)
sleep 3
curl -sSf http://localhost/health >/dev/null
echo "Health check passed."
