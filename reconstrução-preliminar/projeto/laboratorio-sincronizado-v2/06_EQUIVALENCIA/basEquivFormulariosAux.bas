Attribute VB_Name = "basEquivFormulariosAux"
Option Explicit

Public Sub TestarFormulariosAux()
    Dim D As Date, A As Date, B As Date, F As Boolean
    Dim E As EstadoSelecRecuperado, V As Variant, P As Variant
    Dim K As Integer, N As Long
    D = DateSerial(2026, 12, 13) + TimeSerial(23, 59, 0)
    F = True
    DtIniEstadoLoad D, A, B, F
    Call Verificar((A = DateSerial(2026, 12, 14) + TimeSerial(0, 1, 0)), "aux:load-rollover")
    Call Verificar((A = B And Not F), "aux:load-state")
    DtIniCancelar F
    Call Verificar((F), "aux:cancel-date")
    DtIniConfirmar F
    Call Verificar((Not F), "aux:confirm-date")
    V = DtIniCampoNativo()
    Call Verificar((V(0) = "Fl_Cancelar" And V(1) = &H34 And V(2) = &H400B), "aux:date-field")
    Call Verificar((Not SelecCancelar(vbNo, E) And Not E.Fl_Cancelou), "aux:cancel-no")
    Call Verificar((SelecCancelar(vbYes, E) And E.Fl_Cancelou), "aux:cancel-yes")
    SelecConfirmar D, CInt(2), CLng(65536), E
    Call Verificar((Not E.Fl_Cancelou And E.Dt = D And E.Cd_Rodada = 2 And E.ID_Programacao = 65536), "aux:selection")
    E.Fl_Cancelou = True
    On Error Resume Next
    Err.Clear
    SelecConfirmar DateAdd("n", 1, D), CLng(32768), CLng(7), E
    N = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((N = 6 And Not E.Fl_Cancelou And E.Dt = DateAdd("n", 1, D) And E.Cd_Rodada = 2 And E.ID_Programacao = 65536), "aux:selection-partial")
    Call Verificar((SelecTextoHoraLoad() = "23:59:59"), "aux:hour")
    Call Verificar((SelecSemProgramacao(0) And Not SelecSemProgramacao(-1)), "aux:zero-rows")
    Call Verificar((SelecSomenteEsquema(CDate(Empty)) And Not SelecSomenteEsquema(D)), "aux:empty-schema")
    V = SelecContratoCursor()
    Call Verificar((V(0) = 3 And V(1) = 1 And V(2) = 4), "aux:cursor")
    V = SelecCamposNativos()
    Call Verificar((UBound(V) = 4), "aux:field-count")
    P = V(4)
    Call Verificar((P(0) = "ID_Programacao" And P(1) = &H44 And P(2) = &H4003), "aux:field-last")
    V = ConfigContratoCombo()
    Call Verificar((V(0) = &H37C And V(1) = 15 And V(2)), "aux:combo")
    Call Verificar((ConfigUsaTurnoNull(Null) And Not ConfigUsaTurnoNull(Empty)), "aux:turn-null")
    Call Verificar((ConfigPerguntaVenda(-1, 0) And Not ConfigPerguntaVenda(0, 0) And Not ConfigPerguntaVenda(-1, -1)), "aux:prompt")
    Call Verificar((ConfigConfirmaVenda(vbYes) And Not ConfigConfirmaVenda(vbNo)), "aux:prompt-response")
    V = ConfigContratoFechar()
    Call Verificar((V(0) = "004DCB20" And V(1) = &H10 And V(2) = "Me"), "aux:close")
    Call Verificar((ConfigInexistente(-1, -1) And Not ConfigInexistente(0, -1) And Not ConfigInexistente(-1, 0)), "aux:missing")
    Call Verificar((ConfigTextoMonetario(CCur(1.25)) = Format$(CCur(1.25), "#0.00")), "aux:currency-format")
    V = ConfigParesHabilitar(True)
    P = V(0)
    Call Verificar((UBound(V) = 7 And P(0) = &H2FC And P(1) = &H32C And P(2)), "aux:enable-first")
    V = ConfigParesHabilitar(False)
    P = V(7)
    Call Verificar((P(0) = &H318 And P(1) = &H364 And Not P(2)), "aux:disable-last")
    Call Verificar((ConfigSlotKeyPress("00480660") = &H714 And ConfigSlotKeyPress("00481680") = &H714 And ConfigSlotKeyPress("00480CE0") = 0), "aux:key-slot")
    K = Asc(".")
    ConfigCartelaKeyPress K
    Call Verificar((K = Asc(",")), "aux:key-dot")
    K = Asc("7")
    ConfigCartelaKeyPress K
    Call Verificar((K = Asc("7")), "aux:key-digit")
    V = ConfigRegistroVazio()
    Call Verificar((UBound(V) = 0 And VarType(V(0)) = vbString And V(0) = "Empty"), "aux:metadata-string")
End Sub
