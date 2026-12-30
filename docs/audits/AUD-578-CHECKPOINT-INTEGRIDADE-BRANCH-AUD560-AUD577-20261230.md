# AUD-578 — Checkpoint de integridade da branch e trilha AUD-560 a AUD-577

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 7002cb1faefe796479b90c07ff0a2f83d3aa8171

## Objetivo

Verificar a presença dos relatórios AUD-560 a AUD-577, a sequência dos commits recentes, o estado final da branch autorizada e a ausência de novas alterações em main. Nenhuma escrita fora desta branch.

## Resultado do inventário

A árvore recursiva do commit 7002cb1faefe796479b90c07ff0a2f83d3aa8171 contém os 18 arquivos:
- AUD-560 a AUD-569: 10 relatórios;
- AUD-570 a AUD-577: 8 relatórios.

Os identificadores são sequenciais, sem lacuna ou duplicidade no intervalo examinado.

## Sequência dos commits recentes

Os commits mais recentes formam cadeia linear de pais, com cada commit tendo como pai o HEAD anterior. O trecho AUD-560 a AUD-577 foi publicado em sequência, sem merge commit no intervalo consultado.

HEAD da branch autorizada no checkpoint:
- 7002cb1faefe796479b90c07ff0a2f83d3aa8171

HEAD de main no checkpoint:
- 3486c9400db51205f512681472efee71cd3ae342

O commit de main permanece no commit que contém o incidente AUD-530 documentado em AUD-532. Nenhuma remediação, revert, reset ou force-push foi executado.

## Alterações de conteúdo recentes

- AUD-561 a AUD-575: documentação de auditoria.
- AUD-576: registro da correção documental Python.
- AUD-577: revisão dos READMEs C#/VB6/Python.
- README Python: atualizado para distinguir 50 métodos test_* estáticos na árvore atual de 38 testes aprovados em execução histórica AUD-391.

Não foram alterados fontes VB6/C#/Python/C, workflows, configuração de infraestrutura ou banco de dados nesta sequência.

## Estado das linhas de trabalho

### Body ownership Ghidra
HOLD. Schemas e dependências lógicas estão documentados; registros reais Program Data Map, ADDRESS MAP, Symbols, Function Data e SCOPE ADDRESSES não foram lidos. Não há prova de que 0xFD06C pertença ao corpo de ProcCallEngine.

### Aplicativo Sorteio
Reconstrução incremental. Classificador DWORD consistente entre C/C#/Python. RNG/seqüência e contratos ADO possuem evidências e validações históricas documentadas. VB6 permanece shell/DTO parcial. Slots COM e handlers sem contrato continuam desconhecidos.

### SQL
Sem conexão ou execução. Adaptadores tipados permanecem documentados; integração deve ocorrer apenas em clone isolado com esquema compatível e dados sintéticos, mediante autorização.

### Testes
Não foram executados testes nesta sequência. Os 50 métodos Python são contagem estática; a última execução histórica registrada foi 38/38 em AUD-391. C# build/self-test é histórico em staging com .NET 10 e roll-forward; runtime nativo .NET 8 não foi validado. VB6 não foi compilado nem aberto no IDE.

## Decisão

Checkpoint íntegro para AUD-560 a AUD-577. A branch autorizada permanece isolada. Não há ação segura de código adicional para body ownership sem novo artefato ou autorização. Próximo trabalho deve usar evidência nova ou testes isolados explicitamente autorizados, sem repetir buscas estáticas já encerradas.

## Segurança e integridade

Nenhum workflow foi executado. Nenhum merge/promoção ocorreu. Nenhum reset/force-push foi executado. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhuma conexão SQL ou Neon foi aberta. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado nesta etapa.

## Próxima etapa — AUD-579

Iniciar uma revisão de cobertura de contratos e rastreabilidade para a rotina de sorteio de 90 bolas, comparando AUD-369/370/371/372/373/376/377/378/379 com os arquivos C#/Python versionados. Procurar divergências documentais ou lacunas de teste que possam ser corrigidas sem runtime legado ou banco. Não alterar o algoritmo sem evidência direta e manter o VB6 parcial.
