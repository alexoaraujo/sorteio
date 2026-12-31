# AUD-737 — Inventário lexical e correlação de literais de evento MethodLinks

**Data:** 2026-12-30  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Status:** PASS — correlação estática por VA; nomes de evento continuam candidatos, não dispatch confirmado.

## Objetivo

Classificar os nomes associados aos registros `native_jmp` em `FORM_METHODLINKS_V4.csv` e procurar literais de texto com sufixos de evento nos corpos do listing pseudocódigo. O join de procedimento é exclusivamente pela VA normalizada do destino; nomes não são usados para localizar procedimentos.

## Fontes e integridade

- `FORM_METHODLINKS_V4.csv` SHA-256 usado no inventário local: `8aab8044e7470c97028de2e210e80d0db7733cc90ff12faf4f26bb02af9d38f2`.
- Blob Git da versão versionada em `decompiler`: `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4`.
- `listing.json` SHA-256: `c2d040a572d7b3c35e356b19449c4f1982ebafd518b342195b27cafd4797d7bb`.
- Registros totais MethodLinks: 122.
- Registros `native_jmp`: 104.
- Destinos VA distintos: 104.
- Procedimentos da listagem encontrados por VA: 104/104.

## Resultado lexical dos nomes MethodLinks

| Classe lexical | Registros |
|---|---:|
| `unknown_event_placeholder` | 13 |
| `event_like_name` | 43 |
| `non_event_or_procedure_name` | 48 |
| **Total** | **104** |

## Reconciliação exata do total histórico de 50

O roadmap registra 50 candidatos baseados em nomes no Workflow49. A fonte histórica foi recuperada:

- `decompiler/46_P0_TLS_CONTEXT_WRITER/resources_events.py`, blob `228eb6772f9499e96f15451fe0a6ab3054a3da6b`.
- `decompiler/46_P0_TLS_CONTEXT_WRITER/readback.json`, blob `e4d28921ce175291169f240a4d3a6fc85e947dcb`.
- Commit validado pelo readback: `fe6f4e152368ab93a9bb01476861ea7f2ee3cb1e`.
- Workflow run: `49609097777`.

A regra histórica exata é:

```python
r"_(?:UnknownEvent_\d+|Click|Load|Unload|Timer|Change|KeyPress|DblClick)$"
```

Reaplicada aos 104 registros `native_jmp` do MethodLinks V4, a regra retorna **50/104**, igual ao readback histórico. Distribuição:

| Formulário | Candidatos |
|---|---:|
| `frmSorteioRandomico` | 15 |
| `frmProgramacao` | 13 |
| `frmConfigGeralRodada` | 9 |
| `frmVBGuard` | 4 |
| `frmDtIniSorteio` | 3 |
| `frmSelecConfig` | 3 |
| `frmSenhaMes` | 2 |
| `frmImgBola` | 1 |
| **Total** | **50** |

A regra histórica é intencionalmente mais estreita que a classe lexical geral do AUD-737. Dos 43 nomes que a regra ampla atual classifica como `event_like_name`, seis usam sufixos não incluídos no filtro histórico: `Activate`, `Initialize`, `AfterDelete`, `HeadClick`, `LostFocus` e `CloseUp`. A diferença entre 50 e 56, portanto, é explicada pela regra histórica específica; não há divergência de contagem.

### Relação completa dos 50 candidatos históricos

