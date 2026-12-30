# AUD-597 — Checkpoint AUD-592–AUD-596 e política de confirmação de escrita

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 48e496b9dc0160d5ae6a8322b06b25f58d46f7c8

## Objetivo

Confirmar a presença e sequência dos relatórios AUD-592 a AUD-596, registrar o plano de validação isolada e consolidar a regra de confirmação para métodos públicos de repositório SQL.

## Integridade

HEAD da branch autorizada:
- 48e496b9dc0160d5ae6a8322b06b25f58d46f7c8

HEAD main:
- 3486c9400db51205f512681472efee71cd3ae342

Os cinco relatórios AUD-592–AUD-596 estão presentes, sem lacunas. Os commits recentes formam uma cadeia linear de pais. main não foi alterada e o incidente AUD-530 permanece sem remediação, conforme AUD-532.

## Estado da validação isolada

AUD-592/AUD-595 especificam comandos e pré-condições para Python e C#:
- Python compileall e unittest discovery, usando PYTHONPATH=src;
- C# dotnet build Release e --self-test;
- connection string ausente;
- nenhum comando CLI de escrita;
- nenhum runtime legado ou SQL.

Nenhum comando foi executado. A execução permanece pendente de autorização operacional/staging.

## Política de confirmação

AUD-596 confirma:
- CLI Python exige --confirm-write e connection string;
- CLI C# exige --sorteio, --confirm-write e connection string;
- --self-test C# é ramo separado e não abre conexão;
- repositórios públicos podem executar SQL quando chamados diretamente.

Qualquer futura UI, serviço ou integração deve aplicar autorização/confirmação na camada chamadora antes de invocar os métodos públicos. Não expor os repositórios diretamente como ações sem gate.

## Pendências

1. Executar testes/build isolados após autorização.
2. Obter runtime .NET 8 nativo para validação além do roll-forward histórico.
3. Recuperar o dump original/callgraph necessário para proveniência de arg_C em Proc_15_19.
4. Obter registros reais ou export autorizado para body ownership Ghidra.
5. Obter fonte/designer VB6 original para controles e eventos ausentes.

## Decisão

Checkpoint íntegro. A branch permanece isolada. Nenhuma integração SQL está autorizada. A próxima ação útil depende de autorização de staging para executar a validação unitária, não de mais alterações de código sem resultados.

## Segurança e integridade

Nenhum build/teste foi executado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhum workflow, merge, promoção, reset ou force-push foi executado.

## Próxima etapa — AUD-598

Revisar se o repositório tem workflows existentes que possam executar inadvertidamente integração SQL ou runtime legado durante a validação. Identificar somente os workflows de teste/build dos projetos Python/C# e seus triggers; não executar workflow nem modificar configuração nesta etapa.
