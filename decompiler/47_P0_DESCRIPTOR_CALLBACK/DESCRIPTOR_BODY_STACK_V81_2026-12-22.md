# Corpo completo e formato de pilha do bloco 6605B680 — v81

Data: 2026-12-22  
PR: #22 — Draft

## Resultado anterior

A v80 passou no CI e não encontrou prólogo candidato entre os 256 mais próximos cujo CFG alcançasse 6605B78C. Não há CALL direto nem referência absoluta/RVA direta para 6605B680. Isso não demonstra inalcançabilidade: o endereço pode ser bloco interno ou alvo de despacho indireto.

## Objetivo v81

Estender o CFG a partir de 6605B680 até o limite 6605B900, registrar todos os RET alcançáveis, transferências indiretas de controle, operações de pilha/ESP, bytes anteriores e posteriores ao store e xrefs de CALL diretos.

## Critério de interpretação

O CFG iniciado em 6605B680 descreve somente o que é alcançável a partir desse bloco. Não transforma o bloco em entrada de função. A leitura [ESP+14h] pode depender de salvamentos de registradores ou prólogo anterior não recuperado. A identidade do objeto pai com o receiver de 66068595 continua pendente.

Análise exclusivamente estática; nenhum binário original é executado ou modificado.
