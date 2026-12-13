Attribute VB_Name = "basObjectInfoRecuperado"
Option Explicit

' Derived from Form inherited layout (0x2F8 + 4*ControlID).
' No live COM or native memory access.
Public Function SlotControleVB6(ByVal ControlID As Long) As Long
    If ControlID < 0 Or ControlID > 255 Then Err.Raise 5
    SlotControleVB6 = &H2F8& + 4 * ControlID
End Function

' ObjectInfo 0040E73C; ControlInfo 0040E7F8, 10 records.
' Scoped to form: the same slot names different controls elsewhere.
Public Function ControlePorSlotRecuperado(ByVal Formulario As String, _
    ByVal Slot As Long) As String
    Select Case Formulario
        Case "frmVBGuard"
            Select Case Slot
                Case &H2FC&: ControlePorSlotRecuperado = "cmdImprimir"
                Case &H300&: ControlePorSlotRecuperado = "cmdAcao"
                Case &H304&: ControlePorSlotRecuperado = "cmdEmail"
                Case &H308&: ControlePorSlotRecuperado = "Frame2"
                Case &H30C&: ControlePorSlotRecuperado = "TxtCondErro"
                Case &H310&: ControlePorSlotRecuperado = "Frame1"
                Case &H314&: ControlePorSlotRecuperado = "TxtErro"
                Case &H318&: ControlePorSlotRecuperado = "ImgMeta"
                Case &H31C&: ControlePorSlotRecuperado = "lblInfo"
            End Select
        Case "frmSorteioRandomico"
            Select Case Slot
                Case &H2FC&: ControlePorSlotRecuperado = "tmrHora"
                Case &H300&: ControlePorSlotRecuperado = "CartelaOLD"
                Case &H304&: ControlePorSlotRecuperado = "lblAviso"
                Case &H308&: ControlePorSlotRecuperado = "tmrIniSorteio"
                Case &H30C&: ControlePorSlotRecuperado = "tmrSorteio"
                Case &H310&: ControlePorSlotRecuperado = "lblQtArmado"
                Case &H314&: ControlePorSlotRecuperado = "tmrRelogio"
                Case &H318&: ControlePorSlotRecuperado = "txtDt_Atual"
                Case &H31C&: ControlePorSlotRecuperado = "lblProxSorteio"
                Case &H320&: ControlePorSlotRecuperado = "Label1"
                Case &H324&: ControlePorSlotRecuperado = "lblOrdemBola"
                Case &H328&: ControlePorSlotRecuperado = "imgBolaSorteada"
                Case &H32C&: ControlePorSlotRecuperado = "Label3"
                Case &H330&: ControlePorSlotRecuperado = "lblBolasRecentes"
                Case &H334&: ControlePorSlotRecuperado = "lblStatus"
                Case &H338&: ControlePorSlotRecuperado = "Label5"
                Case &H33C&: ControlePorSlotRecuperado = "Label9"
                Case &H340&: ControlePorSlotRecuperado = "lblVl_Cartela"
                Case &H344&: ControlePorSlotRecuperado = "Label7"
                Case &H348&: ControlePorSlotRecuperado = "lblVl_Linha"
                Case &H34C&: ControlePorSlotRecuperado = "Label11"
                Case &H350&: ControlePorSlotRecuperado = "lblVl_Bingo"
                Case &H354&: ControlePorSlotRecuperado = "Label17"
                Case &H358&: ControlePorSlotRecuperado = "lblQt_BolaMaxima"
                Case &H35C&: ControlePorSlotRecuperado = "Label16"
                Case &H360&: ControlePorSlotRecuperado = "lblVl_SuperBingo"
                Case &H364&: ControlePorSlotRecuperado = "Label14"
                Case &H368&: ControlePorSlotRecuperado = "lblVl_Acumulado"
                Case &H36C&: ControlePorSlotRecuperado = "lblQtJogador"
                Case &H370&: ControlePorSlotRecuperado = "Label12"
                Case &H374&: ControlePorSlotRecuperado = "Label8"
                Case &H378&: ControlePorSlotRecuperado = "Label2"
                Case &H37C&: ControlePorSlotRecuperado = "lblCartelaIni"
                Case &H380&: ControlePorSlotRecuperado = "lblCartelaFim"
                Case &H384&: ControlePorSlotRecuperado = "lblQtCartelas"
                Case &H388&: ControlePorSlotRecuperado = "Label10"
                Case &H38C&: ControlePorSlotRecuperado = "Label4"
                Case &H390&: ControlePorSlotRecuperado = "lblRodada"
                Case &H394&: ControlePorSlotRecuperado = "lblTipoRodada"
                Case &H398&: ControlePorSlotRecuperado = "pnlTela"
                Case &H39C&: ControlePorSlotRecuperado = "Bilhete"
                Case &H3A0&: ControlePorSlotRecuperado = "cboProgramacao"
                Case &H3A4&: ControlePorSlotRecuperado = "SSPanel5"
                Case &H3A8&: ControlePorSlotRecuperado = "pnlBotoes"
                Case &H3AC&: ControlePorSlotRecuperado = "chkEnviarEmail"
                Case &H3B0&: ControlePorSlotRecuperado = "cmdPause"
                Case &H3B4&: ControlePorSlotRecuperado = "cmdPlay"
                Case &H3B8&: ControlePorSlotRecuperado = "cmdVerVenda"
                Case &H3BC&: ControlePorSlotRecuperado = "cmdConfRodada"
                Case &H3C0&: ControlePorSlotRecuperado = "cmdCancelar"
                Case &H3C4&: ControlePorSlotRecuperado = "cmdProgramaDia"
                Case &H3C8&: ControlePorSlotRecuperado = "cmdProgramacao"
                Case &H3CC&: ControlePorSlotRecuperado = "pnlHrAtual"
                Case &H3D0&: ControlePorSlotRecuperado = "Painel"
                Case &H3D4&: ControlePorSlotRecuperado = "pnlNBola"
                Case &H3D8&: ControlePorSlotRecuperado = "pnlBolaSorteada"
                Case &H3DC&: ControlePorSlotRecuperado = "pnlBolasRecentes"
                Case &H3E0&: ControlePorSlotRecuperado = "pnlJogandoPara"
                Case &H3E4&: ControlePorSlotRecuperado = "pnlVlCartela"
                Case &H3E8&: ControlePorSlotRecuperado = "pnlVlLinha"
                Case &H3EC&: ControlePorSlotRecuperado = "pnlVlBingo"
                Case &H3F0&: ControlePorSlotRecuperado = "pnlBolaMaxima"
                Case &H3F4&: ControlePorSlotRecuperado = "pnlVlSuperBingo"
                Case &H3F8&: ControlePorSlotRecuperado = "pnlVlAcumulado"
                Case &H3FC&: ControlePorSlotRecuperado = "SSPanel3"
                Case &H400&: ControlePorSlotRecuperado = "SSPanel4"
                Case &H404&: ControlePorSlotRecuperado = "SSPanel1"
                Case &H408&: ControlePorSlotRecuperado = "cmdDt"
            End Select
        Case "frmProgramacao"
            Select Case Slot
                Case &H2FC&: ControlePorSlotRecuperado = "lblQtInconsistencias"
                Case &H304&: ControlePorSlotRecuperado = "Label15"
                Case &H308&: ControlePorSlotRecuperado = "lblQt_Rodada"
                Case &H310&: ControlePorSlotRecuperado = "Label5"
                Case &H314&: ControlePorSlotRecuperado = "Label11"
                Case &H318&: ControlePorSlotRecuperado = "Label6"
                Case &H31C&: ControlePorSlotRecuperado = "Label7"
                Case &H320&: ControlePorSlotRecuperado = "Label4"
                Case &H324&: ControlePorSlotRecuperado = "Label12"
                Case &H328&: ControlePorSlotRecuperado = "Label8"
                Case &H32C&: ControlePorSlotRecuperado = "Label13"
                Case &H330&: ControlePorSlotRecuperado = "Label2"
                Case &H334&: ControlePorSlotRecuperado = "Label3"
                Case &H338&: ControlePorSlotRecuperado = "Label9"
                Case &H33C&: ControlePorSlotRecuperado = "Label14"
                Case &H340&: ControlePorSlotRecuperado = "Label10"
                Case &H344&: ControlePorSlotRecuperado = "Label1"
                Case &H348&: ControlePorSlotRecuperado = "SSPanel1"
                Case &H34C&: ControlePorSlotRecuperado = "txtDataInicio"
                Case &H350&: ControlePorSlotRecuperado = "cmdVisualizar"
                Case &H354&: ControlePorSlotRecuperado = "txtHoraInicio"
                Case &H358&: ControlePorSlotRecuperado = "txtHoraFim"
                Case &H35C&: ControlePorSlotRecuperado = "txtVl_Cartela"
                Case &H360&: ControlePorSlotRecuperado = "txtQt_BolaMaxima"
                Case &H364&: ControlePorSlotRecuperado = "txtVl_Serie"
                Case &H368&: ControlePorSlotRecuperado = "txtVl_Linha"
                Case &H36C&: ControlePorSlotRecuperado = "cboTipoRodada"
                Case &H370&: ControlePorSlotRecuperado = "cboTipoSerie"
                Case &H374&: ControlePorSlotRecuperado = "txtVl_Bingo"
                Case &H378&: ControlePorSlotRecuperado = "txtQt_CartJogador"
                Case &H37C&: ControlePorSlotRecuperado = "cmdProcessar"
                Case &H380&: ControlePorSlotRecuperado = "txtIntervalo"
                Case &H384&: ControlePorSlotRecuperado = "txtHr_Inicio"
                Case &H388&: ControlePorSlotRecuperado = "txtHr_Fim"
                Case &H38C&: ControlePorSlotRecuperado = "grd"
                Case &H390&: ControlePorSlotRecuperado = "cmdFechar"
                Case &H394&: ControlePorSlotRecuperado = "cmdAtualizar"
                Case &H398&: ControlePorSlotRecuperado = "txtDataFim"
                Case &H39C&: ControlePorSlotRecuperado = "txtDt_Inicio"
                Case &H3A0&: ControlePorSlotRecuperado = "txtDt_Fim"
                Case &H3A4&: ControlePorSlotRecuperado = "cmdChecaInconsistencia"
                Case &H3A8&: ControlePorSlotRecuperado = "cmdApagar"
            End Select
    End Select
