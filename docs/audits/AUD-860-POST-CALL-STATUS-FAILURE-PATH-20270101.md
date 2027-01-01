# AUD-860 — Status pós-call e caminho de falha

## Objetivo
Inspecionar o resultado de chamadas indiretas no slot 0x2B8, localizar TEST EAX,EAX e um Jcc subsequente com preservação explícita de EFLAGS, e registrar pushes/call no fall-through.

## Método
Janela linear limitada após cada chamada; aceita apenas instruções conhecidas por preservar flags entre TEST e Jcc. Registra o alvo textual do branch e as operações observadas no fall-through até a primeira chamada.

## Evidência de referência
O disassembly AUD-859 mostrou call em 004DA9A3, TEST EAX,EAX em 004DA9A9, FNCLEX em 004DA9AB e JGE em 004DA9AD. O bloco de fall-through contém pushes antes de uma chamada indireta absoluta. A execução integrada deverá reproduzir/validar esses fatos a partir do binário, sem hardcode dos resultados.

## Limitações
Não é CFG nem prova de alcançabilidade. EAX não é rotulado como HRESULT nem associado a API específica. Pushes não determinam assinatura, ordem formal de parâmetros ou identidade do helper.

## Resultado observado no binário (execução 53087501046)
O inventário examinou 284.596 instruções e encontrou um callsite para 0x2B8, em 004DA9A3. Após a chamada, observou TEST EAX,EAX em 004DA9A9, FNCLEX em 004DA9AB e JGE 0x4DA9C1 em 004DA9AD. Como FNCLEX preserva EFLAGS, o JGE usa as flags de TEST: o desvio ocorre quando EAX é não negativo; o fall-through corresponde ao resultado negativo.

No fall-through foram observados, nesta ordem, PUSH 0x2B8 (004DA9AF), PUSH 0x422B7C (004DA9B4), PUSH ESI (004DA9B9), PUSH EAX (004DA9BA) e CALL DWORD PTR DS:0x4010A8 (004DA9BB). Isto documenta a sequência de valores empilhados antes da chamada de tratamento; não determina a assinatura ou identidade do helper, nem os significados dos valores.

A execução 53087501046 falhou em uma asserção textual que não correspondia ao conteúdo real de `limitations`; a validação foi alinhada à frase `not proven`. A execução corrigida 53087791355 concluiu com sucesso (88/88 etapas). O artefato `vb6-typelib-inventory-53087791355-1` (ID 18380379244) foi baixado e inspecionado: confirmou 284.596 instruções, um callsite em 004DA9A3 e a sequência de status/branch/push/call descrita acima. AUD-860 integrada está aprovada.
