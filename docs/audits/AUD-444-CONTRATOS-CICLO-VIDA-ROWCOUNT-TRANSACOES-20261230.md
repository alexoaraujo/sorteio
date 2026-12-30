# AUD-444 — Contratos de ciclo de vida, rowcount e transações
Data: 2026-12-30
Branch: `docs/aud-242-form-descriptor-20261228`
Escopo: inspeção estática dos adapters Python/C#, testes Python e inventário versionado disponível. Nenhuma procedure foi executada; nenhum SQL foi executado.

## Evidências examinadas
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`
- `reconstruction/sorteio_python/tests/test_lifecycle_repository.py`
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs`
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`
- Árvore Git da branch: não contém arquivos `.sql`; os nomes das procedures são referenciados nos adapters e inventários anteriores.

## Achados
1. **Allowlist e assinatura:** Python e C# expõem exatamente três operações de ciclo de vida: `dbo.sp_FinalizaRodada`, `dbo.sp_RestartaVendaRodada`, `dbo.sp_InterrompeRodada`. Cada chamada recebe um único identificador `ID_Rodada`; Python usa chamada ODBC posicional e C# usa parâmetro nomeado `@ID_Rodada`, tipo SQL INT. A equivalência de resolução/assinatura no servidor não foi demonstrada por definição SQL.
2. **Retorno Python:** `cursor.rowcount` é convertido para `int` e devolvido pelo adapter. O teste usa `MagicMock(rowcount=1)`, portanto comprova apenas a passagem do valor simulado, não o significado no servidor.
3. **Retorno C#:** `ExecuteNonQueryAsync` devolve um `int`. Esse valor não pode ser tratado como número de linhas de negócio afetadas sem examinar a procedure real e seu comportamento de contagem.
4. **NOCOUNT e múltiplas instruções:** não há fonte SQL versionada nesta branch para confirmar `SET NOCOUNT`, instruções DML internas, contagens intermediárias ou resultsets. Logo, não é possível declarar equivalência entre `cursor.rowcount` e `ExecuteNonQueryAsync`, nem interpretar qualquer um como quantidade de bolas, jogadores ou registros processados.
5. **Transações:** Python abre conexão com `autocommit=True`; C# abre conexão SqlClient sem transação explícita. Os modos não devem ser descritos como equivalentes em todos os cenários. Sem definição SQL, não se pode inferir se a procedure inicia/encerra transação, usa XACT_ABORT ou controla rollback.
6. **Saída de procedure:** os adapters de ciclo de vida não leem outputs nem resultsets; retornam apenas o contador do driver. Não há evidência independente de contrato de saída funcional.
7. **Testes:** os testes Python validam allowlist, parâmetros e opção autocommit com mocks. Não há teste de integração controlado nem projeto de testes C# identificado nesta branch. Nenhuma execução foi feita nesta auditoria.
8. **Fonte VB6:** a árvore contém artefatos decompilados `.bas`, mas não contém projeto VB6 fonte estruturado `.vbp/.frm/.cls` correspondente ao adapter de ciclo de vida. Não se alterou código decompilado nem se inferiu uma alteração segura ao executável legado.

## Conclusão
O contrato comprovado termina na chamada nominal com um parâmetro SQL INT e na devolução do contador fornecido pelo driver. O significado do contador, o efeito de `NOCOUNT`, a equivalência transacional Python/C# e os efeitos internos permanecem **indeterminados** até que uma definição SQL confiável e testes isolados estejam disponíveis.

## Próximas ações seguras
- Obter definições SQL versionadas/autorizadas e reconciliar cada procedure antes de atribuir semântica ao contador.
- Criar testes C# com provider/fake isolado e testes Python que cubram retornos nulos/indeterminados sem banco.
- Não introduzir retries automáticos em chamadas de escrita.
- Manter as procedures como autoridade das regras de negócio; não reproduzir DML no cliente.

## Limites respeitados
Somente leitura estática e operações GitHub na branch de auditoria. Sem SQL/Neon, banco de produção, binário VB6, MSVBVM60.DLL, OCX/ActiveX, registry, build ou testes executados.
