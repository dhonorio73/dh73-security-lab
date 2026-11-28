#include "entrada.h"

static long long bruto(long long valor_hora, long long horas) {
    return valor_hora * horas;
}

static long long desconto(long long valor) {
    return (valor * 9 + 50) / 100;
}

static void mostrar(const char *rotulo, long long valor) {
    printf("%s: R$ %lld,%02lld\n", rotulo, valor / 100, valor % 100);
}

int main(void) {
    long long valor_hora, horas;
    if (!ler("Valor da hora em centavos: ", 0, 100000000, &valor_hora) ||
        !ler("Horas inteiras trabalhadas: ", 0, 10000, &horas))
        return entrada_invalida();
    long long valor = bruto(valor_hora, horas);
    long long deducao = desconto(valor);
    mostrar("Bruto", valor);
    mostrar("Desconto didático de 9%", deducao);
    mostrar("Líquido", valor - deducao);
    return EXIT_SUCCESS;
}

