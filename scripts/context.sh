#!/usr/bin/env bash
# Prints what a run can see about itself, so dispatched and merge-queue runs can be compared.
set -euo pipefail
echo "event_name=${EVENT_NAME}"
echo "ref=${GITHUB_REF}"
echo "sha=${GITHUB_SHA}"
echo "run_id=${GITHUB_RUN_ID} run_attempt=${GITHUB_RUN_ATTEMPT}"
echo "merge_group.base_sha=${MG_BASE_SHA:-<none>}"
echo "merge_group.head_ref=${MG_HEAD_REF:-<none>}"
