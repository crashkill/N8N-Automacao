FROM n8nio/n8n:latest

USER root
RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*

USER node

ENV N8N_PORT=5678
EXPOSE 5678