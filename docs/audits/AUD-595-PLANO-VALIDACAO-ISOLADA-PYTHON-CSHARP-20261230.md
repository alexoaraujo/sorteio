# AUD-595 — Plano operacional mínimo de validação isolada Python/C#

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: cdcd66f0307305ef2fdb4b9e78ebe465a447359c

## Objetivo

Preparar comandos, pré-condições e critérios de aprovação para validar Python e C# em staging isolado, sem conexão SQL, sem executar o EXE/DLL legado e sem acionar operações de escrita.

Nenhum ambiente foi criado e nenhum comando foi executado.

## 1. Identidade da revisão a validar

Antes da execução, registrar:
- repositório alexoaraujo/sorteio;
- branch docs/aud-242-form-descriptor-20261228;
- HEAD exato do staging;
- versão de Python e sistema operacional;
- versão de dotnet SDK/runtime;
- presença/ausência de connection string.

Não executar sobre main ou decompiler.

## 2. Pré-condições obrigatórias

- staging isolado, sem rota de rede para SQL Server/Neon;
- variável SORTEIO_SQLSERVER_CONNECTION_STRING ausente;
- nenhum arquivo de configuração com credenciais;
- nenhuma conta de banco conectada;
- nenhuma instância de Sorteio.exe ou MSVBVM60.DLL;
- nenhum OCX/ActiveX ou Registry;
- preservar stdout, stderr, exit code, commit SHA e horários da execução.

Se qualquer pré-condição falhar, não executar.

## 3. Python — sequência proposta

Diretório:
reconstruction/sorteio_python

Comandos POSIX, usando somente o pacote local e sem instalar pyodbc:

    PYTHONPATH=src python -m compileall -q src tests
    PYTHONPATH=src python -m unittest discover -s tests -v

Justificativa:
- pyodbc é importado lazy dentro dos métodos de persistência;
- os testes de repository/lifecycle substituem o provider por mocks;
- os testes de CLI substituem o repositório e a variável de ambiente;
- a suíte não precisa de SQL Server.

Critérios:
- compileall exit code 0;
- unittest exit code 0;
- 51 métodos de teste descobertos/contabilizados no snapshot atual;
- nenhuma conexão real iniciada;
- preservar saída completa e resumo unittest.

A contagem de métodos é estática; o total executado deve ser lido do output real, não assumido.

## 4. C# — sequência proposta

Diretório:
reconstruction/sorteio_csharp

Comandos:

    dotnet build Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release
    dotnet run --project Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj --configuration Release --no-build -- --self-test

Critérios:
- build exit code 0;
- 0 warnings e 0 errors, salvo warnings explicitamente documentados;
- self-test exit code 0;
- mensagem final iniciando com OK;
- variável SORTEIO_SQLSERVER_CONNECTION_STRING ausente;
- nenhum argumento --sorteio ou --confirm-write;
- nenhum SqlConnection aberto.

O restore pode buscar Microsoft.Data.SqlClient 6.1.3 no feed NuGet. Se a rede/restore não estiver disponível, preservar a falha sem recorrer a outro ambiente com acesso a produção.

O target é net8.0. Registrar separadamente se a máquina possui runtime .NET 8 nativo ou se usa roll-forward; não chamar execução com .NET 10 de validação nativa .NET 8.

## 5. Comandos proibidos nesta rodada

- Python CLI register-ball;
- métodos RoundLifecycleRepository contra servidor;
- C# --sorteio;
- qualquer parâmetro --confirm-write;
- scripts de workflow/Actions;
- Sorteio.exe, MSVBVM60.DLL ou Ghidra;
- qualquer comando SQL/DML.

## 6. Artefatos a preservar

Para cada comando:
- commit SHA exato;
- versão de Python/dotnet;
- comando completo;
- stdout/stderr;
- exit code;
- contagem de testes;
- warnings/errors;
- confirmação de ausência da connection string;
- declaração de que não houve tentativa de conexão SQL.

Não editar código durante a execução. Se houver falha, registrar o primeiro erro reproduzível e retornar à revisão estática antes de qualquer correção.

## 7. Critérios de aprovação global

A rodada só pode ser marcada como aprovada se:
- Python compileall e unittest terminarem com sucesso;
- C# build e self-test terminarem com sucesso;
- os quatro resultados forem vinculados ao mesmo commit SHA;
- não houver conexão SQL, procedure, DML ou runtime legado;
- as evidências forem preservadas.

A aprovação não valida equivalência dinâmica ao VB6 nem integração SQL.

## Decisão

O plano de validação isolada está pronto. A execução permanece pendente de autorização operacional e disponibilidade de staging seguro. Nenhum processo foi iniciado nesta etapa.

## Segurança e integridade

Nenhum build/teste foi executado. Nenhum ambiente foi criado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada. Nenhum executável/DLL/OCX/ActiveX foi iniciado/carregado. Nenhum arquivo de código foi alterado.

## Próxima etapa — AUD-596

Aguardar autorização operacional para executar exatamente os comandos de AUD-595 em staging isolado. Até essa autorização, continuar somente revisão estática e documentação; não iniciar processos, instalar dependências ou usar Remote Desktop Commander.
