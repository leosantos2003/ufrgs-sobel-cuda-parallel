# Trabalho de programação em GPUs

**INF01008 - Programação Paralela - UFRGS - 2026/2**

Aluno: **Leonardo Rocha dos Santos - 00341831**

## Algoritmo

O algoritmo escolhido é o **Filtro de Sobel**. Ele detecta bordas em uma imagem PGM em tons de cinza. Para cada pixel, calcula os gradientes horizontal e vertical em uma vizinhança 3×3 e grava a magnitude do gradiente: transições fortes ficam claras e regiões uniformes ficam escuras.

A versão sequencial calcula um pixel por vez na CPU. A versão CUDA usa uma thread da GPU por pixel. Ao executar, é esperado obter o tempo médio e um arquivo PGM de saída com as bordas detectadas (a borda externa fica preta).

Os dois códigos possuem, propositalmente, alguns espaçamentos irregulares, de forma a facilitar uma comparação visual lado a lado de cada trecho sequencial e sua versão paralelizada.

## Requisitos

GNU Make, compilador C, CUDA Toolkit (`nvcc`) e GPU NVIDIA com driver CUDA.

## Executar

Na pasta `entrega`, execute:

```sh
make executar-sequencial
make executar-paralelo
```

Os comandos geram a imagem de entrada ao algoritmo e compilam e executam cada versão.

A versão sequencial gera uma imagem de saída `saida_sequencial.pgm`, e a versão paralelizada gera `saida_paralela.pgm`.

Para executar e comparar as duas saídas automaticamente:

```sh
make executar
```

## Arquivos

- `sobel_seq.c`: versão sequencial em C.
- `sobel_cuda.cu`: versão paralela com CUDA.
- `pgm.h`: leitura e escrita de PGM binario P5, sem biblioteca externa.
- `gerar_imagem.c` e `gerar_entrada.sh`: geração da imagem de entrada.
- `executar_sequencial.sh`: execução sequencial.
- `executar_paralelo.sh`: execução paralela.
- `executar.sh`: execução das duas versões.
- `Makefile`: compilação dos três executáveis.