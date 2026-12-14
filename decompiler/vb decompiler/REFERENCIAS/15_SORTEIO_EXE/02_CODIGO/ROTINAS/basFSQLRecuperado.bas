Attribute VB_Name = "basFSQLRecuperado"
Option Explicit

' 004AE990: caminho normal de fSQL(ParamArray ...).
' Reconstrucao de serializacao historica; NAO usar como substituto de
' parametros ADO em codigo novo. Tratamento de erro original nao traduzido.
Public Function FSQLRecuperado(ParamArray Valores() As Variant) As String
    Dim i As Long
    Dim Acumulado As String
    Dim v As Variant
    Dim Hora As String
    For i = LBound(Valores) To UBound(Valores)
        v = Valores(i)
        Select Case VarType(v)
            Case vbString ' 004AEB3E, 004AEC08
                If Len(v) > 0 Then
                    Acumulado = Acumulado & ",'" & Replace(CStr(v), "'", "''") & "'"
                Else
                    Acumulado = Acumulado & ",Null"
                End If
            Case vbDate ' 004AED5F
                Hora = Format$(v, "HH:MM:SS")
                Acumulado = Acumulado & ",'" & Format$(v, "yyyy-mm-dd")
                If Hora <> "00:00:00" Then Acumulado = Acumulado & " " & Hora
                Acumulado = Acumulado & "'"
            Case vbCurrency, vbSingle, vbDouble, 14 ' decimal; 004AF08B..004AF0D9
                Acumulado = Acumulado & "," & Replace(CStr(CCur(v)), ",", ".")
            Case vbNull ' 004AF21C
                Acumulado = Acumulado & ",Null"
            Case Else ' 004AF2F8
                Acumulado = Acumulado & "," & v
        End Select
    Next i
    FSQLRecuperado = Mid$(Acumulado, 2) ' 004AF368
End Function
