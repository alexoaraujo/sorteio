# AUD-250 — Reconciliação nominal entre inventário de procedures e metadata de eventos

**Data:** 2026-12-28  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fonte do inventário:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`  
**Binário de referência:** SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

## 1. Objetivo

Verificar se os nomes UTF-16 observados em `004188C0` podem ser associados, por correspondência nominal exata, aos procedimentos listados pelo inventário do objeto `frmSorteioRandomico`. Esta etapa é uma reconciliação documental/estática, não uma decodificação do runtime.

## 2. Nomes da metadata em 004188C0

AUD-247 registrou os nomes:

- `cmdOk_Click`
- `Form_Load`
- `Fl_Cancelar`

A tabela estática contém também campos binários, GUID e nomes de runtime. A presença de um texto é evidência de metadata nominal, mas não prova que seja um nome público de handler VB6 nem fornece seu VA.

## 3. Inventário do objeto frmSorteioRandomico

O arquivo `Sorteio/decompile/Sorteio.txt` lista, sob `Object: frmSorteioRandomico`, os handlers:

| Procedure no inventário | VA |
|---|---:|
| `cmdProgramacao_UnknownEvent_9` | `004B3B00` |
| `cmdProgramaDia_UnknownEvent_9` | `004B46B0` |
| `tmrHora_Timer` | `004B7C50` |
| `tmrRelogio_Timer` | `004B7730` |
| `tmrSorteio_Timer` | `004B9E10` |
| `tmrIniSorteio_Timer` | `004B8C80` |
| `cboProgramacao_UnknownEvent_C` | `004AFC20` |
| `cboProgramacao_UnknownEvent_10` | `004B00D0` |
| `Form_Load` | `004B4F50` |
| `Form_Unload` | `004B6F90` |
| `cmdCancelar_UnknownEvent_9` | `004B0420` |
| `cmdVerVenda_UnknownEvent_9` | `004B4AA0` |
| `cmdPause_UnknownEvent_9` | `004B2140` |
| `cmdDt_UnknownEvent_9` | `004B1690` |
| `cmdPlay_UnknownEvent_9` | `004B2610` |
| `cmdConfRodada_UnknownEvent_9` | `004B12A0` |

O inventário também lista procedures públicas auxiliares `Proc_15_18` a `Proc_15_48`, além de `AchaJogoRodadaAtual` e `AtuInfoRodada`. Esses nomes e endereços são transcritos da fonte versionada; não são prova independente de que cada endereço tenha sido alcançado pelo runtime.

## 4. Resultado da reconciliação exata

| Nome da metadata | Correspondência exata no inventário do objeto | Resultado |
|---|---|---|
| `Form_Load` | `Form_Load` em `004B4F50` | correspondência nominal positiva |
| `cmdOk_Click` | nenhuma | sem correspondência exata |
| `Fl_Cancelar` | nenhuma | sem correspondência exata |

O inventário contém `cmdCancelar_UnknownEvent_9` em `004B0420`, mas isso não é correspondência nominal exata com `Fl_Cancelar`. Não se deve inferir equivalência semântica pelo termo “Cancelar”. Também não se deve associar `cmdOk_Click` a `cmdProgramacao`, `cmdProgramaDia` ou outro botão apenas por suposição.

## 5. Conclusões

1. A única correspondência exata entre os três nomes do bloco `004188C0` e os procedimentos privados listados para `frmSorteioRandomico` é `Form_Load`.
2. O entrypoint de `Form_Load` é `004B4F50`, sustentado pelo inventário e pela análise de prólogo de AUD-245.
3. `cmdOk_Click` e `Fl_Cancelar` permanecem nomes de metadata sem handler VA correspondente no inventário atual.
4. A divergência nominal não demonstra erro no inventário nem associação a outro objeto; pode refletir nomes de interface, métodos auxiliares, metadata compartilhada ou diferenças de nomenclatura. Essas alternativas permanecem hipóteses.
5. A reconciliação nominal não decodifica índice de evento, thunk, vtable ou materialização de instância. O slot `+0x7A8` continua sem destino/semântica provados.

## 6. Próxima etapa

A próxima etapa deve localizar outras ocorrências de nomes de eventos e seus blocos correspondentes em módulos cujo inventário tenha handlers conhecidos. A validação precisa combinar (a) descriptor e bloco efetivamente apontado, (b) nome de metadata, (c) entrypoint com prólogo e (d) evidência de dispatch. Correspondência nominal isolada não basta.

## 7. Segurança

Nenhuma execução do aplicativo, conexão ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main` foi realizada.