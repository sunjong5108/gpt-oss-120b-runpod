FROM nvidia/cuda:12.1.0-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python3 python3-pip curl && \
    rm -rf /var/lib/apt/lists/*

# vLLM + RunPod SDK 설치
RUN pip3 install vllm runpod --no-cache-dir

COPY handler.py /handler.py
COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
