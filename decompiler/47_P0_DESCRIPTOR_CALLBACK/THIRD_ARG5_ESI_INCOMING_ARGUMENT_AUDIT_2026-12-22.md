# Terceiro produtor de arg5 — contrato de entrada de ESI

Data: 2026-12-22  
Branch: `integration/p0-descriptor-clean-20261222`

## Evidência estática

O produtor do callsite `0x66067598` foi delimitado em CFG intraprocedural com entrada candidata `0x6606752A`. A cadeia imediata é:

- `0x66067584: MOV ECX,[ESI+20h]` (bytes `8B 4E 20`);
- `0x6606758A: PUSH [ECX+24h]` (bytes `FF 71 24`), que fornece arg5 no callsite;
- o callsite `0x66067598` é alcançado pelo CFG limitado.

A revisão do início da função corrige a interpretação anterior do registrador: em `0x6606752B`, a instrução `MOV ESI,[ESP+8]` (bytes `8B 74 24 08`) carrega ESI do segundo argumento de pilha, sob a convenção x86 observada. Portanto, esta função não constrói internamente o objeto-base de ESI. O PUSH ESI no prólogo preserva o registrador e não é uma definição de ESI.

O validador agora registra os usos/definições de ESI, inventaria referências diretas de chamada à entrada candidata e captura janelas dos callsites encontrados. O relatório automatizado é produzido em `report_v37.json`.

## O que ainda não está demonstrado

- Qual objeto o chamador fornece como segundo argumento.
- Se o segundo argumento é uma interface, wrapper, registro ou outro tipo.
- Quem construiu ou inicializou o objeto apontado por ESI.
- A origem semântica do campo `[ESI+20h]`.
- Se `[ECX+24h]` tem identidade ou alias com `child+74h`, o payload do produtor hash ou o receptor do callback `+14h`.

Deslocamentos iguais não são prova de identidade de objeto nem de equivalência semântica.

## Método e limites

Somente parsing PE e disassembly estáticos com limites explícitos de CFG e bytes assertados. Nenhum binário foi executado ou modificado. A análise não altera autenticação, credenciais, banco de dados ou estado de produção.
