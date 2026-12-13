Attribute VB_Name = "basVBGuardCOMRecuperado"
Option Explicit

' 004D96F0: fixture-only model of two App.LegalCopyright reads.
' 004D9787/97AB then 004D9827/984B. No live App or COM.
Public Function VBGuardConsultaDuasLeituras(ByVal Primeira As String, _
    ByVal Segunda As String, ByRef Chave As String, _
    ByRef Leituras As Long) As String
    Leituras = 1
    If Len(Primeira) = 0 Then Exit Function
    Leituras = 2
    VBGuardConsultaDuasLeituras = VBGuardConsultaTexto(Segunda, Chave, ";", "=")
End Function

' Map names by receiver family AND slot, not slot alone.
' Reference: runtime TypeLib resource 3 and Sandsprite App vtable.
Public Function VBGuardMembroCOM(ByVal Receptor As String, _
    ByVal Slot As Long) As String
    Select Case Receptor
        Case "VBGlobal"
            If Slot = &H14& Then VBGuardMembroCOM = "App.get"
        Case "_App"
            Select Case Slot
                Case &H50&: VBGuardMembroCOM = "Path.get"
                Case &H58&: VBGuardMembroCOM = "EXEName.get"
                Case &HE8&: VBGuardMembroCOM = "LegalCopyright.get"
            End Select
        Case "_TextBox"
            Select Case Slot
                Case &HA0&: VBGuardMembroCOM = "Text.get"
                Case &HA4&: VBGuardMembroCOM = "Text.put"
            End Select
        Case "_CommandButton"
            Select Case Slot
                Case &H8C&: VBGuardMembroCOM = "Enabled.put"
                Case &H174&: VBGuardMembroCOM = "ToolTipText.put"
            End Select
        Case "frmVBGuard"
            If Slot = &H2B8& Then
                VBGuardMembroCOM = "PrintForm"
            Else
                VBGuardMembroCOM = ControlePorSlotRecuperado(Receptor, Slot)
            End If
        Case "_Form"
            If Slot = &H2B8& Then VBGuardMembroCOM = "PrintForm"
    End Select
End Function
