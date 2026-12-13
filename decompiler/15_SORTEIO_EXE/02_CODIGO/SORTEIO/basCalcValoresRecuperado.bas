Attribute VB_Name = "basCalcValoresRecuperado"
Option Explicit

' Reconstrucao dos oito caminhos aritmeticos do frmSorteioRandomico.
' Evidencia nativa: 004C1B80, 004C31C0, 004C4800, 004C5E40,
' 004C7480, 004C8C10, 004CA3A0 e 004CBB30.
'
' __vbaR8Cy -> FMUL Double -> __vbaFpCy: cada produto volta a Currency
' antes de servir como base do proximo produto. __vbaCyAdd soma o
' incremento Currency ao acumulado anterior. Preservar esta ordem.
'
' Modulo offline: nao consulta banco, nao cria COM e nao grava Rodadas.
Public Type ResultadoCalcValoresReconstruido
    Vl_Linha As Currency
    Vl_Bingo As Currency
    Vl_Acumulado As Currency
    Vl_IR As Currency
    Vl_Meta As Currency
    Vl_Clube As Currency
    Vl_ReceitaBruta As Currency
End Type

Private Function MulCurrency(ByVal Base As Currency, ByVal Fator As Double) As Currency
    MulCurrency = CCur(CDbl(Base) * Fator)
End Function

Private Function MaxCurrency(ByVal Calculado As Currency, ByVal Minimo As Currency) As Currency
    If Calculado < Minimo Then Calculado = Minimo
    MaxCurrency = Calculado
End Function

Private Sub LimparResultado(ByRef R As ResultadoCalcValoresReconstruido)
    R.Vl_Linha = CCur(0)
    R.Vl_Bingo = CCur(0)
    R.Vl_Acumulado = CCur(0)
    R.Vl_IR = CCur(0)
    R.Vl_Meta = CCur(0)
    R.Vl_Clube = CCur(0)
    R.Vl_ReceitaBruta = CCur(0)
End Sub

