' AUD-946 reconstruction overlay. This is not recovered original source.
' Signature and field names are inferred from native caller/def-use and ADO contracts.
Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant
    Dim rs As ADODB.Recordset
    Dim fld As ADODB.Field

    If g_Connection Is Nothing Then Set g_Connection = New ADODB.Connection

    Set rs = New ADODB.Recordset
    Set rs.ActiveConnection = g_Connection
    rs.CursorLocation = adUseClient
    rs.CursorType = adOpenKeyset
    rs.LockType = adLockBatchOptimistic
    rs.Source = "Select StatusRodada From Rodadas Where ID_Rodada = " & CStr(ID_Rodada)
    rs.Open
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

    ' The native result is a VARIANT with VT_BOOL (11).
    ' Error-path cleanup/Err receiver behavior remains a separate reconstruction task.
End Function
