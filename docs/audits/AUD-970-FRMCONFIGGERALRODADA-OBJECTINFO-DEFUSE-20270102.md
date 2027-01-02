# AUD-970 — ObjectInfo nativo e def-use dos 13 campos de cmdAtualizar

Data: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`
PE: `Sorteio/Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Recuperação do ObjectInfo de frmConfigGeralRodada

A leitura direta da ObjectTable do PE encontrou o descritor da forma em `00417DD4`, nome `frmConfigGeralRodada` em `004182CC`, com ponteiro para ObjectInfo `0040F88C`. No ObjectInfo, o OptionalObjectInfo inline começa em `ObjectInfo+0x38`; o contador em `ObjectInfo+0x58` é 37 e o ponteiro da ControlInfo table em `ObjectInfo+0x5C` é `0040F90C`. A tabela contém 37 registros de stride `0x28`: 36 controles e um sentinela `Form` com ControlID `0xFFFF`.

A planilha `AUD-970-FRMCONFIGGERALRODADA-OBJECTINFO-CONTROLS-20270102.csv` preserva os dez DWORDs brutos de cada registro, o nome lido pelo ponteiro `raw_20`, ControlID e slot getter candidato `0x2F8 + 4*ControlID`. O sentinela `Form` não recebe getter. A extração foi feita por VA→RVA→offset PE, sem carregar o executável.

## 2. Crosswalk de getters do cmdAtualizar (`0047BCB0`)

| SQL field | VA do getter | Slot | ControlID | Controle recuperado | Relação |
|---|---|---:|---:|---|---|
| `Vl_Cartela` | `0047BE47` | `+0x32C` | 13 | `txtVl_Cartela` | valor do controle concatenado ao UPDATE |
| `Vl_Serie` | `0047BF03` | `+0x334` | 15 | `txtVl_Serie` | idem |
| `Vl_Linha` | `0047BFDC` | `+0x33C` | 17 | `txtVl_Linha` | idem |
| `Vl_Bingo` | `0047C0B5` | `+0x344` | 19 | `txtVl_Bingo` | idem |
| `Vl_Acumulado` | `0047C18E` | `+0x34C` | 21 | `txtVl_Acumulado` | idem |
| `Vl_SuperBingo` | `0047C267` | `+0x354` | 23 | `txtVl_SuperBingo` | idem |
| `Qt_BolaMaxima` | `0047C35D` | `+0x35C` | 25 | `txtQt_BolaMaxima` | idem |
| `TipoSerie` | `0047C481` | `+0x364` | 27 | `cboTipoSerie` | getter de controle; tipo/membro COM ainda não nomeado |
| `Qt_CartJogador` | `0047C59F` | `+0x374` | 31 | `txtQt_CartJogador` | idem |
| `Fl_ValorPremioFixo` | `0047C627` | `+0x37C` | 33 | `cboTipoRodada` | resultado late-bound; imediato `0x2E` passado ao helper, membro não identificado; compara Variant com temporário `0x8003` e passa por `rtcImmediateIf`. Valor comparado e semântica comercial não promovidos. |
| `TipoRodada` | `0047C7BB` | `+0x37C` | 33 | `cboTipoRodada` | lê novamente o mesmo controle; o imediato `0x2E` é passado ao helper, mas não foi provado como DISPID nem nome de membro. O Variant é concatenado diretamente. |
| `Fl_HabilitarPreVenda` | `0047C861` | `+0x380` | 34 | `chkHabilitarPreVenda` | imediato `0x2F` passado ao helper; membro não identificado; conversão `__vbaI4Var`; interface exata do controle não fechada. |
| `Dt_ProxTurno` | `0047C901`, `0047C98A`, `0047C9B6` | `+0x388`, `+0x384` | 36, 35 | `txtDt_ProxTurno`, `txtHr_ProxTurno` | data e hora são lidas separadamente; branch `IsNull` seleciona SQL `NULL` ou concatenação formatada de data/hora. |

## 3. Resultados novos e limites

- O `ObjectInfo` nativo confirma os nomes dos controles e os IDs que sustentam os getter slots. Isso fecha a lacuna de inventário para `frmConfigGeralRodada`; não é necessário inferir nomes a partir apenas de TabIndex.
- O campo `Fl_ValorPremioFixo` não é lido de um controle independente no caminho observado: é derivado do resultado late-bound obtido pelo getter do controle `cboTipoRodada`, seguido de `__vbaVarCmpEq` com temporário bruto `0x8003` e `rtcImmediateIf`. Conforme AUD-468/AUD-971, o membro, a semântica do temporário e o ramo exato continuam não resolvidos.
- `Fl_HabilitarPreVenda` é lido do controle `chkHabilitarPreVenda`; o imediato `0x2F` é passado ao helper late-bound, mas não está provado como DISPID nem como membro `Value`. Crosswalks de outros controles não são transferidos para este controle.
- `Dt_ProxTurno` combina controles separados de data e hora. A escolha do literal `NULL` depende do ramo `IsNull` observado; não afirmar qual valor de banco é usado em todos os cenários.
- A extração de ObjectInfo traz 36 controles, enquanto o listing FRM atualmente disponível no working tree apresenta somente parte dos blocos `Begin`; a divergência reforça que esse listing não é um designer export integral.
- O SQL dinâmico contém 13 atribuições e é enviado a `Connection.Execute` (`0047CC08`, AUD-966). Esta auditoria não converte o caminho para parâmetros ADO nem o associa a `qryAtuConfigGeralRodada` (`0x4E8`).

## 4. Próximos passos

1. Resolver os TypeInfo/TypeLib pointers dos controles `cboTipoSerie`, `cboTipoRodada` e `chkHabilitarPreVenda` para nomear os membros e tipos de Variant com segurança.
2. Decodificar o comparador que gera `Fl_ValorPremioFixo`, preservando o valor enum bruto até confirmação.
3. Reconstruir a sequência de formatação de `Dt_ProxTurno` e validar o fluxo data/hora sem executar SQL.
4. Preservar o ObjectInfo completo em uma fonte auditável antes de atualizar qualquer módulo pseudocódigo.

## 5. Segurança

Nenhuma alteração no executável, FRX, DSX, banco ou controles; nenhuma execução do VB6, COM ou SQL. O arquivo `frmConfigGeralRodada.frm` não rastreado foi apenas consultado. Os CSVs desta auditoria são evidência extraída do PE e não fonte VB6 reconstruída.
