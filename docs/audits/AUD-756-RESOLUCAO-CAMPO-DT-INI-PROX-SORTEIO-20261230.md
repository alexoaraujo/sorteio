# AUD-756 — Identificação do campo Date +44h nos chamadores fSQL — 2026-12-30

## Objetivo

Resolver a origem dos argumentos Date passados a `004AE990` nos chamadores `tmrHora_Timer` e `Proc_15_45_4D64C0`, que usam `arg_8 + 44h`.

## Fontes

- `basMetadadosFormularioRecuperado.bas`, blob `7178529177ab098f57756755e7c1086d8c6d51d7`.
- `frmSorteioRandomico.frm`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`.
- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- `DE_CONTROLINFO.csv`, blob `50b6d90e53445a6c8198f09a7bada78ce31d396c`.

## Resolução do campo

O catálogo `basMetadadosFormularioRecuperado.bas`, índice 5, declara:

| Campo | Valor |
|---|---|
| Nome | `Dt_IniProxSorteio` |
| Offset | `+44h` |
| Tipo Variant | `00004007h` (`VT_BYREF | VT_DATE`) |
| VA de nome | `004D80BE` |
| VA de campo | `004D80E6` |
| VA de tipo | `004D80F4` |

Nos callsites:
- `004B884A` (`tmrHora_Timer`, VA `004B7C50`) forma o descriptor Date a partir de `arg_8 + 44h`.
- `004D67D1` (`Proc_15_45_4D64C0`) forma o mesmo descriptor a partir de `arg_8 + 44h`.

O callgraph confirma os dois destinos `004AE990` e os callsites. Assim, o argumento Date de ambos é estaticamente identificado como o campo `Dt_IniProxSorteio`, e não apenas um offset sem nome.

## Contexto de SQL

Ambos os procedimentos concatenam o resultado de fSQL ao mesmo literal:

`UPDATE Rodada_Config SET Dt_ProxTurno = `

Em `004B884A`, a string resultante é passada a uma chamada indireta em slot `+40h` do objeto local. Em `004D67D1`, ocorre o mesmo padrão.

A relação entre o campo `Dt_IniProxSorteio` do formulário e a coluna `Rodada_Config.Dt_ProxTurno` é evidência estática de uma atualização potencial. Não comprova que o slot +40h seja `Connection.Execute`, nem que a atualização tenha ocorrido em runtime.

## Conclusão controlada

- Os dois chamadores serializam o mesmo campo Date do formulário: `Dt_IniProxSorteio`.
- O texto SQL construído atualiza potencialmente `Rodada_Config.Dt_ProxTurno`.
- O contrato do formatador fSQL é compartilhado; o valor Date é derivado do campo do formulário.
- O membro/receptor do slot +40h continua não resolvido.
- Os dois callsites devem permanecer `POTENTIAL_SQL_WRITE`, sem execução.

## Próximas ações

1. Correlacionar o campo `Dt_IniProxSorteio` com os locais de escrita/leitura nos procedimentos de sorteio e timer.
2. Resolver estaticamente o objeto local e o slot +40h por descriptor/typelib, sem carregar COM.
3. Inspecionar se os dois chamadores calculam/atualizam o campo antes de construir o UPDATE.
4. Manter a proteção contra execução SQL em todos os testes e adaptadores.

## Salvaguardas

Somente leitura de metadados e listagens estáticas. Nenhum SQL foi executado; nenhum banco foi acessado; nenhum binário, typelib ou COM foi carregado; nenhum original foi alterado.
