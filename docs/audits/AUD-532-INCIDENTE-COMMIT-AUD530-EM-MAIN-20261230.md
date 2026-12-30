# AUD-532 — Registro de incidente: commit AUD-530 criado inadvertidamente em main

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch de documentação autorizada:** `docs/aud-242-form-descriptor-20261228`  
**HEAD autorizado verificado antes desta escrita:** `abdd1a631ec42469bdb014776ef90c55f4b2eabd`

## 1. Incidente confirmado

Durante a primeira tentativa de publicação da AUD-530, a operação de criação de arquivo foi enviada sem o parâmetro de branch. A API aplicou o commit à branch padrão do repositório.

A verificação atual da referência `main` confirmou:
- HEAD de `main`: `3486c9400db51205f512681472efee71cd3ae342`;
- commit pai: `3cecf857b7163cde65c24f44a4db1f57159f9dd7`;
- único arquivo alterado: `docs/audits/AUD-530-PROVENIENCIA-GHIDRA-E-BLOQUEIO-CARREGAMENTO-20261230.md`;
- operação: arquivo adicionado, 72 linhas adicionadas, nenhuma remoção.

Portanto, a primeira escrita não autorizada não foi apenas uma tentativa: ela está efetivamente no HEAD atual de `main`.

## 2. Publicação correta na branch autorizada

A AUD-530 foi posteriormente criada de forma explícita na branch autorizada:
- commit correto: `173bdbc4c9d02dd6d7a899a78917af72cc41daa1`;
- blob: `db5149a2c4be983fc3cfe868848d385ea53537b7`;
- arquivo: `docs/audits/AUD-530-PROVENIENCIA-GHIDRA-E-BLOQUEIO-CARREGAMENTO-20261230.md`;
- readback confirmado na branch autorizada.

A existência da cópia correta na branch autorizada não desfaz nem remove o commit inadvertido de `main`.

## 3. Contenção aplicada

- Não foi feita nova escrita em `main`.
- Não foi executado revert, reset, cherry-pick ou force-push.
- Não foram alteradas as branches `decompiler` ou `main` nesta etapa.
- A documentação e o trabalho subsequente permanecem restritos à branch autorizada.

Essa contenção evita agravar o incidente com outra alteração não autorizada. O commit em `main` permanece presente e requer tratamento por responsável com autorização explícita para essa branch.

## 4. Prevenção

Para cada escrita futura:
1. consultar o HEAD da branch autorizada imediatamente antes da operação;
2. enviar o nome explícito da branch no parâmetro `branch`;
3. conferir o commit retornado e seu pai;
4. consultar o HEAD da branch autorizada após a escrita;
5. ler novamente o arquivo na branch autorizada e comparar conteúdo, blob SHA e contagem de linhas;
6. se o commit aparecer em outra branch, interromper escritas e registrar o incidente, sem tentar corrigir automaticamente.

## 5. Escopo e impacto observado

O commit inadvertido adicionou somente o relatório AUD-530. A auditoria não encontrou, no commit examinado, alteração de código VB6, C#, Python, workflow ou configuração. Não se afirma que não existam outros efeitos fora desse commit; a constatação é limitada aos metadados de commit consultados.

## 6. Decisão

**INCIDENTE REGISTRADO — contenção aplicada, remediação pendente de autorização.** Não modificar `main` para corrigir o incidente sem autorização explícita. Prosseguir somente na branch `docs/aud-242-form-descriptor-20261228`, com verificação de HEAD antes e depois de cada escrita.
