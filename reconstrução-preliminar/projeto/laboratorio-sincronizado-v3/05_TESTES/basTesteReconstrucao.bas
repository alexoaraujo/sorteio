Attribute VB_Name = "basTesteReconstrucao"
Option Explicit

' Executar somente em projeto de teste VB6 isolado.
' Nenhum acesso a ADO, rede, banco, arquivos ou sorteio real.
Public Sub TestarCaminhosRecuperados()
    Dim A As Integer
    Dim B As Integer
    Dim Desabilitar As Boolean
    Dim V As Variant
    Dim Data As Date
    Data = DateSerial(2026, 12, 13)
    Debug.Assert TextoContagemInicio(Data, DateAdd("s", 65, Data)) = "01:05"
    Debug.Assert SlotCalcValores(2) = &H784
    Debug.Assert SlotCalcValores(3) = &H794
    Debug.Assert SlotCalcValores(4) = &H794
    Debug.Assert SlotCalcValores(1) = 0
    B = -1
    Debug.Assert ClassificarTick(90, 1, Desabilitar, B) = TickSemAcao
    Debug.Assert Desabilitar And B = 0
    Debug.Assert ClassificarTick(90, 0, Desabilitar, B) = TickFinalizar
    Debug.Assert ClassificarTick(89, 0, Desabilitar, B) = TickConsumir
    Debug.Assert DeveChamarSpNovaRodada(0, True)
    Debug.Assert Not DeveChamarSpNovaRodada(0, False)
    Debug.Assert Not DeveChamarSpNovaRodada(1, True)
    A = Asc(".")
    TxtVlCartelaKeyPress A
    Debug.Assert A = Asc(",")
    Debug.Assert RetornoStatusRodada(Null) = -1
    Debug.Assert RetornoStatusRodada(4) = 4
    Debug.Assert FSQLRecuperado("O'Brien", "", Null, 15) = "'O''Brien',Null,Null,15"
    Debug.Assert FSQLRecuperado(Data) = "'2026-12-13'"
    Debug.Assert FSQLRecuperado(CDate(Data + TimeSerial(12, 34, 56))) = "'2026-12-13 12:34:56'"
    Debug.Assert FormataDataRecuperada(Data) = Format(Data, "mm/dd/yyyy")
    Debug.Assert FormataDataRecuperada(Data + TimeSerial(12, 34, 56)) = Format(Data + TimeSerial(12, 34, 56), "mm/dd/yyyy hh:mm:ss")
    V = EstadoInicialAmbiente()
    Debug.Assert IsArray(V)
    Debug.Assert LBound(V) = 0 And UBound(V) = 0
    Debug.Assert VarType(V(0)) = vbString And V(0) = "Empty"
End Sub
