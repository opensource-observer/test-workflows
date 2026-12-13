#!/usr/bin/env bash
# Posts a commit status on SHA, standing in for an external gate.
set -euo pipefail
gh api -X POST "repos/${GITHUB_REPOSITORY}/statuses/${SHA}" \
  -f state="${STATE}" -f context="${CONTEXT}" -f description="${DESCRIPTION:-}" --jq '.state + " " + .context'
