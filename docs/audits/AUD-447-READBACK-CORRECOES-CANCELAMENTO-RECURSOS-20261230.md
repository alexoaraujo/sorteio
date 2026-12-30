# AUD-447 — Readback final das correções de cancelamento e recursos
Data: 2026-12-30
Branch: `docs/aud-242-form-descriptor-20261228`

## Estado verificado
- Python lifecycle e sorteio: descarte explícito de cursor e conexão; o fechamento da conexão está em `finally` aninhado, portanto continua sendo tentado mesmo se `cursor.close()` lançar exceção.
- Teste lifecycle: verifica chamadas de fechamento no caminho normal.
- Teste repository: cobre caminho válido com provider ODBC falso e verifica fechamento de cursor/conexão.
- C# CLI: Ctrl+C cancela o `CancellationTokenSource`; o token é passado ao adapter; assinatura do handler é removida em `finally`.
- C# repositories: mantêm `await using` para conexão e comando, com descarte determinístico.

## Arquivos relidos e blobs
- `lifecycle_repository.py`: `1bfcf77fe975bb27c16cd6fbf6fdfe445f92550f`.
- `repository.py`: `0d637b862b40e51893bbe5bff103bbb46d47b503`.
- `test_lifecycle_repository.py`: `ccc6a3da9763b3d8a07498416aedbb1e3c281bc3`.
- `test_repository_contract.py`: `58873d05a35e06e39d71f0a0675d39e9737ac4ea`.
- `Program.cs`: `123fbc972e13ab9fa07762fd3f4031b3487bedc6`.
- `AUD-446`: `895a92af6d166b023d85c13b672ecf4259cb4a42`.

## Limites
Readback estático apenas. Não foram executados testes, build, SQL ou binários. Cancelamento do lado cliente não garante rollback de escrita no servidor. A fonte VB6 canônica continua ausente; nenhum arquivo decompilado foi tratado como fonte de produção.
