# AUD-446 — Cancelamento, exceções e ciclo de conexão
Data: 2026-12-30
Branch: `docs/aud-242-form-descriptor-20261228`
Escopo: revisão estática dos adapters Python/C#, testes Python e CLI C#.

## Achados
1. **Ciclo de conexão Python:** os adapters usavam `with pyodbc.connect(...) as connection`. O gerenciador de contexto do pyodbc trata o contexto transacional, mas não deve ser confundido com garantia de fechamento do handle. O código não chamava explicitamente `cursor.close()` nem `connection.close()`. Isso podia prolongar a retenção de recursos até a coleta de lixo.
2. **Ciclo de conexão C#:** ambos os adapters C# usam `await using` para `SqlConnection`, `SqlCommand` e portanto dispõem de descarte determinístico também em exceções/cancelamento. Não foi identificada correção necessária nesse ponto.
3. **Cancelamento C#:** os métodos recebem `CancellationToken` e o propagam para `OpenAsync` e `ExecuteNonQueryAsync`. Porém, a CLI não fornecia token nem conectava Ctrl+C ao cancelamento. A operação SQL iniciada pela CLI, portanto, não oferecia cancelamento cooperativo explícito pelo usuário.
4. **Cancelamento Python:** chamadas pyodbc são síncronas e não há mecanismo de cancelamento cooperativo exposto nos adapters. Não foi adicionada interrupção forçada, pois interromper uma chamada SQL síncrona sem contrato de driver/servidor poderia deixar o resultado da escrita ambíguo.
5. **Exceções:** os adapters não capturam e silenciam exceções do driver. A propagação mantém visível falha de conexão, execução e conversão. Não foi introduzido retry, fallback ou conversão genérica de erro que pudesse mascarar resultado incerto de uma escrita.
6. **VB6:** não há projeto-fonte VB6 estruturado identificado na branch. Nenhuma mudança foi feita em executáveis ou saídas de decompilação.

## Correções realizadas
- Python lifecycle e sorteio: fechamento explícito do cursor (quando criado) e da conexão em bloco `finally`.
- Python tests: asserções de fechamento normal para lifecycle e caminho válido do adapter de sorteio.
- C# CLI: criação de `CancellationTokenSource`, ligação de Ctrl+C ao cancelamento e propagação do token para `RegisterBallAsync`; o handler é removido em `finally`.
- Não foi alterada a semântica de transações, o contrato SQL, os nomes/argumentos de procedures ou a política de retries.

## Limitações
- Nenhum teste, build ou chamada SQL foi executado. Os testes adicionados precisam ser executados em ambiente isolado.
- Cancelamento de uma escrita não prova rollback no servidor; se a conexão for cancelada após o servidor receber o comando, o resultado pode ser indeterminado para o cliente. A CLI propaga cancelamento, mas não promete desfazer a escrita.
- Não existe fonte SQL versionada suficiente para determinar os efeitos de cancelamento dentro das procedures.

## Segurança e escopo
Somente leitura estática e alterações GitHub na branch de auditoria. Sem SQL/Neon, banco de produção, execução de binário, DLL, OCX/ActiveX, registry, build ou execução VB6. `main` não foi alterada.
