/* Gera uma imagem PGM P5 sintetica sem bibliotecas externas. */

#include <errno.h>
#include <limits.h>
#include <stdio.h>
#include <stdlib.h>

static int ler_dimensao(const char *texto, int *valor) {
    char *fim;
    long numero;

    errno = 0;
    numero = strtol(texto, &fim, 10);
    if (errno || *fim || numero <= 0 || numero > INT_MAX) return 0;
    *valor = (int)numero;
    return 1;
}

int main(int argc, char **argv) {
    FILE *arquivo;
    int largura;
    int altura;

    if (argc != 4 || !ler_dimensao(argv[2], &largura) ||
        !ler_dimensao(argv[3], &altura)) {
        fprintf(stderr, "Uso: %s arquivo.pgm largura altura\n", argv[0]);
        return EXIT_FAILURE;
    }

    arquivo = fopen(argv[1], "wb");
    if (!arquivo) {
        perror(argv[1]);
        return EXIT_FAILURE;
    }
    if (fprintf(arquivo, "P5\n%d %d\n255\n", largura, altura) < 0) {
        perror(argv[1]);
        fclose(arquivo);
        return EXIT_FAILURE;
    }

    for (int y = 0; y < altura; ++y) {
        for (int x = 0; x < largura; ++x) {
            const int faixa = ((x / 32 + y / 32) % 2 == 0) ? 120 : 0;
            const int rampa = (3 * x + 2 * y) % 136;
            if (fputc(faixa + rampa, arquivo) == EOF) {
                perror(argv[1]);
                fclose(arquivo);
                return EXIT_FAILURE;
            }
        }
    }

    if (fclose(arquivo) != 0) {
        perror(argv[1]);
        return EXIT_FAILURE;
    }
    printf("Imagem criada: %s (%dx%d)\n", argv[1], largura, altura);
    return EXIT_SUCCESS;
}