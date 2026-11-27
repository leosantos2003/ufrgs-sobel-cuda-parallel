#!/bin/sh
# Compila e executa a versao sequencial. Uso: ./executar_sequencial.sh [repeticoes]

set -eu

if [ "$#" -gt 1 ]; then
    echo "Uso: $0 [repeticoes]" >&2
    exit 1
fi

DIRETORIO=$(CDPATH= cd "$(dirname "$0")" && pwd)
cd "$DIRETORIO"

make sequencial
if [ ! -f entrada.pgm ]; then
    sh ./gerar_entrada.sh
fi
exec ./sobel_seq entrada.pgm saida_sequencial.pgm "${1:-10}"
