# AUD-785 — Correlação nativa dos callsites LateId de cmdProcessar — 2026-12-31

## Objetivo

Correlacionar os 15 callsites `__vbaLateIdCallLd` de `frmProgramacao.cmdProcessar_UnknownEvent_9` com o PE_MAP original, o inventário dos helpers do runtime e as formas locais de fluxo. A auditoria não atribui nomes de propriedades quando a pilha/ABI ainda não demonstra o argumento de membro.

## Fontes imutáveis

- Branch de evidência: `audit/dbbingo-origem-2004-20261215`, commit `676640f6769edf5c572ab3751fb934d3bc69eaf7`.
- `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`, blob `9ba3bf684baa6ad6703d36af49556887785a3179`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_HELPERS_RUNTIME.csv`, blob `4aa584b1316c23b5acc3541e60ca01005d1fe8ac`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_CALL_FLOW_SHAPES.csv`, blob `d013ca66423783f896026f3be7dcb11530fafb7d`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/COM_LATEID_CORRELACAO_V2.csv`, blob `85ac7a698f61dce424aa78620450a51410e01b1a`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_CALL_TRIAGE.csv`, blob `bdfa38d4ab96f3f94b0c57d0b8defba0c324b3f4`.

## 1. Confirmação dos endereços nativos

O PE_MAP_A_3 contém os 15 endereços de chamada como instruções `FF 15 D4 11 40 00`, isto é, chamada indireta pela célula IAT `004011D4`. O inventário de helpers associa essa célula a `__vbaLateIdCallLd`, ordinal 283, endereço de runtime `66108B65`, com correspondência de importação marcada como verdadeira.

| Controle | Callsite | Slot de obtenção | Helper/IAT |
|---|---:|---:|---:|
| txtDt_Inicio | 00494E79 | 039C | 004011D4 |
| txtHr_Inicio | 00494EB8 | 0384 | 004011D4 |
| txtDt_Fim | 00494F48 | 03A0 | 004011D4 |
| txtHr_Fim | 00494F87 | 0388 | 004011D4 |
| cboTipoRodada | 004950B0 | 036C | 004011D4 |
| txtVl_Cartela | 004950EF | 035C | 004011D4 |
| txtVl_Cartela | 00495852 | 035C | 004011D4 |
| txtVl_Serie | 00495954 | 0364 | 004011D4 |
| txtVl_Linha | 00495A56 | 0368 | 004011D4 |
| txtVl_Bingo | 00495B58 | 0374 | 004011D4 |
| txtQt_BolaMaxima | 00495C5A | 0360 | 004011D4 |
| cboTipoSerie | 00495D5C | 0370 | 004011D4 |
| txtQt_CartJogador | 00495E5E | 0378 | 004011D4 |
| cboTipoRodada | 00495F60 | 036C | 004011D4 |
| txtIntervalo | 00496304 | 0380 | 004011D4 |

O fluxo de chamada local é classificado como `direct_me_control_shape` em 15/15 registros no CSV de flow shapes. Essa classificação sustenta a correlação com o controle e o slot, não a semântica do argumento de membro.

## 2. Contrato parcial do helper

O registro do helper contém o prefixo nativo:

`558BECFF75088D4518FF7514506A03FF7510FF750CE8A3EDFFFF8B4508`

O prefixo mostra que o wrapper monta argumentos e empilha o literal `3` antes de chamar uma rotina interna. Isso é evidência útil para continuar a reconstrução da ABI, mas o prefixo isolado não basta para atribuir o literal local `0` ou `0x2E` ao parâmetro DISPID. É necessário reconstruir a assinatura completa e a correspondência entre os temporários da aplicação e os parâmetros do wrapper.

## 3. Estado dos candidatos

O CSV `COM_LATEID_CORRELACAO_V2.csv` classifica:

- Quatro controles True DBInput de data/hora: `ITDBDate.Value` e `ITDBTime.Value`, DISPIDs candidatos `0x0`, com invkind candidatos 2 e 4.
- Oito callsites em controles numéricos (incluindo dois acessos distintos a txtVl_Cartela): `ITDBNumber.Value`, DISPID candidato `0x0`, com invkind candidatos 2 e 4.
- Três acessos a `SSOleDBCombo`: `_DSSDBCombo.Value`, DISPID candidato `0x2E`.
- O campo `txtIntervalo`: `ITDBNumber.Value`, DISPID candidato `0x0`.

Os rótulos permanecem `new_unique_name_candidate`, `prior_candidate` ou `unresolved_or_ambiguous`; não foram elevados a confirmação. Em especial, os immediates `0` e `0x2E` aparecem na sequência de preparação da chamada e não podem ser chamados de DISPIDs até que sua posição de argumento seja demonstrada pela ABI. A TypeLib confirma que os membros existem, mas não demonstra sozinha que determinado callsite invoca aquele membro.

## 4. Próximo bloqueio técnico

1. Recuperar a assinatura completa do helper `__vbaLateIdCallLd` e da rotina interna chamada por ele, a partir do código nativo estático do runtime já presente nos artefatos de análise.
2. Determinar qual argumento do wrapper representa o objeto, o identificador de membro, as flags e os argumentos VARIANT.
3. Fazer def-use dos temporários em cada sequência do PE_MAP_A_3 e demonstrar a posição do DISPID.
4. Só então reconciliar `0x0` com `Value` e `0x2E` com `Value` de `_DSSDBCombo`, incluindo a invkind correta.
5. Atualizar AUD-777/AUD-782 somente com prova por callsite; até lá, manter os 15 membros como não confirmados.

## Salvaguardas e resultado

- 15/15 endereços nativos correlacionados ao IAT `004011D4`.
- 15/15 formas locais classificadas como acesso direto a controle.
- 15/15 membros permanecem candidatos/não confirmados.
- Nenhum EXE/DLL/OCX/TypeLib foi carregado ou executado.
- Nenhum banco foi acessado; nenhum SQL foi executado.
- Nenhuma credencial foi consultada.
- Nenhum merge foi realizado.
