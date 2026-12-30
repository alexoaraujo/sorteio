# AUD-633 — Regressão integrada Python, Qt e C# após AUD-632
Data: 2026-12-30

## Origem
Branch: `docs/aud-242-form-descriptor-20261228`
Commit exato validado: `ef2bfd0b17cdfd38a6e19c8792c3706a119fd2fc`
`main`: `3486c9400db51205f512681472efee71cd3ae342`
Máquina: `DESKTOP-C84FVAL`
Clone isolado: `D:\PROJETO-AUDITORIA\_validation_AUD617`, branch local descartável `audit-validation`.

## Python headless
- Python 3.14.7.
- `python -m compileall -q src tests`: exit 0.
- `python -m unittest discover -s tests -v`: **63 testes aprovados, 0 falhas/erros**, 0.034 s, exit 0.
- Inclui testes de limites WORD/Int32, guardas CLI, repositories mockados, allowlist de procedures, limpeza de recursos e vetores RNG.
- Mensagens de uso/erro nos testes CLI foram esperadas; os casos terminaram `ok`.

## Python Qt
- PySide6 6.12.1, `QT_QPA_PLATFORM=offscreen`.
- `python -m compileall -q sorteio_qt tests`: exit 0.
- `python -m unittest discover -s tests -v`: **11 testes aprovados, 0 falhas/erros**, 0.039 s, exit 0.
- Inclui oito verificações do inventário ADO e três testes da janela, inclusive diagnóstico dinâmico de versões.
- `PYTHONPATH` incluiu a raiz do clone e `python_qt`.

## C# / .NET 8
- SDK .NET 8.0.428.
- Build Release: sucesso, 0 avisos, 0 erros, 4.81 s, exit 0.
- Self-test: exit 0; saída de confirmação dos casos de classificação, conversões VB6, mapeamento RNG Single, LCG e sequência de 90 bolas.
- Nenhuma variável `DOTNET_ROLL_FORWARD` foi usada.

## Isolamento e limpeza
- `SORTEIO_SQLSERVER_CONNECTION_STRING` removida do ambiente Process antes dos comandos.
- Nenhum argumento `--confirm-write` ou `--sorteio` foi fornecido.
- Nenhuma conexão, procedure ou DML foi executado; os testes Python de repositories usam mocks.
- Removidos os `__pycache__`, `bin` e `obj` gerados.
- `git status --short` final vazio; HEAD local permaneceu `ef2bfd0b17cdfd38a6e19c8792c3706a119fd2fc`.
- Nenhum fonte foi alterado durante a validação.

## Relação com AUD-632
AUD-632 é uma comparação estática dos adapters e documenta as diferenças ainda não resolvidas entre `cursor.rowcount` e `ExecuteNonQueryAsync`, execução síncrona/assíncrona e cancelamento. AUD-633 executa apenas testes isolados e self-test; não resolve nem simula o comportamento real das procedures ou dos providers em banco.

## Segurança e limites
Nenhuma conexão SQL/Neon, procedure ou DML. Nenhum executável legado, `MSVBVM60.DLL`, OCX ou ActiveX carregado. Nenhuma alteração em Registry, workflows, `main` ou `decompiler`. VB6 permanece sem compilação/IDE validada.

## Conclusão
No mesmo commit auditado, as suítes Python headless (63/63) e Qt (11/11), o build .NET 8 e o self-test C# passaram. A cópia isolada terminou limpa. As diferenças que dependem de SQL Server/provider continuam em aberto e não foram mascaradas por testes mockados.
