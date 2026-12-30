# AUD-631 — Paridade de fronteira WORD entre Python e C#
Data: 2026-12-30

## Origem
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
Commit validado antes do relatório: `46f70a0d675b3ce481bcd7e0a25dc67df83274e9`
`main`: `3486c9400db51205f512681472efee71cd3ae342`

## Ajustes aplicados
1. `reconstruction/sorteio_python/tests/test_inicia_round_contract.py`
   - Blob `74f5cc7abb2c017f9db477316aa50f80b5989752`, 67 linhas.
   - O teste `test_word_bitwise_not_semantics_for_other_values` agora cobre também `arg_c=32767`, além de `1` e `-32768`.
2. `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`
   - Blob `a0c9d58c9c901353c5bb808e396cbacdc48ba902`, 187 linhas.
   - Self-test inclui `ShouldEnterExistingRoundPath(short.MaxValue, 42, 42)`, em paridade com Python.
3. READMEs Python e C# atualizados para registrar a reexecução AUD-631 e o novo limite coberto.

Não houve alteração na lógica de domínio, no predicado recuperado ou em qualquer integração SQL. O acréscimo testa apenas a fronteira signed WORD positiva, em complemento ao teste existente de `short.MinValue`.

## Validação executada
Cópia isolada em `D:\PROJETO-AUDITORIA\_validation_AUD617`, sincronizada com o commit `46f70a0d675b3ce481bcd7e0a25dc67df83274e9` em branch local descartável `audit-validation`.
- Python 3.14.7:
  - `python -m compileall -q src tests`: sucesso.
  - `python -m unittest discover -s tests -v`: **63 testes, 63 aprovados, 0 falhas/erros**, 0.035 s, exit 0.
  - O caso 32767 passou dentro do teste de semântica bitwise WORD.
- .NET SDK 8.0.428:
  - Build Release: sucesso, 0 avisos, 0 erros, 5.72 s, exit 0.
  - Self-test: exit 0, incluindo o novo caso `short.MaxValue`.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` removida do escopo Process antes dos comandos.
- Nenhum argumento de escrita foi fornecido aos programas.

## Limpeza
Removidos `__pycache__`, `bin` e `obj` gerados pela execução. `git status --short` final vazio; HEAD local permaneceu `46f70a0d675b3ce481bcd7e0a25dc67df83274e9`. Nenhum arquivo-fonte foi modificado na cópia de validação.

## Segurança e limites
Nenhuma conexão SQL/Neon, procedure ou DML foi executado. Nenhum executável legado, `MSVBVM60.DLL`, OCX ou ActiveX foi carregado. Registry, workflows, `main` e `decompiler` não foram alterados. VB6 segue sem compilação/IDE validada.

## Conclusão
Python e C# agora exercitam explicitamente ambos os extremos signed do argumento WORD observado: `-32768` e `32767`. A suíte Python (63/63), build C# .NET 8 e self-test foram aprovados no mesmo commit de auditoria.
