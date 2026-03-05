import runpod
import requests
import os

VLLM_URL = "http://localhost:8000/v1"
MODEL = os.getenv("MODEL_NAME", "openai/gpt-oss-120b")

def handler(job):
    inp = job["input"]
    
    payload = {
        "model": MODEL,
        "messages": inp.get("messages", []),
        "max_tokens": inp.get("max_tokens", 1024),
        "temperature": inp.get("temperature", 0.7),
    }
    
    # Tool calling 지원
    if "tools" in inp:
        payload["tools"] = inp["tools"]
        payload["tool_choice"] = inp.get("tool_choice", "auto")
    
    if inp.get("stream", False):
        payload["stream"] = True

    resp = requests.post(f"{VLLM_URL}/chat/completions", json=payload, timeout=300)
    
    if resp.status_code == 200:
        return resp.json()
    return {"error": resp.text, "status_code": resp.status_code}

runpod.serverless.start({"handler": handler})
