#!/usr/bin/env bash
# Simulated transient-failure verdict: "interrupted" only for interrupt-first-attempt on attempt 1.
set -euo pipefail
# shellcheck disable=SC1091
source ci-control.env
interrupted=false
if [ "${MODE}" = "interrupt-first-attempt" ] && [ "${GITHUB_RUN_ATTEMPT}" = "1" ]; then
  interrupted=true
fi
echo "interrupted=${interrupted}"
echo "interrupted=${interrupted}" >> "${GITHUB_OUTPUT}"
