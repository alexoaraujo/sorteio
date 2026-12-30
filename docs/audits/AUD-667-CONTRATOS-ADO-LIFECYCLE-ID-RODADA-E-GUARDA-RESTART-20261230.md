# AUD-667 — Contratos ADO lifecycle: ID_Rodada e guarda do restart

**Data:** 30/12/2026  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Inventário:** `python_qt/ado_inventory.py`  
**Fontes VB6:** `Sorteio/decompile/Sorteio.bas` e `Sorteio/decompile/Sorteio.txt`

## Contratos ADO registrados

O inventário `ADO_COMMANDS` registra as três procedures lifecycle como `adCmdStoredProc` (valor 4), cada uma com um parâmetro de entrada:

| Procedure | VA | Parâmetro | Tipo ADO | Direção | Tamanho |
|---|---|---|---|---|---:|
| `sp_FinalizaRodada` | `004A3EE0` | `ID_Rodada` | `adInteger` | Input | 4 |
| `sp_InterrompeRodada` | `004AA570` | `ID_Rodada` | `adInteger` | Input | 4 |
| `sp_RestartaVendaRodada` | `004AAF50` | `ID_Rodada` | `adInteger` | Input | 4 |

O inventário identifica a origem documental em `PARAMETROS_ADO.csv` e corpos SQL referenciados em AUD-387. Esta auditoria não acessou o banco nem validou os metadados do servidor.

## Call sites e condição de restart

- Finalização: o corpo de `Rotinas.Proc_14_2_4A3EE0` contém `sp_FinalizaRodada`.
- Interrupção: o corpo de `Rotinas.Proc_14_9_4AA570` contém `sp_InterrompeRodada`.
- Reinício de venda: o corpo de `Rotinas.Proc_14_10_4AAF50` contém `sp_RestartaVendaRodada` e `ID_Rodada`.
- O fluxo chamador contém `Proc_004AAF50(arg_C, Me, word ptr [eax])` em torno de VA `004BBF3B`, sob condição de palavra não zero.
- AUD-392 documenta `arg_C` como ponteiro para Int16 signed usado como guarda zero/não-zero. A origem e a semântica de negócio desse valor permanecem desconhecidas.

## Atualização paralela dos fontes

- C#: comentários XML em `RoundLifecycleRepository.cs` agora anotam os três VAs e o contrato ADO de `ID_Rodada`.
- Python: docstring em `lifecycle_repository.py` registra os mesmos dados e a guarda condicional de restart.
- Nenhum código executável foi alterado: continuam iguais os nomes das procedures, os métodos, a validação de IDs, o parâmetro SQL e o fluxo ODBC/SqlClient.
- As matrizes de rastreabilidade C#, Python e VB6 serão sincronizadas com esta auditoria.

## Limites

- ADO inventory e pseudocódigo decompilado não resolvem o objeto COM, IID, typelib, DispID/slot nem a execução exata.
- A guarda Int16 não deve ser promovida a enum, boolean de domínio ou parâmetro da procedure sem evidência adicional.
- O contrato ADO registrado não comprova que o servidor ainda contém as procedures ou que seus parâmetros atuais são idênticos.
- Não inferir transação, retorno, idempotência ou efeitos de negócio.

## Segurança e validação

Somente leitura estática dos arquivos versionados e atualização de comentários/docstrings. Nenhum SQL/procedure executado, banco acessado, executável legado iniciado, componente ActiveX carregado ou Registry alterado. Nenhum build ou teste foi executado nesta etapa.
