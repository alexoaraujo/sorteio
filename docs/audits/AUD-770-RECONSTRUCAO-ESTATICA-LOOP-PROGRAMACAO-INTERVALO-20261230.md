# AUD-770 — Reconstrução estática do loop de programação por intervalo — 2026-12-30

## Objetivo

Unificar os resultados AUD-765, AUD-766, AUD-768 e AUD-769 para reconstruir o fluxo principal de `cmdProcessar_UnknownEvent_9` (`00494DD0`): intervalo de datas, filtro por instante, inclusão/atualização do registro e avanço temporal.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.
- `dbo.Programacao.Table.sql`, blob `b7443fe21218bfc213f328966a402d6133d816fe`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## Entradas

O procedimento compõe dois valores Date:
- início = `txtDt_Inicio` + `txtHr_Inicio`;
- fim = `txtDt_Fim` + `txtHr_Fim`.

O incremento é obtido de `txtIntervalo`, getter slot +380h, tipo `TDBNumber6Ctl.TDBNumber`. O valor é lido via late binding e convertido para Double antes de `rtcDateAdd`.

## Condição do loop

Em `0049526F–0049528D`:
- carrega `var_38` (instante corrente);
- compara com `var_28` (instante final) usando `fcomp`;
- lê flags x87 com `fnstsw` e `test ah,41h);
- salta para `00496374` quando a data corrente é maior que a final.

A condição é compatível com processamento inclusivo enquanto `corrente <= fim`. O destino `00496374` segue para o encerramento e mensagem `Processo Concluído !!!`.

## Corpo de cada iteração

1. Constrói `Data = {fSQL(var_38)}`.
2. Atribui o texto a `Recordset15.Filter` (+C0h).
3. Lê `Recordset15.EOF` (+50h).
4. Se EOF for verdadeiro, chama `Recordset15.AddNew` (+78h) com FieldList/Values Missing.
5. Se EOF for falso, pula AddNew e mantém o registro filtrado atual.
6. Os dois caminhos convergem na atribuição de onze campos por `Recordset15.Collect` (+100h).
7. Chama `Recordset15.Update` (+ACh) com Fields/Values Missing.
8. Chama `DoEvents`.
9. Lê `txtIntervalo`, chama `rtcDateAdd("n", intervalo, corrente)` e converte o resultado para Date.
10. Grava o novo instante corrente em `var_38` e retorna ao teste em `0049526F`.

O intervalo `"n"` de `rtcDateAdd` corresponde a minutos no runtime VB6/VBA. Portanto, o avanço temporal é feito em minutos, usando o valor de `txtIntervalo`.

## Campos atribuídos por iteração

| Coluna `dbo.Programacao` | Origem |
|---|---|
| Data | instante corrente do loop |
| Vl_Cartela | txtVl_Cartela |
| Vl_Serie | txtVl_Serie |
| Vl_Linha | txtVl_Linha |
| Vl_Bingo | txtVl_Bingo |
| Qt_BolaMaxima | txtQt_BolaMaxima |
| TipoSerie | cboTipoSerie |
| Qt_CartJogador | txtQt_CartJogador |
| TipoRodada | cboTipoRodada |
| Fl_HabilitarPreVenda | True |
| Situacao | 0 |

A correspondência de todos os campos com o DDL de `dbo.Programacao` está documentada em AUD-769.

## Pseudocódigo de alto nível (inferência estática)

```text
inicio = Date(txtDt_Inicio, txtHr_Inicio)
fim = Date(txtDt_Fim, txtHr_Fim)
passoMinutos = valor(txtIntervalo)

corrente = inicio
while corrente <= fim:
    recordset.Filter = "Data = " + fSQL(corrente)

    if recordset.EOF:
        recordset.AddNew()

    recordset.Collect("Data") = corrente
    recordset.Collect("Vl_Cartela") = valor(txtVl_Cartela)
    recordset.Collect("Vl_Serie") = valor(txtVl_Serie)
    recordset.Collect("Vl_Linha") = valor(txtVl_Linha)
    recordset.Collect("Vl_Bingo") = valor(txtVl_Bingo)
    recordset.Collect("Qt_BolaMaxima") = valor(txtQt_BolaMaxima)
    recordset.Collect("TipoSerie") = valor(cboTipoSerie)
    recordset.Collect("Qt_CartJogador") = valor(txtQt_CartJogador)
    recordset.Collect("TipoRodada") = valor(cboTipoRodada)
    recordset.Collect("Fl_HabilitarPreVenda") = True
    recordset.Collect("Situacao") = 0
    recordset.Update()

    DoEvents()
    corrente = DateAdd("n", passoMinutos, corrente)
```

Este pseudocódigo descreve a sequência e os contratos estáticos observados; não é fonte VB6 canônica nem prova de execução bem-sucedida.

## Interpretação

O procedimento é compatível com geração/atualização de registros de programação em uma grade temporal, avançando do instante inicial ao final em passos de minutos. Para cada instante, procura registro por igualdade em `Data`, insere se EOF e atualiza o Recordset.

A lógica é semelhante a um upsert por `Data`, mas não se afirma que exista índice único nem que o filtro garanta unicidade. A execução de Update e a persistência no banco não foram observadas.

## Pendências

1. Resolver o membro late-bound usado para ler `txtIntervalo` e os demais controles.
2. Verificar se `txtIntervalo` admite zero/negativo e como o runtime lida com isso; não inferir validação.
3. Rastrear o ramo EOF falso e verificar se o Recordset pode ter mais de uma linha para o mesmo Data.
4. Identificar a conexão/Recordset efetivo e os limites transacionais.
5. Confirmar os efeitos de DoEvents e tratamento de erros sem executar o aplicativo.

## Salvaguardas

Nenhum Recordset foi aberto, nenhum AddNew/Collect/Update foi chamado, nenhum SQL foi executado e nenhum banco foi acessado. Nenhum binário, COM ou typelib foi carregado.
