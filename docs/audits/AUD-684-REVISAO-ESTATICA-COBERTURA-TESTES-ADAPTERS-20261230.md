# AUD-684 — revisão estática da cobertura dos adapters e testes offline — 2026-12-30

## Escopo

Inspecionados fontes e testes versionados de C#/.NET 8, Python e Python/Qt. Esta auditoria é leitura estática; nenhum teste/build foi executado neste turno e nenhum banco foi acessado.

## 1. C# — adapter lifecycle e harness

Arquivos:
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750.Tests/Program.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs`

Cobertura observável no harness:
- Despacho dos três adapters para `dbo.sp_FinalizaRodada`, `dbo.sp_RestartaVendaRodada` e `dbo.sp_InterrompeRodada`.
- Preservação de `@ID_Rodada`, do ID e do `CancellationToken` no seam injetado.
- Propagação de exceção do executor.
- Construção desconectada de `dbo.sp_SORTEIO`, tipo StoredProcedure, três parâmetros de entrada e quatro de saída, incluindo `@Cartela` com tamanho 255.
- Conversão de `DBNull` em `@Cartela` para string vazia e leitura de resultado.

Limites:
- O harness não abre conexão nem executa procedure; o objeto `SqlConnection` criado com connection string local é usado apenas para construir o comando.
- O seam de lifecycle não valida servidor, resultado real de `ExecuteNonQueryAsync`, timeout, cancelamento durante I/O ou comportamento de provider.
- Não há validação explícita de IDs fora de faixa porque o tipo C# `int` já coincide com o intervalo SQL INT; isso não valida regras de domínio.
- Não há evidência de transação distribuída, isolamento, idempotência ou efeitos SQL.

## 2. Python — lifecycle e repository

Arquivos:
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`
- `reconstruction/sorteio_python/tests/test_lifecycle_repository.py`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`
- `reconstruction/sorteio_python/tests/test_repository_contract.py`

Cobertura observável:
- Allowlist dos três nomes de procedures lifecycle.
- Validação do connection string, tipo e faixa de `id_rodada`, operação permitida e rejeição de bool como int.
- Uso de mock de `pyodbc` para validar SQL de chamada, parâmetro posicional, `autocommit=True`, retorno `rowcount` e fechamento de cursor/conexão mesmo em falha.
- Repository `sp_SORTEIO`: forma textual da chamada, validações de entrada, conversões VB6 e fechamento de recursos.

Limites:
- Os mocks não verificam comportamento real do driver ODBC, binding de parâmetro no servidor, `rowcount` com `SET NOCOUNT`, outputs de procedure, transações ou concorrência.
- `autocommit=True` é uma escolha explícita do adapter novo; não demonstra que o VB6 operava em autocommit nem que as procedures não controlam transações internamente.
- Os testes de lifecycle confirmam a escolha atual de autocommit, mas não a comparam com fonte SQL primária (ausente no snapshot).
- A chamada `{CALL ... (?) }` é validada por mock, não pelo driver/provider real.

## 3. Python/Qt

Arquivos `python_qt/tests/test_ado_inventory.py` e `python_qt/tests/test_window.py` cobrem inventário estático ADO, parâmetros selecionados, três abas da janela, ausência de import dos adapters SQL no módulo de janela e exibição de diagnósticos de runtime.

Limites:
- Testes estruturais não validam designer VB6, interação completa, acessibilidade, persistência ou fluxo de sorteio.
- A janela declara explicitamente que não executa SQL e permanece um shell de auditoria.

## 4. Atualização documental no código

Foram ajustados apenas comentários no C# `RoundLifecycleRepository` e docstring/comentário no Python `lifecycle_repository.py` para deixar claro que a execução sem transação explícita/autocommit é uma decisão do adapter reconstruído, não evidência do limite transacional original. Nenhuma instrução executável ou teste foi alterado.

## 5. Próximos reforços recomendados (sem executar agora)

1. Manter testes unitários sem credenciais e sem rede; separar qualquer integração real em ambiente efêmero e autorizado.
2. Quando houver fonte SQL primária, adicionar testes de contrato para parâmetros, outputs, transação e efeitos observáveis sem usar o banco de produção.
3. Para ODBC, validar `rowcount` e `SET NOCOUNT` em SQL Server descartável antes de tratá-lo como resultado de negócio.
4. Para C#, testar cancellation/timeout com executor controlado e manter distinto o teste de construção do comando do teste de execução.
5. Não adicionar testes que afirmem regras de domínio ainda não provadas por VB6/SQL primário.

## Conclusão

A suíte existente é útil para contratos locais, validações de entrada, allowlists e higiene de recursos. Ela não comprova equivalência funcional do legado nem comportamento de servidor. A alteração documental nos adapters reduz o risco de interpretar a política de transação do novo código como fato histórico. Nenhum build/teste foi executado nesta auditoria.
