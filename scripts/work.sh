#!/usr/bin/env bash
# Simulated CI work, driven by ci-control.env at the checked-out commit.
set -euo pipefail
# shellcheck disable=SC1091
source ci-control.env
# Modes apply to merge-queue runs only; PR and dispatch runs always pass.
[ "${GITHUB_EVENT_NAME}" = "merge_group" ] || MODE=pass
echo "mode=${MODE} attempt=${GITHUB_RUN_ATTEMPT} sleeping ${SLEEP_SECONDS}s"
sleep "${SLEEP_SECONDS}"
case "${MODE}" in
  pass) exit 0 ;;
  fail) echo "::error::genuine failure"; exit 1 ;;
  fail-first-attempt|interrupt-first-attempt)
    if [ "${GITHUB_RUN_ATTEMPT}" = "1" ]; then
      echo "::error::simulated failure on attempt 1"
      exit 1
    fi
    exit 0
    ;;
  *) echo "::error::unknown MODE ${MODE}"; exit 1 ;;
esac
