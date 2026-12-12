# PD2-PRESENT

Implementação do cifrador **PRESENT-80** em VHDL e modelo de referência em C.

O PRESENT usa blocos de 64 bits, chave de 80 bits e 31 rodadas seguidas de um XOR final com a última subchave.

## Autores

- *Adrian do Couto Martins* - [GitHub](https://github.com/AdrianCouto)
- *Gabriel Torres Machado* - [GitHub](https://github.com/gabrieltm-sudo)

## Estrutura

- `GoldenModel/`: modelo de referência em C e vetores de teste.
- `src/common/`: S-Box e implementação de uma rodada do PRESENT.
- `src/arq1_iterativa/`: arquitetura iterativa (datapath e controle).
- `src/arq2_desenrolada/`: arquitetura parcialmente desenrolada (4 rodadas por ciclo).
- `src/arq3_totalmente_desenrolada/`: arquitetura totalmente desenrolada (31 rodadas).
- `src/arq4_pipeline/`: arquitetura em pipeline (31 estágios).
- `src/aux/`: arquivo de restrições de timing (`.sdc`).
- `tb/`: testbenches e capturas de simulação.
- `docs/`: diagramas RTL e arquivos de documentação.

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

## Arquiteturas implementadas

### Blocos comuns (`src/common/`)

- `sbox.vhd`: tabela S-Box do PRESENT.
- `present_round.vhd`: uma rodada completa (XOR da subchave, S-Box, pLayer e atualização da chave).

### Arquitetura 1 — Iterativa (`src/arq1_iterativa/`)

Executa 1 rodada por ciclo utilizando registradores para estado, chave e contador de rodada:

- `arqIterativa.vhd`: registradores e seleção dos dados durante as rodadas.
- `ctrlIterativa.vhd`: máquina de estados que controla a execução.
- `present_arq_1.vhd`: integração do datapath com o controle (top_level).

### Arquitetura 2 — Parcialmente desenrolada (`src/arq2_desenrolada/`)

Desenrola 4 rodadas por ciclo de clock para reduzir o número de ciclos:

- `present80_desenrolado.vhd`: encadeamento combinacional de 4 instâncias de `present_round`.
- `present80_top_desenrolado.vhd`: registradores, máquina de estados de controle e XOR final.

### Arquitetura 3 — Totalmente desenrolada (`src/arq3_totalmente_desenrolada/`)

Instancia todas as 31 rodadas de forma combinacional entre registradores de entrada e saída:

- `present80_totalmente_desenrolada.vhd`: encadeamento das 31 rodadas e XOR final.

### Arquitetura 4 — Pipeline (`src/arq4_pipeline/`)

Pipeline de 31 estágios, registrando estado e chave ao final de cada rodada:

- `round_pipe.vhd`: um estágio do pipeline (uma rodada seguida de registrador).
- `present_arq_4.vhd`: encadeamento dos 31 estágios e XOR final (top_level).

## Referência

Bogdanov et al., "PRESENT: An Ultra-Lightweight Block Cipher", CHES 2007.
