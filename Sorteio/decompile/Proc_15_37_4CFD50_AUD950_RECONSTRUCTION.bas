' AUD-950 semantic reconstruction overlay; not recovered literal VB6 source.
' The global connection identifier and exact optional-argument source spelling remain unknown.
Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant
    Dim rs As ADODB.Recordset
    Dim fld As ADODB.Field
    Dim errNumber As Long

    ' Placeholder for the global ADODB.Connection stored at native slot 004DC0A8.
    If g_Connection Is Nothing Then Set g_Connection = New ADODB.Connection

    Set rs = New ADODB.Recordset
    Set rs.ActiveConnection = g_Connection
    rs.CursorLocation = adUseClient
    rs.CursorType = adOpenKeyset
    rs.LockType = adLockBatchOptimistic
    rs.Source = "Select StatusRodada From Rodadas Where ID_Rodada = " & CStr(ID_Rodada)

    ' Native Open args: Source/ActiveConnection Missing; enum args are -1.
    ' This is the semantic equivalent; exact original source syntax is not proven.
    rs.Open , , adOpenUnspecified, adLockUnspecified, adCmdUnspecified
    Set rs.ActiveConnection = Nothing

    Set fld = rs.Fields.Item("StatusRodada")
    Me.StatusRodada = CLng(fld.Value)

    If Me.StatusRodada < 10 Or Me.StatusRodada > 11 Then
        Beep
        Beep
        MsgBox "Rodada não Iniciada ou Terminada !!!", vbInformation, "INFORMAR BOLA SORTEADA"
        Proc_15_37_4CFD50 = False
    Else
        Proc_15_37_4CFD50 = True
    End If

    ' Native error propagation: errNumber = Err.Number; Err.Raise errNumber, , , , .
    ' The exact handler label and cleanup order are not reconstructed here.
End Function
