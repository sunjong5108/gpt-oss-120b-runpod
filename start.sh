#!/bin/bash

# vLLM OpenAI-compatible 서버를 백그라운드로 실행
python3 -m vllm.entrypoints.openai.api_server \
    --model ${MODEL_NAME:-openai/gpt-oss-120b} \
    --port 8000 \
    --max-num-seqs ${MAX_NUM_SEQS:-4} \
    --enable-auto-tool-choice \
    --tool-call-parser ${TOOL_CALL_PARSER:-openai} \
    --tensor-parallel-size ${TENSOR_PARALLEL_SIZE:-2} \
    --gpu-memory-utilization ${GPU_MEMORY_UTILIZATION:-0.95} &

# 서버가 준비될 때까지 대기
echo "Waiting for vLLM server..."
until curl -s http://localhost:8000/health > /dev/null 2>&1; do
    sleep 2
done
echo "vLLM server ready!"

# RunPod handler 실행
python3 -u /handler.py
