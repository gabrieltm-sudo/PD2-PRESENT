#include "ref.h"

#include <inttypes.h>
#include <stdio.h>

static void testarVetor(const char *nome, uint64_t plaintext, uint16_t key_high, uint64_t key_low) {
    present80_key_t key = { .high = key_high, .low = key_low };
    uint64_t ciphertext = present_encrypt(plaintext, key);

    printf("=== %s ===\n", nome);
    printf("Plaintext : 0x%016" PRIX64 "\n", plaintext);
    printf("Key (80b) : 0x%04X%016" PRIX64 "\n", key.high, key.low);
    printf("Ciphertext: 0x%016" PRIX64 "\n\n", ciphertext);
}

int main(void) {
    // 1. Vetores oficiais do PRESENT-80 (para validar seu código C)
    // Saída esperada: 0x5579C1387B228445
    testarVetor("Oficial 1 (Tudo zero)", 0x0000000000000000ULL, 0x0000, 0x0000000000000000ULL);

    // Saída esperada: 0xE72C46C0F5945049
    testarVetor("Oficial 2 (Chave tudo F)", 0x0000000000000000ULL, 0xFFFF, 0xFFFFFFFFFFFFFFFFULL);

    // Saída esperada: 0xA112FFC72F68417B
    testarVetor("Oficial 3 (Entrada tudo F)", 0xFFFFFFFFFFFFFFFFULL, 0x0000, 0x0000000000000000ULL);

    // Saída esperada: 0x3333DCD3213210D2
    testarVetor("Oficial 4 (Tudo F)", 0xFFFFFFFFFFFFFFFFULL, 0xFFFF, 0xFFFFFFFFFFFFFFFFULL);

    // 2. Testes adicionais pedidos na especificação (padrões alternados / aleatórios)
    testarVetor("Alternado (AA / 55)", 0xAAAAAAAAAAAAAAAAULL, 0x5555, 0x5555555555555555ULL);
    testarVetor("Aleatorio 1", 0x0123456789ABCDEFULL, 0x1234, 0x56789ABCDEF01234ULL);

    return 0;
}
