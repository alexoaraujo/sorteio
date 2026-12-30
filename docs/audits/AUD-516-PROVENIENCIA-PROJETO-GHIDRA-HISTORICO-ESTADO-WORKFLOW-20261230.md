# AUD-516 — Proveniência do projeto Ghidra histórico e estado do workflow-base

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Branch de referência: decompiler

## Objetivo

Verificar os metadados de proveniência do projeto Ghidra histórico utilizado pelo restaurador e distinguir sucesso de jobs produtores de artefatos do resultado global da execução.

## Evidência consultada

- decompiler/decompiler/19_MSVBVM60_RESUME/prior-artifacts.json, blob 4aaf597ab69788c840eeddd86eeb261b158edb0a.
- Commit histórico indicado pelo manifesto: d23aaa6d54d61f6251a31ac4d05388aa43e60f63.
- Run GitHub Actions: 49293726999.
- SHA-256 de MSVBVM60.DLL indicado no manifesto: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
- SHA-256 do conteúdo do projeto Ghidra compactado indicado no manifesto: 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab.
- Artefato msvbvm60-project: ID 16754611361, 6.577.190 bytes, digest publicado pelo Actions: 6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c.
- Artefato msvbvm60-historical: ID 16753983404, 3.279 bytes.
- Artefatos shard-0 e shard-1: IDs 16755240509 e 16755880128.

## Estado real do workflow histórico

A consulta aos jobs do run 49293726999 mostra:
- job `project`: sucesso; restauração/verificação, instalação Ghidra, autoanálise limitada e upload do projeto concluídos.
- job `historical`: sucesso; validação de 41 checkpoints e upload concluídos.
- jobs shard: sucesso nos shards apresentados, incluindo exportações sem repetir autoanálise.
- job `consolidate`: falha na etapa "Download evidence and reconcile function inventory".
- O run global, portanto, não deve ser descrito como sucesso integral. Houve sucesso dos jobs produtores e falha na consolidação.

A listagem de artefatos do run confirma que os artefatos project, historical, shard-0 e shard-1 existem, não estão expirados na consulta e estão associados ao commit histórico d23aaa6d54d61f6251a31ac4d05388aa43e60f63. O prazo de expiração retornado pelo GitHub é 2027-03-14.

## Interpretação e limites

1. A proveniência declarada do projeto é específica: run 49293726999 e commit d23aaa6d54d61f6251a31ac4d05388aa43e60f63. Isso é mais preciso do que usar a ponta atual da branch `decompiler`.
2. O hash e tamanho do artefato no manifesto coincidem com os metadados publicados pelo GitHub Actions. O hash do conteúdo interno do projeto compactado permanece uma validação que o script restaurador executaria ao baixar e abrir o artefato; não foi recalculado nesta auditoria.
3. A falha de consolidação impede afirmar que o inventário consolidado daquele run foi produzido corretamente. Não invalida automaticamente os artefatos de projeto e shards, cujos jobs de produção terminaram com sucesso.
4. Não se deve usar o estado global `failure` como prova de que os artefatos individuais estão corrompidos, nem o sucesso dos jobs individuais como prova de que a consolidação foi correta.
5. O workflow atual precisa preservar a identidade do projeto histórico e registrar separadamente o resultado da restauração, dos shards e da consolidação.

## Próximas ações seguras

1. Examinar o log/causa da etapa de consolidação que falhou, sem rerun.
2. Comparar o manifesto de proveniência com os arquivos de inventário/checkpoints preservados.
3. Se houver leitura de artefato, validar apenas cópia de evidência, sem executar binários do conteúdo.
4. Reconciliar os resultados de shard de modo independente antes de eleger um inventário de funções canônico.
5. Manter explícito que o projeto Ghidra restaurado é o do commit histórico d23aaa6d54d61f6251a31ac4d05388aa43e60f63, não uma análise garantidamente idêntica à ponta atual de `decompiler`.

## Limites

- Nenhum workflow foi disparado ou repetido.
- Nenhum artefato foi baixado ou extraído nesta etapa; foram consultados apenas metadados do GitHub Actions.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco de dados foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em `decompiler` ou `main`.

## Conclusão

O projeto Ghidra histórico possui identidade de origem verificável por run, commit, tamanho e digest do artefato Actions. Os jobs produtores relevantes tiveram sucesso, mas a consolidação do run falhou. A próxima auditoria deve analisar a falha de consolidação e a evidência shard antes de aceitar um inventário consolidado.
