#!/usr/bin/env python3
import sys
from pathlib import Path
import yaml

REQUIRED_AGENT_KEYS = ["agent"]
REQUIRED_ENV_KEYS = ["env"]


def validate_yaml(p: Path, required):
    data = yaml.safe_load(p.read_text())
    for k in required:
        if k not in data:
            raise ValueError(f"{p}: missing top-level key: {k}")


def main():
    root = Path(__file__).resolve().parents[1]
    configs = root / "configs"
    for env in ("dev", "test", "prod"):
        validate_yaml(configs / env / "agent.yaml", REQUIRED_AGENT_KEYS)
        validate_yaml(configs / env / "env.yaml", REQUIRED_ENV_KEYS)
    print("✅ configs validated")


if __name__ == "__main__":
    main()
