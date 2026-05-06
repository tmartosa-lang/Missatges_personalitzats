#!/bin/bash

# Cargar configuración
source /home/tony/.telegram_bot/config

# Mensaje a enviar
MENSAJE="¡Hola! La fecha y hora actual es: $(date)"

# URL de la API de Telegram
URL="https://api.telegram.org/bot$TOKEN/sendMessage"

# Enviar mensaje
curl -X POST "https://api.telegram.org/bot${TOKEN}/sendMessage" \
    -d chat_id="${CHAT_ID}" \
    -d text="${MENSAJE}"

echo "Mensaje enviado a Telegram."  