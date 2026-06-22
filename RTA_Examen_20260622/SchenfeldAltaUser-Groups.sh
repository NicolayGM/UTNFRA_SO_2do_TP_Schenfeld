#!/bin/bash
if [ "$#" -ne 2 ]; then
    echo "Uso: $0 <usuario_clave> <archivo_usuarios>"
    exit 1
fi

USUARIO_CLAVE=$1
ARCHIVO=$2
PASS_HASH=$(sudo grep "^$USUARIO_CLAVE:" /etc/shadow | awk -F: '{print $2}')

ANT_IFS=$IFS
IFS=$'\n'

for LINEA in `cat $ARCHIVO | grep -v ^#`
do
    USUARIO=$(echo $LINEA | awk -F ',' '{print $1}')
    GRUPO=$(echo $LINEA | awk -F ',' '{print $2}')
    HOME_DIR=$(echo $LINEA | awk -F ',' '{print $3}')

    sudo groupadd -f "$GRUPO"
    sudo useradd -m -d "$HOME_DIR" -s /bin/bash -g "$GRUPO" -p "$PASS_HASH" "$USUARIO"
    echo "Usuario $USUARIO creado con éxito en $HOME_DIR."
done

IFS=$ANT_IFS
