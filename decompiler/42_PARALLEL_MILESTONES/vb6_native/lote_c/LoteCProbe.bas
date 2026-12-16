Attribute VB_Name = "LoteCProbe"
Option Explicit
Private OutputFile As Integer

Private Sub Check(ByVal OK As Boolean, ByVal ID As String)
    If Not OK Then
        Print #OutputFile, "FAIL|" & ID
        Err.Raise 513, "LoteCProbe", ID
    End If
    Print #OutputFile, "PASS|" & ID
End Sub

Public Sub Main()
    On Error GoTo Failed
    Dim p As String, i As Integer, j As Long
    Dim a As Boolean, b As Boolean, c As Boolean, d As Boolean
    Dim t As Date, v As Variant
    p = Environ$("SORTEIO_PROBE_OUTPUT")
    If Len(p) = 0 Then Exit Sub
    OutputFile = FreeFile
    Open p For Output As #OutputFile
    i = 0
    Check DescJogadaRecuperada(i) = "Proces. Pr" & ChrW(&HE9) & "-Venda", "C01"
    i = 10
    Check DescJogadaRecuperada(i) = "Quina", "C02"
    i = 255
    Check DescJogadaRecuperada(i) = "Encerrada", "C03"
    i = 99
    Check DescJogadaRecuperada(i) = "", "C04"
    j = 0
    Check DescTipoRodadaRecuperada(j) = "Teste", "C05"
    j = 2
    Check DescTipoRodadaRecuperada(j) = "Padr" & ChrW(&HE3) & "o", "C06"
    j = 4
    Check DescTipoRodadaRecuperada(j) = "Especial (Pr" & ChrW(&HEA) & "mio Garantido)", "C07"
    j = -1
    Check DescTipoRodadaRecuperada(j) = "", "C08"
    Check CStr(StrZeroRecuperado(7, 3)) = "007", "C09"
    Check CStr(StrZeroRecuperado(123, 2)) = "123", "C10"
    Check PadZeroRecuperado(" 7 ", 3, True) = "007", "C11"
    Check PadZeroRecuperado(" 7 ", 3) = "700", "C12"
    Check PadZeroRecuperado("abc", 3) = "abc", "C13"
    Check FSQLRecuperado("O'Brien") = "'O''Brien'", "C14"
    Check FSQLRecuperado("") = "Null", "C15"
    Check FSQLRecuperado(Null) = "Null", "C16"
    Check FSQLRecuperado(7, "abc") = "7,'abc'", "C17"
    ClassificarTagSQL "ISGDATA TDBGRID F=0 F=1", a, b, c, d
    Check a And b And c And d, "C18"
    ClassificarTagSQL "", a, b, c, d
    Check Not (a Or b Or c Or d), "C19"
    ClassificarTagSQL "truedbgrid f=1", a, b, c, d
    Check Not a And b And Not c And d, "C20"
    Check TextoVersao(1, 2, 3) = "1.2.3", "C21"
    t = DateSerial(2020, 1, 2)
    v = FormataDataRecuperada(t)
    Check VarType(v) = vbString, "C22"
    Check v = Format$(t, "mm/dd/yyyy"), "C23"
    t = t + TimeSerial(12, 34, 56)
    Check FormataDataRecuperada(t) = Format$(t, "mm/dd/yyyy hh:mm:ss"), "C24"
    Print #OutputFile, "LOTE_C_24_PASS"
    Close #OutputFile
    Exit Sub
Failed:
    On Error Resume Next
    If OutputFile <> 0 Then
        Print #OutputFile, "FAIL|runtime"
        Close #OutputFile
    End If
End Sub
