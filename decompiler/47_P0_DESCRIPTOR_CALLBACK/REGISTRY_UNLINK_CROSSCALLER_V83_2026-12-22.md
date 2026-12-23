# Auditoria cruzada de helpers de desregistro — v83

Data: 2026-12-22  
PR: #22 — Draft

## Escopo
Compara callers e CFGs limitados dos helpers 6605B648, 660566E3, 6604C800 e 6604C692. O objetivo é separar operações de lista, coleção e limpeza de objeto, sem atribuir tipos não demonstrados.

## Evidência estrutural
- 6605B648 reescreve vínculos +40/+44 do nó e endpoints +48/+4C do owner indicado em +50.
- 660566E3 percorre coleção indexada e zera a entrada correspondente.
- 6604C800 zera +F8 no caminho de limpeza.
- 6604C692 consulta +40, +58, +74, +F8 e +A0, com caminhos condicionais.

## Limites
Nenhuma dessas observações prova identidade com o receiver/root de 66068595. Somente análise estática; nenhum binário executado ou modificado.
