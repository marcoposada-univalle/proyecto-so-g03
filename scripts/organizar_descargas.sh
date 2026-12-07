#!/bin/bash
date
# Script para organizar archivos de ~/Descargas por extensión
# Autor: Marco · Grupo 03

# Función que organiza los archivos
organizar() {
    local carpeta="$1"
    for archivo in "$carpeta"/*; do
        if [ -f "$archivo" ]; then
            extension="${archivo##*.}"
            mkdir -p "$carpeta/$extension"
            mv "$archivo" "$carpeta/$extension/"
            echo "Movido: $archivo → $carpeta/$extension/"
        fi
    done
}

# Validación con if
if [ ! -d "$HOME/Descargas" ]; then
    echo "Error: no existe ~/Descargas"
    exit 1
fi

# Llamar a la función
organizar "$HOME/Descargas"

# Mostrar el resultado final en pantalla
echo "--- RESULTADO FINAL: ---"
ls -R "$HOME/Descargas"

read -p "Presiona Enter para salir..."
