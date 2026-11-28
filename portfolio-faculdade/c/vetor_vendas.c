#include "entrada.h"

int main(void) {
    enum { DIAS = 5 };
    long long vendas[DIAS], total = 0;
    for (size_t i = 0; i < DIAS; ++i) {
        printf("Dia %zu. ", i + 1);
        if (!ler("Vendas: ", 0, 1000000, &vendas[i]))
            return entrada_invalida();
        total += vendas[i];
    }
    for (size_t i = 0; i < DIAS; ++i)
        printf("Dia %zu: %lld\n", i + 1, vendas[i]);
    printf("Total: %lld\nMédia: %.2f\n", total, (double)total / DIAS);
    return EXIT_SUCCESS;
}

