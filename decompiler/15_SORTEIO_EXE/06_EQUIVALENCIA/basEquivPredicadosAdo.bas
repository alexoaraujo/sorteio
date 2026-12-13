Attribute VB_Name = "basEquivPredicadosAdo"
Option Explicit
Public Sub TestarPredicadosAdo()
    Dim R As clsAdoRecordsetMock, F As clsAdoFieldsMock, P As clsAdoFieldMock
    Dim V As Variant, E As Long, Cd As Integer, Qt As Integer
    Dim Cartela As String, Fim As Boolean
    Verificar (IIDDefaultRecuperado("frmDtIniSorteio") = "24C9ADC8-66F7-4AFC-9054-51BE9C491E43"), "iid.0"
    Verificar (IIDDefaultRecuperado("envJogoBingo") = "D080788D-424C-44FD-95A9-A531B3AAAFFA"), "iid.1"
    Verificar (IIDDefaultRecuperado("frmConfigGeralRodada") = "E177AD4E-1734-4E20-A979-F007E762E404"), "iid.2"
    Verificar (IIDDefaultRecuperado("frmFundo") = "02013114-228A-4F5E-AA09-515475BCE639"), "iid.4"
    Verificar (IIDDefaultRecuperado("frmSelecConfig") = "9AC6047B-E803-45E1-8CF3-E9CD49860515"), "iid.6"
    Verificar (IIDDefaultRecuperado("frmImgBola") = "99AC9AA5-6C4C-423F-9138-1DF98C630235"), "iid.7"
    Verificar (IIDDefaultRecuperado("frmSenhaMes") = "307E823C-2A34-4E6E-AB0B-E95F52F94599"), "iid.9"
    Verificar (IIDDefaultRecuperado("frmProgramacao") = "28F92AE1-D33B-437A-B670-B927CDF5F3C1"), "iid.10"
    Verificar (IIDDefaultRecuperado("frmSorteioRandomico") = "0104BAD2-9AB4-4207-9093-899F473E8B02"), "iid.15"
    Verificar (IIDDefaultRecuperado("frmVBGuard") = "D49C70ED-68CA-4721-9266-53697EED70A8"), "iid.17"
    Verificar (IIDDefaultRecuperado("unknown") = vbNullString), "iid.unknown"
    Verificar (MembroFormRecuperado(&H004B5002) = "Caption.get"), "form.004B5002"
    Verificar (MembroFormRecuperado(&H004B5412) = "Caption.put"), "form.004B5412"
    Verificar (MembroFormRecuperado(&H004ADA39) = "Show"), "form.004ADA39"
    Verificar (MembroFormRecuperado(&H004D9435) = "Show"), "form.004D9435"
    Verificar (MembroFormRecuperado(&H004DA9A3) = "PrintForm"), "form.004DA9A3"
    Verificar (MembroFormRecuperado(0) = vbNullString), "form.unknown"
    Verificar (ArgumentoSorteio13CF(1) = "ID_Rodada|Me+70|Long"), "arg.1"
    Verificar (ArgumentoSorteio13CF(2) = "BolaSorteada|var_EC|Byte"), "arg.2"
    Verificar (ArgumentoSorteio13CF(3) = "Fl_Cancelar|var_F0|Boolean"), "arg.3"
    Verificar (ArgumentoSorteio13CF(4) = "Cd_Jogada|var_30|Integer"), "arg.4"
    Verificar (ArgumentoSorteio13CF(5) = "Qt_JogadoresParaBater|var_28|Integer"), "arg.5"
    Verificar (ArgumentoSorteio13CF(6) = "Cartela|var_24|String"), "arg.6"
    Verificar (ArgumentoSorteio13CF(7) = "FimRodada|var_2C|Boolean"), "arg.7"
    Verificar (ArgumentoSorteio13CF(8) = vbNullString), "arg.invalid"
    Set R = New clsAdoRecordsetMock
    Set F = New clsAdoFieldsMock
    F.Adicionar "Qt", CLng(2)
    F.Adicionar "ID_Rodada", CLng(42)
    R.AdicionarLinha F
    R.Open "fixture", , -1, -1, -1
    V = LerQtJogadoresRecuperado(R)
    Verificar (VarType(V) = vbLong And V = 2), "qt.value"
    V = LerIdRodadaRecuperado(R)
    Verificar (VarType(V) = vbLong And V = 42), "id.value"
    Verificar Predicado148Recuperado(False, 42, V), "148.equal"
    Verificar (Not Predicado148Recuperado(True, 42, V)), "148.arg"
    Verificar (Not Predicado148Recuperado(False, 43, V)), "148.different"
    Set P = F.Item("ID_Rodada")
    P.Value = Null
    V = LerIdRodadaRecuperado(R)
    Verificar IsNull(V), "id.null"
    Verificar (Not Predicado148Recuperado(False, 42, V)), "148.null.model"
    Set P = F.Item("Qt")
    P.Value = Null
    V = LerQtJogadoresRecuperado(R)
    Verificar IsNull(V), "qt.null"
    P.FalharLeitura = True
    On Error Resume Next
    Err.Clear
    V = LerQtJogadoresRecuperado(R)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (E = 5), "qt.error"
    Verificar (CaminhoIniNumericoCandidato(0, 0, 0) = 1), "candidate.inactive"
    Verificar (CaminhoIniNumericoCandidato(-1, 1, 0) = 4), "candidate.future"
    Verificar (CaminhoIniNumericoCandidato(-1, 0, 1) = 2), "candidate.qt1"
    Verificar (CaminhoIniNumericoCandidato(-1, 0, 2) = 3), "candidate.qt2"
    Verificar (CaminhoIniNumericoCandidato(-1, -1, 0) = 2), "candidate.past"
    CopiarSaidasSpSorteio 1, 2, "fixture", 0, Cd, Qt, Cartela, Fim
    Verificar (Cd = 1 And Qt = 2 And Cartela = "fixture" And Not Fim), "output.false"
    Verificar (CaminhoFimRodadaRecuperado(Fim) = 1), "output.reenable"
    CopiarSaidasSpSorteio 3, 4, "fixture2", -1, Cd, Qt, Cartela, Fim
    Verificar (Cd = 3 And Qt = 4 And Cartela = "fixture2" And Fim), "output.true"
    Verificar (CaminhoFimRodadaRecuperado(Fim) = 2), "output.alternate"
End Sub
