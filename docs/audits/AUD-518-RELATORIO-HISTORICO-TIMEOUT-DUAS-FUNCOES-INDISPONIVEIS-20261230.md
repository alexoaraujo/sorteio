# AUD-518 — Resultado do relatório histórico: timeout e duas funções indisponíveis

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Ler passivamente o artefato final de relatório que foi publicado apesar da falha de consolidação, para determinar qual condição tornou o checkpoint de recuperação parcial.

## Artefato consultado

- Nome: msvbvm60-final-report-1.
- ID: 16756265310.
- Tamanho no GitHub Actions: 651 bytes.
- SHA-256 publicado pelo Actions: 8b1aca2c7740eb551fb215947a6bba5bb90e8a2576d342e7b743a5484d84abbd.
- ZIP contém manifest.json e report.json.
- Manifesto: commit d23aaa6d54d61f6251a31ac4d05388aa43e60f63; source_sha256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
- Hash interno de report.json: 64a7605e71265a490366228cd786dbb373000dbd3c8351b660be3a5ec416e0fa; tamanho 300 bytes.

## Conteúdo factual do report.json

- analysis: timeout
- functions: 4793
- historical_verified: 41
- statuses.candidate: 4791
- statuses.unavailable: 2
- recovery_checkpoint: HOLD
- equivalence_certified: false
- scope: all indexed functions; candidates only; unrecognized functions not excluded

## Causa específica confirmada

O gate de consolidação exige analysis == complete e ausência de status budget_exhausted e unavailable. O relatório demonstra duas violações simultâneas:
1. O estado da análise Ghidra foi timeout, não complete.
2. Duas funções do inventário foram classificadas como unavailable.

Logo, a mensagem `Ghidra recovery partial` é coerente com os dados do relatório. A auditoria anterior AUD-517 identificava as condições possíveis; esta auditoria confirma quais ocorreram.

## Interpretação

As 4.791 funções candidate não são prova de código fonte original, nem de equivalência funcional. O relatório declara explicitamente equivalence_certified=false e restringe o escopo a candidatos do inventário, sem excluir funções não reconhecidas.

As duas funções unavailable devem ser identificadas nos artefatos dos shards antes de qualquer tentativa de recuperação pontual. O timeout global também deve permanecer registrado como limitação da análise histórica; não se deve apagar ou reinterpretar esse estado.

## Próximas ações seguras

1. Localizar os dois RVAs classificados como unavailable nos artefatos dos 16 shards, sem reexecutar Ghidra.
2. Verificar se a indisponibilidade decorreu de endereço não mapeado, falha de decompilação, limite de orçamento ou outra condição registrada pelo exportador. Não presumir causa.
3. Relacionar os dois RVAs com os inventários estáticos já existentes e documentar o impacto.
4. Manter o checkpoint histórico como HOLD e não promover 4.791 candidatos a código-fonte equivalente.
5. Se uma recuperação adicional for necessária, planejar execução isolada e autorizada, com orçamento e proveniência novos; não modificar o resultado histórico.

## Limites

- Artefato de relatório baixado e lido como dados; nenhum binário do projeto foi executado.
- Nenhum workflow foi repetido.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco de dados foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em `decompiler` ou `main`.

## Conclusão

A falha histórica tem causa específica comprovada: análise Ghidra encerrada por timeout e duas funções indisponíveis. O checkpoint permanece HOLD e a equivalência não foi certificada. A próxima etapa é localizar os dois registros nos shards preservados, sem nova análise.
