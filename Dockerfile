# Usa a imagem oficial mais recente do n8n
FROM n8nio/n8n:latest

# Muda para root temporariamente para instalar pacotes
USER root

# Instala o FFmpeg (Alpine)
RUN apk add --no-cache ffmpeg

# Retorna para o usuário padrão do n8n
USER node
