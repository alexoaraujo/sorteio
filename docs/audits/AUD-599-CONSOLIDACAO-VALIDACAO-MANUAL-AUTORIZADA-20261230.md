# AUD-599 — Consolidação de workflows e validação manual autorizada

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 94f786e475ecdb744af2a4edc764b9da669e60aa

## Objetivo

Consolidar AUD-592/595/598 em um único estado operacional: não existe workflow seguro de teste Python/C# na branch, e o único workflow presente carrega MSVBVM60.DLL no Ghidra.

## Estado de workflows

- Único workflow: REA-MSVBVM60-REV32-BH.yml.
- Triggers: workflow_dispatch e push na branch decompiler para paths específicos.
- Checkout interno: decompiler.
- Executa instalação Ghidra 12.2 e analyzeHeadless -process MSVBVM60.DLL -noanalysis.
- Não é workflow de testes Python/C#.
- Não executar enquanto a proibição de carregar a DLL estiver vigente.

Nenhum workflow foi disparado.

## Plano seguro de validação manual

### Python
Diretório reconstruction/sorteio_python:
- PYTHONPATH=src python -m compileall -q src tests
- PYTHONPATH=src python -m unittest discover -s tests -v

Pré-condição: SORTEIO_SQLSERVER_CONNECTION_STRING ausente. Os testes usam mocks para os pontos de persistência; não executar CLI register-ball.

### C#
Diretório reconstruction/sorteio_csharp:
- dotnet build Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release
- dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release --no-build -- --self-test

Pré-condição: SORTEIO_SQLSERVER_CONNECTION_STRING ausente. Não fornecer --sorteio nem --confirm-write. Build pode restaurar pacote NuGet, mas não deve abrir SQL Server.

### Evidências
Preservar:
- commit SHA;
- versões SDK/runtime;
- comando;
- stdout/stderr;
- exit code;
- contagem real de testes;
- warnings/errors;
- confirmação de variável ausente;
- confirmação de ausência de conexão SQL.

## Critério de autorização

A execução manual exige autorização operacional explícita para staging isolado. A instrução genérica "continue" não substitui a confirmação de ambiente seguro nem autoriza conexão SQL, runtime legado ou workflow que carrega DLL.

## Decisão

Nenhuma execução nesta etapa. Não modificar workflows. A validação Python/C# permanece pendente de staging autorizado.

## Segurança e integridade

Nenhum workflow foi disparado. Nenhum build/teste foi executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhuma conexão SQL/Neon foi aberta. Nenhum SQL/DML foi executado. Nenhum arquivo de workflow foi alterado.

## Próxima etapa — AUD-600

Fazer checkpoint dos relatórios AUD-592–AUD-599 e registrar as pendências que exigem autorização explícita. Não disparar workflow, não iniciar processos e não acessar Remote Desktop Commander enquanto a validação manual não estiver autorizada.
