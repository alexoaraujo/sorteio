Attribute VB_Name = "basTesteCicloMetadados"
Option Explicit

' Casos sinteticos, sem ADO, OCX, memoria nativa ou banco.
' Criados para futuro teste VB6; nao executados nesta revisao.
Public Sub TestarCicloMetadados()
    Dim E As EstadoCicloRecuperado, C As CampoFormularioRecuperado
    Dim I As Integer, A As Boolean, B As Boolean, D As Boolean
    Dim L As String, Jogador As Long, Qt As Integer
    For I = 0 To 25
        Debug.Assert CampoFormulario(I, C)
        Debug.Assert Len(C.Nome) > 0
    Next I
    Debug.Assert Not CampoFormulario(26, C)
    Debug.Assert CampoFormulario(0, C)
    Debug.Assert C.Nome = "Fl_AguardandoInicio" And C.Offset = &H34
    Debug.Assert C.TipoVariant = &H400B
    Debug.Assert CampoFormulario(18, C)
    Debug.Assert C.Offset = &H84 And C.TipoVariant = &H6008
    Debug.Assert CampoFormulario(25, C)
    Debug.Assert C.Offset = &HB4 And C.TipoVariant = &H4009
    Debug.Assert ConfirmacaoInterrupcao(vbYes)
    Debug.Assert Not ConfirmacaoInterrupcao(vbNo)
    Debug.Assert ConfirmacaoInterrupcao(vbNo, False)
    E.Fl_RodadaEmAndamento = True
    E.Fl_SorteioEmAndamento = True
    EstadoPause E, A, B, L
    Debug.Assert E.Fl_Pausa And Not A And B
    Debug.Assert EstadoPlayRodadaAtiva(E, A, B, D)
    Debug.Assert Not E.Fl_Pausa And A And Not B And D
    EstadoAposInterrupcao E
    Debug.Assert E.Fl_AguardandoInicio And Not E.Fl_RodadaEmAndamento And Not E.Fl_SorteioEmAndamento
    Debug.Assert Not EstadoPlayRodadaAtiva(E, A, B, D)
    Debug.Assert ProgramacaoVazia(True, True)
    Debug.Assert Not ProgramacaoVazia(False, True)
    Debug.Assert Not EstadoAntesSlot75C(vbNo, E)
    Debug.Assert EstadoAntesSlot75C(vbYes, E)
    Debug.Assert E.Fl_PrimeiraRodada
    Debug.Assert TipoNoRamoAcumulado(2) And TipoNoRamoAcumulado(3)
    Debug.Assert Not TipoNoRamoAcumulado(4)
    ConverterCamposPreReserva CLng(1), CInt(2), Jogador, Qt
    Debug.Assert Jogador = 1 And Qt = 2
End Sub
