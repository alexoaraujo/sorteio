# AUD-844 — Triagem de prontidão para reconstrução de fonte VB6

**Data:** 2026-12-31  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Base:** listing REV32_AQ, AUD-837 e AUD-839–AUD-843.

## Objetivo

Classificar os 142 procedimentos por sinais lexicais de dependência COM, DispID, helpers runtime e scaffolding de tratamento de erro, destacando rotinas que merecem revisão manual antes da tentativa de escrever código VB6 candidato.

## Tiers

- LOWER_COM_DEPENDENCY_MANUAL_REVIEW: nenhum token Unknown_VTable_Call/DispID observado; ainda exige revisão de chamadas e tipos.
- ERROR_WRAPPER_ONLY_CANDIDATE: padrão Proc_004D89D0 + PropBag.ReadProperty + call Exit Sub sem chamadas não-framework; é apenas candidato de wrapper, não prova de ausência de lógica.
- RUNTIME_HELPER_REVIEW: múltiplos nomes __vba observados.
- COM_DISPATCH_UNRESOLVED: chamadas Unknown_VTable_Call ou DispID presentes.

O tier é ordenação de inspeção, não confiança semântica. Nenhum tier declara que um procedimento compila.

## Automação

- Script: tools/vb6_source_reconstruction_readiness.py.
- Testes: tools/tests/test_vb6_source_reconstruction_readiness.py.
- Entradas: listing JSON e seis perfis AUD-837.
- Saídas: JSON, CSV e Markdown AUD-844.
- CI valida 142 procedimentos, seis perfis prioritários e o status NOT_ASSESSED de compilabilidade.

## Resultado observado no CI

A execução #225 classificou os 142 procedimentos:
- COM_DISPATCH_UNRESOLVED: 79.
- LOWER_COM_DEPENDENCY_MANUAL_REVIEW: 60.
- RUNTIME_HELPER_REVIEW: 3.
- Perfis prioritários AUD-837 cobertos: 6.

Nenhum procedimento foi declarado compilável. Os 60 do tier de menor dependência COM são apenas candidatos à revisão manual, não uma aprovação automática para inclusão no VBP.

## Política de segurança de reconstrução

Não gerar declarações de parâmetros, tipos, interfaces, controles ou chamadas substitutas a partir de nomes isolados. Procedimentos com COM/DispID não resolvidos permanecem bloqueados para conversão executável. Wrappers de erro devem ser separados da lógica de negócio antes de reconstruir qualquer método.

**Status:** triagem automatizada concluída no escopo estático; próxima etapa é revisão humana/estrutural dos candidatos de menor dependência COM e dos contratos ainda ausentes.
