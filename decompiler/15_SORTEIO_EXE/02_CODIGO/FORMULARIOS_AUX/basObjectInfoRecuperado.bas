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
                Case &H3AC&: ControlePorSlotRecuperado = "chkEnviarEmail"
                Case &H3A0&: ControlePorSlotRecuperado = "cboProgramacao"
            End Select
        Case "frmProgramacao"
            Select Case Slot
                Case &H38C&: ControlePorSlotRecuperado = "grd"
                Case &H35C&: ControlePorSlotRecuperado = "txtVl_Cartela"
                Case &H3A0&: ControlePorSlotRecuperado = "txtDt_Fim"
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
