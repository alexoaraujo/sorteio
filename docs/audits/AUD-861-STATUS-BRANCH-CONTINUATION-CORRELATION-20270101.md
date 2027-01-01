# AUD-861 — Correlação do destino do branch com chamadas da continuação

## Objetivo
A partir da chamada no slot 0x2B8, localizar o TEST/Jcc de status, resolver o destino textual do branch pelo endereço da instrução e inspecionar a janela da continuação em busca de chamadas indiretas adicionais e PUSHs precedentes.

## Motivação empírica
O artefato AUD-860 observou JGE 0x4DA9C1 em 004DA9AD. No destino 004DA9C1, a desmontagem contém MOV [EBP-4],0; MOV EAX,[EBP+8]; PUSH EAX; MOV ECX,[EAX]; CALL [ECX+8] em 004DA9CE. A auditoria registra a correlação de endereços sem nomear semanticamente a chamada.

## Limitações
Correlação linear por endereço, não CFG nem prova de alcançabilidade. A chamada subsequente no slot 0x8 e o PUSH EAX não demonstram Release, destrutor, cleanup, identidade de interface ou assinatura. O slot é reportado literalmente.

## Resultado nativo
Execução integrada 53087977863: sucesso, 90/90 etapas. Artefato 18381490286 inspecionado. Inventário: 284.596 instruções, um callsite de origem no slot 0x2B8. O branch JGE em 004DA9AD aponta para 004DA9C1. Na janela iniciada nesse endereço, o scanner encontrou PUSH EAX em 004DA9CB e CALL DWORD PTR [ECX+0x8] em 004DA9CE. A correlação é observacional e não atribui semântica à chamada subsequente.
