# AUD-577 — Revisão de afirmações de validação nos READMEs C# e VB6

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: e70fd17a0fe3b37b08f516af9fefcc148bcb0ef7

## Objetivo

Verificar se os READMEs C# e VB6 descrevem corretamente o estado de build, testes, IDE, equivalência e integração, comparando as afirmações com relatórios de execução preservados. Confirmar também a correção documental Python da AUD-576.

## Arquivos examinados

- reconstruction/sorteio_vb6/README.md
- reconstruction/sorteio_csharp/README.md
- reconstruction/sorteio_python/README.md
- docs/audits/AUD-363, AUD-379, AUD-391, AUD-575 e AUD-576.

## 1. VB6

O README declara:
- projeto Standard EXE mínimo e isolado;
- frmMain sem controles ActiveX;
- ausência de referências externas/COM/OCX;
- projeto-fonte canônico original ausente;
- não compilado nem aberto no IDE VB6 nesta etapa;
- DTO cSorteioRandomicoState parcial.

As afirmações são coerentes com os arquivos versionados e com as limitações da reconstrução. Não há alegação de compilação ou equivalência funcional. Nenhuma atualização necessária.

## 2. C#

O README declara:
- target .NET 8;
- build Release e self-test históricos aprovados em staging;
- ambiente com runtime .NET 10, sem runtime .NET 8;
- self-test executado com DOTNET_ROLL_FORWARD=Major;
- integração SQL não executada;
- equivalência integral ao VB6 não alegada.

AUD-391 e AUD-363 sustentam as afirmações históricas de build/self-test e o limite de runtime. O README não declara validação nativa em .NET 8. Nenhuma atualização necessária.

## 3. Python

A AUD-576 atualizou o README para distinguir:
- AUD-379: 26 testes aprovados em snapshot anterior;
- AUD-391: 38/38 testes aprovados no staging em snapshot posterior;
- AUD-575: 50 métodos test_* em oito arquivos na árvore atual, contagem estática;
- nenhuma alegação de que os 50 métodos atuais foram executados.

O texto foi relido após commit 7a8309436b54ff5b34d10704071919d116ff6e50, blob 338ad07f2c50afe4523744858aa42a3cb61804cb, e está coerente com a evidência.

## 4. Decisão

Nenhuma atualização adicional nos READMEs C# ou VB6 é necessária. O README Python já foi corrigido. Não alterar código nem afirmar build/testes atuais sem execução registrada.

## Segurança e integridade

Nenhum arquivo foi alterado nesta auditoria. Nenhum build/teste foi executado. Nenhum executável ou runtime foi iniciado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhuma conexão SQL foi aberta. Nenhum banco de produção/Neon foi acessado. Nenhum SQL/DML foi executado.

## Próxima etapa — AUD-578

Fazer uma revisão final da branch autorizada: verificar sequência e presença dos relatórios AUD-560 a AUD-577, confirmar os últimos commits/blob SHAs e garantir que main permaneça inalterada. Não executar workflow, merge, promoção ou reset. Se a trilha estiver íntegra, registrar o checkpoint e identificar apenas ações que dependem de autorização/evidência externa nova.
