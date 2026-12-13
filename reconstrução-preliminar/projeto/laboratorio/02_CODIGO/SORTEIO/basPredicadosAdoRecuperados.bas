Attribute VB_Name = "basPredicadosAdoRecuperados"
Option Explicit

' Offline contracts, not original source. No SQL or live COM created.
Public Function IIDDefaultRecuperado(ByVal Nome As String) As String
    Select Case Nome
        Case "frmDtIniSorteio": IIDDefaultRecuperado = "24C9ADC8-66F7-4AFC-9054-51BE9C491E43"
        Case "envJogoBingo": IIDDefaultRecuperado = "D080788D-424C-44FD-95A9-A531B3AAAFFA"
        Case "frmConfigGeralRodada": IIDDefaultRecuperado = "E177AD4E-1734-4E20-A979-F007E762E404"
        Case "frmFundo": IIDDefaultRecuperado = "02013114-228A-4F5E-AA09-515475BCE639"
        Case "frmSelecConfig": IIDDefaultRecuperado = "9AC6047B-E803-45E1-8CF3-E9CD49860515"
        Case "frmImgBola": IIDDefaultRecuperado = "99AC9AA5-6C4C-423F-9138-1DF98C630235"
        Case "frmSenhaMes": IIDDefaultRecuperado = "307E823C-2A34-4E6E-AB0B-E95F52F94599"
        Case "frmProgramacao": IIDDefaultRecuperado = "28F92AE1-D33B-437A-B670-B927CDF5F3C1"
        Case "frmSorteioRandomico": IIDDefaultRecuperado = "0104BAD2-9AB4-4207-9093-899F473E8B02"
        Case "frmVBGuard": IIDDefaultRecuperado = "D49C70ED-68CA-4721-9266-53697EED70A8"
    End Select
End Function

Public Function MembroFormRecuperado(ByVal CallVA As Long) As String
    Select Case CallVA
        Case &H004B5002: MembroFormRecuperado = "Caption.get"
        Case &H004B5412: MembroFormRecuperado = "Caption.put"
        Case &H004ADA39: MembroFormRecuperado = "Show"
        Case &H004D9435: MembroFormRecuperado = "Show"
        Case &H004DA9A3: MembroFormRecuperado = "PrintForm"
    End Select
End Function

Public Function ArgumentoSorteio13CF(ByVal Posicao As Integer) As String
    Select Case Posicao
        Case 1: ArgumentoSorteio13CF = "ID_Rodada|Me+70|Long"
        Case 2: ArgumentoSorteio13CF = "BolaSorteada|var_EC|Byte"
        Case 3: ArgumentoSorteio13CF = "Fl_Cancelar|var_F0|Boolean"
        Case 4: ArgumentoSorteio13CF = "Cd_Jogada|var_30|Integer"
        Case 5: ArgumentoSorteio13CF = "Qt_JogadoresParaBater|var_28|Integer"
        Case 6: ArgumentoSorteio13CF = "Cartela|var_24|String"
        Case 7: ArgumentoSorteio13CF = "FimRodada|var_2C|Boolean"
    End Select
End Function

' Only injected Recordset mocks; preserve Variant including Null.
Public Function LerQtJogadoresRecuperado(ByVal RS As Object) As Variant
    LerQtJogadoresRecuperado = RS.Fields.Item("Qt").Value
End Function
Public Function LerIdRodadaRecuperado(ByVal RS As Object) As Variant
    LerIdRodadaRecuperado = RS.Fields.Item("ID_Rodada").Value
End Function

' 004B8F89/004B91C6: numeric-domain candidate, not verified helper ABI.
Public Function CaminhoIniNumericoCandidato(ByVal Campo36 As Integer, _
    ByVal Segundos As Long, ByVal Qt As Long) As Integer
    CaminhoIniNumericoCandidato = CaminhoIniTimer(Campo36, CInt(Segundos < 1), CInt(Qt < 2))
End Function

' 004BADBF..004BADD4: Boolean NOT(arg_C) AND Variant equality.
' For canonical Boolean inputs; Null IF result modeled as false (runtime probe pending).
Public Function Predicado148Recuperado(ByVal ArgC As Boolean, _
    ByVal IdLocal As Long, ByVal IdConsulta As Variant) As Boolean
    Dim V As Variant
    V = (Not ArgC) And (IdConsulta = IdLocal)
    If V Then Predicado148Recuperado = True
End Function

' 004D174B uses the final output of sp_SORTEIO, not a function return.
Public Function CaminhoFimRodadaRecuperado(ByVal FimRodada As Boolean) As Integer
    CaminhoFimRodadaRecuperado = CaminhoSortearTimer(CInt(FimRodada))
End Function
