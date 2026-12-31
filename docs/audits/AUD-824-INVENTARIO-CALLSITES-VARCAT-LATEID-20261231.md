# AUD-824 — Inventário de callsites reais VarCat e LateIdCallLd

Data: 2026-12-31  
Branch: reconstruction/vb6-source-parser-20261230  
Fonte: PE_MAP_A_3.txt, blob SHA-1 9ba3bf684baa6ad6703d36af49556887785a3179.

## Escopo

AUD-823 resolveu os imports IAT. Esta etapa deixa de contar sequências LEA/PUSH/CALL por slot (que podem repetir o mesmo callsite) e conta instruções CALL reais no dump para dois helpers prioritários. Foram extraídas as oito instruções anteriores e quatro posteriores a cada chamada, além de uma verificação simples de ADD ESP imediatamente posterior.

## Resultado

| Helper | CALLs reais no dump | Imediato ADD ESP após CALL |
|---|---:|---:|
| __vbaVarCat (IAT 0040126C) | 20 | 0 |
| __vbaLateIdCallLd (IAT 004011D4) | 53 | 53 (50 com 16 bytes; 3 com 32 bytes) |
| **Total** | **73** | **53** |

A contagem de AUD-822 (76 e 99 sequências, respectivamente) representa referências de endereço por slot em uma janela heurística, não chamadas distintas. A contagem de instruções CALL é 20 e 53.

## Observações

- Para __vbaLateIdCallLd, as 53 chamadas têm ADD ESP imediatamente depois: 50 removem 16 bytes e 3 removem 32 bytes. Isso demonstra cleanup físico do caller, não a assinatura semântica completa.
- Para __vbaVarCat, não foi observado ADD ESP imediatamente depois em nenhum dos 20 callsites; o próximo comando no dump é outra instrução. Isso é compatível com cleanup pelo callee, mas a conclusão sobre ret N exige desmontar o entrypoint export 452 (VA 660E5E41) e confirmar o epílogo.
- O número de pushes entre as oito instruções anteriores não deve ser interpretado como número de parâmetros: instruções LEA e chamadas anteriores intercalam a preparação dos argumentos. O CSV preserva o contexto para rastreamento individual.
- Não se infere ainda que todo endereço LEA passado a esses helpers seja um destino de escrita. A classificação depende do ABI exato e da ordem dos argumentos em cada callsite.

## Artefatos

CSV: DE_HELPER_VARCAT_LATEID_CALLSITE_CONTEXT.csv, com 73 linhas de dados, uma por instrução CALL encontrada.

## Próxima etapa

Desmontar estaticamente os exports 452 (__vbaVarCat) e 283 (__vbaLateIdCallLd) na DLL hash identificada, determinar convenção de limpeza, offsets de argumentos e uso dos ponteiros. Correlacionar os contratos com cada callsite, sem executar a DLL.
