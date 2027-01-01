# AUD-863 — Referências FS e slot de frame candidato

## Objetivo
Inventariar referências ao segmento FS e ao slot EBP-0x14 no intervalo correlacionado de cmdImprimir_Click.

## Motivação
AUD-862 observou leitura de [EBP-0x14] no epílogo e escrita em FS:0 em 004DA9D9. AUD-863 procura todas as referências sintáticas a FS e ao slot selecionado, sem presumir sua função.

## Escopo
Intervalo inicial 0x4DA960–0x4DA9F0. O slot -0x14 é uma hipótese de rastreamento derivada do inventário de frame anterior.

## Limitações
Não reconstrói a cadeia SEH completa nem identifica handler, duração ou semântica de runtime. Não confunde presença de FS:0 com prova suficiente de um modelo de exceção específico.

## Resultado nativo — execução integrada

- Workflow run: 53093684459 (completed/success).
- Commit validado: 0f2f942753aa096cbd346e1da8833707e550ec85.
- Artefato: 18383202185.
- Inventário: 56 instruções no intervalo `0x4DA960–0x4DA9F0`; quatro eventos.
- Eventos observados:
  - `004DA96B mov eax,fs:0x0`: leitura de FS:0.
  - `004DA972 mov DWORD PTR fs:0x0,esp`: escrita em FS:0 com ESP.
  - `004DA9D4 mov ecx,DWORD PTR [ebp-0x14]`: leitura do slot EBP-0x14.
  - `004DA9D9 mov DWORD PTR fs:0x0,ecx`: escrita em FS:0 com o valor carregado do slot.

A sequência é compatível com salvar um valor anterior de FS:0, instalar um valor derivado de ESP e restaurar posteriormente o valor guardado no slot EBP-0x14. Esta é uma correlação de instruções observadas; não identifica o handler, não prova a semântica completa do registro SEH e não demonstra todos os caminhos de execução.

## Resultado nativo — execução integrada

A execução `53093684459` terminou com `completed/success`. O artefato `18383202185` contém `AUD-863-FS-FRAME-CHAIN-REFERENCES.json`, com estado `FS_FRAME_CHAIN_REFERENCE_INVENTORY_COMPLETED`.

- Intervalo: `0x4DA960–0x4DA9F0` (fim exclusivo).
- Instruções analisadas: 56.
- Eventos sintáticos encontrados: 4.
- Slot EBP rastreado: `-0x14` (`-20` decimal).

Eventos observados no artefato:

| VA | Instrução | Referência |
|---|---|---|
| `004DA96B` | `mov eax,fs:0x0` | leitura de FS:0 |
| `004DA972` | `mov DWORD PTR fs:0x0,esp` | escrita em FS:0 |
| `004DA9D4` | `mov ecx,DWORD PTR [ebp-0x14]` | leitura do slot EBP-0x14 |
| `004DA9D9` | `mov DWORD PTR fs:0x0,ecx` | escrita em FS:0 |

A sequência comprova a presença dessas quatro referências no intervalo analisado. Ela é compatível com uma manipulação de FS:0 durante o prólogo/epílogo, mas este inventário não demonstra que o slot EBP-0x14 contenha o valor anterior de FS:0, nem identifica a estrutura, o handler, a duração ou o comportamento de exceção. Essas associações permanecem hipóteses que exigem rastreamento de dados e validação adicional.

## Validação

- Os cinco testes unitários focados de AUD-863 passaram.
- A etapa de geração do inventário nativo passou na execução `53093684459`.
- O artefato foi baixado e inspecionado; contagens e quatro eventos acima foram conferidos diretamente no JSON.
- A correção de CLI usa `--slot=-0x14` para evitar que o argparse interprete o valor negativo hexadecimal como uma opção separada.
