#!/bin/sh
# Gera entrada.pgm. Uso opcional: ./gerar_entrada.sh [largura] [altura]

set -eu

if [ "$#" -gt 2 ]; then
    echo "Uso: $0 [largura] [altura]" >&2
    exit 1
fi

DIRETORIO=$(CDPATH= cd "$(dirname "$0")" && pwd)
cd "$DIRETORIO"

make gerar
exec ./gerar_imagem entrada.pgm "${1:-512}" "${2:-512}"
