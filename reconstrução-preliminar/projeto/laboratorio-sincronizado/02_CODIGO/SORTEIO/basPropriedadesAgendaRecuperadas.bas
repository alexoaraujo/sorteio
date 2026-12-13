Attribute VB_Name = "basPropriedadesAgendaRecuperadas"
Option Explicit
' Metadata and local normal paths only. No live COM or SQL.
' These types are logical declarations, not binary object layouts.
Public Type EstadoPublicoSorteio
    Fl_AguardandoInicio As Boolean
    Fl_RodadaEmAndamento As Boolean
    Fl_SorteioEmAndamento As Boolean
End Type
Public Type EstadoPublicoDtIni
    Fl_Cancelar As Boolean
End Type
Public Type EstadoPublicoSelecConfig
    Fl_Cancelou As Boolean
    Dt As Date
    Cd_Rodada As Integer
    ID_Programacao As Long
End Type
Public Type EstadoPublicoSenhaMes
    Tentativa As Integer
End Type

Public Function PropriedadePorThunk(ByVal VA As Long) As String
    Select Case VA
        Case &H0040E0B8: PropriedadePorThunk = "frmDtIniSorteio.Fl_Cancelar|Boolean|GetMem2"
        Case &H0040E0C7: PropriedadePorThunk = "frmDtIniSorteio.Fl_Cancelar|Boolean|PutMem2"
        Case &H0040E680: PropriedadePorThunk = "frmSelecConfig.Fl_Cancelou|Boolean|GetMem2"
        Case &H0040E68F: PropriedadePorThunk = "frmSelecConfig.Fl_Cancelou|Boolean|PutMem2"
        Case &H0040E69E: PropriedadePorThunk = "frmSelecConfig.Dt|Date|GetMem8"
        Case &H0040E6AD: PropriedadePorThunk = "frmSelecConfig.Dt|Date|PutMem8"
        Case &H0040E6BC: PropriedadePorThunk = "frmSelecConfig.Cd_Rodada|Integer|GetMem2"
        Case &H0040E6CB: PropriedadePorThunk = "frmSelecConfig.Cd_Rodada|Integer|PutMem2"
        Case &H0040E6DA: PropriedadePorThunk = "frmSelecConfig.ID_Programacao|Long|GetMem4"
        Case &H0040E6E9: PropriedadePorThunk = "frmSelecConfig.ID_Programacao|Long|PutMem4"
        Case &H0040D864: PropriedadePorThunk = "frmSenhaMes.Tentativa|Integer|GetMem2"
        Case &H0040D873: PropriedadePorThunk = "frmSenhaMes.Tentativa|Integer|PutMem2"
        Case &H00417A48: PropriedadePorThunk = "frmSorteioRandomico.Fl_AguardandoInicio|Boolean|GetMem2"
        Case &H00417A57: PropriedadePorThunk = "frmSorteioRandomico.Fl_AguardandoInicio|Boolean|PutMem2"
        Case &H00417A66: PropriedadePorThunk = "frmSorteioRandomico.Fl_RodadaEmAndamento|Boolean|GetMem2"
        Case &H00417A75: PropriedadePorThunk = "frmSorteioRandomico.Fl_RodadaEmAndamento|Boolean|PutMem2"
        Case &H00417A84: PropriedadePorThunk = "frmSorteioRandomico.Fl_SorteioEmAndamento|Boolean|GetMem2"
        Case &H00417A93: PropriedadePorThunk = "frmSorteioRandomico.Fl_SorteioEmAndamento|Boolean|PutMem2"
    End Select
End Function

Public Function DestinoChamadaAgendaV2(ByVal VA As Long) As Long
    Select Case VA
        Case &H004B869F: DestinoChamadaAgendaV2 = &H004B2140
        Case &H004D2CC4: DestinoChamadaAgendaV2 = &H004B2140
        Case &H004D6626: DestinoChamadaAgendaV2 = &H004B2140
        Case &H004BF644: DestinoChamadaAgendaV2 = &H004C1220
        Case &H004C130A: DestinoChamadaAgendaV2 = &H004C4800
        Case &H004C1322: DestinoChamadaAgendaV2 = &H004C4800
        Case &H004C136F: DestinoChamadaAgendaV2 = &H004CA3A0
        Case &H004C1387: DestinoChamadaAgendaV2 = &H004CA3A0
    End Select
