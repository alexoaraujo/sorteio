# AUD-623 — Revisão estática das barreiras de escrita das CLIs
Data: 2026-12-30

## Escopo
Inspeção estática do fluxo de entrada das CLIs Python e C# para verificar se self-test/uso sem confirmação alcançam o adapter SQL. Nenhuma CLI foi executada nesta etapa; nenhuma conexão foi aberta.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `ea280e7a6eaba81a59cfa0b908f38d0efcbf803a`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Evidências
- Python CLI `src/sorteio_frame_4d0750/__main__.py`: blob `93becbe179a9ece55dd97842c0a229e0e6ceb320`.
- Python CLI tests `tests/test_cli.py`: blob `e1b2bc4998231c3fdd158545c5fb2a714fd9f505`.
- Python `pyproject.toml`: blob `3800245911cdceaf665b44f2d22615b1a11846f2`.
- C# `Program.cs`: blob `a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3`.
- C# project `.csproj`: blob `f3a52a06fb0d4a1051834db32b4882fc62cfee70`.

## Python — ordem das guardas
1. O parser exige o subcomando `register-ball`.
2. `--confirm-write` é verificado antes de ler a connection string.
3. A connection string é exigida antes de instanciar `SorteioRepository`.
4. O import de `pyodbc` permanece lazy dentro de `register_ball`; importar o módulo CLI não abre conexão.
5. O adapter valida `id_rodada`, `bola_sorteada` e `cancelar` antes de importar o provider e chamar `pyodbc.connect`.

Resultado: o fluxo sem `--confirm-write` termina em `parser.error` antes da criação do adapter e antes do import de pyodbc.

### Lacuna de cobertura
O arquivo `tests/test_cli.py` contém teste de formatação de saída e ausência de exposição do campo Cartela, mas não contém teste explícito de que:
- ausência de `--confirm-write` impede instanciação do repositório;
- ausência de connection string, mesmo com confirmação, impede instanciação do repositório.

A ordem do código satisfaz as guardas por inspeção, porém esses dois comportamentos ainda não têm teste unitário dedicado. Nenhuma mudança foi feita sem poder executar a suíte após a alteração.

## C# — ordem das guardas
1. O ramo `--self-test` é o primeiro ramo executável e termina com `return`; não instancia repository nem lê connection string.
2. O ramo SQL exige exatamente cinco argumentos, `--sorteio` na posição inicial e `--confirm-write` na última posição.
3. Somente dentro desse ramo lê `SORTEIO_SQLSERVER_CONNECTION_STRING`.
4. Só depois da confirmação e da connection string faz parse dos argumentos e instancia `SorteioRepository`.
5. O projeto declara `net8.0` e `Microsoft.Data.SqlClient 6.1.3`; a validação nativa de build/self-test está registrada em AUD-616.

Resultado: chamadas de CLI que não correspondem à forma explícita de escrita caem no texto de uso, sem instanciar o repository.

## Recomendações delimitadas
- Adicionar testes mockados Python para ausência de `--confirm-write` e ausência de connection string, afirmando que `SorteioRepository` não é instanciado. Executar a suíte integral offline antes de registrar a correção.
- Se necessário, extrair a validação de argumentos C# para método puro testável; não é necessário alterar a CLI apenas para simetria com Python.
- Não remover confirmação explícita nem relaxar o gate da connection string.
- Não acrescentar chamada SQL no self-test.

## Segurança e limitações
Auditoria estática. Nenhum build/teste executado em AUD-623. Nenhuma conexão SQL/Neon foi aberta, nenhuma procedure ou DML foi executado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhum workflow, Registry ou código foi alterado.

## Conclusão
Os gates de escrita estão na ordem segura nos dois programas: confirmação e connection string precedem a instanciação dos adapters; self-test C# retorna antes do ramo SQL. A implementação Python carece de testes específicos para duas guardas da CLI, que ficam como pendência objetiva para uma etapa com capacidade de executar a suíte offline.
