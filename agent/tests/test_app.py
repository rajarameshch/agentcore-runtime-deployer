from agent.src.app import handler

def test_handler_basic():
    out = handler({"input": "hello"})
    assert out["ok"] is True
