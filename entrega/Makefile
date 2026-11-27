CC ?= gcc
NVCC ?= nvcc
CFLAGS ?= -O3 -std=c11 -Wall -Wextra -pedantic
NVFLAGS ?= -O3

# Detecta a arquitetura da primeira GPU. Exemplo manual: make CUDA_ARCH=sm_86
CUDA_ARCH_DETECTADA := $(shell nvidia-smi --query-gpu=compute_cap --format=csv,noheader 2>/dev/null | sed -n '1{s/\.//g;p;}')
CUDA_ARCH ?= $(if $(CUDA_ARCH_DETECTADA),sm_$(CUDA_ARCH_DETECTADA))
ifneq ($(strip $(CUDA_ARCH)),)
NVFLAGS += -arch=$(CUDA_ARCH)
endif

.PHONY: all sequencial paralelo gerar entrada executar-sequencial executar-paralelo executar clean

all: sobel_seq sobel_cuda gerar_imagem

sequencial: sobel_seq
paralelo: sobel_cuda
gerar: gerar_imagem

# Estes alvos nao dependem da permissao de execucao dos arquivos .sh.
entrada: gerar_imagem
	./gerar_imagem entrada.pgm 512 512

executar-sequencial: sobel_seq entrada
	./sobel_seq entrada.pgm saida_sequencial.pgm 10

executar-paralelo: sobel_cuda entrada
	./sobel_cuda entrada.pgm saida_paralela.pgm 10

executar: sobel_seq sobel_cuda entrada
	./sobel_seq entrada.pgm saida_sequencial.pgm 10
	./sobel_cuda entrada.pgm saida_paralela.pgm 10
	cmp -s saida_sequencial.pgm saida_paralela.pgm
	@echo "Verificacao: as saidas sequencial e paralela sao identicas."

sobel_seq: sobel_seq.c pgm.h
	$(CC) $(CFLAGS) sobel_seq.c -o $@ -lm

sobel_cuda: sobel_cuda.cu pgm.h
	$(NVCC) $(NVFLAGS) sobel_cuda.cu -o $@

gerar_imagem: gerar_imagem.c
	$(CC) $(CFLAGS) gerar_imagem.c -o $@

clean:
	rm -f sobel_seq sobel_cuda gerar_imagem entrada.pgm saida_sequencial.pgm saida_paralela.pgm
