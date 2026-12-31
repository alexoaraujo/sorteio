# AUD-776 — Ciclo de vida do contador lblQt_Rodada — 2026-12-31

## Objetivo

Consolidar inicialização, incremento e decremento do contador de rodadas do formulário `frmProgramacao`, usando o mesmo campo interno `Me+3Ah).

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `frmProgramacao.reconstrucao.md`, blob `00f1707442c98cecaca69e1e6ff426569dcb5a7f`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.

## Evidência por procedimento

### Form_Load — 004975C0

- `0049819D–004981A0`: grava zero em `[arg_8+3Ah]`.
- `004981B6–004981C1`: obtém o mesmo controle pelo slot de formulário +308h.
- `004981CD–004981E1`: passa a referência de string `00418F58` ao setter do controle (+54h). O conteúdo textual apontado por essa referência não foi resolvido nesta etapa.
- O documento de reconstrução identifica esse rótulo como `lblQt_Rodada`; ControlInfo confirma sua existência no formulário.

### cmdProcessar — 00494DD0

- No ramo EOF=True, após `Recordset.AddNew`, incrementa `[arg_8+3Ah]) em `00495500–00495514`.
- Converte o contador para String e compõe o sufixo singular/plural.
- Atualiza `lblQt_Rodada`.
- No ramo EOF=False, não incrementa o contador nem executa a atualização de rótulo desse bloco.

### grd_AfterDelete — 00499ED0

- `00499F45–00499F56`: lê o mesmo campo `[arg_8+3Ah]), subtrai 1 e grava o resultado.
- Converte o novo contador para String.
- Compõe a forma singular/plural com `" Rodada"` e `"s"`.
- Atualiza o mesmo controle obtido pelo slot de formulário +308h.

## Estado consolidado

| Evento | Operação em Me+3Ah | Atualização visual |
|---|---:|---|
| Form_Load | define 0 | inicializa lblQt_Rodada |
| cmdProcessar, EOF=True | +1 | atualiza lblQt_Rodada |
| cmdProcessar, EOF=False | sem alteração | não atualiza neste ramo |
| grd_AfterDelete | -1 | atualiza lblQt_Rodada |

A repetição do mesmo acesso ao campo e da mesma sequência de composição singular/plural em cmdProcessar e grd_AfterDelete constitui evidência estática forte de que ambos mantêm o mesmo contador visual.

## Interpretação e limites

- `Me+3Ah` é um contador interno do formulário, não o offset de controle de `lblQt_Rodada`.
- O contador acompanha os caminhos de inserção e exclusão observados, mas não é recalculado a partir de `Recordset.RecordCount` neste trecho.
- Não se pode concluir que o contador sempre representa o total persistido, especialmente após erros, atualizações externas, múltiplas linhas por Data ou falhas de sincronização.
- O rótulo `lblQt_Rodada` está identificado pela reconstrução documental e pela presença no ControlInfo; o DISPID do setter ainda não foi confirmado.

## Próximas ações

1. Identificar se o carregamento inicial da grade executa um loop que calcula o contador ou se o contador começa deliberadamente em zero.
2. Verificar se há outros caminhos de inserção/exclusão que também alteram `Me+3Ah`.
3. Confirmar o setter de Caption no descriptor/TypeLib estática, sem carregar a biblioteca.
4. Manter a contagem como estado de interface, não como fonte autoritativa de contagem do banco.

## Salvaguardas

Somente listagem estática e descritores versionados foram consultados. Nenhum formulário foi executado, nenhum Recordset foi instanciado e nenhum banco foi acessado.
