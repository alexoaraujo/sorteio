Attribute VB_Name = "basEquivVBGuardCOM"
Option Explicit

Public Sub TestarVBGuardCOM()
    Dim K As String, S As String, N As Long
    K = "k"
    S = VBGuardConsultaDuasLeituras("", "k=2", K, N)
    Verificar S = "" And N = 1, "004D96F0_EMPTY_FIRST"
    S = VBGuardConsultaDuasLeituras("k=1", "k=2", K, N)
    Verificar S = "2" And N = 2, "004D96F0_SECOND_VALUE"
    S = VBGuardConsultaDuasLeituras("x=1", "K=2;k=3", K, N)
    Verificar S = "3" And N = 2, "004D96F0_LAST"
    S = VBGuardConsultaDuasLeituras("k=1", "x=2", K, N)
    Verificar S = "" And N = 2, "004D96F0_ABSENT_SECOND"
    Verificar VBGuardMembroCOM("VBGlobal", &H14&) = "App.get", "004D9787_APP"
    Verificar VBGuardMembroCOM("_App", &HE8&) = "LegalCopyright.get", "004D97AB_COPYRIGHT"
    Verificar VBGuardMembroCOM("_App", &H50&) = "Path.get", "004DA3B4_PATH"
    Verificar VBGuardMembroCOM("_App", &H58&) = "EXEName.get", "004D9C99_EXENAME"
    Verificar VBGuardMembroCOM("_TextBox", &HA0&) = "Text.get", "004D9D44_TEXT"
    Verificar VBGuardMembroCOM("_TextBox", &HA4&) = "Text.put", "004DA8F9_TEXT"
    Verificar VBGuardMembroCOM("_CommandButton", &H8C&) = "Enabled.put", "004DAABC_ENABLED"
    Verificar VBGuardMembroCOM("_CommandButton", &H174&) = "ToolTipText.put", "004DAB5A_TOOLTIP"
    Verificar VBGuardMembroCOM("_Form", &H2B8&) = "PrintForm", "004DA9A3_PRINT"
    Verificar VBGuardMembroCOM("_App", &HA4&) = "", "COM_RECEIVER_DISTINCT"
    Verificar VBGuardMembroCOM("frmVBGuard", &H314&) = "TxtErro", "COM_CUSTOM_ACCESSOR_RESOLVED"
End Sub
