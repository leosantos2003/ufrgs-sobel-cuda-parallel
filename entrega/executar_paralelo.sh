#!/bin/sh
# Compila e executa a versao CUDA. Uso: ./executar_paralelo.sh [repeticoes]

set -eu

if [ "$#" -gt 1 ]; then
    echo "Uso: $0 [repeticoes]" >&2
    exit 1
fi

DIRETORIO=$(CDPATH= cd "$(dirname "$0")" && pwd)
cd "$DIRETORIO"

make paralelo
if [ ! -f entrada.pgm ]; then
    sh ./gerar_entrada.sh
fi
exec ./sobel_cuda entrada.pgm saida_paralela.pgm "${1:-10}"
