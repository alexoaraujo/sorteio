# AUD-641 — Revisão cruzada dos contratos Python, C# e Qt
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD verificado: `4e80f5acc8424b6979cd4462715597111a90682f`
`main`: `3486c9400db51205f512681472efee71cd3ae342` (preservada)

## Escopo
Revisão estática dos arquivos versionados em `reconstruction/sorteio_python`, `reconstruction/sorteio_csharp` e `python_qt`, incluindo os adapters, harness C# AUD-639/AUD-640 e testes estruturais Qt. Não foi executado código Python ou Qt nesta etapa: a cota mensal do Remote Desktop Commander informou 98% de uso após a validação C# anterior.

## Diferenças observáveis entre adapters
| Aspecto | Python | C# |
|---|---|---|
| Driver | pyodbc | Microsoft.Data.SqlClient |
| Ciclo de vida | síncrono | assíncrono |
| Cancelamento | sem token | CancellationToken |
| Execução | cursor.execute com escape ODBC {CALL ...} | CommandType.StoredProcedure |
| Retorno de ciclo de vida | cursor.rowcount | ExecuteNonQueryAsync |
| Transação cliente | autocommit=True | sem transação explícita no adapter |

Essas diferenças são relevantes e não podem ser reduzidas a equivalência sem ensaio em ambiente SQL isolado. Em particular, `rowcount` depende do driver/servidor e de comportamentos como SET NOCOUNT; não se deve assumir que coincide com ExecuteNonQuery. A chamada ODBC posicional e a chamada SqlClient nomeada também precisam ser comparadas com a assinatura efetiva da procedure.

## Testabilidade C# — estado após AUD-639/AUD-640
- O harness offline verifica dispatch de três procedures, nome do parâmetro e propagação de ID/retorno/token/exceção.
- O harness inspeciona `dbo.sp_SORTEIO` desconectado: três entradas, quatro saídas, tipos, direções, tamanho de VarChar e conversão manual dos valores de saída.
- Os testes não chamam `RegisterBallAsync`, `ExecuteSqlAsync` nem os métodos de lifecycle com o construtor de connection string.
- Não há evidência de conexão, execução de procedure, metadados retornados pelo servidor ou comportamento de cancelamento durante I/O.
- O projeto é um harness executável via `dotnet run`, não um projeto de testes xUnit/NUnit/MSTest. Isso é aceitável para os contratos atuais, mas precisa ser identificado corretamente em CI e documentação.

## Python headless
- Os adapters validam tipos e limites antes de importar/conectar pyodbc.
- Os adapters fecham cursor e conexão em blocos finally aninhados.
- `SorteioRepository` usa `autocommit=True` e busca uma linha de saída; a ausência de linha gera RuntimeError.
- `RoundLifecycleRepository` usa `autocommit=True` e devolve `cursor.rowcount`.
- Os testes com mocks/fakes cobrem contratos e liberação de recursos, mas não provam semântica do driver/SQL Server.

## Python Qt
- `MainWindow` cria somente as abas Visão geral, Evidências e Validação.
- A janela declara explicitamente não reproduzir o designer VB6 e não executar SQL.
- Os testes estruturais verificam as três abas, ausência de imports de adapters/pyodbc no módulo da janela e presença dos diagnósticos de runtime.
- O shell Qt é independente do pacote Python headless; não existe integração funcional entre a GUI e os adapters, por desenho de segurança atual.

## Pendências e decisões
1. Não normalizar `rowcount` e `ExecuteNonQuery` sem teste com provider e procedure em clone isolado.
2. Não acrescentar cancelamento artificial ao Python sem decidir o contrato público e a semântica de interrupção.
3. Considerar renomear/documentar o harness C# como contract-test runner, evitando alegar descoberta por `dotnet test`.
4. Executar novamente Python headless e Qt quando a estação remota/cota estiver disponível; a validação histórica AUD-628/AUD-630 não é uma execução do HEAD atual.
5. Manter designer VB6, typelib/contratos COM e integração SQL como bloqueios distintos.

## Segurança
Nenhum código foi executado nesta revisão estática. Nenhum SQL ou banco foi acessado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhum Registry ou workflow foi alterado. Nenhuma escrita fora da branch autorizada.
