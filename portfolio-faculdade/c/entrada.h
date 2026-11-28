#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int ler(const char *prompt, long long minimo, long long maximo, long long *valor) {
    char linha[80], *fim;
    fputs(prompt, stdout);
    fflush(stdout);
    if (!fgets(linha, sizeof linha, stdin) || (!strchr(linha, '\n') && !feof(stdin)))
        return 0;
    errno = 0;
    long long numero = strtoll(linha, &fim, 10);
    if (fim == linha || errno || numero < minimo || numero > maximo)
        return 0;
    if (fim[strspn(fim, " \t\r\n")] != '\0')
        return 0;
    *valor = numero;
    return 1;
}

static int entrada_invalida(void) {
    fputs("Entrada inválida ou fora do intervalo.\n", stderr);
    return EXIT_FAILURE;
}

