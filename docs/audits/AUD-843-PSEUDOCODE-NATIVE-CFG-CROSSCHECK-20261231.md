# AUD-843 — Validação cruzada entre pseudocódigo e CFG nativo

**Data:** 2026-12-31  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Entradas:** AUD-837, AUD-835 e AUD-840.

## Objetivo

Correlacionar os labels loc_ e as arestas lexicais de AUD-840 com os endereços iniciais dos blocos e sucessores do CFG x86 de AUD-835, para os seis procedimentos prioritários.

## Método

- A associação de cada procedimento usa listing_file do perfil AUD-837.
- Cada label de pseudocódigo é comparado por VA com o start dos blocos nativos.
- Cada aresta lexical é comparada com a lista de sucessores do bloco nativo correspondente.
- Correspondências, labels sem bloco nativo e arestas divergentes são contabilizados separadamente.

## Interpretação

NATIVE_EDGE_CONFIRMED significa apenas que o endereço de origem/destino foi mapeado e que o destino aparece entre os sucessores do CFG estático. UNMAPPED_LABEL e NO_MATCHING_NATIVE_EDGE são discrepâncias preservadas. Nenhuma aresta é corrigida automaticamente e nenhuma equivalência semântica entre blocos é afirmada.

## Artefatos

- AUD-843-PSEUDOCODE-NATIVE-CFG-CROSSCHECK.json
- AUD-843-PSEUDOCODE-NATIVE-CFG-CROSSCHECK.csv

Script: tools/vb6_pseudocode_native_cfg_crosscheck.py. Testes: tools/tests/test_vb6_pseudocode_native_cfg_crosscheck.py. A etapa CI exige seis procedimentos e labels disponíveis, mas não exige zero divergências: o objetivo é expor discrepâncias reais sem mascará-las.

**Status:** comparação estática reproduzível; não substitui validação de semântica, runtime, ABI ou TypeLib.
