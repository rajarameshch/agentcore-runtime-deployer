#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/dist"
mkdir -p "$OUT_DIR"

ARTIFACT_NAME="agent-artifact-$(git rev-parse --short HEAD 2>/dev/null || echo local).zip"
ARTIFACT_PATH="$OUT_DIR/$ARTIFACT_NAME"

# Package only the agent source (customize as needed)
( cd "$ROOT_DIR" && zip -r "$ARTIFACT_PATH" agent/src agent/requirements.txt > /dev/null )

echo "$ARTIFACT_PATH"
