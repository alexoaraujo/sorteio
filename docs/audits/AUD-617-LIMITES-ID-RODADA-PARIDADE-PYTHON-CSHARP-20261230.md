# AUD-617 — Limites de identificadores na paridade Python/C#
Data: 2026-12-30

## Escopo
Revisão estática do contrato `IniciaRoundContract` entre C# e Python, com foco nos tipos numéricos dos identificadores de rodada. Correção mínima no Python e validação da suíte integral.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `f3eb5014c91d2ed0bdd339d4c16c9c48f7ee48c7`
`main` antes do relatório: `3486c9400db51205f512681472efee71cd3ae342`

## Evidência comparativa
- C#: `IniciaRoundContract.ShouldEnterExistingRoundPath(short argC, int latestRoundId, int formRoundId)`.
- Python: `should_enter_existing_round_path(arg_c, latest_round_id, form_round_id)`, com validação explícita de `int`, mas o tipo `int` de Python não limita a largura a 32 bits.
- O contrato C# usa `System.Int32` para ambos os IDs; portanto, os valores representáveis são `-2^31` até `2^31-1`.
- O módulo Python já rejeitava booleanos e valores que não fossem inteiros, mas aceitava IDs fora desse intervalo, criando uma diferença observável de validação entre linguagens.

## Alterações

### `reconstruction/sorteio_python/src/sorteio_frame_4d0750/inicia_round_contract.py`
Commit: `7731c3aa49986e52bc557eeba735cff87f95a578`
Blob: `322bea7952dae851f09ca47e21d53a2f54703c8e`

Adicionada validação do intervalo signed SQL INT para `latest_round_id` e `form_round_id`. O predicado bitwise do WORD, a lógica do caminho existente e a porta `ShouldCallSpNovaRodada` não foram alterados.

### `reconstruction/sorteio_python/tests/test_inicia_round_contract.py`
Commit: `f3eb5014c91d2ed0bdd339d4c16c9c48f7ee48c7`
Blob: `4b4f347452571d8a8d0cce4c7d84c827a0f2f0af`

Adicionado teste cobrindo os dois limites inválidos, abaixo de `-2^31` e acima de `2^31-1`, para ambos os identificadores.

## Validação
Ambiente: Python 3.14.7.
Commit testado: `f3eb5014c91d2ed0bdd339d4c16c9c48f7ee48c7`.

- `python -m compileall -q src tests`: sucesso.
- `python -m unittest discover -s tests -v`: 57 testes, 57 aprovados, 0 falhas/erros; duração reportada 0.034 s; exit code 0.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` ausente.
- Worktree dedicada terminou limpa (`git status --short` vazio); HEAD local confere com o commit testado.
- A validação foi somente Python; não houve mudança em C# nem necessidade de repetir o build .NET 8, pois a assinatura C# já expressa o limite Int32 pelo próprio tipo.

## Segurança e limitações
Nenhum banco/SQL/Neon foi acessado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhuma alteração de Registry ou workflow. Nenhum arquivo VB6 foi alterado.

## Conclusão
A entrada Python agora respeita a largura signed Int32 já imposta pelo contrato C#, mantendo o comportamento do predicado observado. A suíte integral passou após a alteração. Não foram inferidas novas regras de negócio nem semânticas de slots COM.
