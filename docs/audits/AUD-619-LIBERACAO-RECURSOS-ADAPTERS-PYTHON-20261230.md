# AUD-619 — Liberação de recursos em falhas dos adapters Python
Data: 2026-12-30

## Escopo
Verificação do fechamento de cursor e conexão nos adapters Python quando o provider falha durante `execute`, por meio de testes unitários com mocks. Comparação estática com os adapters C#, que usam `await using`. Nenhum banco foi acessado.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `6615b5a54e21a8b251f93a56ebd83c6d2a3edcd5`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Alterações de testes
1. `reconstruction/sorteio_python/tests/test_repository_contract.py`
   - Commit: `2f3202d039d592c633a7198d2549d8c467de28d7`
   - Blob final: `dd1653b17b1a09dd753a3985cc1a6057beaf595b`
   - 102 linhas.
   - Novo teste injeta exceção no `cursor.execute` de `SorteioRepository.register_ball` e exige que cursor e conexão sejam fechados.
2. `reconstruction/sorteio_python/tests/test_lifecycle_repository.py`
   - Commit: `6615b5a54e21a8b251f93a56ebd83c6d2a3edcd5`
   - Blob final: `35d78ac21970e6c41cbbe2f7546cf656a37e2471`
   - 88 linhas.
   - Novo teste injeta exceção no `cursor.execute` de `RoundLifecycleRepository.finalize_round` e exige que cursor e conexão sejam fechados.

Nenhum código de produção foi alterado nesta auditoria.

## Resultado estático
- Em Python, ambos adapters usam `finally` aninhado para tentar fechar cursor e conexão, mesmo se `execute` falhar ou o fechamento do cursor lançar exceção.
- Em C#, `SorteioRepository` e `RoundLifecycleRepository` usam `await using` para `SqlConnection`, `SqlCommand` e, no caminho de retorno, descarte assíncrono determinístico.
- Os testes novos verificam o cenário de falha no comando e confirmam que as duas chamadas de fechamento são realizadas.
- Isso comprova o contrato de limpeza dos mocks no caminho testado; não comprova comportamento de drivers reais, rede ou servidor SQL.

## Validação isolada
Máquina: `DESKTOP-C84FVAL`.
Commit efetivamente testado: `6615b5a54e21a8b251f93a56ebd83c6d2a3edcd5`.
Python 3.14.7.
- `python -m compileall -q src tests`: sucesso.
- `python -m unittest discover -s tests -v`: 61 testes, 61 aprovados, 0 falhas/erros; duração 0.035 s; exit code 0.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` ausente.
- A worktree de validação terminou limpa (`git status --short` vazio), HEAD local igual ao commit testado.

## Segurança e limitações
Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure foi executada; nenhum DML foi enviado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Registry e workflows não foram alterados. Nenhum arquivo C# ou VB6 foi modificado.

## Conclusão
Os dois adapters Python foram exercitados, com mocks, para o caminho de exceção durante execução e ambos fecharam cursor e conexão conforme esperado. A suíte integral passou com 61 testes. O comportamento real dos providers e do servidor permanece fora do escopo seguro desta auditoria.
