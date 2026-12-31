# AUD-737 — Inventário lexical e correlação de literais de evento MethodLinks

**Data:** 2026-12-30  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Status:** PASS — correlação estática por VA; nomes de evento continuam candidatos, não dispatch confirmado.

## Objetivo

Classificar os nomes associados aos registros `native_jmp` em `FORM_METHODLINKS_V4.csv` e, adicionalmente, procurar literais de texto com sufixos de evento nos corpos da listagem pseudocódigo. A segunda etapa faz join exclusivamente pela VA normalizada do destino, sem usar nomes para localizar procedimentos.

## Fontes e integridade

- `FORM_METHODLINKS_V4.csv` SHA-256: `8aab8044e7470c97028de2e210e80d0db7733cc90ff12faf4f26bb02af9d38f2`
- `listing.json` SHA-256: `c2d040a572d7b3c35e356b19449c4f1982ebafd518b342195b27cafd4797d7bb`
- Registros totais MethodLinks: 122
- Registros `native_jmp`: 104
- Destinos VA distintos: 104
- Procedimentos da listagem encontrados por VA: 104/104

## Resultado lexical dos nomes MethodLinks

| Classe lexical | Registros |
|---|---:|
| `unknown_event_placeholder` | 13 |
| `event_like_name` | 43 |
| `non_event_or_procedure_name` | 48 |
| **Total** | **104** |

## Resultado adicional da busca de literais na listagem

- 52/104 procedimentos contêm exatamente um literal distinto com sufixo de evento reconhecido.
- Entre esses 52, 39 literais são idênticos ao nome MethodLinks e 13 diferem.
- **13/13** alvos cujo nome MethodLinks contém `_UnknownEvent_` têm exatamente um literal de evento candidato no corpo pseudocódigo.
- Os 13 placeholders estão distribuídos em `frmConfigGeralRodada` (9), `frmDtIniSorteio` (2) e `frmSelecConfig` (2).

Tabela completa dos 13 placeholders:

| Form | VA destino | Nome MethodLinks | Literal candidato |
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

Os nomes originais não foram alterados. O literal pode ser usado por rotina de roteamento/logging, ou refletir um contrato esperado; isoladamente, não prova que o destino é o handler realmente despachado pelo runtime.

## Reconciliação pendente

O roadmap histórico registra **50 candidatos de evento baseados em nomes**. O inventário lexical atual produziu 13 placeholders, 43 nomes com sufixos reconhecidos e 48 outros nomes; a inspeção dos corpos encontrou 52 procedimentos com um literal candidato. Não há base para declarar equivalência entre o total histórico 50 e qualquer um desses conjuntos. A reconciliação exige a fonte exata do manifesto histórico e prova do vínculo controle-evento.

## Validação

- Testes unitários do AUD-737: 3/3 aprovados em Python 3.14.7.
- `py_compile`: aprovado para ferramenta e testes.
- Entrada real: 122 registros, 104 destinos `native_jmp`, 104 VAs distintas, 104 procedimentos encontrados.
- Nenhum binário, DLL, OCX, typelib, COM ou aplicativo original foi carregado ou executado.

## Próximos passos

1. Recuperar o manifesto/fonte que gerou os 50 candidatos históricos.
2. Cruzar os 13 pares nome/literal com descriptor de controle, índice, tipo de evento e destino nativo.
3. Examinar os 39 demais procedimentos que têm literal candidato, pois strings podem ser roteamento indireto.
4. Exigir evidência de receiver/binding/dispatch antes de promover qualquer candidato a evento confirmado.

O resultado é uma correlação reproduzível de nomes e literais em pseudocódigo, não uma reconstrução de dispatch VB6.
