# AUD-893 - Reconciliacao dos calls indiretos ME com MethodLinks

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Fontes:** `AUD-729-ME-SLOT-INDIRECT-CALLS-61.csv` e `AUD-726-FORM-METHODLINKS-VA-122.csv`.

## 1. Resultado

**61/61 calls indiretas ME** possuem exatamente um `native_jmp` MethodLink no mesmo formulario para o mesmo `target_va`. Em todos os casos, o `slot` do callsite coincide com `slot_candidate` do MethodLink e os cinco marcadores de validacao do AUD-729 sao `SIM`: bytes PE, opcode de chamada, deslocamento do slot, intervalo do procedimento e alvo MethodLink.

Isto estabelece uma reconciliacao estatica integral do conjunto AUD-729 com os destinos MethodLink. Nao demonstra receiver efetivo em runtime, identidade de IID para todos os destinos, ABI completa ou semantica dos metodos.

## 2. Distribuicao

| Formulario | Calls ME reconciliados |
|---|---:|
| `frmConfigGeralRodada` | 9 |
| `frmProgramacao` | 8 |
| `frmSelecConfig` | 1 |
| `frmSorteioRandomico` | 43 |
| **Total** | **61** |

Os 61 callsites cobrem **30 pares distintos (formulario, destino VA)** e **34 pares distintos (formulario, procedimento chamador)**. Repeticoes de destino sao compartilhamentos estaticos de um mesmo MethodLink por varios callsites; nao devem ser contados como metodos distintos.

## 3. Destinos e nomes

Todos os 61 alvos tem um unico `native_jmp` correspondente e slot coincidente. O nome de `manifest_name` e mantido literalmente como rotulo de MethodLink. Quando o campo `methodlink_name_status` nao e `EXATO`, o rotulo nao e promovido a nome VB6 confirmado.

A distribuicao de callsites por formulario e chamador:

### `frmConfigGeralRodada`

| Procedimento chamador | Callsites |
|---|---:|
| `Form_Activate` | 2 |
| `cmdAtualizar_UnknownEvent_9` | 2 |
| `txtVl_Acumulado_UnknownEvent_11` | 1 |
| `txtVl_Bingo_UnknownEvent_11` | 1 |
| `txtVl_Linha_UnknownEvent_11` | 1 |
| `txtVl_Serie_UnknownEvent_11` | 1 |
| `txtVl_SuperBingo_UnknownEvent_11` | 1 |

### `frmProgramacao`

| Procedimento chamador | Callsites |
|---|---:|
| `Form_Load` | 1 |
| `cmdApagar_UnknownEvent_9` | 1 |
| `cmdVisualizar_UnknownEvent_9` | 3 |
| `txtVl_Bingo_UnknownEvent_11` | 1 |
| `txtVl_Linha_UnknownEvent_11` | 1 |
| `txtVl_Serie_UnknownEvent_11` | 1 |

### `frmSelecConfig`

| Procedimento chamador | Callsites |
|---|---:|
| `Form_Load` | 1 |

### `frmSorteioRandomico`

| Procedimento chamador | Callsites |
|---|---:|
| `AtuInfoRodada` | 1 |
| `Form_Load` | 3 |
| `Form_Unload` | 1 |
| `Proc_15_18_4B0730` | 1 |
| `Proc_15_19_4BA3C0` | 5 |
| `Proc_15_23_4BF5E0` | 1 |
| `Proc_15_24_4C1220` | 4 |
| `Proc_15_35_4CD2C0` | 1 |
| `Proc_15_36_4CDC20` | 2 |
| `Proc_15_38_4D0750` | 2 |
| `Proc_15_40_4D1D50` | 3 |
| `Proc_15_45_4D64C0` | 2 |
| `cmdCancelar_UnknownEvent_9` | 1 |
| `cmdDt_UnknownEvent_9` | 1 |
| `cmdPlay_UnknownEvent_9` | 1 |
| `cmdProgramacao_UnknownEvent_9` | 1 |
| `cmdVerVenda_UnknownEvent_9` | 1 |
| `tmrHora_Timer` | 3 |
| `tmrIniSorteio_Timer` | 7 |
| `tmrSorteio_Timer` | 2 |


## 4. Artefato reproduzivel

`AUD-893-ME-METHODLINK-RECONCILIATION-20270101.csv` preserva, por callsite, formulario, procedimento, VA de entrada, VA da chamada, receiver codificado, slot, alvo, manifest name, tipo/basis do MethodLink, estado do nome, cinco resultados de validacao e origem/linha do mapa.

## 5. Limites e proxima etapa

- `native_jmp` prova correspondencia de alvo estatico; nao confirma que o `manifest_name` seja o nome original do procedimento VB6.
- Slot e displacement nao sao, por si, uma assinatura de metodo COM publicamente resolvida.
- Nao executar o EXE, IDE VB6 ou OCX para validar dispatch.
- Priorizar os destinos chamados por mais de um procedimento e cruzar com os 18 controles AUD-892 e as TypeLibs, sem equiparar automaticamente um MethodLink de formulario a um accessor de controle.