End Function

' Only named members with corroborating TypeLib and callsite.
' Empty means unmapped, not missing in COM.
Public Function MembroDispatchRecuperado(ByVal InterfaceNome As String, _
    ByVal DispID As Long) As String
    Select Case InterfaceNome
        Case "ISSCheck"
            If DispID = &H2F& Then MembroDispatchRecuperado = "Value"
        Case "_DSSDBCombo"
            Select Case DispID
                Case &H3F1&: MembroDispatchRecuperado = "DataSourceList"
                Case &H2E&: MembroDispatchRecuperado = "Value"
                Case -517: MembroDispatchRecuperado = "Text"
                Case 9: MembroDispatchRecuperado = "Bookmark"
                Case &HF&: MembroDispatchRecuperado = "DroppedDown"
            End Select
        Case "ITDBDate"
            Select Case DispID
                Case 0: MembroDispatchRecuperado = "Value"
                Case &H44&: MembroDispatchRecuperado = "MinDate"
            End Select
        Case "ITDBTime"
            Select Case DispID
                Case 0: MembroDispatchRecuperado = "Value"
                Case &H44&: MembroDispatchRecuperado = "SelLength"
            End Select
        Case "ITDBNumber"
            Select Case DispID
                Case 0: MembroDispatchRecuperado = "Value"
                Case &H44&: MembroDispatchRecuperado = "Text"
            End Select
        Case "ISSCommand", "ISSButtonBase"
            If DispID = -518 Then MembroDispatchRecuperado = "Caption"
        Case "_ctrlCartela15"
            Select Case DispID
                Case &H60030009: MembroDispatchRecuperado = "Inicializa"
                Case &H6003000D: MembroDispatchRecuperado = "NumerosCartela"
            End Select
        Case "_ctrlPainel"
            If DispID = &H60030005 Then MembroDispatchRecuperado = "Bola"
        Case "ITrueDBGridCtrl"
            Select Case DispID
                Case 8: MembroDispatchRecuperado = "Columns"
                Case 9: MembroDispatchRecuperado = "DataSource"
                Case &H67&: MembroDispatchRecuperado = "MoveFirst"
                Case &H6B&: MembroDispatchRecuperado = "BOF"
                Case &H6C&: MembroDispatchRecuperado = "EOF"
            End Select
    End Select
End Function

' IID 0042050C = _Timer; 004B7CF3 etc. Slot 23*4.
Public Function MembroVtableControleRecuperado(ByVal InterfaceNome As String, _
    ByVal Slot As Long) As String
    If InterfaceNome = "_Timer" And Slot = &H5C& Then
        MembroVtableControleRecuperado = "Enabled.put"
    End If
End Function