' 004C1B80 — CalcValoresPadraoOLD
' Receita = Qt_Cartelas * Vl_Cartela; acumulado anterior vem de Rodada_Config.
Public Sub CalcPadraoOLD(ByVal Receita As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim Rateio As Currency
    LimparResultado R
    R.Vl_Meta = MulCurrency(Receita, 0.1#)       ' 004C1F..: 10% da arrecadacao
    R.Vl_IR = MulCurrency(Receita, 0.225#)       ' 22,5%
    R.Vl_ReceitaBruta = MulCurrency(Receita, 0.08#) ' 8%
    R.Vl_Clube = MulCurrency(Receita, 0.07#)     ' 7%
    Rateio = MulCurrency(Receita, 0.525#)        ' base residual: 52,5%
    R.Vl_Bingo = MulCurrency(Rateio, 0.75#)      ' 75% do rateio
    R.Vl_Linha = MulCurrency(Rateio, 0.2#)       ' 20% do rateio
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.05#)
End Sub

' 004C31C0 — CalcValoresPadraoComIR
Public Sub CalcPadraoComIR(ByVal Receita As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim BaseMetaClube As Currency, Rateio As Currency
    LimparResultado R
    R.Vl_IR = MulCurrency(Receita, 0.15#)         ' 15%
    BaseMetaClube = MulCurrency(Receita, 0.35#)  ' base intermediaria 35%
    R.Vl_Meta = MulCurrency(BaseMetaClube, 0.1#) ' 10% da base
    R.Vl_Clube = MulCurrency(BaseMetaClube, 0.07#) ' 7% da base
    R.Vl_ReceitaBruta = Receita                  ' copia da arrecadacao
    Rateio = MulCurrency(Receita, 0.5#)          ' 50%
    R.Vl_Bingo = MulCurrency(Rateio, 0.77#)
    R.Vl_Linha = MulCurrency(Rateio, 0.22#)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.01#)
End Sub

' 004C4800 — CalcValoresPadraoSemIR
Public Sub CalcPadraoSemIR(ByVal Receita As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim BaseMetaClube As Currency, Rateio As Currency
    LimparResultado R
    R.Vl_IR = CCur(0)
    BaseMetaClube = MulCurrency(Receita, 0.35#)
    R.Vl_Meta = MulCurrency(BaseMetaClube, 0.1#)
    R.Vl_Clube = MulCurrency(BaseMetaClube, 0.07#)
    R.Vl_ReceitaBruta = Receita
    Rateio = MulCurrency(Receita, 0.65#)
    R.Vl_Bingo = MulCurrency(Rateio, 0.79#)
    R.Vl_Linha = MulCurrency(Rateio, 0.2#)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.01#)
End Sub

' 004C5E40 — CalcValoresPadraoSemIR_ate_26122001
Public Sub CalcPadraoSemIRAntigo(ByVal Receita As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim Rateio As Currency
    LimparResultado R
    R.Vl_IR = CCur(0)
    R.Vl_Meta = CCur(0)
    R.Vl_Clube = CCur(0)
    R.Vl_ReceitaBruta = MulCurrency(Receita, 0.35#)
    Rateio = MulCurrency(Receita, 0.65#)
    R.Vl_Bingo = MulCurrency(Rateio, 0.75#)
    R.Vl_Linha = MulCurrency(Rateio, 0.2#)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.05#)
End Sub

' 004C7480 — CalcValoresPremioGarantido
' Minimos de linha/bingo e acumulado anterior sao lidos de Rodada_Config.
' Os produtos 18% e 7% sao calculados no binario, mas os locais resultantes
' nao sao lidos novamente neste corpo nem gravados nos tres campos atualizados.
Public Sub CalcGarantido(ByVal Receita As Currency, ByVal LinhaMinima As Currency, _
    ByVal BingoMinimo As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim Rateio As Currency
    LimparResultado R
    Rateio = MulCurrency(Receita, 0.525#)
    R.Vl_Bingo = MaxCurrency(MulCurrency(Rateio, 0.75#), BingoMinimo)
    R.Vl_Linha = MaxCurrency(MulCurrency(Rateio, 0.2#), LinhaMinima)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.05#)
End Sub

' 004C8C10 — CalcValoresPremioGarantidoComIR
' Os locais calculados com 35% e 0% nao sao lidos novamente neste corpo.
Public Sub CalcGarantidoComIR(ByVal Receita As Currency, ByVal LinhaMinima As Currency, _
    ByVal BingoMinimo As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim Rateio As Currency
    LimparResultado R
    Rateio = MulCurrency(Receita, 0.5#)
    R.Vl_Bingo = MaxCurrency(MulCurrency(Rateio, 0.77#), BingoMinimo)
    R.Vl_Linha = MaxCurrency(MulCurrency(Rateio, 0.22#), LinhaMinima)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.01#)
End Sub

' 004CA3A0 — CalcValoresPremioGarantidoSemIR
Public Sub CalcGarantidoSemIR(ByVal Receita As Currency, ByVal LinhaMinima As Currency, _
    ByVal BingoMinimo As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim Rateio As Currency
    LimparResultado R
    Rateio = MulCurrency(Receita, 0.65#)
    R.Vl_Bingo = MaxCurrency(MulCurrency(Rateio, 0.79#), BingoMinimo)
    R.Vl_Linha = MaxCurrency(MulCurrency(Rateio, 0.2#), LinhaMinima)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.01#)
End Sub

' 004CBB30 — CalcValoresPremioGarantidoSemIR_ate_26122001
Public Sub CalcGarantidoSemIRAntigo(ByVal Receita As Currency, ByVal LinhaMinima As Currency, _
    ByVal BingoMinimo As Currency, ByVal AcumuladoAnterior As Currency, _
    ByRef R As ResultadoCalcValoresReconstruido)
    Dim Rateio As Currency
    LimparResultado R
    Rateio = MulCurrency(Receita, 0.65#)
    R.Vl_Bingo = MaxCurrency(MulCurrency(Rateio, 0.75#), BingoMinimo)
    R.Vl_Linha = MaxCurrency(MulCurrency(Rateio, 0.2#), LinhaMinima)
    R.Vl_Acumulado = AcumuladoAnterior + MulCurrency(Rateio, 0.05#)
End Sub
