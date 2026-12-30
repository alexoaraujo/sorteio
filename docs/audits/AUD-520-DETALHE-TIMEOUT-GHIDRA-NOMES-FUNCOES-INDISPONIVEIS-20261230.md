# AUD-520 — Detalhamento do timeout Ghidra e nomes das funções indisponíveis

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Aprofundar a evidência do estado timeout e associar os dois RVAs indisponíveis aos nomes presentes no índice histórico, sem iniciar Ghidra.

## Fontes preservadas consultadas

- Artefato msvbvm60-project, ID 16754611361, ZIP 6.577.190 bytes.
- Manifesto interno: commit d23aaa6d54d61f6251a31ac4d05388aa43e60f63; SHA-256 do projeto.tar.gz 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab.
- analysis.log e functions.tsv do artefato do projeto.
- Shards 0 e 12, IDs 16755240509 e 16754192868.
- RuntimeShard.java, blob d5031d086ab01626c04c2b3dac8f9d6ce7a6f7c8.

## Integridade e estado do projeto

O ZIP do projeto tem 6.577.190 bytes e SHA-256 6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c, coincidente com o digest publicado pelo GitHub Actions. O manifesto interno identifica o commit histórico e registra os hashes dos cinco arquivos. O SHA-256 de project.tar.gz coincide com o valor declarado no prior-artifacts.json.

O arquivo analysis-status.txt contém `timeout`. O índice functions.tsv contém cabeçalho mais 4.793 registros de função.

## Detalhe do timeout

O analysis.log registra:
- `Decompiler Switch Analysis`: 125.818 segundos.
- Tempo total de autoanálise: 145 segundos.
- Limite configurado em `-analysisTimeoutPerFile 120`.
- Mensagem explícita: `Analysis timed out at 120 seconds. Processing not completed for file`.

Portanto, a causa global do estado timeout é confirmada pelo próprio log. O analisador de switches excedeu o limite configurado e a autoanálise foi marcada como não concluída. Isso explica o checkpoint HOLD, mas não demonstra que esse analisador seja a causa individual das duas funções unavailable.

## Nomes associados aos dois RVAs

A leitura do índice functions.tsv associa:
- RVA 103c99: `MethCallEngine`.
- RVA fd05d: `ProcCallEngine`.

Os registros dos shards confirmam status unavailable para esses dois endereços. O exportador não gravou pseudocódigo para eles nem mensagem específica de falha. Os nomes são rótulos presentes no índice histórico; não constituem validação semântica do corpo das funções.

## Limites de interpretação

1. O timeout global é causado por análise interrompida no limite de 120 segundos; não inferir que todos os resultados candidatos estejam errados.
2. As duas funções indisponíveis não podem ser atribuídas automaticamente ao mesmo timeout global.
3. Os nomes MethCallEngine e ProcCallEngine não certificam comportamento, assinatura, convenção de chamada ou equivalência com código fonte.
4. Os registros de fluxo dos shards mostram saltos/chamadas e fluxos computados, mas não são suficientes para reconstruir a semântica das funções.
5. O inventário de 4.793 funções é parcial, conforme report.json; 4.791 candidate não significa 4.791 funções validadas.

## Próximas ações seguras

1. Procurar evidência estática independente já preservada para MethCallEngine e ProcCallEngine: disassembly, referências e pseudocódigo de callers/callees, sem executar o binário.
2. Se uma nova análise for proposta, separar autoanálise do projeto e exportação por shard; medir especificamente o custo de Decompiler Switch Analysis e manter o estado histórico intacto.
3. Não elevar o limite de tempo automaticamente sem revisar o custo, o consumo de memória e o orçamento global.
4. Instrumentar uma extração futura para registrar getErrorMessage(), duração e status por função, mantendo o resultado original imutável.
5. Manter o checkpoint histórico como HOLD até uma recuperação completa e auditável.

## Limites

- Artefato histórico lido como ZIP/JSON/TSV/log; o conteúdo do projeto Ghidra não foi aberto no Ghidra.
- Nenhum workflow foi disparado ou repetido.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado nesta auditoria.
- Nenhum banco de dados foi acessado.
- Nenhum código funcional VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em `decompiler` ou `main`.

## Conclusão

O log comprova timeout de autoanálise após 125,818 segundos no analisador Decompiler Switch Analysis, acima do limite de 120 segundos. Os dois RVAs indisponíveis correspondem aos nomes MethCallEngine e ProcCallEngine no índice. A causa individual de indisponibilidade permanece não registrada. O resultado histórico segue parcial e sem certificação de equivalência.
