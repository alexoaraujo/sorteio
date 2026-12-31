# AUD-761 — fSQL em frmSelecConfig e cmdProcessar — 2026-12-30

## Objetivo

Reconciliar dois callsites adicionais de `004AE990` e distinguir a consulta via Recordset de uma filtragem aplicada a Recordset já existente.

## Fontes

- `frmSelecConfig.frm`, blob `eee9f96f856e15dc0fd37fb130cdf14cb441c23c`.
- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## 1. frmSelecConfig — consulta por intervalo

No procedimento `Proc_6_3_488BC0`:
- `00488F42` chama `004AE990` com um array Variant contendo Date by-reference (`VT_BYREF | VT_DATE`).
- O resultado é concatenado a `Select * From Programacao Where Data >= `.
- `00488FB6` atribui o BSTR ao `Recordset15.Source` pelo slot +70h.
- `004890B1` chama `Recordset15.Open` pelo slot +A0h.
- A assinatura de `Open` vem da typelib; os argumentos físicos completos ainda não foram validados individualmente.

A trilha estática é paralela a `Abre_rsGrid`: fSQL → SQL SELECT → Recordset.Source → Recordset.Open. O texto SQL observado inclui o limite inferior; a montagem de limite superior deve ser tratada a partir do restante do bloco e não presumida por analogia.

## 2. frmProgramacao.cmdProcessar — filtro de Recordset

No procedimento `cmdProcessar_UnknownEvent_9` (`00494DD0`):
- `004952EC` chama `004AE990` com array Variant Date by-reference.
- O resultado é concatenado ao literal `Data = `.
- `00495356` chama `Recordset15.Filter` no slot +C0h sobre o objeto acessado a partir de `Me+34h).
- `004953CC` lê `Recordset15.EOF` no slot +50h no mesmo fluxo.

O manifesto ADO identifica:
- `00495356`: IID Recordset15, membro Filter, slot +C0h, invkind PropertyPut, DISPID `000003F5`.
- `004953CC`: IID Recordset15, membro EOF, slot +50h, propriedade, DISPID `000003FA`.

**Interpretação:** nesse caminho, fSQL produz uma expressão de filtro `Data = {data}` que é atribuída à propriedade Filter de um Recordset existente. Não é uma chamada Connection.Execute e não é uma atribuição Recordset.Source/Open nesse callsite.

## 3. Distinção entre operações

| Caminho | Operação ADO estática | Efeito pretendido |
|---|---|---|
| `frmSelecConfig` | Recordset.Source + Recordset.Open | Abrir Recordset com SELECT |
| `frmProgramacao.Ab​​re_rsGrid` | Recordset.Source + Recordset.Open | Abrir Recordset com SELECT por intervalo ou TOP 0 |
| `frmProgramacao.cmdProcessar` | Recordset.Filter + EOF | Filtrar Recordset já existente e consultar estado EOF |
| `frmSorteioRandomico` UPDATE | Connection.Execute | Chamada de execução ADO com texto UPDATE |

O mesmo formatador `fSQL` é compartilhado, mas a semântica do chamador determina se o resultado vira fonte de Recordset, filtro local ou argumento de Execute.

## Confiança e limites

- Os membros ADO e slots são identificados por receptor, IID, vtable e typelib.
- Atribuição de Source/Filter e chamada Open são confirmadas estaticamente pela ordem de instruções.
- O mapeamento completo dos argumentos físicos de Open, Filter e Execute não está encerrado.
- Não há confirmação de sucesso de HRESULT, conteúdo do Recordset ou resultado visual.
- Nenhum SQL foi executado.

## Próximas ações

1. Rastrear a origem exata do Date passado por `frmSelecConfig` e `cmdProcessar`.
2. Auditar os argumentos físicos de `Recordset.Open` em `frmSelecConfig` e `Abre_rsGrid`.
3. Seguir o fluxo de `cmdProcessar` após EOF para identificar a lógica de negócio sem presumir dispatch dinâmico.
4. Aplicar o mesmo cruzamento a todos os outros callsites de fSQL.

## Salvaguardas

Análise estática de exports, callgraph e contratos ADO/typelib. Nenhum binário, COM, typelib ou aplicação foi carregado; nenhum SQL foi executado e nenhum banco foi acessado.
