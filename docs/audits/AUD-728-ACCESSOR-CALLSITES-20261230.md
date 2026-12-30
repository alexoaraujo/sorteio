# AUD-728 — 306 callsites de acesso a controles com validação PE

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fonte:** `decompiler/15_SORTEIO_EXE/03_CONTRATOS/ACCESSORS_CALLS_COMPLETO.csv`  
**Blob SHA:** `9091bad3673b077d456b553efbd4ebf4acbfd080`  
**Mapas PE:** `PE_MAP_A_1..A_4` e `PE_MAP_B_1..B_6`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `4c02c5ed44ddafc063744f29c0a50491d27e521b`

## 1. Resultado

Foram catalogados **306 callsites de acesso a controles**, com VA da procedure, VA do callsite, slot, candidato a controle, tipo de designer e evidência do receiver.

Tabela integral: [AUD-728-ACCESSOR-CALLSITES-306.csv](./AUD-728-ACCESSOR-CALLSITES-306.csv).

| Formulário | Call sites | Mapa PE |
|---|---:|---|
| `frmProgramacao` | 113 | Grupo A |
| `frmSorteioRandomico` | 193 | Grupo B |
| **Total** | **306** | |

## 2. Validação binária

- **306/306** VAs de callsite foram localizados nos mapas PE A/B.
- **306/306** têm mnemônico `call`.
- **306/306** pertencem ao intervalo do procedimento correspondente no inventário `PROCEDIMENTOS_A/B.csv`.
- **306/306** VAs de callsite são distintos.

A validação confirma o endereço de uma instrução `call` no mapa e a associação ao intervalo do procedimento. Não demonstra sozinha a identidade final do objeto no receiver nem a semântica do método.

## 3. Evidência do receiver

| Evidência | Registros | Status |
|---|---:|---|
| `arg8_pattern` | 305 | Padrão de receiver observado; correlação estática |
| `offset_only_candidate` | 1 | Candidato de confiança inferior; validação adicional |

## 4. Tipos de controle no designer

| Tipo | Call sites |
|---|---:|
| `VB.Label` | 127 |
| `Threed.SSCommand` | 37 |
| `TDBDate6Ctl.TDBDate` | 21 |
| `TDBTime6Ctl.TDBTime` | 20 |
| `TrueOleDBGrid60.TDBGrid` | 12 |
| `SSDataWidgets_B_OLEDB.SSOleDBCombo` | 27 |
| `TDBNumber6Ctl.TDBNumber` | 32 |
| `VB.Timer` | 22 |
| `VB.TextBox` | 1 |
| `VB.Image` | 2 |
| `Cartela15.ctrlCartela15` | 2 |
| `Painel.ctrlPainel` | 2 |
| `Threed.SSCheck` | 1 |

## 5. Interpretação e pendências

1. A coluna `slot` representa offset candidato de vtable/interface, não DISPID.
2. `control_candidate` e `designer_type` identificam o candidato correlacionado pelo inventário; não provam sozinhos a identidade do receiver em todos os caminhos.
3. Confirmar IID, interface, método e assinatura por typelib e callsite, sem inferir semântica apenas pelo nome do controle.
4. Resolver o único `offset_only_candidate` com evidência independente de receiver.
5. Confirmar o dispatch runtime sem carregar OCX/ActiveX nem executar o programa.

**Conclusão:** os 306 callsites foram encontrados em mapas PE e estão dentro dos intervalos dos procedimentos; a identidade/semântica COM permanece pendente onde não há confirmação independente do receiver.
