#!/usr/bin/env bash
set -euo pipefail

FROM_ENV="${1:-dev}"
TO_ENV="${2:-test}"
ARTIFACT_PATH="${3:-}"

if [[ -z "$ARTIFACT_PATH" ]]; then
  echo "Usage: $0 <from_env> <to_env> <artifact.zip>" >&2
  exit 1
fi

echo "🔁 Promoting artifact from $FROM_ENV -> $TO_ENV"

# In a real pipeline, you would:
# - verify artifact is already deployed to FROM_ENV
# - require approvals
# - deploy the same artifact into TO_ENV

"$(dirname "$0")/deploy_agent.sh" "$TO_ENV" "$ARTIFACT_PATH"
