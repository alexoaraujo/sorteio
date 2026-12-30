# AUD-632 — Comparação dos adapters de ciclo de vida Python/C#
Data: 2026-12-30

## Origem e escopo
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD anterior ao relatório: `108a375a9df435b8ed495520955ec65b72f0d892`
`main`: `3486c9400db51205f512681472efee71cd3ae342`

Comparação estática dos adapters de ciclo de vida e do contrato de `dbo.sp_SORTEIO`, sem abrir conexão nem executar procedures.

## Arquivos e evidências
- Python `lifecycle_repository.py`: blob `1bfcf77fe975bb27c16cd6fbf6fdfe445f92550f`.
- C# `Database/RoundLifecycleRepository.cs`: blob `19fdecd1c8222286b33e8cef5a15811e2f0d46aa`.
- Python `repository.py`: blob `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`.
- C# `Database/SorteioRepository.cs`: blob `3592307e7cc4a4b0a33cd25d7938ffba348921bf`.
- Python `vb6_compat.py`: blob `3a64a89de462f94369bfdbd4a77244b149d0c7ca`.
- C# `Database/Vb6Compat.cs`: blob `8bd6550e55fd6c9ee6983f2498d2321a3268a963`.
- Python lifecycle tests: `tests/test_lifecycle_repository.py`.
- Python contract tests: `tests/test_repository_contract.py`.

## Correspondências observadas
1. Ambos expõem somente as procedures `dbo.sp_FinalizaRodada`, `dbo.sp_RestartaVendaRodada` e `dbo.sp_InterrompeRodada`.
2. Ambos enviam o identificador da rodada como SQL `Int` / signed Int32.
3. Ambos delegam as regras e atualizações de negócio às procedures; não há DML de tabelas duplicado nos adapters.
4. No registro da bola, ambos declaram `@Id_Rodada` Int, `@BolaSorteada` TinyInt, `@Cancelar` Int e os quatro outputs observados.
5. Ambos normalizam `Cartela` nula para string vazia e aplicam conversões compatíveis com o contrato observado para os outputs não nulos.
6. Python fecha cursor e conexão em blocos `finally`; C# usa `await using` para conexão e comando.

## Diferenças que permanecem explícitas
### AUD-632-01 — Retorno de ciclo de vida
- Python retorna `int(cursor.rowcount)`.
- C# retorna `ExecuteNonQueryAsync`.
- Os valores podem depender do provider e de `SET NOCOUNT`; sem a definição/execução das procedures não há base para afirmar igualdade. Não se altera o retorno nem se cria fallback.

### AUD-632-02 — Modelo de execução/cancelamento
- Python usa pyodbc síncrono e `autocommit=True`.
- C# usa SqlClient assíncrono, aceita `CancellationToken` e não abre transação explícita.
- Não se adicionou API de cancelamento artificial ao Python nem se inferiu transação interna da procedure. O contrato de sincronismo e cancelamento continua diferente entre linguagens.

### AUD-632-03 — Conversões dos outputs
- Python `to_vb6_i2` aplica `int(value)` antes de validar signed Int16.
- C# `Convert.ToInt16` tem regras diferentes para alguns tipos de entrada não inteiros.
- Os outputs numéricos declarados são SQL Int32, então a comparação relevante é para valores inteiros entregues pelo provider. Não se amplia a alegação para floats, strings ou outros tipos arbitrários.
- Outputs numéricos nulos/DBNull seguem produzindo exceções próprias das linguagens; não há valor padrão comprovado.

### AUD-632-04 — Momento da validação da connection string
- Python valida a string no construtor do repository.
- C# valida dentro do método de execução, antes de criar a conexão.
- A diferença é de momento/forma de falha, não evidência de regra de negócio. Nenhuma alteração foi feita.

## Testes existentes
A suíte Python contém testes mockados para allowlist de procedures, parâmetros, validação de Int32, rejeição de entradas inválidas e fechamento de cursor/conexão em sucesso e exceção. Os testes não executam SQL real.
O self-test C# cobre conversões e contratos puros; não instancia os repositories nem acessa SQL.
Nenhum teste foi executado nesta auditoria, pois a etapa foi exclusivamente estática e documental.

## Segurança
Nenhuma connection string foi utilizada; nenhuma conexão SQL/Neon, procedure, transação ou DML foi executado. Nenhum schema, tabela, coluna, chave ou regra de negócio foi inferido. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. `main`, `decompiler`, Registry e workflows não foram alterados.

## Conclusão
Os adapters têm correspondência estrutural nos nomes de procedures e tipos de parâmetros observados. Os retornos de ciclo de vida, o cancelamento e as conversões para tipos não declarados permanecem diferenças explícitas e não resolvidas. Não houve mudança de código: a próxima correção segura depende de evidência adicional sobre outputs reais, `NOCOUNT` e comportamento das procedures, não de suposição.
