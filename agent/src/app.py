"""Sample agent entrypoint.

This is a minimal placeholder demonstrating:
- structured tool calls
- correlation IDs
- simple routing / prompt stub

Replace with your Strands / CrewAI / LangGraph implementation.
"""

import json
import os
import time


def handler(event, context=None):
    request_id = getattr(context, "aws_request_id", None) or event.get("request_id") or "local"
    payload = event.get("input", event)

    response = {
        "request_id": request_id,
        "ts": int(time.time()),
        "env": os.getenv("ENV", "dev"),
        "message": "Hello from AgentCore runtime template!",
        "input": payload,
    }

    print(json.dumps({"level": "INFO", "request_id": request_id, "event": payload}))
    return response


if __name__ == "__main__":
    print(json.dumps(handler({"input": "ping"}), indent=2))
