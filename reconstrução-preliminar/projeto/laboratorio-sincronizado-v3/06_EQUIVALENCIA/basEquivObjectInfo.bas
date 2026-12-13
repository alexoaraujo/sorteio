Attribute VB_Name = "basEquivObjectInfo"
Option Explicit

Public Sub TestarObjectInfo()
    Dim N As Long, E As Long
    Verificar SlotControleVB6(3) = &H304&, "0040E820_SLOT"
    Verificar SlotControleVB6(5) = &H30C&, "0040E870_SLOT"
    Verificar SlotControleVB6(7) = &H314&, "0040E848_SLOT"
    Verificar ControlePorSlotRecuperado("frmVBGuard", &H304&) = "cmdEmail", "004DAA9B"
    Verificar ControlePorSlotRecuperado("frmVBGuard", &H30C&) = "TxtCondErro", "004D9D6B"
    Verificar ControlePorSlotRecuperado("frmVBGuard", &H314&) = "TxtErro", "004DA8DD"
    Verificar VBGuardMembroCOM("frmVBGuard", &H2B8&) = "PrintForm", "004DA9A3"
    Verificar ControlePorSlotRecuperado("frmSorteioRandomico", &H3AC&) = "chkEnviarEmail", "00415528"
    Verificar ControlePorSlotRecuperado("frmSorteioRandomico", &H3A0&) = "cboProgramacao", "00415910"
    Verificar ControlePorSlotRecuperado("frmProgramacao", &H3A0&) = "txtDt_Fim", "00411880"
    Verificar ControlePorSlotRecuperado("frmProgramacao", &H38C&) = "grd", "004116A0"
    Verificar MembroDispatchRecuperado("ISSCheck", &H2F&) = "Value", "004D29C1"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", &H3F1&) = "DataSourceList", "004B3C16"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", &H2E&) = "Value", "004B3C7F"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", -517) = "Text", "004B3CBB"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", 9) = "Bookmark", "004AFDA7"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", &HF&) = "DroppedDown", "004B0190"
    Verificar MembroDispatchRecuperado("ITrueDBGridCtrl", 9) = "DataSource", "00495030"
    Verificar MembroDispatchRecuperado("ITrueDBGridCtrl", &H6B&) = "BOF", "00493E30"
    Verificar MembroDispatchRecuperado("ITrueDBGridCtrl", &H6C&) = "EOF", "00493E66"
    Verificar MembroDispatchRecuperado("ITrueDBGridCtrl", &H67&) = "MoveFirst", "00493EDA"
    Verificar MembroDispatchRecuperado("ITrueDBGridCtrl", 8) = "Columns", "00493FF7"
    Verificar MembroDispatchRecuperado("_DSSDBCombo", &H8001000D) = "", "004BBFC0_UNRESOLVED"
    On Error Resume Next
    Err.Clear
    N = SlotControleVB6(-1)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar E = 5, "CONTROLID_INVALID"
End Sub
