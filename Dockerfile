# Base do Waha
FROM devlikeapro/waha:latest

# Variáveis de ambiente com valores default
# Substitua pelo painel de Environment Variables do Render
ENV WHATSAPP_HOOK_URL="https://placeholder-n8n-url/webhook/webhook"
ENV WHATSAPP_DEFAULT_ENGINE="GOWS"
ENV WHATSAPP_HOOK_EVENTS="message"

# Volumes persistentes para sessões e mídias
VOLUME ["/app/.sessions", "/app/.media"]

# Porta usada pelo Waha
EXPOSE 3000

# Comando padrão do container Waha
# CMD ["node", "index.js"]
