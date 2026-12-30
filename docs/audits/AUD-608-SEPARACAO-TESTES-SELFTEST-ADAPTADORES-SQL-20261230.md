# AUD-608 — Separação estática entre testes, self-test e adaptadores SQL

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: c3f1406e4855e45e5bad1e69aa95c188b01a403d

## Objetivo

Revisar os projetos Python/C# para confirmar a separação de fluxo entre testes puros, self-test e adaptadores SQL. Verificar dependências/imports/branches sem instalar pacotes, executar build ou iniciar processos.

## Python — pacote e dependências

pyproject.toml:
- Python >=3.10;
- setuptools como backend;
- dependência declarada pyodbc >=5.2,<6;
- código instalado a partir de src/.

O pacote __init__.py importa somente dispatch. O módulo pyodbc não é importado no carregamento do pacote.

__main__.py importa SorteioRepository, mas repository.py importa pyodbc dentro de register_ball, imediatamente antes de conectar. lifecycle_repository.py também importa pyodbc somente dentro de _execute, após validar operação e ID.

Consequência:
- os testes puros de sequência, RNG, dispatch e conversões não precisam importar pyodbc;
- testes de repositório/lifecycle podem injetar um fake pyodbc em sys.modules;
- executar a suíte via PYTHONPATH=src não exige instalar o adaptador ODBC, desde que o import lazy permaneça.

A dependência continua declarada para instalação de runtime/CLI, mas não deve ser importada por testes puros.

## Python — isolamento dos testes que cobrem repositórios

test_cli.py:
- substitui SorteioRepository por mock;
- usa connection string fictícia;
- valida somente saída da CLI;
- não abre conexão real.

test_repository_contract.py:
- verifica texto SQL/contrato e conversões;
- nos casos de sucesso, injeta fake pyodbc e mocks de cursor/conexão;
- casos inválidos falham antes do import do driver.

test_lifecycle_repository.py:
- injeta fake pyodbc em sys.modules;
- verifica allowlist de três procedures;
- inspeciona chamadas ao cursor;
- verifica autocommit=True e fechamento dos objetos mockados;
- não alcança servidor real.

Os testes usam nomes de conexão fictícios, mas o isolamento efetivo depende dos patches; não executar a suíte com credenciais ambientais presentes.

## C# — projeto e fronteira do self-test

Sorteio.Frame4D0750.csproj:
- TargetFramework net8.0;
- Microsoft.Data.SqlClient 6.1.3.

Program.cs:
- ramo --self-test é avaliado antes do ramo SQL;
- self-test usa somente funções de classificação, conversão, sequência, RNG e contratos puros;
- o ramo SQL exige args específicos --sorteio ... --confirm-write e connection string;
- SorteioRepository só é instanciado dentro desse ramo.

A referência ao namespace Database no topo do arquivo não instancia SqlConnection. O self-test não executa métodos de repositório. O restore/build pode buscar o pacote NuGet, mas não é conexão com o banco de negócio.

## Condições de staging

Para a suíte Python:
- executar no diretório reconstruction/sorteio_python;
- definir PYTHONPATH=src;
- manter SORTEIO_SQLSERVER_CONNECTION_STRING ausente;
- não executar o subcomando register-ball.

Para C#:
- executar build e --self-test conforme AUD-595;
- manter SORTEIO_SQLSERVER_CONNECTION_STRING ausente;
- não fornecer --sorteio nem --confirm-write;
- preservar o output e exit code;
- registrar se runtime nativo .NET 8 está disponível.

Se connection string estiver presente, staging tiver rota para banco ou os patches de mock falharem, abortar.

## Decisão

A separação estática entre testes/self-test e adaptadores SQL é coerente. Os testes de repositório usam mocks e o import de pyodbc é lazy. O self-test C# não instancia repositório nem conexão.

Nenhuma alteração de código é necessária. A suíte ainda não foi executada no HEAD atual; o plano de staging continua sujeito a autorização operacional.

## Segurança e integridade

Somente leitura de configuração, fontes e testes. Nenhum pacote foi instalado. Nenhum build/teste/processo foi executado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada. Nenhum EXE/DLL/OCX/ActiveX foi iniciado/carregado.

## Próxima etapa — AUD-609

Revisar a documentação de operação e os READMEs para garantir que nenhum comando de exemplo possa acionar acidentalmente a CLI de escrita ou conectar SQL durante testes. Conferir exemplos e pré-requisitos sem executá-los. Não alterar configuração de segurança.
