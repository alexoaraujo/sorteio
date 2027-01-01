# AUD-860 — Status pós-call e caminho de falha

## Objetivo
Inspecionar o resultado de chamadas indiretas no slot 0x2B8, localizar TEST EAX,EAX e um Jcc subsequente com preservação explícita de EFLAGS, e registrar pushes/call no fall-through.

## Método
Janela linear limitada após cada chamada; aceita apenas instruções conhecidas por preservar flags entre TEST e Jcc. Registra o alvo textual do branch e as operações observadas no fall-through até a primeira chamada.

## Evidência de referência
O disassembly AUD-859 mostrou call em 004DA9A3, TEST EAX,EAX em 004DA9A9, FNCLEX em 004DA9AB e JGE em 004DA9AD. O bloco de fall-through contém pushes antes de uma chamada indireta absoluta. A execução integrada deverá reproduzir/validar esses fatos a partir do binário, sem hardcode dos resultados.

## Limitações
Não é CFG nem prova de alcançabilidade. EAX não é rotulado como HRESULT nem associado a API específica. Pushes não determinam assinatura, ordem formal de parâmetros ou identidade do helper.
