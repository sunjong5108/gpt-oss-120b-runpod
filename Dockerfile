FROM runpod/worker-v1-vllm:stable-cuda12.1.0

# 커스텀 handler만 덮어쓰기
COPY handler.py /handler.py
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]

MODEL_NAME=openai/gpt-oss-120b
MAX_NUM_SEQS=4
ENABLE_AUTO_TOOL_CHOICE=1
TOOL_CALL_PARSER=openai
