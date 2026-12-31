# AUD-760 — Resolução de Recordset.Source/Open em Abre_rsGrid — 2026-12-30

## Objetivo

Resolver os acessos +70h e +A0h em `Abre_rsGrid` (`0049BB10`), distinguindo a atribuição da fonte SQL da abertura do Recordset.

## Fontes

| Fonte | Blob SHA |
|---|---|
| `frmProgramacao.frm` | `42e535ab11414f132102f91edf6b1a81dade9f61` |
| `DE_CALL_GRAPH.csv` | `259e40422a3645c7d35663a921bd3f8d8924d9dc` |
| `ADO_25_RECEPTORES_V2.csv` | `57bda4990ce701c9e81971296f50f6848a29091d` |
| `ADO_25_CALLS_PE_V2.csv` | `d8803c3c455efd3f4e38e4e42a44f64538f98e40` |
| `ADO_25_VTABLE_INTEGRAL.csv` | `ddef51f603805b2952323d0000534cd64e580215` |
| `ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv` | `dd2b5bdd33df355b1062a0e0e71139b7c668bbb6` |

## Slot +70h — Recordset15.Source

O callsite `0049BFF7`:
- empilha o BSTR da string SQL montada em `Abre_rsGrid`;
- usa receptor local `var_1B8`;
- chama `[eax+70h]).

`ADO_25_RECEPTORES_V2.csv` identifica o receptor como `Recordset15`, membro `Source`, slot `00000070), expressão `M(EBP-1B8h)`, com `local_this_vtable_match`.

`ADO_25_CALLS_PE_V2.csv` confirma IID `0000050E-0000-0010-8000-00AA006D2EA4`, interface `Recordset15`, membro `Source`, slot +70h e DISPID `000003F3`. A typelib integral classifica o acesso como property put.

Há também o setter `0049BDFD` no ramo de `Select Top 0 * From Programacao`, com o mesmo membro/slot.

## Slot +A0h — Recordset15.Open

O mesmo procedimento chama:
- `0049C109`: `Recordset15.Open`;
- `0049CB90`: outro callsite `Recordset15.Open` no caminho alternativo.

Os dois callsites estão registrados em `ADO_25_RECEPTORES_V2.csv` e `ADO_25_CALLS_PE_V2.csv`, com IID Recordset15, slot +A0h e DISPID `000003FE`.

A typelib documenta a assinatura de `Open` com cinco parâmetros:
- `Source`
- `ActiveConnection`
- `CursorType`
- `LockType`
- `Options`

O catálogo de defaults registra `CursorType=-1`, `LockType=-1) e `Options=-1). O xref ressalva que o join com a typelib não constitui prova física completa de todos os argumentos; esta auditoria não atribui valores a parâmetros sem rastreamento de stack/Variant específico.

## Reinterpretação do fluxo Abre_rsGrid

O caminho de intervalo agora tem a seguinte sequência estática:
1. recebe data/hora inicial e final;
2. serializa cada limite por `004AE990` (`fSQL`);
3. monta `Select * From Programacao Where Data >= ... and Data <= ... Order By Data`;
4. atribui o texto ao `Recordset15.Source` via +70h;
5. chama `Recordset15.Open` via +A0h.

O ramo de inicialização com data inicial zero monta `Select Top 0 * From Programacao`, atribui essa fonte e segue pelo fluxo de abertura.

Isto confirma que a rotina contém chamadas nativas para configurar e abrir um Recordset ADO. Não comprova que o método retornou sucesso, que os dados foram obtidos, nem que a grade foi preenchida corretamente em runtime.

## Classificação

| Afirmação | Status |
|---|---|
| Receptor local `var_1B8` é Recordset15 | Corroborado por receptor map + IID |
| Slot +70h é `Recordset15.Source` | Confirmado por receptor, IID e typelib |
| Slot +A0h é `Recordset15.Open` | Confirmado por receptor, IID e typelib |
| SQL de intervalo é atribuído a Source | Confirmado pela sequência do BSTR e setter |
| Open é chamado após Source | Confirmado por callsites e ordem estática |
| A consulta executou com sucesso | Não testado |
| Dados foram retornados/grade populada | Não confirmado dinamicamente |

## Consequência para a reconstrução

O contrato de `Abre_rsGrid` pode ser descrito como montagem de SELECT, atribuição a `Recordset.Source` e chamada `Recordset.Open`. A identidade do receptor e os dois membros não precisam mais permanecer como slots desconhecidos. Ainda permanecem pendentes os argumentos físicos completos de `Open`, o estado do Recordset, os efeitos de copyback e a equivalência visual.

## Próximas ações

1. Rastrear argumentos físicos do `Recordset.Open` nos dois callsites, distinguindo defaults de valores efetivamente empilhados.
2. Resolver os acessores de `Recordset` usados depois da abertura (EOF, Fields, Move, Close) sem generalizar apenas pelo slot.
3. Aplicar o mesmo cruzamento ADO ao caminho `frmSelecConfig` e aos outros consumidores de fSQL.
4. Manter os testes em fixtures offline, sem abrir Recordset real nem acessar banco.

## Salvaguardas

Somente leitura de exports, callgraph e contratos ADO/typelib. Nenhum binário, COM ou typelib foi carregado; nenhum SQL foi executado e nenhum banco foi acessado. Nenhum original foi alterado.
