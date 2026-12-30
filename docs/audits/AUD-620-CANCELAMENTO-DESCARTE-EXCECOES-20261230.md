# AUD-620 — Cancelamento, descarte assíncrono e propagação de exceções
Data: 2026-12-30

## Escopo
Revisão estática dos adapters Python e C# de sorteio e ciclo de vida. Foco em CancellationToken, liberação de recursos e propagação de exceções. Sem execução de código remoto nesta etapa devido à quota operacional do Desktop Commander; sem acesso a SQL.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `6bfb617b874aac245f111c7d36c728ec7358fece`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Evidências de código
- C# `Database/SorteioRepository.cs`: blob `3592307e7cc4a4b0a33cd25d7938ffba348921bf`.
- C# `Database/RoundLifecycleRepository.cs`: blob `19fdecd1c8222286b33e8cef5a15811e2f0d46aa`.
- C# CLI `Program.cs`: blob `a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3`.
- Python `repository.py`: blob `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`.
- Python `lifecycle_repository.py`: blob `1bfcf77fe975bb27c16cd6fbf6fdfe445f92550f`.
- Python CLI `__main__.py`: blob `93becbe179a9ece55dd97842c0a229e0e6ceb320`.
- AUD-619 cobre por testes mockados o fechamento de cursor/conexão quando `execute` falha nos dois adapters Python.

## Resultado AUD-620-01 — Liberação determinística
- Python abre a conexão antes do bloco protegido, inicializa cursor como `None`, e envolve a operação em `try/finally` aninhado. Se criar/usar cursor ou fechar cursor falhar, o bloco externo ainda tenta fechar a conexão.
- C# declara conexão e comando com `await using`. O descarte é garantido ao sair do escopo, inclusive quando `OpenAsync` ou `ExecuteNonQueryAsync` lança exceção.
- O teste AUD-619 verificou o caminho de falha de `execute` usando mocks e confirmou chamadas a `cursor.close()` e `connection.close()`.
- Não há alteração de produção justificada por esta inspeção.

## Resultado AUD-620-02 — Cancelamento
- O adapter C# aceita `CancellationToken` opcional e encaminha o token a `SqlConnection.OpenAsync` e `SqlCommand.ExecuteNonQueryAsync`.
- O adapter Python chama `pyodbc.connect`, `cursor.execute` e `fetchone` de forma síncrona, sem parâmetro de cancelamento próprio.
- A CLI C# traduz Ctrl+C em cancelamento do token e remove o handler no bloco `finally`.
- A CLI Python não implementa token/handler equivalente; a interrupção segue o comportamento normal do processo Python e o `finally` do adapter.
- Esta diferença é observável na implementação, mas não prova divergência com o executável VB6: não há evidência de que o legado oferecesse cancelamento cooperativo durante chamada ao banco. Não foi adicionada API artificial nem alegada equivalência.

## Resultado AUD-620-03 — Propagação de exceções
- Os adapters não capturam nem convertem exceções de abertura, execução, leitura de outputs ou descarte em resultados de sucesso.
- A CLI C# também não suprime exceções do adapter; o handler Ctrl+C é removido no `finally`.
- A CLI Python propaga a exceção do adapter após a limpeza.
- Em ambos os runtimes, falhas do provider podem emergir com tipos e mensagens específicos do driver. Não há evidência para normalizá-las entre SqlClient e pyodbc.
- Uma falha de fechamento pode substituir a exceção original em ambos os modelos de descarte; o comportamento específico de exceções simultâneas não foi simulado nesta auditoria.

## Limitações
- Auditoria estática; nenhum build/teste foi executado em AUD-620.
- A suíte Python de 61 testes e os testes de limpeza com mocks foram executados e documentados em AUD-619, não repetidos aqui.
- Nenhum teste de cancelamento foi executado contra provider real.
- Nenhum banco, procedure ou SQL foi acessado.
- Não se infere comportamento interno das procedures, timeouts, transações ou cancelamento do cliente VB6.

## Segurança
Nenhuma conexão SQL/Neon foi aberta; nenhuma procedure ou DML foi executado. Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Registry e workflows não foram alterados. Nenhum código Python, C# ou VB6 foi modificado.

## Conclusão
A limpeza de recursos está estruturada nos dois adapters; AUD-619 já testou por mocks o caminho de exceção Python. C# oferece cancelamento cooperativo por CancellationToken, enquanto Python permanece síncrono. Sem evidência de requisito legado para cancelamento, a diferença fica documentada como limitação, sem alteração de comportamento. A propagação de exceções permanece dependente de cada provider.
