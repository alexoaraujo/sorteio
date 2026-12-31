# AUD-742 — Cruzamento dos 13 UnknownEvent com exports FRM — 2026-12-30

## Escopo

Cruzamento estático entre `FORM_METHODLINKS_V4.csv`, o listing REV32_AQ e os três exports recuperados de formulário. Nenhum binário, COM, OCX, typelib ou runtime foi executado/carregado. Não há promoção de candidatos a dispatch confirmado.

## Fontes e integridade

| Fonte | Git blob SHA |
|---|---|
| `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_METHODLINKS_V4.csv` | `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4` |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` | `9ce69a0ca503c17f12af5dd7d2d695f462d77e68` |
| `decompiler/02_CODIGO_RECUPERADO/frmDtIniSorteio.frm` | `29c3c3d2ad6cb814c78fa66e99b30f2b71964bda` |
| `decompiler/02_CODIGO_RECUPERADO/frmConfigGeralRodada.frm` | `e6e84ec231d1133e0a1a15da219cd245cbe30600` |
| `decompiler/02_CODIGO_RECUPERADO/frmSelecConfig.frm` | `eee9f96f856e15dc0fd37fb130cdf14cb441c23c` |

## Resultado do cruzamento

Os 13 registros `UnknownEvent` do MethodLinks V4 foram localizados nos exports FRM pelo VA de destino. Em cada procedimento, foi encontrada exatamente uma string literal distinta com sufixo de evento. As 13 strings coincidem com os candidatos já registrados no AUD-737.

| Formulário | VA | Assinatura do export FRM | Única string literal candidata |
|---|---|---|---|
| `frmDtIniSorteio` | `0047A0D0` | `cmdCancelar_UnknownEvent_9` | `cmdCancelar_Click` |
| `frmDtIniSorteio` | `0047A420` | `cmdOK_UnknownEvent_9` | `cmdOK_Click` |
| `frmConfigGeralRodada` | `0047B960` | `cboTipoRodada_UnknownEvent_10` | `cboTipoRodada_KeyPress` |
| `frmConfigGeralRodada` | `0047BCB0` | `cmdAtualizar_UnknownEvent_9` | `cmdAtualizar_Click` |
| `frmConfigGeralRodada` | `0047D3E0` | `cmdFechar_UnknownEvent_9` | `cmdFechar_Click` |
| `frmConfigGeralRodada` | `00480660` | `txtVl_Acumulado_UnknownEvent_11` | `txtVl_Acumulado_KeyPress` |
| `frmConfigGeralRodada` | `004809A0` | `txtVl_Bingo_UnknownEvent_11` | `txtVl_Bingo_KeyPress` |
| `frmConfigGeralRodada` | `00480CE0` | `txtVl_Cartela_UnknownEvent_11` | `txtVl_Cartela_KeyPress` |
| `frmConfigGeralRodada` | `00481000` | `txtVl_Linha_UnknownEvent_11` | `txtVl_Linha_KeyPress` |
| `frmConfigGeralRodada` | `00481340` | `txtVl_Serie_UnknownEvent_11` | `txtVl_Serie_KeyPress` |
| `frmConfigGeralRodada` | `00481680` | `txtVl_SuperBingo_UnknownEvent_11` | `txtVl_SuperBingo_KeyPress` |
| `frmSelecConfig` | `00487CB0` | `cmdCancelar_UnknownEvent_9` | `cmdCancelar_Click` |
| `frmSelecConfig` | `004880B0` | `cmdConfirmar_UnknownEvent_9` | `cmdConfirmar_Click` |

### Totais

- 13/13 VAs de MethodLinks encontrados como assinaturas de procedimento nos exports FRM.
- 13/13 procedimentos contêm exatamente uma string literal distinta com sufixo de evento.
- 13/13 strings coincidem com os candidatos do AUD-737.
- Distribuição: 2 em `frmDtIniSorteio`, 9 em `frmConfigGeralRodada`, 2 em `frmSelecConfig`.

## Limites de evidência

O cruzamento melhora a confiança de que cada procedimento corresponde ao controle/evento sugerido pela string literal, pois a evidência aparece também no export FRM específico do formulário e no mesmo VA do MethodLinks. Ainda assim:

1. A assinatura exportada permanece `UnknownEvent`; o nome candidato não substitui a assinatura.
2. A string pode ser argumento de logger, roteador, helper ou contrato esperado; sua presença não prova que o runtime VB6 despachou o evento com esse nome.
3. Os exports em `02_CODIGO_RECUPERADO` são artefatos de decompilação, não fontes VB6 canônicas.
4. Não foi obtida evidência independente de conexão de eventos/connection point, sink efetivo ou invocação dinâmica para esses 13 casos.
5. Não alterar `manifest_name` no MethodLinks V4 nem rebatizar procedures com base apenas nesta evidência.

## Classificação revisada

| Estado | Quantidade |
|---|---:|
| VA/assinatura encontrada no export FRM | 13 |
| Literal candidata única encontrada | 13 |
| Candidato igual ao nome esperado | 13 |
| Dispatch runtime confirmado | 0 |
| Nomes promovidos no manifesto | 0 |

## Conclusão

Os 13 casos `UnknownEvent` deixam de ser apenas correspondências lexicais no listing geral: todos foram corroborados por seus exports FRM específicos, no mesmo VA, com uma única string candidata correspondente. O estado apropriado continua **candidato de evento corroborado estaticamente**, não evento confirmado. Para fechar a semântica, ainda é necessário provar o caminho de registro/dispatch e o receiver/sink efetivo sem executar o aplicativo original.
