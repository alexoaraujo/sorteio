# AUD-971 — Errata de semântica late-bound no def-use de frmConfigGeralRodada

Data: 2027-01-02
Escopo: correção interpretativa da AUD-970, sem alteração da extração ObjectInfo.

## Correção

A AUD-970 correlacionou corretamente o getter slot `+0x37C` ao controle nativo `cboTipoRodada`, e `+0x380` a `chkHabilitarPreVenda`. Entretanto, a denominação de `0x2E`/`0x2F` como DISPIDs e o rótulo `cboTipoRodada.Value` ultrapassavam a evidência.

A AUD-468 (2026-12-30), que examinou diretamente `0047C600–0047C7E0`, estabelece que:

- `0x2E` é um imediato passado à chamada late-bound; não foi provado como DISPID, índice de controle ou nome de membro.
- O resultado da chamada em `0047C63D` fica no VARIANT local `[EBP-0x4C]`.
- Esse resultado é comparado por `__vbaVarCmpEq` com um temporário inicializado com DWORD `0x8003`, e o resultado passa por `rtcImmediateIf`.
- O significado do temporário `0x8003`, o valor de enumeração e a semântica exata do ramo permanecem não resolvidos.
- O objeto receptor é o objeto da rotina em `[EBP+8]`; a interface/classe COM não foi identificada na AUD-468.

A nova correlação ObjectInfo da AUD-970 restringe o receptor do getter `+0x37C` ao controle `cboTipoRodada`, mas não resolve o membro late-bound. Para `chkHabilitarPreVenda`, o imediato `0x2F` também deve permanecer apenas como argumento observado; não transferir o nome `ISSCheck.Value` de outro controle.

## Estado corrigido

- `Fl_ValorPremioFixo`: proveniência do valor = resultado late-bound de `cboTipoRodada`, seguido de comparação Variant e `rtcImmediateIf`; membro e regra de negócio não identificados.
- `TipoRodada`: resultado Variant do mesmo controle `cboTipoRodada` é concatenado ao SQL; membro não identificado.
- `Fl_HabilitarPreVenda`: resultado late-bound de `chkHabilitarPreVenda` passa por `__vbaI4Var`; membro/interface não identificados.
- A identidade dos controles e os getter slots continuam confirmados pelo ObjectInfo nativo `0040F88C`/`0040F90C`.

Os CSVs e o texto da AUD-970 foram corrigidos para remover a atribuição de nomes de membros não demonstrados. Não há mudança na contagem de 36 controles ou nos 13 campos do UPDATE.
