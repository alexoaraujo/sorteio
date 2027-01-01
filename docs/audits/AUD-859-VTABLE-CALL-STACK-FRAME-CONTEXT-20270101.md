# AUD-859 — Contexto limitado de pilha e frame em chamadas vtable

## Objetivo
Inspecionar instruções próximas a chamadas indiretas pelo slot 0x2B8, consolidando pushes, stores relativos a EBP, carregamentos do registrador receiver e testes posteriores de EAX.

## Método
O scanner percorre a desmontagem linear e extrai uma janela limitada de 12 instruções anteriores e 8 posteriores a cada CALL cujo operando contém o slot configurado. Registra as instruções originais e evidências sintáticas separadamente.

## Resultado esperado e interpretação
A presença de PUSH antes da chamada documenta um valor colocado na pilha. Stores como [EBP+8] são registrados como stores de frame pointer, sem inferir automaticamente argumento, posição formal ou convenção de chamada. Carregamentos como MOV EDX,[ESI] mostram uma etapa de dereferência do receiver, mas não identificam a interface ou o método.

## Limitações
Não é reconstrução completa do stack frame, CFG, ESP delta, aliases, calling convention ou fluxo sensível a caminhos. O slot 0x2B8 não identifica semanticamente um membro COM sem evidência independente.

## Testes
Cinco testes cobrem push/call, store EBP, dereferência do receiver, exclusão de outros slots e teste pós-call de EAX.
