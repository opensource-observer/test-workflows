#!/usr/bin/env bash
# Aggregates `work`; reports nothing when the attempt was marked interrupted.
set -euo pipefail
echo "work=${WORK_RESULT} interrupted=${INTERRUPTED:-}"
if [ "${INTERRUPTED:-}" = "true" ]; then
  echo "interrupted attempt: not reporting a result"
  exit 0
fi
[ "${WORK_RESULT}" = "success" ]
