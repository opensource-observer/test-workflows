#!/usr/bin/env bash
# Simulated transient-failure verdict: "interrupted" only for interrupt-first-attempt on attempt 1.
set -euo pipefail
# shellcheck disable=SC1091
source ci-control.env
# Modes apply to merge-queue runs only; PR and dispatch runs always pass.
[ "${GITHUB_EVENT_NAME}" = "merge_group" ] || MODE=pass
interrupted=false
if [ "${MODE}" = "interrupt-first-attempt" ] && [ "${GITHUB_RUN_ATTEMPT}" = "1" ]; then
  interrupted=true
fi
echo "interrupted=${interrupted}"
echo "interrupted=${interrupted}" >> "${GITHUB_OUTPUT}"
