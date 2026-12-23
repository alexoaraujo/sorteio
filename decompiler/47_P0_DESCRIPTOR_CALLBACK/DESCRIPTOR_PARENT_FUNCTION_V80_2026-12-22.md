# Recuperação ampliada da função proprietária do bloco 6605B680 — v80

Data: 2026-12-22  
PR: #22 — Draft

## Objetivo

A revisão v79 confirmou o alias local `[[EDI+30h]+A0h] = [EDI+2Ch]`, mas não identificou a entrada de função que contém o bloco nem provou que o receiver `EDI` seja o mesmo de `66068595`.

A v80 amplia a busca de prólogos `55 8B EC` para o intervalo anterior completo da imagem `MSVBVM60.DLL`, registra até os 256 candidatos mais próximos, valida CFGs até o store `6605B78C` com limite de 4096 instruções e registra referências diretas de chamada para `6605B648`, `6605B680`, `6605B753` e `6605B78C`.

## Critério de aceitação

Um prólogo só é candidato proprietário se o CFG alcançar `6605B78C` sem cruzar `RET` ou limite inválido. A simples proximidade de endereço, sequência de bytes ou semelhança de offsets não estabelece identidade de objeto.

## Limites

Análise exclusivamente estática. Nenhum binário original é executado ou modificado. A v80 não tenta contornar autenticação nem extrair credenciais. A identidade do receiver com `66068595` permanece em aberto até haver prova por caller/dataflow compartilhado.
