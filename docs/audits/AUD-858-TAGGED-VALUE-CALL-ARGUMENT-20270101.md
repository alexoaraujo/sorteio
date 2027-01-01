# AUD-858 — Correlação de valor normalizado com argumento explícito de chamada

## Objetivo
Verificar se o valor do registrador-fonte normalizado em AUD-857 é explicitamente empilhado antes de uma chamada próxima.

## Regra
Correlaciona `MOV capture,source`, `AND capture,1`, `AND source,0xFFFFFFFE`, seguido por `PUSH source` e `CALL` em janela limitada. Registra VAs e instruções sem atribuir semântica à chamada.

## Interpretação
Um PUSH do registrador rastreado demonstra que seu valor naquele ponto é colocado na pilha antes da chamada. Isso é evidência de argumento stack explícito, mas não revela a assinatura, o papel semântico do parâmetro, a identidade da interface COM nem o membro.

## Limitações
Análise linear e limitada; sem reconstrução integral do stack frame, CFG ou análise path-sensitive. Escritas implícitas e aliases parciais não são totalmente modelados.

## Testes
Quatro testes cobrem push/call válido, registrador não relacionado, ausência de call e sobrescrita da origem.
