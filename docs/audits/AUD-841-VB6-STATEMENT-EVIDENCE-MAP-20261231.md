# AUD-841 — Mapa de evidências por instrução VB6

**Data:** 2026-12-31  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Base:** AUD-837, AUD-839 e AUD-840.

## Objetivo

Classificar cada linha observada nos seis procedimentos em categorias conservadoras: desvio condicional, GoTo, atribuição, chamada, diretiva de erro, Resume, terminador ou statement opaco. Cada registro conserva texto original, endereço inicial do procedimento, bloco e linha do listing.

## Política de reconstrução

A classificação não converte pseudocódigo em VB6 executável. Expressões, destinos, nomes de chamada e statements desconhecidos permanecem textuais. Nenhum parâmetro, tipo, ByRef, interface COM ou nome de evento é sintetizado. Statements não classificados permanecem OPAQUE_STATEMENT e são preservados.

## Artefatos

- AUD-841-VB6-STATEMENT-EVIDENCE-MAP.json
- AUD-841-VB6-STATEMENT-EVIDENCE-MAP.csv
- AUD-841-VB6-STATEMENT-EVIDENCE-MAP.md

O script tools/vb6_statement_evidence.py consome o JSON AUD-840. Os testes cobrem desvios condicionais, atribuições com propriedades, Resume, statements opacos e preservação da proveniência.

**Status:** mapa de evidências de statements; não é fonte VB6 compilável.
