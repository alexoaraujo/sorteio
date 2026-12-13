Attribute VB_Name = "basTesteCalcValores"
Option Explicit

' Testes offline, sem ADO, OCX, rede ou banco.
' Valores de entrada sinteticos; teste VB6 criado, ainda nao executado.
Public Sub TestarOitoCalcValores()
    Dim R As ResultadoCalcValoresReconstruido

    CalcPadraoOLD CCur(100), CCur(10), R
    Debug.Assert R.Vl_Meta = CCur(10)
    Debug.Assert R.Vl_IR = CCur(22.5)
    Debug.Assert R.Vl_ReceitaBruta = CCur(8)
    Debug.Assert R.Vl_Clube = CCur(7)
    Debug.Assert R.Vl_Linha = CCur(10.5)
    Debug.Assert R.Vl_Bingo = CCur(39.375)
    Debug.Assert R.Vl_Acumulado = CCur(12.625)

    CalcPadraoComIR CCur(100), CCur(10), R
    Debug.Assert R.Vl_IR = CCur(15)
    Debug.Assert R.Vl_Meta = CCur(3.5)
    Debug.Assert R.Vl_Clube = CCur(2.45)
    Debug.Assert R.Vl_ReceitaBruta = CCur(100)
    Debug.Assert R.Vl_Linha = CCur(11)
    Debug.Assert R.Vl_Bingo = CCur(38.5)
    Debug.Assert R.Vl_Acumulado = CCur(10.5)

    CalcPadraoSemIR CCur(100), CCur(10), R
    Debug.Assert R.Vl_IR = CCur(0)
    Debug.Assert R.Vl_Meta = CCur(3.5)
    Debug.Assert R.Vl_Clube = CCur(2.45)
    Debug.Assert R.Vl_ReceitaBruta = CCur(100)
    Debug.Assert R.Vl_Linha = CCur(13)
    Debug.Assert R.Vl_Bingo = CCur(51.35)
    Debug.Assert R.Vl_Acumulado = CCur(10.65)

    CalcPadraoSemIRAntigo CCur(100), CCur(10), R
    Debug.Assert R.Vl_IR = CCur(0)
    Debug.Assert R.Vl_Meta = CCur(0)
    Debug.Assert R.Vl_Clube = CCur(0)
    Debug.Assert R.Vl_ReceitaBruta = CCur(35)
    Debug.Assert R.Vl_Linha = CCur(13)
    Debug.Assert R.Vl_Bingo = CCur(48.75)
    Debug.Assert R.Vl_Acumulado = CCur(13.25)

    ' Os tres caminhos garantidos aplicam o piso configurado por Rodada_Config.
    CalcGarantido CCur(100), CCur(12), CCur(40), CCur(10), R
    Debug.Assert R.Vl_Linha = CCur(12)
    Debug.Assert R.Vl_Bingo = CCur(40)
    Debug.Assert R.Vl_Acumulado = CCur(12.625)

    CalcGarantidoComIR CCur(100), CCur(12), CCur(40), CCur(10), R
    Debug.Assert R.Vl_Linha = CCur(12)
    Debug.Assert R.Vl_Bingo = CCur(40)
    Debug.Assert R.Vl_Acumulado = CCur(10.5)

    CalcGarantidoSemIR CCur(100), CCur(12), CCur(40), CCur(10), R
    Debug.Assert R.Vl_Linha = CCur(13)
    Debug.Assert R.Vl_Bingo = CCur(51.35)
    Debug.Assert R.Vl_Acumulado = CCur(10.65)

    CalcGarantidoSemIRAntigo CCur(100), CCur(12), CCur(40), CCur(10), R
    Debug.Assert R.Vl_Linha = CCur(13)
    Debug.Assert R.Vl_Bingo = CCur(48.75)
    Debug.Assert R.Vl_Acumulado = CCur(13.25)
End Sub
