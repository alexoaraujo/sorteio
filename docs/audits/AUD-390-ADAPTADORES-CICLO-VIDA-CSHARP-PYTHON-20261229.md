# AUD-390 — Adaptadores C# e Python para ciclo de vida de rodadas

**Data:** 2026-12-29  
**Base de evidência:** AUD-387, AUD-388 e AUD-389.  
**Escopo:** implementação de adaptadores finos para três procedures já recuperadas do schema; sem executar SQL.

## Implementação

### C#

Novo arquivo:
`reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/RoundLifecycleRepository.cs`

Métodos:
- `FinalizeRoundAsync(idRodada)` → `dbo.sp_FinalizaRodada`
- `RestartSaleAsync(idRodada)` → `dbo.sp_RestartaVendaRodada`
- `InterruptRoundAsync(idRodada)` → `dbo.sp_InterrompeRodada`

Todos configuram `CommandType.StoredProcedure` e passam somente `@ID_Rodada` como `SqlDbType.Int`. O adaptador não replica DML nem cria transação externa.

### Python

Novo arquivo:
`reconstruction/sorteio_python/src/sorteio_frame_4d0750/lifecycle_repository.py`

Métodos:
- `finalize_round(id_rodada)`
- `restart_sale(id_rodada)`
- `interrupt_round(id_rodada)`

O módulo importa `pyodbc` de forma lazy, valida o identificador e limita as operações a um allowlist de três procedures observadas. Usa conexão `autocommit=True`, sem criar transação externa que não foi demonstrada no cliente legado.

### Testes adicionados

Novo arquivo:
`reconstruction/sorteio_python/tests/test_lifecycle_repository.py`

Cobertura declarada:
- allowlist exata das três procedures;
- validação de connection string;
- rejeição de identificadores inválidos antes da importação de `pyodbc`;
- rejeição de operação desconhecida.

Inventário `python_qt/ado_inventory.py` atualizado para referenciar os adaptadores nos três contratos e registrar que `arg_C` do reinício continua sem semântica atribuída.

## Limites de compatibilidade

- A assinatura de cada procedure foi recuperada em AUD-387: um parâmetro de entrada `@ID_Rodada int`.
- A condição de chamada do VB6 para reinício permanece não reconstruída em nível de origem; o método do adaptador representa apenas a chamada da procedure, não a decisão de quando chamá-la.
- A confirmação explícita de interrupção é evidência de outra rotina e não foi incorporada como gate do método `InterruptRoundAsync`.
- Não foram implementados comandos CLI para essas três operações nesta etapa.
- O retorno de `ExecuteNonQuery`/ODBC rowcount não é tratado como prova de sucesso funcional da transição no banco.

## Validação e segurança

Os arquivos foram gravados no branch de auditoria. **Build C# e testes Python destes novos arquivos ainda não foram executados**; portanto, não declarar esta etapa compilada ou aprovada em runtime. A execução deverá ocorrer em staging isolado sem apontar para produção.

Nenhuma procedure foi executada, nenhuma conexão com banco foi aberta, nenhum DML foi enviado e nenhum dado foi alterado. `Sorteio.exe` e `MSVBVM60.DLL` não foram executados/carregados. Nenhuma promoção/merge para `main` foi feita.