| Form | VA destino | Nome MethodLinks |
|---|---|---|
| `frmDtIniSorteio` | `0047A0D0` | `cmdCancelar_UnknownEvent_9` |
| `frmDtIniSorteio` | `0047A420` | `cmdOK_UnknownEvent_9` |
| `frmDtIniSorteio` | `0047A770` | `Form_Load` |
| `frmConfigGeralRodada` | `0047B960` | `cboTipoRodada_UnknownEvent_10` |
| `frmConfigGeralRodada` | `0047BCB0` | `cmdAtualizar_UnknownEvent_9` |
| `frmConfigGeralRodada` | `0047D3E0` | `cmdFechar_UnknownEvent_9` |
| `frmConfigGeralRodada` | `00480660` | `txtVl_Acumulado_UnknownEvent_11` |
| `frmConfigGeralRodada` | `004809A0` | `txtVl_Bingo_UnknownEvent_11` |
| `frmConfigGeralRodada` | `00480CE0` | `txtVl_Cartela_UnknownEvent_11` |
| `frmConfigGeralRodada` | `00481000` | `txtVl_Linha_UnknownEvent_11` |
| `frmConfigGeralRodada` | `00481340` | `txtVl_Serie_UnknownEvent_11` |
| `frmConfigGeralRodada` | `00481680` | `txtVl_SuperBingo_UnknownEvent_11` |
| `frmSelecConfig` | `00487CB0` | `cmdCancelar_UnknownEvent_9` |
| `frmSelecConfig` | `004880B0` | `cmdConfirmar_UnknownEvent_9` |
| `frmSelecConfig` | `004886E0` | `Form_Load` |
| `frmImgBola` | `00489790` | `Form_Load` |
| `frmSenhaMes` | `004902C0` | `cmdOK_Click` |
| `frmSenhaMes` | `00490700` | `Form_Load` |
| `frmProgramacao` | `00490BB0` | `cboTipoRodada_KeyPress` |
| `frmProgramacao` | `00490F00` | `cmdApagar_Click` |
| `frmProgramacao` | `004913F0` | `cmdAtualizar_Click` |
| `frmProgramacao` | `00493D60` | `cmdChecaInconsistencia_Click` |
| `frmProgramacao` | `00494A40` | `cmdFechar_Click` |
| `frmProgramacao` | `00494DD0` | `cmdProcessar_Click` |
| `frmProgramacao` | `00496850` | `cmdVisualizar_Click` |
| `frmProgramacao` | `004975C0` | `Form_Load` |
| `frmProgramacao` | `00499870` | `Form_Unload` |
| `frmProgramacao` | `0049AE30` | `txtVl_Bingo_KeyPress` |
| `frmProgramacao` | `0049B170` | `txtVl_Cartela_KeyPress` |
| `frmProgramacao` | `0049B490` | `txtVl_Linha_KeyPress` |
| `frmProgramacao` | `0049B7D0` | `txtVl_Serie_KeyPress` |
| `frmSorteioRandomico` | `004B00D0` | `cboProgramacao_KeyPress` |
| `frmSorteioRandomico` | `004B0420` | `cmdCancelar_Click` |
| `frmSorteioRandomico` | `004B12A0` | `cmdConfRodada_Click` |
| `frmSorteioRandomico` | `004B1690` | `cmdDt_Click` |
| `frmSorteioRandomico` | `004B2140` | `cmdPause_Click` |
| `frmSorteioRandomico` | `004B2610` | `cmdPlay_Click` |
| `frmSorteioRandomico` | `004B3B00` | `cmdProgramacao_Click` |
| `frmSorteioRandomico` | `004B46B0` | `cmdProgramaDia_Click` |
| `frmSorteioRandomico` | `004B4AA0` | `cmdVerVenda_Click` |
| `frmSorteioRandomico` | `004B4F50` | `Form_Load` |
| `frmSorteioRandomico` | `004B6F90` | `Form_Unload` |
| `frmSorteioRandomico` | `004B7730` | `tmrRelogio_Timer` |
| `frmSorteioRandomico` | `004B7C50` | `tmrHora_Timer` |
| `frmSorteioRandomico` | `004B8C80` | `tmrIniSorteio_Timer` |
| `frmSorteioRandomico` | `004B9E10` | `tmrSorteio_Timer` |
| `frmVBGuard` | `004D9B60` | `cmdEmail_Click` |
| `frmVBGuard` | `004DA630` | `cmdAcao_Click` |
| `frmVBGuard` | `004DA960` | `cmdImprimir_Click` |
| `frmVBGuard` | `004DA9F0` | `Form_Load` |

## Literais candidatos nos corpos da listagem

- 52/104 procedimentos contêm exatamente um literal distinto com sufixo de evento reconhecido pela regra ampla do AUD-737.
- Entre esses 52, 39 literais são idênticos ao nome MethodLinks e 13 diferem.
- 13/13 alvos cujo nome MethodLinks contém `_UnknownEvent_` têm exatamente um literal de evento candidato no corpo pseudocódigo.
- Os 13 placeholders estão distribuídos em `frmConfigGeralRodada` (9), `frmDtIniSorteio` (2) e `frmSelecConfig` (2).

Os 13 casos foram adicionalmente localizados nos exports FRM específicos, no mesmo VA, e com uma única string candidata correspondente (AUD-742). Isso corrobora estaticamente o nome provável, mas não prova binding/dispatch.

## Implementação e validação

A ferramenta `tools/vb6_event_candidate_audit.py` foi atualizada para registrar a métrica histórica separadamente da classificação lexical ampla:
- `workflow49_name_candidate_count`;
- `workflow49_name_candidate_forms`;
- `workflow49_name_candidate` por registro.

O predicado foi copiado literalmente da implementação histórica do Workflow49, não inferido a partir dos resultados. A suíte agora inclui teste para a regra estreita e para a exclusão de sufixos fora do filtro histórico.

## Revalidação local da implementação v3

A ferramenta atualizada foi executada no equipamento Windows autorizado com os mesmos arquivos de entrada usados no inventário:
- CSV SHA-256: `8aab8044e7470c97028de2e210e80d0db7733cc90ff12faf4f26bb02af9d38f2`.
- Listing SHA-256: `c2d040a572d7b3c35e356b19449c4f1982ebafd518b342195b27cafd4797d7bb`.
- Saída: 122 linhas, 104 `native_jmp`, 104 VAs únicas, 104 procedimentos correlacionados.
- Regra Workflow49: 50 candidatos, com a distribuição por formulário acima.
- Literais únicos na listagem: 52; placeholders UnknownEvent com literal único: 13.
- Testes unitários da ferramenta: 4/4 aprovados.
- Suíte integrada `tools/tests`: 15/15 aprovados.
- `py_compile`: 12 arquivos Python aprovados.

## Limites

1. Um registro `native_jmp` é evidência estática de ponteiro/alvo MethodLinks, não confirmação de invocação em runtime.
2. O total 50 é reproduzido por filtro lexical histórico; não é contagem de dispatch confirmado.
3. Uma string literal pode ser argumento de logger, roteador, helper ou contrato esperado.
4. Os 13 `UnknownEvent` continuam sem tipo de evento confirmado no manifesto original.
5. Não alterar `manifest_name` no MethodLinks V4 nem rebatizar procedures com base apenas nesta evidência.
6. Nenhum binário, DLL, OCX, typelib, COM ou aplicativo original foi carregado ou executado.

## Conclusão

A contagem histórica de 50 foi reconciliada de forma reproduzível: o filtro exato do Workflow49 seleciona 50 dos 104 alvos `native_jmp`. A classificação ampla do AUD-737 permanece distinta, assim como a busca de literais nos corpos. A correlação é estática e não certifica dispatch de eventos VB6.
