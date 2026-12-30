# AUD-557 — Cobertura de hashes internos e manifests dos artefatos shard históricos

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 06c48787ca4fa0c1ddbf81adae7e9581a3663244

## Objetivo

Verificar quais hashes e dados de proveniência internos dos artefatos estão efetivamente documentados em AUD-516/518/519/520 e separar digests do ZIP Actions de hashes dos membros internos. Não baixar artefatos nem assumir hashes não registrados.

## Evidência documental examinada

Foram relidos:
- AUD-516 — proveniência do projeto Ghidra histórico;
- AUD-518 — relatório final histórico;
- AUD-519 — localização dos dois RVAs unavailable;
- AUD-520 — detalhe do timeout e nomes das funções.

## Hashes e proveniência documentados

### Projeto Ghidra
- Artifact ID: 16754611361.
- Tamanho ZIP: 6.577.190 bytes.
- SHA-256 ZIP publicado pelo Actions: 6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c.
- SHA-256 interno de project.tar.gz declarado no manifesto: 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab.
- O hash do ZIP coincide com o digest Actions. O hash interno de project.tar.gz foi registrado como valor declarado e coincidente com o prior-artifacts.json, mas AUD-516 ressalva que não foi recalculado nesta auditoria.

### Relatório final
- Artifact ID: 16756265310.
- SHA-256 ZIP publicado pelo Actions: 8b1aca2c7740eb551fb215947a6bba5bb90e8a2576d342e7b743a5484d84abbd.
- SHA-256 interno de report.json: 64a7605e71265a490366228cd786dbb373000dbd3c8351b660be3a5ec416e0fa.
- Tamanho de report.json: 300 bytes.

### Shards 0 e 12
- Shard 0: Artifact ID 16755240509; tamanho 180.827 bytes; digest ZIP Actions 324dca31194e3c2bfa3430c003fdb6156fb9f6a0dd52fb2171209448234e9a4b.
- Shard 12: Artifact ID 16754192868; tamanho 189.296 bytes; digest ZIP Actions bb0fa4ef17d300f2f7ac22d4b158d66ff5cb1c4c6ead6d204336fed21097d711.
- AUD-519 registra que os manifests dos 16 shards identificam o commit histórico d23aaa6d54d61f6251a31ac4d05388aa43e60f63.
- AUD-519 documenta as funções unavailable e seus shard numbers.
- Os relatórios não fornecem SHA-256 individual dos membros internos dos ZIPs shard (por exemplo, functions.tsv, flows.tsv, pseudocode/*.c ou manifest.json).

## Distinção necessária

Há três classes de integridade distintas:
1. Digest do ZIP Actions: publicado pela API e disponível para validar o arquivo completo após download.
2. Hashes internos do projeto/report: alguns estão declarados em manifests e relatórios, com diferentes níveis de verificação já documentados.
3. Hashes dos membros dos shards: não foram preservados nos relatórios examinados.

Não reutilizar o digest ZIP como se fosse hash de functions.tsv ou de pseudocode/*.c. Não inventar hash de membro. A presença de commit SHA no manifest comprova proveniência declarada, não integridade criptográfica de cada arquivo interno.

## Requisitos para futura custódia

Após autorização explícita de download:
- validar o SHA-256 do ZIP completo contra AUD-553;
- registrar listagem de todos os membros e tamanhos;
- calcular SHA-256 de cada membro relevante e preservar em novo manifesto de custódia;
- comparar manifest.json e commit SHA com d23aaa6d54d61f6251a31ac4d05388aa43e60f63;
- preservar os hashes novos sem substituir valores antigos;
- documentar qualquer diferença entre membros de shards e as sínteses AUD-519/521/523/525.

A ausência de hashes internos anteriores não invalida os digests ZIP publicados; apenas limita a comparação histórica membro-a-membro.

## Decisão

A proveniência externa dos artefatos está documentada por ID, nome, tamanho, digest Actions e run. Os hashes de membros internos dos shards não estão disponíveis nos relatórios atuais. Não há necessidade de recuperar os ZIPs apenas para preencher hashes nesta etapa, pois isso exigiria autorização explícita de download.

Manter HOLD. Nenhum artefato foi baixado ou aberto.

## Segurança e integridade

Somente documentos e metadados já consultados foram analisados. Nenhum ZIP foi baixado ou extraído. Nenhum membro foi aberto. Nenhum workflow foi executado. Nenhum Ghidra/ProgramDB/DBHandle foi aberto. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum código VB6/C#/Python foi alterado.

## Próxima etapa — AUD-558

Preparar uma matriz de seleção dos membros internos que seriam necessários em uma futura análise documental dos shards 0 e 12, distinguindo arquivos obrigatórios, opcionais e proibidos de executar. Não baixar nem extrair artefatos. A recuperação permanece HOLD.
