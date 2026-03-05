FROM runpod/worker-v1-vllm:stable-cuda12.1.0

# 커스텀 handler만 덮어쓰기
COPY handler.py /handler.py
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/start.sh"]