End Function

' Branches consume canonical Boolean observations at native jumps.
' 1: pause and no update; 2: pause and config update; 3: label and binder.
Public Function CaminhoHorarioV2(ByVal SaidaProx As Boolean, ByVal Cmp20 As Boolean, ByVal Cmp20AposPause As Boolean) As Integer
    If CaminhoHorarioAjuste(SaidaProx, Cmp20) Then
        If Cmp20AposPause Then
            CaminhoHorarioV2 = 2
        Else
            CaminhoHorarioV2 = 1
        End If
    Else
        CaminhoHorarioV2 = 3
    End If
End Function

' 004D6B09, two input parameters ByRef at callsite. Values only.
Public Sub ArgumentosSituacaoHorario(ByVal Data44 As Date, ByRef Data As Date, ByRef Situacao As Integer)
    Data = Data44
    Situacao = 5
End Sub

' 004D6824 direct Connection15.Execute uses a formatted date fragment.
' This is evidence of the statement prefix, never an execution helper.
Public Function PrefixoAtualizaProxTurno() As String
    PrefixoAtualizaProxTurno = "UPDATE Rodada_Config SET Dt_ProxTurno = "
End Function

Public Function ControleCaptionVazio(ByVal VA As Long) As String
    Select Case VA
        Case &H004BCE7F: ControleCaptionVazio = "lblOrdemBola"
        Case &H004BD006: ControleCaptionVazio = "lblBolasRecentes"
        Case &H004BD0F4: ControleCaptionVazio = "lblBolasRecentes"
        Case &H004BD1E2: ControleCaptionVazio = "lblBolasRecentes"
        Case &H004BD2D0: ControleCaptionVazio = "lblBolasRecentes"
        Case &H004BD35F: ControleCaptionVazio = "lblStatus"
        Case &H004BD3E4: ControleCaptionVazio = "lblTipoRodada"
        Case &H004BD469: ControleCaptionVazio = "lblRodada"
        Case &H004BD680: ControleCaptionVazio = "lblAviso"
        Case &H004BD80F: ControleCaptionVazio = "lblVl_Cartela"
        Case &H004BD894: ControleCaptionVazio = "lblVl_Linha"
        Case &H004BD919: ControleCaptionVazio = "lblVl_Bingo"
        Case &H004BD99E: ControleCaptionVazio = "lblVl_Acumulado"
        Case &H004BDA23: ControleCaptionVazio = "lblVl_SuperBingo"
        Case &H004BDAA8: ControleCaptionVazio = "lblQt_BolaMaxima"
        Case &H004BDB2D: ControleCaptionVazio = "lblQtCartelas"
        Case &H004BDBB2: ControleCaptionVazio = "lblCartelaIni"
        Case &H004BDC37: ControleCaptionVazio = "lblCartelaFim"
        Case &H004BDCBC: ControleCaptionVazio = "lblQtJogador"
    End Select
End Function

Public Function CampoLegendaVenda(ByVal VA As Long) As String
    Select Case VA
        Case &H004BFA95: CampoLegendaVenda = "Vl_Cartela|lblVl_Cartela"
        Case &H004BFCB9: CampoLegendaVenda = "Vl_Linha|lblVl_Linha"
        Case &H004BFEDD: CampoLegendaVenda = "Vl_Bingo|lblVl_Bingo"
        Case &H004C0101: CampoLegendaVenda = "Vl_Acumulado|lblVl_Acumulado"
        Case &H004C0325: CampoLegendaVenda = "Vl_SuperBingo|lblVl_SuperBingo"
        Case &H004C052E: CampoLegendaVenda = "Qt_BolaMaxima|lblQt_BolaMaxima"
        Case &H004C097E: CampoLegendaVenda = "CartelaInicial|lblCartelaIni"
        Case &H004C0B58: CampoLegendaVenda = "CartelaFinal|lblCartelaFim"
        Case &H004C0D32: CampoLegendaVenda = "QtCartelas|lblQtCartelas"
        Case &H004C0F0C: CampoLegendaVenda = "QtJogadores|lblQtJogador"
    End Select
End Function
