# PD2-PRESENT

Implementação do cifrador **PRESENT-80** em VHDL e modelo de referência em C.

O PRESENT usa blocos de 64 bits, chave de 80 bits e 31 rodadas seguidas de um XOR final com a última subchave.

## Estrutura

- `GoldenModel/`: modelo de referência em C e vetores de teste.
- `src/common/`: S-Box e implementação de uma rodada do PRESENT.
- `src/arq1_iterativa/`: arquitetura iterativa, datapath e controle.
- `tb/rodada_unica/`: testbench da primeira rodada.
- `tb/arq1_iterativa/`: testbench da arquitetura iterativa.
- `docs/`: documentação e arquivos de projeto.

## Modelo de referência

Compilar e executar:

```bash
cd GoldenModel
gcc ref.c teste.c -o teste
./teste
```

Os testes incluem os seguintes vetores oficiais:

| Plaintext | Chave | Ciphertext |
|---|---|---|
| `0000000000000000` | `00000000000000000000` | `5579C1387B228445` |
| `0000000000000000` | `FFFFFFFFFFFFFFFFFFFF` | `E72C46C0F5945049` |
| `FFFFFFFFFFFFFFFF` | `00000000000000000000` | `A112FFC72F68417B` |
| `FFFFFFFFFFFFFFFF` | `FFFFFFFFFFFFFFFFFFFF` | `3333DCD3213210D2` |

## Arquitetura iterativa

A implementação iterativa usa registradores para estado, chave e contador de rodada. Os principais blocos são:

- `present_round.vhd`: XOR da chave, S-Box, pLayer e atualização da chave.
- `sbox.vhd`: tabela S-Box do PRESENT.
- `arqIterativa.vhd`: registradores e seleção dos dados durante as rodadas.
- `ctrlIterativa.vhd`: máquina de estados que controla a execução.
- `present_arq_1.vhd`: integração do datapath com o controle.

## Referência

Bogdanov et al., "PRESENT: An Ultra-Lightweight Block Cipher", CHES 2007.
