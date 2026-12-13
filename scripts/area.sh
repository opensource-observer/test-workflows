#!/usr/bin/env bash
# Simulated area work: logs its identity and timing, then sleeps.
set -euo pipefail
echo "event=${EVENT_NAME} key=${KEY:-} retry=${RETRY:-} sha=${GITHUB_SHA} ref=${GITHUB_REF}"
echo "start=$(date -u +%FT%TZ)"
sleep "${SLEEP}"
echo "end=$(date -u +%FT%TZ)"
