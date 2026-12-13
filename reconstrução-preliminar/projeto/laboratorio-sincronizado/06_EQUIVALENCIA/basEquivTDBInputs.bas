Attribute VB_Name = "basEquivTDBInputs"
Option Explicit

Public Sub TestarTDBInputs()
    Dim O As Variant, V As Variant, P As Variant, N As Long, E As Long
    Verificar MembroDispatchRecuperado("ITDBDate", 0) = "Value", "TDB_DISPATCH_0"
    Verificar MembroDispatchRecuperado("ITDBTime", 0) = "Value", "TDB_DISPATCH_1"
    Verificar MembroDispatchRecuperado("ITDBNumber", 0) = "Value", "TDB_DISPATCH_2"
    Verificar MembroDispatchRecuperado("ITDBDate", &H44&) = "MinDate", "TDB_DISPATCH_3"
    Verificar MembroDispatchRecuperado("ITDBTime", &H44&) = "SelLength", "TDB_DISPATCH_4"
    Verificar MembroDispatchRecuperado("ITDBNumber", &H44&) = "Text", "TDB_DISPATCH_5"
    Verificar MembroDispatchRecuperado("ISSCommand", -518) = "Caption", "TDB_DISPATCH_6"
    Verificar MembroDispatchRecuperado("_ctrlCartela15", &H60030009) = "Inicializa", "TDB_DISPATCH_7"
    Verificar MembroDispatchRecuperado("_ctrlCartela15", &H6003000D) = "NumerosCartela", "TDB_DISPATCH_8"
    Verificar MembroDispatchRecuperado("_ctrlPainel", &H60030005) = "Bola", "TDB_DISPATCH_9"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", &H8001000D) = "", "TDB_DISPATCH_10"
    Verificar MembroDispatchRecuperado("ITDBNumber", &H80011000) = "", "TDB_DISPATCH_11"
    Verificar MembroDispatchRecuperado("_App", 0) = "", "TDB_DISPATCH_12"
    ContratoHabilitar True, O, V
    Verificar O(0) = &H34C& And HabilitarTipoArgumento(0) = &H000B& And V(0) = False, "0049E152"
    Verificar O(1) = &H354& And HabilitarTipoArgumento(1) = &H000B& And V(1) = False, "0049E1C8"
    Verificar O(2) = &H398& And HabilitarTipoArgumento(2) = &H000B& And V(2) = False, "0049E23E"
    Verificar O(3) = &H358& And HabilitarTipoArgumento(3) = &H000B& And V(3) = False, "0049E2B4"
    Verificar O(4) = &H35C& And HabilitarTipoArgumento(4) = &H400B& And V(4) = True, "0049E323"
    Verificar O(5) = &H364& And HabilitarTipoArgumento(5) = &H400B& And V(5) = True, "0049E389"
    Verificar O(6) = &H368& And HabilitarTipoArgumento(6) = &H400B& And V(6) = True, "0049E3EF"
    Verificar O(7) = &H374& And HabilitarTipoArgumento(7) = &H400B& And V(7) = True, "0049E455"
    Verificar O(8) = &H360& And HabilitarTipoArgumento(8) = &H400B& And V(8) = True, "0049E4BB"
    Verificar O(9) = &H370& And HabilitarTipoArgumento(9) = &H400B& And V(9) = True, "0049E521"
    Verificar O(10) = &H378& And HabilitarTipoArgumento(10) = &H400B& And V(10) = True, "0049E587"
    Verificar O(11) = &H36C& And HabilitarTipoArgumento(11) = &H400B& And V(11) = True, "0049E5ED"
    Verificar O(12) = &H39C& And HabilitarTipoArgumento(12) = &H400B& And V(12) = True, "0049E653"
    Verificar O(13) = &H384& And HabilitarTipoArgumento(13) = &H400B& And V(13) = True, "0049E6B9"
    Verificar O(14) = &H3A0& And HabilitarTipoArgumento(14) = &H400B& And V(14) = True, "0049E71F"
    Verificar O(15) = &H388& And HabilitarTipoArgumento(15) = &H400B& And V(15) = True, "0049E785"
    Verificar O(16) = &H380& And HabilitarTipoArgumento(16) = &H400B& And V(16) = True, "0049E7EB"
    Verificar O(17) = &H3A8& And HabilitarTipoArgumento(17) = &H400B& And V(17) = True, "0049E851"
    Verificar O(18) = &H37C& And HabilitarTipoArgumento(18) = &H400B& And V(18) = True, "0049E8B7"
    Verificar O(19) = &H38C& And HabilitarTipoArgumento(19) = &H400B& And V(19) = True, "0049E91D"
    Verificar O(20) = &H3A4& And HabilitarTipoArgumento(20) = &H400B& And V(20) = True, "0049E983"
    Verificar O(21) = &H394& And HabilitarTipoArgumento(21) = &H400B& And V(21) = True, "0049E9E9"
    ContratoHabilitar False, O, V
    Verificar V(0) And V(3) And Not V(4) And Not V(21), "HABILITAR_FALSE"
    P = ContratoComboIniciaRodada()
    Verificar P(0) = &H3A0& And P(1) = &H8001000D, "004BBFAE_ID"
    Verificar P(2) = &HB& And P(3) = -1, "004BBFC0_BOOL"
    On Error Resume Next
    Err.Clear
    N = HabilitarTipoArgumento(22)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar E = 5, "HABILITAR_INVALID_ORDINAL"
End Sub
