# AUD-441 — Testes C# e arquitetura de configuração

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Método: inspeção estática de arquivos versionados via GitHub; nenhuma execução de testes, build, CLI ou conexão.

## Escopo examinado

- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Sorteio.Frame4D0750.csproj`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`
- `reconstruction/sorteio_python/pyproject.toml`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/{__main__,repository,lifecycle_repository}.py`
- testes Python de contrato, lifecycle, despacho, sequência, RNG e inventário ADO;
- README e documentação de rastreabilidade dos adapters.

## Achados

### 1. Não há projeto de testes C# independente

A árvore do projeto C# contém um único `.csproj` de aplicação executável e não contém projeto de testes, framework de testes ou diretório de testes C#.

Existe um ramo `--self-test` em `Program.cs`. Ele verifica despacho, conversões VB6, mapeamento RNG, vetores LCG, sequência de 90 bolas, formatação temporal e contrato reconstruído de IniciaRodada. O ramo termina antes da leitura da variável de ambiente e da criação do repositório SQL.

**Classificação:** lacuna de arquitetura/cobertura, não evidência de teste executado. O README registra execução histórica em staging, mas esta auditoria não a reproduziu.

### 2. Caminho de escrita SQL é alcançável com destino arbitrário configurado

O comando C# de escrita exige cinco argumentos no formato documentado, incluindo `--confirm-write`, lê `SORTEIO_SQLSERVER_CONNECTION_STRING` e chama `RegisterBallAsync`. O guard confirma intenção, mas não verifica ambiente, host, catálogo ou identidade do destino.

O comando Python também exige `--confirm-write` e usa a mesma variável de ambiente. Portanto, ambos dependem de configuração externa correta para impedir direcionamento acidental à produção.

**Risco:** execução acidental em produção por configuração de ambiente incorreta, caso o operador autorize a escrita. Não foi observada conexão nem execução nesta auditoria.

### 3. Segredos e connection strings

Nos arquivos de configuração e adapters examinados, a connection string é obtida de variável de ambiente; não há literal de credencial no código consultado. O `.csproj` declara somente o pacote `Microsoft.Data.SqlClient` e target `net8.0`; o `pyproject.toml` declara `pyodbc`.

Não foram identificados `appsettings*.json`, `.env` ou arquivos equivalentes na árvore do projeto C# inspecionada. Esta conclusão é limitada aos arquivos versionados e caminhos examinados: não prova ausência de segredos em histórico Git, Actions secrets, ambientes externos ou configuração do operador. Nenhum segredo foi solicitado ou lido.

### 4. Validação de parâmetros: divergência Python/C#

- C# representa `idRodada` como `int` e `bola` como `byte`, limitando-os estruturalmente a Int32 e TinyInt.
- Python rejeita bool/não-int para ambos e limita `bola_sorteada` a 0..255, mas o método `SorteioRepository.register_ball` não valida explicitamente o intervalo SQL INT de `id_rodada`.
- Os dois adapters aceitam `cancelar` como inteiro sem restringir domínio ou faixa. Não há evidência independente suficiente nesta etapa para impor uma regra de negócio adicional a esse parâmetro.
- O adapter Python de ciclo de vida valida explicitamente o intervalo SQL INT; o C# usa `int`.
- Os dois adapters mapeiam os parâmetros e outputs observados de `dbo.sp_SORTEIO`; o C# usa `SqlDbType.SmallInt` para `FimRodada`, enquanto Python declara `smallint` no batch SQL.

**Recomendação:** alinhar a validação Python de `id_rodada` ao intervalo Int32. Não inventar restrições para `cancelar` sem evidência contratual.

### 5. Outputs e exposição

Ambas as CLIs imprimem `Cartela` na saída padrão. O achado de exposição de dados operacionais da AUD-439/440 permanece presente nos dois adapters.

C# converte outputs inteiros por `Vb6Compat.ToInt16` e o output de rodada por conversão booleana; Python aplica `to_vb6_i2` e `to_vb6_boolean`. A assinatura tipada está alinhada ao contrato documentado, mas não foram encontrados testes de integração do caminho válido de `SorteioRepository` que exercitem outputs simulados.

### 6. Cancelamento e exceções

Os métodos C# aceitam `CancellationToken` e o propagam para `OpenAsync` e `ExecuteNonQueryAsync`. Não há teste C# independente que comprove propagação/cancelamento, nem teste explícito dos erros de conexão, falha da procedure ou conversão de outputs.

Os adapters Python são síncronos e não expõem mecanismo de cancelamento cooperativo. Os testes Python do ciclo de vida usam `MagicMock` e `pyodbc` falso para verificar allowlist, argumentos e `autocommit=True`; os testes do repositório de sorteio validam rejeições antes da importação de pyodbc, mas não simulam a execução válida e o retorno de outputs.

### 7. Segurança do teste contra SQL real

O `--self-test` C# não entra no caminho SQL. Os testes Python consultados não abrem banco real: os testes válidos de lifecycle substituem `pyodbc` por mock, e os testes de sorteio exercitam apenas rejeições antes da importação do driver. Não foi encontrada evidência de teste que acesse deliberadamente SQL real.

A conclusão é estática; nenhum teste foi executado nesta revisão.

## Recomendações priorizadas

1. Criar projeto de testes C# independente, com abstração/factory de conexão ou provider falso, cobrindo parâmetros, outputs, erros e cancelamento sem SQL real.
2. Adicionar validação explícita do intervalo SQL INT a `SorteioRepository.register_ball` em Python.
3. Adicionar uma proteção de ambiente para escrita que não dependa apenas de `--confirm-write`; documentar e exigir destino de staging isolado para qualquer teste de integração autorizado. Não inferir host/catalogo de produção.
4. Redigir `Cartela` na saída padrão de ambas as CLIs.
5. Manter connection strings fora do repositório e nunca incluí-las em mensagens de erro/logs. Validar configuração sem imprimir seu conteúdo.
6. Cobrir cancelamento e exceções C# por testes com provider falso. Não adicionar retry automático a operações de escrita.

## Limites e integridade

- Análise estática somente; nenhum build, teste, self-test ou CLI foi executado.
- Nenhum executável VB6 foi iniciado; nenhuma DLL/OCX foi carregada.
- Nenhuma connection string/credencial foi lida; nenhum banco, Neon ou SQL Server foi acessado.
- Nenhum SQL/DML foi executado e nenhum dado foi alterado.
- Nenhuma semântica nova de parâmetros ou regra de negócio foi presumida.
- `main` não foi alterada; não houve merge, promoção, reset ou force-push.
