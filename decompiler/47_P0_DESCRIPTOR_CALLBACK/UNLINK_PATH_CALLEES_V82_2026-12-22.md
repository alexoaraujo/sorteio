# Auditoria dos callees do fluxo de desvinculação — v82

Data: 2026-12-22  
PR: #22 — Draft

## Objetivo

A v81 recuperou o CFG limitado de 6605B680. A v82 registra os contratos imediatos dos CALLs observados nesse fluxo e faz disassembly limitado dos respectivos destinos:

- 6605B6DE → 660566E3
- 6605B6F8 → 6604C692
- 6605B702 → 6604C800
- 6605B77F → 6605B648

## Limites

Os nomes de papel são rótulos provisórios, não semântica confirmada. As listagens não provam fronteiras completas de função, tipo de objeto, ownership, nem origem da entrada em 6605B680. A ausência de CALL direto para 6605B680 não exclui despacho indireto.

A identidade do objeto carregado de [ESP+14h] com o receiver de 66068595 permanece não demonstrada. Análise estática; nenhum binário é executado ou modificado.
