# AUD-445 — Correções pontuais nos adapters Python/C#
Data: 2026-12-30
Branch: `docs/aud-242-form-descriptor-20261228`

## Alterações aplicadas
1. **Python — limite SQL INT:** `SorteioRepository.register_ball` agora rejeita `id_rodada` fora de `[-2147483648, 2147483647]` antes de importar `pyodbc` ou abrir conexão. Isso alinha a validação com o tipo SQL INT já usado no contrato e com a assinatura C# (`int`).
2. **Python — teste de regressão:** `test_repository_contract.py` ganhou cobertura dos dois limites externos do SQL INT.
3. **C# — connection string:** `SorteioRepository.RegisterBallAsync` agora chama `ArgumentException.ThrowIfNullOrWhiteSpace` antes de construir/abrir a conexão, alinhando a proteção local com o repository de ciclo de vida.
4. **C# — saída CLI:** a linha de resultado de `--sorteio` deixou de imprimir `Cartela`. O valor continua no objeto de retorno do adapter, mas não é exposto no stdout da CLI.

## Readback GitHub
Os quatro arquivos foram relidos na branch após os commits. Blob SHA e linhas:
- `repository.py`: `1ae3b1bfbb9bfbf2584c22bdd082c6ddbd5fb663`, 77 linhas.
- `test_repository_contract.py`: `277067307d3c066f79724aa8289c90328f0024d5`, 49 linhas.
- `SorteioRepository.cs`: `3592307e7cc4a4b0a33cd25d7938ffba348921bf`, 49 linhas.
- `Program.cs`: `84163544ae06c1079dc8f4836479eee0ad27089c`, 165 linhas.
- Relatório AUD-444: `88f880f1ae04c5a3e5c66a71d7d5f650b81abf4f`, 36 linhas.

## VB6 — bloqueio de edição segura
A árvore contém binário legado e arquivos `.bas` de decompilação/inventário, mas não contém um projeto fonte VB6 editável correspondente (`.vbp`, formulários `.frm` e classes `.cls`). Não alterei o decompilado nem o executável: editar saída de decompilação como se fosse fonte canônica poderia introduzir divergência não verificável. Para mudanças VB6, é necessário recuperar/fornecer a fonte original ou estabelecer formalmente qual artefato decompilado é a base de reconstrução.

## Verificação e limites
Readback estático concluído. **Não** foram executados testes, build, SQL, conexão de banco ou aplicação VB6. Os testes adicionados ainda precisam ser executados em ambiente de desenvolvimento isolado. `main` permanece intocada.
