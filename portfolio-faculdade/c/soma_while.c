#include "entrada.h"
#include <limits.h>

int main(void) {
    long long numero, soma = 0;
    while (1) {
        if (!ler("Inteiro (0 encerra): ", LLONG_MIN, LLONG_MAX, &numero))
            return entrada_invalida();
        if (numero == 0)
            break;
        if ((numero > 0 && soma > LLONG_MAX - numero) ||
            (numero < 0 && soma < LLONG_MIN - numero)) {
            fputs("A soma ultrapassa o intervalo permitido.\n", stderr);
            return EXIT_FAILURE;
        }
        soma += numero;
    }
    printf("Soma: %lld\n", soma);
    return EXIT_SUCCESS;
}

