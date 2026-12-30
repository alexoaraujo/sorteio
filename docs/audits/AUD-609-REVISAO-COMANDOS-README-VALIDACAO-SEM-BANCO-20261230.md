# AUD-609 — Revisão dos comandos documentados e separação dos fluxos SQL

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 66001c9be024025d617afdbd068acb7520ed9926

## Objetivo

Revisar exemplos operacionais dos READMEs Python/C# e tornar explícitos os comandos de validação local sem banco, sem alterar o comportamento da CLI nem executar os exemplos.

## Achados nos exemplos anteriores

### Python

README Python anteriormente apresentava:
- instalação editável via pip install -e .;
- unittest discovery;
- exemplo register-ball com --confirm-write e connection string;
- aviso para não executar contra produção.

O comando de instalação resolve a dependência declarada pyodbc; para a validação unitária offline isso não é necessário, pois o driver é importado lazy e os testes de repositório usam mocks.

### C#

README C# apresentava:
- dotnet run ... -- --self-test;
- exemplo operacional --sorteio ... --confirm-write;
- aviso sobre connection string e escrita.

O ramo --self-test é avaliado antes do ramo SQL. Build/restore pode acessar NuGet, mas não deve abrir conexão ao banco.

## Atualizações aplicadas

### README Python

Arquivo: reconstruction/sorteio_python/README.md  
Commit: e6a2c54f6613b539cb2d20f35d00be23b34c8c96  
Blob: 4befbcf313c63ca374c384dc9b001a670d9cb162  
Linhas: 87  
Readback integral confirmado.

Foi adicionada seção "Validação isolada sem banco", com:
- PYTHONPATH=src python -m compileall -q src tests
- PYTHONPATH=src python -m unittest discover -s tests -v

A seção determina que SORTEIO_SQLSERVER_CONNECTION_STRING permaneça ausente e que register-ball não seja executado. Reafirma que 51 métodos é contagem estática.

### README C#

Arquivo: reconstruction/sorteio_csharp/README.md  
Commit: 66001c9be024025d617afdbd068acb7520ed9926  
Blob: 7a477bf82d9b1cf931c04be015eb7f7de9ca6ca8  
Linhas: 81  
Readback integral confirmado.

Foi adicionada seção "Validação isolada sem banco", com:
- dotnet build ... --configuration Release;
- dotnet run ... --configuration Release --no-build -- --self-test.

A seção exige connection string ausente, ausência dos argumentos --sorteio/--confirm-write e registro do runtime real, distinguindo .NET 10 com roll-forward de .NET 8 nativo.

## Fluxos de escrita mantidos separados

Os exemplos operacionais SQL permanecem documentados em seção própria e continuam exigindo confirmação explícita e connection string. Não foram alterados os comandos nem os gates da CLI. Esta auditoria não executou os exemplos.

## Decisão

A documentação agora separa visualmente a validação sem banco da operação que grava no SQL Server. Não houve alteração de código de produção nem de lógica SQL.

## Estado de execução

Nenhum comando foi executado. Não houve pip install, compileall, unittest, dotnet build ou dotnet run. A validação permanece pendente de staging autorizado.

## Segurança e integridade

Somente os dois READMEs foram atualizados. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada. Nenhum workflow foi disparado. Nenhum EXE/DLL/OCX/ActiveX foi iniciado/carregado.

## Próxima etapa — AUD-610

Fazer checkpoint dos relatórios AUD-607–AUD-609, reler os READMEs alterados, confirmar a branch e main, e registrar que os comandos seguros estão prontos para staging manual. Não executar comandos sem autorização operacional.
