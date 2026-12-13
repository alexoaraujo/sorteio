Attribute VB_Name = "basAgendaLinksRecuperados"
Option Explicit
' Static contract only, no live memory or COM dispatch.
Public Function ContratoAcessoCampo(ByVal ThunkVA As Long, ByRef Campo As Long, ByRef Largura As Integer, ByRef Escrita As Boolean) As Boolean
    Campo = 0: Largura = 0: Escrita = False
    Select Case ThunkVA
        Case &H0040E0B8: Campo = &H00000034: Largura = 2: Escrita = False
        Case &H0040E0C7: Campo = &H00000034: Largura = 2: Escrita = True
        Case &H0040E680: Campo = &H00000034: Largura = 2: Escrita = False
        Case &H0040E68F: Campo = &H00000034: Largura = 2: Escrita = True
        Case &H0040E69E: Campo = &H00000038: Largura = 8: Escrita = False
        Case &H0040E6AD: Campo = &H00000038: Largura = 8: Escrita = True
        Case &H0040E6BC: Campo = &H00000040: Largura = 2: Escrita = False
        Case &H0040E6CB: Campo = &H00000040: Largura = 2: Escrita = True
        Case &H0040E6DA: Campo = &H00000044: Largura = 4: Escrita = False
        Case &H0040E6E9: Campo = &H00000044: Largura = 4: Escrita = True
        Case &H0040D864: Campo = &H00000034: Largura = 2: Escrita = False
        Case &H0040D873: Campo = &H00000034: Largura = 2: Escrita = True
        Case &H00417A48: Campo = &H00000034: Largura = 2: Escrita = False
        Case &H00417A57: Campo = &H00000034: Largura = 2: Escrita = True
        Case &H00417A66: Campo = &H00000036: Largura = 2: Escrita = False
        Case &H00417A75: Campo = &H00000036: Largura = 2: Escrita = True
        Case &H00417A84: Campo = &H00000038: Largura = 2: Escrita = False
        Case &H00417A93: Campo = &H00000038: Largura = 2: Escrita = True
        Case Else: Exit Function
    End Select
    ContratoAcessoCampo = True
End Function
Public Function DestinoAgendaCall(ByVal CallVA As Long) As Long
    Select Case CallVA
        Case &H004B3DD6: DestinoAgendaCall = &H004D5EC0
        Case &H004B85F3: DestinoAgendaCall = &H004D6DA0
        Case &H004B956D: DestinoAgendaCall = &H004D6DA0
        Case &H004B979C: DestinoAgendaCall = &H004D64C0
        Case &H004B550E: DestinoAgendaCall = &H004BCDF0
        Case &H004B4CCA: DestinoAgendaCall = &H004BF5E0
        Case &H004B18B9: DestinoAgendaCall = &H004D5EC0
        Case &H004D5C12: DestinoAgendaCall = &H004BF5E0
        Case &H004B0D86: DestinoAgendaCall = &H004D6DA0
        Case &H004BAB8C: DestinoAgendaCall = &H004BCDF0
        Case &H004BABC7: DestinoAgendaCall = &H004D5EC0
        Case &H004BBF50: DestinoAgendaCall = &H004D6DA0
        Case &H004BC3FA: DestinoAgendaCall = &H004BF5E0
        Case &H004CD719: DestinoAgendaCall = &H004BF5E0
        Case &H004D345F: DestinoAgendaCall = &H004D64C0
        Case &H004D6536: DestinoAgendaCall = &H004D5EC0
    End Select
End Function
' Raw observed branch conditions, not confirmed date-comparison ABI.
Public Function ContinuaIniciaAposProx(ByVal ArgC As Integer, ByVal SaidaProx As Integer) As Boolean
    ContinuaIniciaAposProx = (ArgC <> 0 Or SaidaProx <> 0)
End Function
Public Function CaminhoHorarioAjuste(ByVal SaidaProx As Boolean, ByVal Comparacao20 As Boolean) As Boolean
    CaminhoHorarioAjuste = (Not SaidaProx) Or Comparacao20
End Function
Public Function AtualizaDtProxTurno(ByVal EntrouAjuste As Boolean, ByVal SegundaComparacao20 As Boolean) As Boolean
    AtualizaDtProxTurno = EntrouAjuste And SegundaComparacao20
End Function
