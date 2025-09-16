# Dockerfile-waha
FROM devlikeapro/waha:latest

# Variáveis de ambiente (substitua pelo painel do Render)
ENV WHATSAPP_HOOK_URL=$WHATSAPP_HOOK_URL   # URL completa do n8n, ex: https://n8n.onrender.com/webhook/webhook
ENV WHATSAPP_DEFAULT_ENGINE=GOWS
ENV WHATSAPP_HOOK_EVENTS=message

# Volumes persistentes para sessões e mídias
VOLUME ["/app/.sessions", "/app/.media"]

# Porta usada pelo Waha
EXPOSE 3000

# Comando padrão do Waha
CMD ["node", "index.js"]  # ou o comando padrão do container original
