# AUD-517 — Causa registrada da falha de consolidação Ghidra

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit histórico: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Determinar o ponto exato de falha do job consolidate do run histórico e registrar o contrato de conclusão aplicado pelo código de custódia, sem repetir a execução.

## Evidência

- Job de consolidação: 151672378245.
- Log consultado por meio da API de logs do GitHub Actions.
- Script executado no commit histórico: decompiler/18_MSVBVM60_RECOVERY/custody.py, blob 3ee1c78fce1b4c1f1598b0ec5d2a8bb7f77a2b6b.
- README histórico: decompiler/18_MSVBVM60_RECOVERY/README.md, blob 387b11f8a09d8d730a24d32e0750abfc611fcf6d.
- Job project e job historical: sucesso.
- Jobs produtores de shards consultados: sucesso.
- Job consolidate: falha.

## Causa imediata comprovada

O log mostra que a etapa `Download evidence and reconcile function inventory` executou:

`python "$SCRIPTS/custody.py" consolidate "$RUNNER_TEMP/evidence" --out "$RUNNER_TEMP/report"`

O traceback aponta para a função `consolidate`, no gate final:

`require(complete,"Ghidra recovery partial")`

A mensagem final foi:

`ValueError: Ghidra recovery partial`

## Contrato exato da validação

O código define:

`complete = analysis == "complete" and not any(counts.get(k,0) for k in ("budget_exhausted","unavailable"))`

Portanto, a recuperação somente passa se:
1. `analysis-status.txt` contiver exatamente `complete`;
2. o inventário reconciliado não contiver status `budget_exhausted`;
3. o inventário reconciliado não contiver status `unavailable`.

Antes desse gate, o código verifica:
- custódia histórica com 41 checkpoints verificados;
- identidade do commit histórico;
- integridade/manifesto do projeto e dos shards;
- marcadores de conclusão dos shards;
- ausência de duplicatas e cobertura exata do índice de funções.

O código grava `report.json` com o estado e os contadores antes de levantar a exceção. O job também publicou um artefato `msvbvm60-final-report-1` de 651 bytes após a falha, conforme o log.

## O que a evidência não permite afirmar

O traceback não revela qual subcondição tornou `complete` falso. Sem ler o `report.json` publicado ou os arquivos de status reconciliados, não é possível concluir se:
- `analysis-status.txt` era `timeout`/outro valor diferente de `complete`;
- havia funções `budget_exhausted`;
- havia funções `unavailable`;
- havia mais de uma dessas condições.

Não atribuir causa raiz mais específica sem ler o artefato de relatório. O sucesso dos jobs produtores não equivale a recuperação integral; a falha do consolidator também não prova que os dados individuais estejam corrompidos.

## Próxima ação segura

1. Consultar os metadados do artefato `msvbvm60-final-report-1` e obter sua cópia de evidência.
2. Se o conteúdo estiver acessível, verificar o relatório de 651 bytes e extrair apenas o campo analysis e os contadores statuses.
3. Comparar com `analysis-status.txt` e índices de status dos shards, sem executar o projeto Ghidra.
4. Manter qualquer inventário parcial marcado como parcial/HOLD; não reexecutar o workflow nem recalcular a análise.
5. Só propor correção do gate ou da matriz de extração após identificar a condição real que falhou.

## Limites

- Nenhum workflow foi repetido.
- Nenhum artefato foi baixado ou extraído nesta etapa.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco de dados foi acessado.
- Nenhum código funcional VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita na branch `decompiler` ou em `main`.

## Conclusão

A causa imediata está comprovada: o consolidador rejeitou a recuperação como parcial no gate de completude. A subcondição específica permanece indeterminada até leitura do relatório final de 651 bytes. A próxima etapa deve ser leitura passiva desse artefato, sem nova execução.
