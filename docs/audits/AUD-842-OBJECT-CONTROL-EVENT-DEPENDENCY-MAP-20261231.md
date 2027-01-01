# AUD-842 — Mapa lexical de objetos, controles, eventos e dependências

**Data:** 2026-12-31  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Fontes:** listing REV32_AQ, AUD-838, AUD-839, AUD-840 e AUD-841.

## Objetivo

Consolidar, por objeto, os procedimentos, endereços, identificadores de controles referenciados, sufixos semelhantes a eventos, placeholders UnknownEvent e chamadas lexicais que coincidem com nomes de procedimentos do mesmo objeto.

## Regras de evidência

- Os 18 nomes de objetos e 142 procedimentos vêm do listing; prefixos são candidatos, não prova de classe.
- Identificadores cmd/txt/lbl/tmr/cbo/grd e similares são referências textuais; não provam classe, propriedade, tipo ou existência no designer.
- Sufixos de eventos e UnknownEvent permanecem candidatos lexicais; dispatch fica NOT_PROVEN_STATIC_LABEL_ONLY.
- Chamadas com nome idêntico a outro procedimento no mesmo objeto são arestas candidatas, não prova de alvo nativo nem de execução.
- Sem FRM/FRX, VDD corroborado e TypeLib suficiente, identidade de classe, propriedades e interfaces permanecem não resolvidas.

## Automação

- Script: tools/vb6_object_control_event_map.py.
- Testes: tools/tests/test_vb6_object_control_event_map.py.
- Saídas: AUD-842-OBJECT-CONTROL-EVENT-MAP.json, CSV e Markdown.
- Workflow: VB6 TypeLib parser validation; verifica 18 objetos, 142 procedimentos e preservação do status não comprovado para classes e dispatch.

**Status:** mapa lexical integrado; não substitui designers nem confirma eventos ou classes COM.
