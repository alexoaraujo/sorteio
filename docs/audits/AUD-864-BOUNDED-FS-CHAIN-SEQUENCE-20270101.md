# AUD-864 — Correlação limitada de salvamento, instalação e restauração de FS:0

## Objetivo
Correlacionar a sequência observada de leitura de FS:0, salvamento do valor anterior na pilha, escrita de ESP em FS:0 e restauração posterior a partir do slot EBP-0x14.

## Evidência de entrada
AUD-863 encontrou quatro eventos no intervalo 0x4DA960–0x4DA9F0:
- 004DA96B: mov eax,fs:0x0
- 004DA972: mov DWORD PTR fs:0x0,esp
- 004DA9D4: mov ecx,DWORD PTR [ebp-0x14]
- 004DA9D9: mov DWORD PTR fs:0x0,ecx

A listagem nativa intermediária também mostra push eax imediatamente após a leitura de FS:0 e antes da escrita de ESP em FS:0.

## Método
O scanner AUD-864 exige a sequência sintática contígua:
1. mov reg,fs:0
2. push reg
3. mov DWORD PTR fs:0,esp

E correlaciona a restauração:
1. mov reg,DWORD PTR [ebp-0x14]
2. mov DWORD PTR fs:0,reg

## Limitações
A correlação é limitada à ordem e aos operandos na janela de disassembly. Não identifica o valor constante empilhado como handler, não nomeia estrutura/rotina, não prova semântica de exceção em runtime e não faz análise de fluxo de controle, aliases ou caminhos.
