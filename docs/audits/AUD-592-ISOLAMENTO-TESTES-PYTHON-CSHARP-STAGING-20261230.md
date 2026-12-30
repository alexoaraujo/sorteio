# AUD-592 — Isolamento dos testes Python/C# e pré-requisitos de staging

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: f1266b880398c51f9f187fd234059bf8a9860d0c

## Objetivo

Revisar estaticamente os projetos e testes para definir uma sequência de validação que não exija connection string, não execute SQL e não inicie o EXE/DLL legado. Não executar os comandos nesta etapa.

## Python

### Configuração

- pyproject.toml exige Python >=3.10.
- Dependência de runtime: pyodbc >=5.2,<6.
- Testes usam unittest.
- Vários testes substituem o módulo pyodbc por mocks em sys.modules ou patcham SorteioRepository.
- Os testes de sequência, RNG, conversões, dispatch e contratos puros não precisam de SQL Server.
- A instalação editável pode resolver dependências de pacote; pyodbc pode exigir wheel/binário nativo compatível com o SO.

### Sequência de validação segura (pendente de autorização)

No diretório reconstruction/sorteio_python:
1. instalar o pacote em ambiente virtual isolado;
2. executar python -m compileall -q src tests;
3. executar python -m unittest discover -s tests -v;
4. garantir que SORTEIO_SQLSERVER_CONNECTION_STRING esteja ausente;
5. não executar CLI register-ball nem lifecycle repository contra servidor real.

A suíte não abre banco nos testes revisados, mas esta propriedade deve ser confirmada no staging antes da execução. Nenhum comando foi executado nesta auditoria.

## C#

### Configuração

- TargetFramework net8.0.
- Microsoft.Data.SqlClient 6.1.3 como dependência.
- Program.cs verifica --self-test antes de qualquer ramo de operação SQL.
- O ramo SQL exige --sorteio e --confirm-write, além de SORTEIO_SQLSERVER_CONNECTION_STRING.
- O self-test chama apenas classificador, conversões, RNG, sequência e contratos puros; não instancia SorteioRepository nem abre SqlConnection.

### Sequência de validação segura (pendente de autorização)

No diretório reconstruction/sorteio_csharp:
1. dotnet build --configuration Release;
2. dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --no-build -- --self-test;
3. garantir que SORTEIO_SQLSERVER_CONNECTION_STRING esteja ausente;
4. não fornecer --sorteio nem --confirm-write.

O restore/build pode acessar NuGet para pacotes; isso não é conexão ao banco de negócio, mas requer rede/feeds e cache de pacotes. A execução histórica anterior ocorreu com runtime .NET 10 e DOTNET_ROLL_FORWARD=Major. Runtime nativo .NET 8 continua sem validação documentada.

## Limites de segurança

- Não executar Sorteio.exe ou MSVBVM60.DLL.
- Não carregar OCX/ActiveX nem alterar Registry.
- Não abrir Ghidra sobre o programa.
- Não conectar ao SQL Server ou Neon.
- Não executar procedures ou DML.
- Não executar workflows.
- Não publicar artefatos de staging em main.
- Não declarar sucesso de teste antes de obter logs e status do processo.

## Decisão

Os comandos de teste isolado estão identificados e, por projeto, separados da operação SQL. A execução permanece pendente de autorização operacional e de staging controlado. Nenhuma execução foi feita nesta etapa.

## Próxima etapa — AUD-593

Revisar se o self-test C# e a suíte Python atuais cobrem os dois reforços AUD-584 e AUD-587 e se a documentação indica corretamente que ainda não foram executados. Confirmar o inventário de comandos, sem iniciar processos. Manter HOLD para integração SQL/runtime legado.
