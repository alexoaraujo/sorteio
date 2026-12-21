' Probe nativo para conferir a coerção de Format$ no runtime VB6.
' Executar em um projeto VB6 no mesmo Windows/locale da instalação Sorteio.
Option Explicit

Private Declare Function GetThreadLocale Lib "kernel32" () As Long

Public Sub ProbeFormatVB6(ByVal dataServidor As Date, ByVal cdFranquia As Long)
    Dim ano2 As String
    Dim parteAno As String
    Dim parteMes As String
    Dim mesFranquia As String

    ano2 = Right$(CStr(Year(dataServidor)), 2)

    parteAno = Format$(ano2, "MM")
    parteMes = Format$(Month(dataServidor), "MM")
    mesFranquia = Format$(cdFranquia, "MMMM")

    Debug.Print "Thread LCID: 0x" & Hex$(GetThreadLocale())
    Debug.Print "Data servidor: "; Format$(dataServidor, "yyyy-mm-dd")
    Debug.Print "Year -> Right$(...,2): "; ano2
    Debug.Print "Format$(Right$(Year(...),2), MM): "; parteAno
    Debug.Print "Format$(Month(...), MM): "; parteMes
    Debug.Print "Cd_Franquia: "; CStr(cdFranquia)
    Debug.Print "Format$(Cd_Franquia, MMMM): "; mesFranquia
    Debug.Print "Montagem REV77: "; parteAno & parteMes & "0107" & mesFranquia
End Sub
