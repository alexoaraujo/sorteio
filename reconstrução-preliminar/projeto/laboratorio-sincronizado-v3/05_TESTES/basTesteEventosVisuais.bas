Attribute VB_Name = "basTesteEventosVisuais"
Option Explicit

' Casos de regressao para projeto VB6 de teste, ainda nao executados.
' Somente escalares e strings sinteticas; sem ADO ou controles reais.
Public Sub TestarEventosVisuaisRecuperados()
    Dim D As Date, Relogio As Date, Id As String, Mascara As Integer
    Dim Numeros() As String, L As String, Qt As Integer, Texto As String
    Dim V As Variant, VData As Variant
    Relogio = DateSerial(2026, 12, 13) + TimeSerial(10, 0, 0)
    D = Relogio
    Debug.Assert PermiteAlterarProgramacao(0, 0)
    Debug.Assert Not PermiteAlterarProgramacao(-1, 0)
    Debug.Assert PermiteAlterarProgramacao(-1, -1)
    Debug.Assert Not SelecionarDataAlterada(-1, 0, CStr(Relogio), D)
    Debug.Assert Not SelecionarDataAlterada(0, 0, CStr(Relogio), D)
    Debug.Assert DataAposRecarregarProgramacao(0, 0, " ", Relogio, D)
    Debug.Assert D = Relogio
    Debug.Assert SelecionarDataAlterada(0, 0, CStr(DateAdd("n", 5, Relogio)), D)
    Debug.Assert DiferencaMinutosHorario(Relogio, D) = 5
    ValoresComandoData 42, D, V, VData
    Debug.Assert VarType(V) = vbLong And V = 42
    Debug.Assert VarType(VData) = vbDate And VData = D
    Debug.Assert LegendaContadorVenda(17) = "00017"
    Debug.Assert LegendaValorVenda(1.5) = "R$ " & Format$(1.5, "#0.00")
    Debug.Assert ConsultaJogoVazia(True, True)
    Debug.Assert Not ConsultaJogoVazia(True, False)
    Debug.Assert Not ConsultaJogoVazia(False, True)
    Debug.Assert Not DecodificarBilheteVisual(" ", Id, Mascara, Numeros)
    Texto = "12345:" & "010203040506070809101112131415" & "0000000003"
    Debug.Assert DecodificarBilheteVisual(Texto, Id, Mascara, Numeros)
    Debug.Assert Id = "12345" And Mascara = 3
    Debug.Assert LBound(Numeros) = 0 And UBound(Numeros) = 15
    Debug.Assert Numeros(1) = "01" And Numeros(15) = "15"
    Debug.Assert ConsultaJogadoresPendente(10, 3) = 0
    Debug.Assert ConsultaJogadoresPendente(10, 4) = 1
    Debug.Assert ConsultaJogadoresPendente(11, 13) = 0
    Debug.Assert ConsultaJogadoresPendente(11, 14) = 2
    Debug.Assert ConsultaJogadoresPendente(12, 90) = 0
    Debug.Assert LegendaJogadoresPendente(1, 2, Qt, L)
    Debug.Assert Qt = 2 And L = "2 para bater a Linha"
    Debug.Assert Not LegendaJogadoresPendente(2, 0, Qt, L)
    Debug.Assert Qt = 0
End Sub
