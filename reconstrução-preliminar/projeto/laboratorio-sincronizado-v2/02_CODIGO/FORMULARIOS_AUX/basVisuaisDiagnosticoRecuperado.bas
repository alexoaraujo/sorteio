Attribute VB_Name = "basVisuaisDiagnosticoRecuperado"
Option Explicit
Option Compare Binary

' 00485D00: 00485D4D BSTR Empty, 00485D54 VT_BSTR,
' 00485D7C rtcArray, 00485D95 __vbaVarMove global 004DC038.
Public Function FundoRegistroVazio() As Variant
    FundoRegistroVazio = Array("Empty")
End Function

' 00489A70: 00489ABD BSTR Empty, 00489AC4 VT_BSTR,
' 00489AEC rtcArray, 00489B05 __vbaVarMove global 004DC038.
Public Function ImgBolaRegistroVazio() As Variant
    ImgBolaRegistroVazio = Array("Empty")
End Function

' 00489790: On Error at 004897F5; normal path jumps to 004899FD.
' Only describe dispatch. No real error object, Raise or Resume.
Public Function ImgBolaDespachoErro(ByVal Codigo As Long) As String
    Select Case Codigo
        Case 3: ImgBolaDespachoErro = "Err.Raise Err.Number"
        Case 4: ImgBolaDespachoErro = "__vbaResume(-2)"
        Case 5: ImgBolaDespachoErro = "__vbaResume(-1)"
        Case Else: ImgBolaDespachoErro = "epilogo"
    End Select
End Function

' 004D9580: buffer 255, GetComputerName at 004D9627;
' 004D965B InStr, 004D9664 subtract 1, 004D966B Left.
' Fixture is the post-ANSI-conversion buffer, not a real host lookup.
' No NUL gives Left with negative length (runtime error).
Public Function VBGuardNomeDoBuffer(ByVal Buffer As String) As String
    VBGuardNomeDoBuffer = Left$(Buffer, InStr(1, Buffer, Chr$(0), vbBinaryCompare) - 1)
End Function

' 004D96F0: isolated core from 004D989C and 004D999A.
' Delimiters are injected fixtures: PE constants 0041B904/004230DC
' not independently decoded in this revision. No App/COM getter.
' Uppercase key comparison (004D9A06/004D9A30); last match wins
' (004D9AAB then 004D9AD2). Missing value in a matching record
' is not silently skipped. No claim about empty raw input branch.
Public Function VBGuardConsultaTexto(ByVal Texto As String, _
    ByVal Chave As String, ByVal SepRegistro As String, _
    ByVal SepCampo As String) As String
    Dim Registros() As String, Campos() As String
    Dim I As Integer, Limite As Integer
    Registros = Split(Texto, SepRegistro, -1, vbBinaryCompare)
    Limite = CInt(UBound(Registros))
    For I = CInt(LBound(Registros)) To Limite
        Campos = Split(Registros(I), SepCampo, -1, vbBinaryCompare)
        If UCase$(Campos(0)) = UCase$(Chave) Then
            VBGuardConsultaTexto = Campos(1)
        End If
    Next I
End Function
