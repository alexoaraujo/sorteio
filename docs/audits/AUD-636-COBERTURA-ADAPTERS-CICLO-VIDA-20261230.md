# AUD-636 — Revisão de cobertura dos adapters de ciclo de vida
Data: 2026-12-30

## Identidade e escopo
Repositório: `alexoaraujo/sorteio`
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes da escrita: `58b576d9423765fd1c7c533be3b23f0040943153`
`main` esperada: `3486c9400db51205f512681472efee71cd3ae342`

Revisão estática, sem conexão SQL, sem execução de procedures e sem alteração dos adapters de produção.

## Arquivos examinados
- Python `reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`, blob `1bfcf77fe975bb27c16cd6fbf6fdfe445f92550f`, 56 linhas.
- C# `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`, blob `19fdecd1c8222286b33e8cef5a15811e2f0d46aa`, 34 linhas.
- Testes Python `reconstruction/sorteio_python/tests/test_lifecycle_repository.py`, blob `35d78ac21970e6c41cbbe2f7546cf656a37e2471`, 89 linhas.
- AUD-635 `docs/audits/AUD-635-CHECKPOINT-CONCLUSAO-CICLO-RECONSTRUCAO-20261230.md`, blob `0d6ff15d3e0965e159b694aad2aa19ecb59779aa`, 60 linhas.

## Achados
1. Os dois adapters expõem três operações observadas: `dbo.sp_FinalizaRodada`, `dbo.sp_RestartaVendaRodada` e `dbo.sp_InterrompeRodada`.
2. Python usa chamada ODBC posicional `{CALL ... (?) }` (sem espaço extra no código real) e lê `cursor.rowcount`; C# usa `CommandType.StoredProcedure`, parâmetro `@ID_Rodada` do tipo `SqlDbType.Int` e `ExecuteNonQueryAsync`.
3. Os valores retornados não podem ser considerados equivalentes sem evidência do corpo das procedures, configuração `SET NOCOUNT` e comportamento dos providers.
4. Os testes Python cobrem allowlist, validação de ID, limpeza após falha e chamadas simuladas. Não validam comportamento real do driver nem SQL Server.
5. Na árvore examinada não foi identificado um projeto de testes C# dedicado aos adapters de ciclo de vida. O self-test existente não deve ser tratado como cobertura de integração desses adapters.
6. C# suporta `CancellationToken`; Python não expõe cancelamento equivalente. Esta diferença permanece explícita e não foi artificialmente nivelada.
7. O relatório AUD-635 registra como HEAD de referência `c6be7dd967740f22c052ad6b77e0578f4ea553fa`; a comparação Git confirmou que o HEAD atual `58b576d9423765fd1c7c533be3b23f0040943153` está exatamente um commit à frente, contendo somente a inclusão do próprio AUD-635. Trata-se de referência-base anterior, não de alteração de código omitida.

## Recomendações seguras
- Criar testes C# isolados com abstração de conexão/comando ou provider substituível, cobrindo nomes das procedures, tipo/valor do parâmetro, cancelamento e descarte.
- Preservar testes Python com mocks como testes unitários, sem rotulá-los como integração.
- Só comparar rowcount/ExecuteNonQuery com uma instância SQL Server descartável e scripts/procedures de origem comprovada, mediante autorização e ambiente isolado.
- Não alterar o retorno público dos adapters enquanto a semântica do retorno não estiver provada.

## Segurança e resultado
Nenhum código de produção foi alterado. Nenhuma connection string foi lida ou utilizada. Nenhum SQL, procedure, transação ou DML foi executado. Nenhum executável, DLL, OCX ou ActiveX legado foi carregado. Nenhuma alteração em `main`, `decompiler`, Registry ou workflow.

Conclusão: a comparação estática está documentada; a paridade de retorno e a cobertura automatizada do adapter C# permanecem pendentes.
