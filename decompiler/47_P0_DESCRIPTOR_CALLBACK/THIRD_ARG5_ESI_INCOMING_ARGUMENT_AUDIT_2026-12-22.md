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


## Revisão das referências brutas à entrada candidata

O relatório v37 encontrou uma única ocorrência bruta candidata em `0x6602D418`, além de zero chamadas diretas `E8 rel32` para `0x6606752A`. A janela de bytes/disassembly ao redor de `0x6602D418` contém instruções inconsistentes com um fluxo de código x86 confiável (por exemplo, sequências de `POP ES`, `POPF` e operandos deslocados), e não demonstra um operando absoluto que aponte para `0x6606752A`, nem uma transferência de controle para a entrada.

Assim, `0x6602D418` deve permanecer classificado apenas como candidato produzido pela busca de referências brutas, não como caller, endereço de função, referência de tabela de ponteiros ou evidência de chamada indireta. Não há base para seguir esse local como chamador. A conclusão sustentada continua sendo: ESI é recebido como segundo argumento de pilha em `0x6606752B`; sua origem no chamador permanece não resolvida.

O artefato `sorteio-descriptor-provenance-v37` do run PR `51188081593` foi inspecionado. Seu SHA-256 é `5505d63131930f4118d9d392fc1629d5c6fa664788994f1dfc69faadd6e45f90`. O relatório confirma `raw_reference_sites=[0x6602D418]`, `direct_call_xrefs=[]` e o limite intraprocedural acima. A inspeção do artefato é uma revisão de evidência; não altera a classificação automatizada nem amplia o alcance do CFG.
