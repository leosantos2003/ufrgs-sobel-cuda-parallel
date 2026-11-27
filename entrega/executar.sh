#!/bin/sh
# Executa as duas versoes e compara as saidas.

set -eu

if [ "$#" -gt 1 ]; then
    echo "Uso: $0 [repeticoes]" >&2
    exit 1
fi

DIRETORIO=$(CDPATH= cd "$(dirname "$0")" && pwd)
cd "$DIRETORIO"

sh ./gerar_entrada.sh
sh ./executar_sequencial.sh "${1:-10}"
sh ./executar_paralelo.sh "${1:-10}"

if cmp -s saida_sequencial.pgm saida_paralela.pgm; then
    echo "Verificacao: as saidas sequencial e paralela sao identicas."
else
    echo "Erro: as saidas sequencial e paralela diferem." >&2
    exit 1
fi
