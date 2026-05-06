#!/bin/bash
function usage(){
    echo "USAGE: ${0} USER_NAME [COMMENTS]"
    echo "COMMENTS conté el nom complet"
    exit 1
}
NUMBER_PARAM=${#}
if [[ ${NUMBER_PARAM} -eq 0 ]]
then
    usage
fi
echo "número de paràmetres: ${NUMBER_PARAM}"

#apariencia a tractar amb els argument (com s'anomenen a fora) i paràmetres
#com s'anomenen a dins
SCRIPT_NAME=${0}
echo "Nom del script ${SCRIPT_NAME}"
#${1}.....${9}
echo "primer paràmetre: ${1}"
USER_NAME=${1}
echo "USER_NAME: ${USER_NAME}"
echo "segon paràmetre: ${2}"

#PARTE TELEGRAM

#

source /home/tony/.telegram_bot/config

if [ -n "${2}" ]; then
    MENSAJE="Usuario ${USER_NAME} - Comentario: ${2}"
    else
    MENSAJE="Usuario ${USER_NAME}"
fi

curl -X POST "https://api.telegram.org/bot${TOKEN}/sendMessage" \
    -d chat_id="${CHAT_ID}" \
    -d text="${MENSAJE}"

echo "Mensaje enviado a Telegram."