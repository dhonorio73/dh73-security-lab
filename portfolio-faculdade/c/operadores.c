#include "entrada.h"

int main(void) {
    long long a, b, c;
    if (!ler("Primeiro inteiro: ", -1000000, 1000000, &a) ||
        !ler("Segundo inteiro: ", -1000000, 1000000, &b) ||
        !ler("Terceiro inteiro: ", -1000000, 1000000, &c))
        return entrada_invalida();
    printf("Soma: %lld\nSubtração: %lld\nMultiplicação: %lld\n", a+b+c, a-b-c, a*b*c);
    if (b == 0 || c == 0)
        puts("Divisão por zero.");
    else
        printf("Divisão: %.4f\n", (double)a / b / c);
    printf("Primeiro maior que segundo: %s\nSegundo menor que terceiro: %s\n",
           a > b ? "sim" : "não", b < c ? "sim" : "não");
    puts(a > 0 && b % 2 == 0 ? "Condição atendida." : "Condição não atendida.");
    return EXIT_SUCCESS;
}

