# AUD-521 — Busca de destinos diretos para MethCallEngine e ProcCallEngine nos shards

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Verificar se os arquivos flows.tsv dos 16 shards históricos registram instruções de fluxo cujo destino seja um dos dois RVAs indisponíveis, sem reexecutar Ghidra.

## Alvos

- 103c99 — nome no índice: MethCallEngine; status unavailable no shard 12.
- fd05d — nome no índice: ProcCallEngine; status unavailable no shard 0.

## Método e resultado

Foram lidos os 16 arquivos flows.tsv preservados. A busca por linhas cujo campo target_rva fosse exatamente 103c99 ou fd05d não encontrou correspondências em nenhum shard.

Os fluxos internos das próprias funções indisponíveis permanecem presentes:
- MethCallEngine (103c99): o shard 12 registra uma instrução em 103ca2 com UNCONDITIONAL_JUMP para fd06c.
- ProcCallEngine (fd05d): o shard 0 registra saltos condicionais, chamadas, saltos computados e chamadas computadas; os fluxos computados aparecem sem destino resolvido em parte dos registros.

## Limite de interpretação

O resultado negativo significa apenas que os arquivos de fluxo exportados não contêm destinos diretos iguais aos dois RVAs. Não equivale a um censo de referências do ReferenceManager e não exclui:
- referências de dados;
- ponteiros/callsites indiretos;
- destinos calculados em runtime;
- referências fora dos fluxos exportados;
- dispatch por estruturas não recuperadas.

O próprio RuntimeShard.java registra destinos retornados por Instruction.getFlows(); quando o array de destinos é vazio, grava o campo target_rva vazio. Portanto, chamadas computadas não resolvidas não podem ser interpretadas como ausência de fluxo.

## Próximas ações seguras

1. Manter a ausência de destinos diretos como resultado limitado do exportador, não como prova de ausência de chamadas.
2. Correlacionar os dois RVAs com referências de dados/cross-references já existentes no projeto ou em exports estáticos independentes.
3. Priorizar a análise estática de callers/callees disponíveis e preservar os fluxos computados sem destino como lacunas.
4. Não reconstruir a semântica dos dois helpers apenas a partir dos nomes.

## Limites

- Somente os ZIPs dos shards foram lidos como dados.
- Nenhum workflow foi disparado ou repetido.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco de dados foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em `decompiler` ou `main`.

## Conclusão

Nenhum destino direto para 103c99 ou fd05d aparece nos 16 arquivos flows.tsv. O resultado não exclui referências de dados ou dispatch indireto; os dois endereços permanecem unavailable/HOLD e sem semântica comprovada.
