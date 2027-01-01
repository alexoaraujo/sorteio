# AUD-900 — correção semântica dos slots COM de Labels em `LimpaTela`

**Data:** 2027-01-01  
**Alvo:** `frmSorteioRandomico.Proc_15_21_4BCDF0`  
**Escopo:** reconciliar cinco chamadas que `LIMPA_TELA_EXTRA.csv` rotulou por nome de propriedade com a IID e os offsets de vtable observados.

## Evidência do contrato

O endereço IID pointer `00419F6C` é associado à interface `VB6._Label`, IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`, no inventário `COM_VTABLE_CALLS_FORM_FLOW.csv` e no mapa consolidado `COM_VTABLE_SLOT_MAP_FORM_FLOW.csv`. O mapa resolve os slots observados desta interface:

| Slot | Membro VB6._Label | Chamadas de referência no mapa |
|---:|---|---|
| `+0x50` | `get_Caption` | 4 |
| `+0x54` | `put_Caption` | 14 |
| `+0x6C` | `put_Left` | 2 |
| `+0x7C` | `put_Width` | 2 |
| `+0x8C` | `put_Enabled` | 2 |
| `+0xEC` | `put_DragMode` | 1 |

O slot `+0x54` dos 15 setters de Caption vazio de `LimpaTela` é consistente com `put_Caption`. Para os cinco calls abaixo, a leitura direta do assembly confirma os offsets usados em `call [vtable+offset]`, e a IID do receiver é o mesmo ponteiro `00419F6C`.

## Rótulos auxiliares contraditos

| VA | Controle | Rótulo anterior em `LIMPA_TELA_EXTRA.csv` | Slot | Membro resolvido |
|---|---|---|---:|---|
| `004BD4EB` | `lblRodada` | `ForeColor.put` | `+0x6C` | `VB6._Label.put_Left` |
| `004BD570` | `lblRodada` | `Top.put` | `+0x7C` | `VB6._Label.put_Width` |
| `004BD5F5` | `lblRodada` | `Height.put` | `+0x8C` | `VB6._Label.put_Enabled` |
| `004BD702` | `lblAviso` | `ForeColor.put` | `+0x6C` | `VB6._Label.put_Left` |
| `004BD784` | `lblAviso` | `Alignment.put` | `+0xEC` | `VB6._Label.put_DragMode` |

Os valores imediatos observados junto às chamadas são preservados como evidência bruta: `0`, `0x42F00000`, `0x437F0000`, `0` e `2`. Não se convertem esses valores em unidades/semântica de UI além do que o método da interface autoriza.

## Conclusão

Os nomes `ForeColor.put`, `Top.put`, `Height.put` e `Alignment.put` nessas cinco linhas de `LIMPA_TELA_EXTRA.csv` são incompatíveis com a IID `_Label` e os slots resolvidos pela TypeLib/mapa COM. Eles não devem ser usados para reconstruir o código. A interpretação corrigida é `put_Left`, `put_Width`, `put_Enabled` e `put_DragMode`, respectivamente.

A divergência também mostra por que a identificação do membro deve priorizar IID + slot e bytes de callsite, não nomes provisórios anotados em inventários auxiliares. A auditoria não afirma que esses valores representem a intenção funcional original; apenas corrige a identidade do membro COM invocado.

## Efeito sobre AUD-899

AUD-899 continua válida quanto à identificação dos controles-alvo e dos 15 setters `put_Caption`. Esta auditoria complementa a resolução dos membros adicionais e substitui as descrições conflitantes do inventário auxiliar. Nenhum fonte VB6 original foi alterado ou sintetizado.

## Fontes

- `Nova pasta/frmSorteioRandomico.frm`, bytes/calls em `004BD4EB`, `004BD570`, `004BD5F5`, `004BD702`, `004BD784`.
- `15_SORTEIO_EXE/03_CONTRATOS/COM_VTABLE_CALLS_FORM_FLOW.csv`.
- `15_SORTEIO_EXE/03_CONTRATOS/COM_VTABLE_SLOT_MAP_FORM_FLOW.csv`.
- `15_SORTEIO_EXE/02_CODIGO/SORTEIO/COM_VTABLE_SLOTS.md`.
- `15_SORTEIO_EXE/03_CONTRATOS/LIMPA_TELA_EXTRA.csv` (somente como fonte dos rótulos antigos a corrigir).
- `AUD-899-LIMPA-TELA-CONTROL-SLOT-MAPPING-20270101.md`.
