# AUD-727 — 502 callsites COM por vtable: form flow, timers e ADO

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fontes:** `COM_VTABLE_CALLS_FORM_FLOW.csv` e `COM_VTABLE_CALLS_TIMERS_ADO.csv`  
**PE maps:** `PE_MAP_B_1.txt` a `PE_MAP_B_6.txt`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `bbe7d7a90dfb8389160c4dbda75c8f7a7554f5e6`

## 1. Resultado

Foram catalogados **502 callsites COM indiretos** com receiver, IID/interface, slot, método e GUID pointer:
- 129 registros em fluxo de formulários;
- 373 registros em timers e ADO;
- 502 VAs de callsite distintos.

Tabela integral: [AUD-727-COM-VTABLE-CALLSITES-502.csv](./AUD-727-COM-VTABLE-CALLSITES-502.csv).

## 2. Validação binária estática

Todos os 502 callsites:
- foram encontrados como endereço de instrução nos mapas `PE_MAP_B_1..B_6`;
- possuem mnemônico `call` no mapa;
- pertencem ao intervalo `[entry_va, next_known_entry_exclusive)` de um procedimento inventariado.

**Resultado:** 502/502 bytes/callsites encontrados; 502/502 mnemônicos `call`; 502/502 intervalos de procedimento confirmados.

A validação é estática e não invoca a vtable nem carrega a interface.

## 3. Interfaces observadas

| Interface | Call sites |
|---|---:|
| `ADODB.Command15` | 192 |
| `ADODB.Recordset15` | 70 |
| `ADODB.ADODynaCollection` | 36 |
| `ADODB.Parameters` | 35 |
| `VB6._Label` | 30 |
| `VBA._ErrObject` | 46 |
| `ADODB.Parameter` | 35 |
| `ADODB.Fields15` | 18 |
| `ADODB.Field20` | 13 |
| `VB6._Timer` | 15 |
| `ADODB.Connection15` | 3 |
| `VB6.VBGlobal` | 3 |
| `VB6._App` | 3 |
| `VB6._TextBox` | 1 |
| `Unresolved` | 2 |

Há dois registros com interface `Unresolved`; não se atribuiu IID ou método por inferência.

## 4. Métodos mais frequentes

| Método | Call sites |
|---|---:|
| `get_Parameters` | 71 |
| `get_Item` | 53 |
| `CreateParameter` | 36 |
| `Append` | 36 |
| `put_Value` | 28 |
| `put_ActiveConnection` | 26 |
| `get_Number` | 23 |
| `Raise` | 23 |
| `Execute` | 23 |
| `get_Value` | 20 |
| `put_Caption` | 19 |
| `put_CommandType` | 18 |
| `put_CommandText` | 18 |
| `get_Fields` | 18 |
| `put_Enabled` | 17 |
| `put_Prepared` | 11 |
| `Open` | 7 |
| `put_CursorLocation` | 7 |
| `put_CursorType` | 7 |
| `put_LockType` | 7 |

Os métodos ADO incluem `get_Parameters`, `get_Item`, `CreateParameter`, `Append`, setters de Command, `Execute`, acesso a Recordset/Fields/Field e operações de cursor. Os registros de `VBA._ErrObject` incluem `get_Number` e `Raise`.

## 5. Classificação e pendências

| Status | Significado | Pendente |
|---|---|---|
| Callsite COM estático; opcode e intervalo confirmados | VA de instrução `call` localizada no PE map e dentro do procedimento | Confirmar ABI, IID, slot e assinatura em typelib/runtime |
| Interface não resolvida | Callsite `call` confirmado, mas interface/método não identificado | Resolver IID/receiver/slot por bytes e typelib |
| Sem confirmação dinâmica | Não houve execução de COM/vtable | Permanece pendente para todos os 502 registros |

A presença de `call` em um VA não demonstra, isoladamente, qual objeto estará no receiver em runtime nem a semântica do método. O campo `receiver_register` e os demais metadados são evidência estática da análise.

## 6. Limites

1. O conjunto deriva dos dois CSVs de contratos citados; não afirma que todos os callsites indiretos do PE estejam enumerados.
2. Não cobre todos os dispatches COM por ponteiros armazenados, callbacks ou invocações de runtime.
3. Os slots são offsets de vtable; não são DISPIDs.
4. A validação dos mapas PE é específica aos 502 VAs catalogados.
5. Nenhum executável, DLL, OCX ou ActiveX foi carregado/executado; nenhuma alteração de Registry ou acesso a banco foi realizado.

**Conclusão:** AUD-727 adiciona 502 callsites COM com endereço, interface, slot e método; todos foram localizados como instruções `call` e associados ao intervalo de um procedimento. A validação de ABI e dispatch runtime permanece pendente.
