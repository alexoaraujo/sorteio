# AUD-767 — Expansão do catálogo ADO para operações de escrita em Recordset — 2026-12-30

## Objetivo

Atualizar os contratos estáticos Python/C# após a auditoria do caminho `cmdProcessar` que usa `Recordset.AddNew`, `Collect`, `Update` e `Sort`.

## Catálogo consolidado — 11 membros

| Interface | Membro | Slot | DISPID | Invocação | argc |
|---|---|---:|---:|---|---:|
| Connection15 | Execute | +40h | 6 | method | 4 |
| Recordset15 | EOF | +50h | 03EEh | property_get | 1 |
| Recordset15 | RecordCount | +68h | 03F2h | property_get | 1 |
| Recordset15 | Source | +70h | 03F3h | property_put | 1 |
| Recordset15 | AddNew | +78h | 03F4h | method | 2 |
| Recordset15 | Open | +A0h | 03FEh | method | 5 |
| Recordset15 | Update | +ACh | 0401h | method | 2 |
| Recordset15 | Filter | +C0h | 0406h | property_put | 1 |
| Recordset15 | Sort | +D4h | 0407h | property_put | 1 |
| Recordset15 | Collect | +FCh | -8 | property_get | 2 |
| Recordset15 | Collect | +100h | -8 | property_put | 2 |

Nota: `Collect` é um membro com getter e setter em slots diferentes. O catálogo agora exige slot/invocation quando há ambiguidade. DISPID -8 é o membro padrão e é válido; a validação não rejeita mais DISPIDs negativos.

## Atualizações de código

### Python Qt
- `python_qt/ado_contracts.py`: catálogo expandido para 11 entradas; validação por (interface, membro, slot); lookup com filtro de slot/invocation.
- `python_qt/tests/test_ado_inventory.py`: testes para os 11 membros, overload de Collect e DISPIDs.

### Python reconstrução
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/ado_com_contracts.py`: mesma expansão de metadados.
- `reconstruction/sorteio_python/tests/test_ado_com_contracts.py`: cobertura para AddNew, RecordCount, Collect get/put, Update e Sort.

### C# .NET 8
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/AdoComContracts.cs`: catálogo expandido e lookup sem ambiguidade.
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`: self-test atualizado para validar as 11 entradas.

## Evidência funcional associada

AUD-766 identificou no corpo de `cmdProcessar_UnknownEvent_9`:
- EOF em +50h;
- AddNew em +78h;
- onze setters Collect em +100h;
- Update em +ACh;
- Filter em +C0h e Sort em +D4h após a atualização.

O catálogo descreve interfaces/membros; não executa nenhum deles.

## Validação

- A tabela foi conferida contra `ADO_25_VTABLE_INTEGRAL.csv` e `ADO_25_CALLS_PE_V2.csv`.
- Os testes Python e o self-test C# foram atualizados, mas não executados nesta etapa porque a ferramenta de execução remota bloqueou novas chamadas por limite mensal. Nenhum build/teste foi declarado como aprovado.
- O modelo de metadados foi inspecionado estaticamente; ainda falta execução do conjunto completo quando o ambiente permitir.

## Segurança

Nenhuma operação AddNew, Collect, Update, Filter, Sort, Open ou Execute foi invocada. Nenhum banco foi acessado, nenhum SQL foi executado e nenhum binário/COM/typelib foi carregado.
