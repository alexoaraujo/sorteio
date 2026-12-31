# AUD-818 — Associação de callsites FreeVarList a procedimentos VB6

Data: 2026-12-31  
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`  
Fonte estática: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt` na branch `audit/dbbingo-origem-2004-20261215` (blob SHA-1 `9ba3bf684baa6ad6703d36af49556887785a3179`).  
Inventário de entrada: `DE_FREEVARLIST_VARIANT_SLOTS.csv` (blob SHA-1 `ddd5a08e8985dd307b6ec8d4f8eadc6292704f02`).  
Método: associação estática por rótulos de procedimento do próprio dump, conferência do endereço de entrada e prólogo x86. Nenhum binário foi executado ou carregado.

## Resultado

- Call sites distintos reconciliados: **51/51**.
- Argumentos VARIANT associados: **253/253**.
- Procedimentos nomeados no dump que contêm esses callsites: **14**.
- Todos os 14 pontos de entrada associados começam com o prólogo observado `55 8B EC 83 EC 18` (`push ebp; mov ebp,esp; sub esp,18h`).
- Os slots EBP-relative foram mantidos dentro do procedimento atribuído; offsets iguais em procedimentos diferentes não foram fundidos.

## Procedimentos e distribuição

| Procedimento/rótulo no dump | Entrada | Limite superior exclusivo | Calls | Args |
|---|---:|---:|---:|---:|
| `frmProgramacao.frm cmdAtualizar_UnknownEvent_9` | `0x4913F0` | 0x493D60 | 6 | 44 |
| `frmProgramacao.frm cmdChecaInconsistencia_UnknownEvent_9` | `0x493D60` | 0x494A40 | 6 | 21 |
| `frmProgramacao.frm cmdFechar_UnknownEvent_9` | `0x494A40` | 0x494DD0 | 2 | 8 |
| `frmProgramacao.frm cmdProcessar_UnknownEvent_9` | `0x494DD0` | 0x496850 | 9 | 40 |
| `frmProgramacao.frm cmdVisualizar_UnknownEvent_9` | `0x496850` | 0x4975C0 | 3 | 38 |
| `frmProgramacao.frm Form_Load` | `0x4975C0` | 0x499870 | 5 | 15 |
| `frmProgramacao.frm Form_Unload` | `0x499870` | 0x499ED0 | 2 | 8 |
| `frmProgramacao.frm grd_UnknownEvent_C` | `0x499ED0` | 0x49A3F0 | 3 | 20 |
| `frmProgramacao.frm grd_UnknownEvent_14` | `0x49A3F0` | 0x49A830 | 3 | 11 |
| `frmProgramacao.frm txtQt_BolaMaxima_UnknownEvent_1` | `0x49A830` | 0x49AE30 | 4 | 16 |
| `frmProgramacao.frm txtVl_Bingo_UnknownEvent_11` | `0x49AE30` | 0x49B170 | 2 | 8 |
| `frmProgramacao.frm txtVl_Cartela_UnknownEvent_11` | `0x49B170` | 0x49B490 | 2 | 8 |
| `frmProgramacao.frm txtVl_Linha_UnknownEvent_11` | `0x49B490` | 0x49B7D0 | 2 | 8 |
| `frmProgramacao.frm txtVl_Serie_UnknownEvent_11` | `0x49B7D0` | não delimitado no dump | 2 | 8 |

O limite superior exclusivo é o próximo rótulo de procedimento nomeado no dump, não uma prova isolada de que não existam funções internas sem rótulo entre os dois endereços. Os endereços de entrada são corroborados pelo prólogo acima e pela ordem crescente dos rótulos. Para o último procedimento, o dump não fornece próximo rótulo; o limite permanece aberto.

## Interpretação dos frames

O CSV complementar contém uma linha por callsite e lista ordenada dos slots passados naquele call. O escopo do slot é o frame do procedimento indicado, não o endereço absoluto nem um nome de variável VB6. O inventário anterior registra 253 argumentos e 42 deslocamentos EBP-relative distintos no conjunto. A reutilização de um deslocamento dentro de um mesmo procedimento, inclusive em caminhos alternativos, ainda exige análise de fluxo e def-use; não se infere tipo Variant, valor ou semântica apenas do alinhamento/offset.

## Limites e próxima análise

1. A associação de procedimento não demonstra, por si só, a inicialização de cada slot.
2. O dump contém bytes e mnemônicos, mas não operandos textuais completos; a classificação de VARTYPE exige decodificação das instruções de escrita e rastreamento por caminho.
3. Calls de limpeza podem ocorrer em caminhos excepcionais; não se assume que todos os slots tenham sido inicializados em todos os caminhos sem evidência.
4. O passo seguinte é decodificar writes relevantes (incluindo stores de VARTYPE e chamadas de helpers Variant), começando por procedimentos com grupos de slots recorrentes, mantendo evidência e incertezas por callsite.

## Artefato

`decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_FREEVARLIST_CALLSITES_PROCEDURES.csv` — 51 linhas de dados, uma por callsite, com procedimento, intervalo de endereços, contador e slots EBP-relative na ordem de argumentos do helper.
