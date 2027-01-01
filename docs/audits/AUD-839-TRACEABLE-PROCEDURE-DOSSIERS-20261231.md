# AUD-839 — Dossiês rastreáveis dos procedimentos prioritários

**Data:** 2026-12-31  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Referências:** AUD-832, AUD-834, AUD-835, AUD-837 e AUD-838.

## 1. Objetivo

Produzir representações de procedimento úteis para a reconstrução sem converter pseudocódigo do decompilador em fonte VB6 canônica. A etapa cruza os seis perfis AUD-837 com o listing REV32_AQ por endereço nativo normalizado e preserva corpo, labels, chamadas lexicais e variáveis temporárias.

## 2. Procedimentos incluídos

- cmdChecaInconsistencia_UnknownEvent_9
- cmdProcessar_UnknownEvent_9
- cmdVisualizar_UnknownEvent_9
- grd_UnknownEvent_14
- Proc_10_16_49BB10
- Proc_10_17_49E0A0

Cada dossier registra intervalo nativo, assinatura textual, proveniência do endereço, linhas do listing, quantidade de labels/chamadas/temporários, status de assinatura e status ABI.

## 3. Política de confiança

| Elemento | Estado |
|---|---|
| Limites nativos | Alta confiança relativa, correlacionados com AUD-834/AUD-835 |
| Associação ao objeto frmProgramacao | Alta confiança como rótulo do listing |
| Nome do procedimento | Média; endereço por nome gerado permanece heurístico |
| Tipos e parâmetros | Não resolvidos |
| ABI COM/vtable | Parcial ou não resolvida |
| Semântica de negócio | Não afirmada |
| Corpo | Pseudocódigo preservado, não compilável como fonte VB6 canônica |

Os dossiês não adicionam parâmetros ByRef, tipos, declarações de controles, assinaturas de eventos, nomes de métodos COM ou limpeza de pilha não comprovados.

## 4. Automação

- Script: tools/vb6_procedure_dossier.py.
- Testes: tools/tests/test_vb6_procedure_dossier.py.
- Entrada: listing JSON gerado a partir de Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas e ledger AUD-837.
- Saída: seis arquivos Markdown e AUD-839-PROCEDURE-DOSSIER-INDEX.json, anexados ao artefato do workflow.

O gerador exige correspondência única por VA e associação ao objeto frmProgramacao. A origem do endereço permanece explicitada como comentário de assinatura ou nome gerado.

## 5. Próximo passo da reconstrução

Com os dossiês disponíveis, a reconstrução de fonte deve começar por decompor cada procedimento em blocos de controle e expressões, anotando por linha a proveniência nativa e os contratos de helpers conhecidos. Só depois disso devem ser produzidas rotinas VB6 candidatas. O código compilável do projeto reconstruction/sorteio_vb6 continua limitado ao shell neutro e ao DTO parcial enquanto dependências COM, designers e assinaturas estiverem incompletos.

**Status:** seis dossiês de pseudocódigo rastreáveis automatizados; não são fonte VB6 final nem implementação funcional.
