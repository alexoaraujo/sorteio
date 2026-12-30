# AUD-665 — Atualização dos fontes adapters lifecycle com evidência VB6

**Data:** 30/12/2026  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Base:** AUD-663 e AUD-664

## Objetivo

Transferir para os arquivos-fonte C# e Python as correlações VB6 já documentadas, sem alterar o comportamento dos adapters nem inventar contratos de execução.

## Fontes atualizados

1. `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`
   - Comentário XML em `FinalizeRoundAsync`: `Rotinas.Proc_14_2_4A3EE0`, VA `004A3EE0`, contém a string `sp_FinalizaRodada`.
   - Comentário XML em `InterruptRoundAsync`: `Rotinas.Proc_14_9_4AA570`, VA `004AA570`, contém a string `sp_InterrompeRodada`.
   - Comentário XML em `RestartSaleAsync`: nenhuma rotina VB6 correspondente foi estabelecida até AUD-664.
   - Nenhum método, assinatura, nome de procedure, parâmetro, tipo ou fluxo de execução foi alterado.

2. `reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`
   - Docstring registra as duas correlações por VA e a lacuna para `sp_RestartaVendaRodada`.
   - Nenhuma função, constante, validação, chamada ODBC ou comportamento foi alterado.

3. `reconstruction/sorteio_csharp/TRACEABILITY.md` e `reconstruction/sorteio_python/TRACEABILITY.md`
   - Adicionadas as referências AUD-664 e os limites da evidência.

## Testes existentes relacionados

- C# harness offline verifica despacho das três procedures, nome de parâmetro, ID, propagação do CancellationToken e exceções.
- Python tests verificam allowlist de procedures, argumentos ODBC, validação do ID, fechamento de cursor/conexão e retorno.
- Os testes existentes são mocks/seams offline. Não comprovam contrato COM, procedure no servidor ou comportamento real do banco.

## Validação nesta atualização

- Conteúdo de cada arquivo relido após a escrita e comparado byte a byte com o conteúdo enviado.
- Não foram executados builds nem testes nesta etapa; a cota do ambiente remoto permanece indisponível/limitada.
- Não houve SQL, acesso a banco, execução de procedure, carregamento de componente legado ou alteração de Registry.

## Decisão

A atualização é documental dentro dos fontes, sem mudança funcional. O próximo passo de implementação depende de resolver o dispatcher COM e a origem do ID de rodada no binder; não adicionar retry, transação, idempotência ou regras financeiras sem evidência.

## Errata AUD-666 — terceira rotina lifecycle
A conclusão inicial de que `sp_RestartaVendaRodada` não tinha correspondência VB6 foi corrigida. A rotina foi localizada em `Rotinas.Proc_14_10_4AAF50`, VA `004AAF50`. Os comentários XML C# e docstring Python foram atualizados para incluir essa terceira correlação. Ver AUD-666. Nenhuma implementação executável foi alterada.

## Aditivo AUD-667 — parâmetros ADO e guarda condicional
O inventário ADO registra `ID_Rodada/adInteger/Input/size 4` nos três binders lifecycle. O call site VB6 de restart é condicional; `arg_C` é documentado como ponteiro para Int16 signed usado como guarda zero/não-zero, sem semântica de negócio conhecida. Os comentários XML C# e docstring Python foram ampliados para refletir essa evidência. Nenhum comportamento executável foi alterado. Ver AUD-667.
