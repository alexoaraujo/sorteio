# AUD-618 — Auditoria dos contratos de repositório ADO/ODBC
Data: 2026-12-30

## Escopo
Comparação estática dos adapters Python e C# para `dbo.sp_SORTEIO` e procedimentos de ciclo de vida. Correção de validação de entrada em Python e testes mockados. Nenhuma procedure foi chamada; nenhum banco foi acessado.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `f16e4a2e41b9acc7598431b15fd44d11bcf8f775`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Evidências consultadas
- C# `Database/SorteioRepository.cs`: blob `3592307e7cc4a4b0a33cd25d7938ffba348921bf`.
- C# `Database/Vb6Compat.cs`: blob `8bd6550e55fd6c9ee6983f2498d2321a3268a963`.
- Python `src/sorteio_frame_4d0750/repository.py`: blob atualizado `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`.
- Python `src/sorteio_frame_4d0750/vb6_compat.py`: blob `3a64a89de462f94369bfdbd4a77244b149d0c7ca`.
- Python `tests/test_repository_contract.py`: blob atualizado `aa365e582db0fe874d38e17662b2eef9cc67a6f5`.
- Python `lifecycle_repository.py` e C# `RoundLifecycleRepository.cs` também foram inspecionados.

## Achado AUD-618-01 — Limite Int32 ausente no argumento cancelar
**Severidade:** baixa; validação antecipada do adapter Python.

- C# declara `cancelar` como `int`, impondo o intervalo signed Int32 antes de invocar o provider.
- Python já exigia inteiro e rejeitava bool, mas aceitava magnitude arbitrária.
- O parâmetro observado `@Cancelar` é SQL `int`, conforme o contrato do adapter Python e C#.
- Corrigido em Python para rejeitar valores fora de `[-2^31, 2^31-1]` antes de importar `pyodbc` ou abrir conexão.

### Alterações
1. `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`
   - Commit: `cdee955ac7c58d783785dc6714cb119337458960`
   - Blob final: `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`
   - 87 linhas.
2. `reconstruction/sorteio_python/tests/test_repository_contract.py`
   - Commit: `f16e4a2e41b9acc7598431b15fd44d11bcf8f775`
   - Blob final: `aa365e582db0fe874d38e17662b2eef9cc67a6f5`
   - 83 linhas.
   - Dois testes novos: rejeição de valores fora do intervalo SQL INT e rejeição de bool/string/float.

## Contratos alinhados por inspeção
- `@Id_Rodada`: SQL Int32; C# `int`; Python valida signed Int32.
- `@BolaSorteada`: SQL TinyInt; C# `byte`; Python valida 0..255.
- `@Cancelar`: SQL Int32; C# `int`; Python agora valida signed Int32.
- Outputs observados: `@Cd_Jogada` e `@Qt_JogadoresParaBater` como Int32; `@Cartela` como VarChar(255); `@FimRodada` como SmallInt.
- Ambos convertem os dois outputs inteiros para signed 16-bit e o output final para Boolean, e normalizam `Cartela` nula para string vazia.
- Ambos limitam os adapters de ciclo de vida às três procedures listadas: `sp_FinalizaRodada`, `sp_RestartaVendaRodada`, `sp_InterrompeRodada`.
- Python usa `autocommit=True`; SqlClient executa sem transação explícita no adapter. Ambos deixam a lógica de negócio no procedimento armazenado.

## Diferenças/limitações não resolvidas
1. Python `to_vb6_i2` usa `int(value)`, enquanto C# `Convert.ToInt16` possui regras de conversão diferentes para alguns tipos não inteiros. Os outputs SQL declarados para Cd_Jogada e Qt_JogadoresParaBater são Int32, portanto o caminho normal do provider entrega inteiros; não há evidência de que outputs fracionários façam parte do contrato. Não generalizar equivalência para inputs arbitrários do helper.
2. `cursor.rowcount` do ODBC e `ExecuteNonQueryAsync` do SqlClient podem depender de NOCOUNT e comportamento do provider. Sem executar procedure nem conhecer sua implementação, não se afirma equivalência do inteiro retornado pelos adapters de ciclo de vida.
3. A conversão de outputs NULL/DBNull numéricos não foi uniformizada: os adapters falham por mecanismos/exceções próprios de cada linguagem. Não há evidência para atribuir valor padrão.
4. Não foi auditado nem executado o schema SQL; não se infere tabela, chave, transação interna ou regra de negócio.

## Validação isolada
Máquina remota: `DESKTOP-C84FVAL`.
Commit testado: `f16e4a2e41b9acc7598431b15fd44d11bcf8f775`.
Python 3.14.7.
- `python -m compileall -q src tests`: sucesso.
- `python -m unittest discover -s tests -v`: 59 testes, 59 aprovados, 0 falhas/erros; duração 0.034 s; exit code 0.
- `SORTEIO_SQLSERVER_CONNECTION_STRING` ausente.
- Os testes de repositório usam mock/fake pyodbc; não fazem conexão real.
- Worktree dedicada terminou limpa após remoção dos `__pycache__` gerados; HEAD local corresponde ao commit testado.

## Segurança
Nenhuma conexão SQL/Neon foi aberta; nenhuma procedure foi executada; nenhum DML foi enviado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Registry e workflows não foram alterados. Nenhum código C# ou VB6 foi modificado.

## Conclusão
O contrato de entrada `@Cancelar` foi alinhado em Python ao Int32 já imposto pelo C#. A suíte completa de 59 testes passou em worktree limpa. As diferenças dependentes de comportamento de provider/SQL e de conversões fora dos tipos declarados permanecem explicitamente abertas, sem inventar semântica.
