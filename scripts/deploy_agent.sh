#!/usr/bin/env bash
set -euo pipefail

ENV_NAME="${1:-dev}"
ARTIFACT_PATH="${2:-}"

if [[ -z "$ARTIFACT_PATH" ]]; then
  echo "Usage: $0 <dev|test|prod> <artifact.zip>" >&2
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONF_DIR="$ROOT_DIR/configs/$ENV_NAME"

python3 "$ROOT_DIR/scripts/validate_config.py"

echo "🚀 Deploying to environment: $ENV_NAME"
echo " - Agent config: $CONF_DIR/agent.yaml"
echo " - Env config:   $CONF_DIR/env.yaml"
echo " - Artifact:     $ARTIFACT_PATH"

# TODO: Upload artifact to S3 + call AgentCore APIs or CloudFormation
# Example steps (pseudo):
# aws s3 cp "$ARTIFACT_PATH" "s3://.../artifacts/"
# aws cloudformation deploy --template-file infra/cfn/agentcore-runtime.yaml --parameter-overrides ...

echo "✅ Deployment scaffold complete (implement AgentCore deployment calls here)."
