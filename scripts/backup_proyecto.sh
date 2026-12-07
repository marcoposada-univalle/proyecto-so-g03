#!/bin/bash
date
# Script de copia de seguridad de /srv/proyecto
# Autor: Marco · Grupo 03

# 1. Validar que se pase un argumento (el directorio destino)
if [ $# -ne 1 ]; then
    echo "Error: Debes indicar el directorio de destino."
    echo "Uso: $0 <directorio_destino>"
    exit 1
fi

DESTINO="$1"

# 2. Validar que el directorio destino exista
if [ ! -d "$DESTINO" ]; then
    echo "Error: El directorio '$DESTINO' no existe."
    exit 2
fi

# 3. Crear la copia de seguridad
FECHA=$(date +%Y%m%d_%H%M%S)
ARCHIVO="$DESTINO/backup_proyecto_$FECHA.tar.gz"

echo "Iniciando copia de seguridad..."
tar -czf "$ARCHIVO" /srv/proyecto 2>/dev/null

# 4. Validar si el comando fue exitoso y devolver código de salida
if [ $? -eq 0 ]; then
    echo "Copia de seguridad exitosa: $ARCHIVO"
    exit 0
else
    echo "Error: Falló la creación de la copia de seguridad."
    exit 3
fi
