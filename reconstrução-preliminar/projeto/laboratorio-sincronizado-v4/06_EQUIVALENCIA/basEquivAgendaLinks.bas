Attribute VB_Name = "basEquivAgendaLinks"
Option Explicit
Public Sub TestarAgendaLinks()
    Dim Campo As Long, Largura As Integer, Escrita As Boolean, Ok As Boolean
    Ok = ContratoAcessoCampo(&H0040E0B8, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = False), "campo.0040E0B8"
    Ok = ContratoAcessoCampo(&H0040E0C7, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = True), "campo.0040E0C7"
    Ok = ContratoAcessoCampo(&H0040E680, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = False), "campo.0040E680"
    Ok = ContratoAcessoCampo(&H0040E68F, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = True), "campo.0040E68F"
    Ok = ContratoAcessoCampo(&H0040E69E, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000038 And Largura = 8 And Escrita = False), "campo.0040E69E"
    Ok = ContratoAcessoCampo(&H0040E6AD, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000038 And Largura = 8 And Escrita = True), "campo.0040E6AD"
    Ok = ContratoAcessoCampo(&H0040E6BC, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000040 And Largura = 2 And Escrita = False), "campo.0040E6BC"
    Ok = ContratoAcessoCampo(&H0040E6CB, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000040 And Largura = 2 And Escrita = True), "campo.0040E6CB"
    Ok = ContratoAcessoCampo(&H0040E6DA, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000044 And Largura = 4 And Escrita = False), "campo.0040E6DA"
    Ok = ContratoAcessoCampo(&H0040E6E9, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000044 And Largura = 4 And Escrita = True), "campo.0040E6E9"
    Ok = ContratoAcessoCampo(&H0040D864, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = False), "campo.0040D864"
    Ok = ContratoAcessoCampo(&H0040D873, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = True), "campo.0040D873"
    Ok = ContratoAcessoCampo(&H00417A48, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = False), "campo.00417A48"
    Ok = ContratoAcessoCampo(&H00417A57, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000034 And Largura = 2 And Escrita = True), "campo.00417A57"
    Ok = ContratoAcessoCampo(&H00417A66, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000036 And Largura = 2 And Escrita = False), "campo.00417A66"
    Ok = ContratoAcessoCampo(&H00417A75, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000036 And Largura = 2 And Escrita = True), "campo.00417A75"
    Ok = ContratoAcessoCampo(&H00417A84, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000038 And Largura = 2 And Escrita = False), "campo.00417A84"
    Ok = ContratoAcessoCampo(&H00417A93, Campo, Largura, Escrita)
    Verificar (Ok And Campo = &H00000038 And Largura = 2 And Escrita = True), "campo.00417A93"
    Ok = ContratoAcessoCampo(0, Campo, Largura, Escrita)
    Verificar (Not Ok And Campo = 0 And Largura = 0 And Not Escrita), "campo.invalid"
    Verificar (DestinoAgendaCall(&H004B3DD6) = &H004D5EC0), "agenda.004B3DD6"
    Verificar (DestinoAgendaCall(&H004B85F3) = &H004D6DA0), "agenda.004B85F3"
    Verificar (DestinoAgendaCall(&H004B956D) = &H004D6DA0), "agenda.004B956D"
    Verificar (DestinoAgendaCall(&H004B979C) = &H004D64C0), "agenda.004B979C"
    Verificar (DestinoAgendaCall(&H004B550E) = &H004BCDF0), "agenda.004B550E"
    Verificar (DestinoAgendaCall(&H004B4CCA) = &H004BF5E0), "agenda.004B4CCA"
    Verificar (DestinoAgendaCall(&H004B18B9) = &H004D5EC0), "agenda.004B18B9"
    Verificar (DestinoAgendaCall(&H004D5C12) = &H004BF5E0), "agenda.004D5C12"
    Verificar (DestinoAgendaCall(&H004B0D86) = &H004D6DA0), "agenda.004B0D86"
    Verificar (DestinoAgendaCall(&H004BAB8C) = &H004BCDF0), "agenda.004BAB8C"
    Verificar (DestinoAgendaCall(&H004BABC7) = &H004D5EC0), "agenda.004BABC7"
    Verificar (DestinoAgendaCall(&H004BBF50) = &H004D6DA0), "agenda.004BBF50"
    Verificar (DestinoAgendaCall(&H004BC3FA) = &H004BF5E0), "agenda.004BC3FA"
    Verificar (DestinoAgendaCall(&H004CD719) = &H004BF5E0), "agenda.004CD719"
    Verificar (DestinoAgendaCall(&H004D345F) = &H004D64C0), "agenda.004D345F"
    Verificar (DestinoAgendaCall(&H004D6536) = &H004D5EC0), "agenda.004D6536"
    Verificar (DestinoAgendaCall(0) = 0), "agenda.invalid"
    Verificar (Not ContinuaIniciaAposProx(0, 0)), "prox.early"
    Verificar ContinuaIniciaAposProx(0, -1), "prox.true"
    Verificar ContinuaIniciaAposProx(-1, 0), "prox.skip"
    Verificar CaminhoHorarioAjuste(False, False), "horario.notprox"
    Verificar CaminhoHorarioAjuste(True, True), "horario.cmp"
    Verificar (Not CaminhoHorarioAjuste(True, False)), "horario.skip"
    Verificar AtualizaDtProxTurno(True, True), "horario.update"
    Verificar (Not AtualizaDtProxTurno(True, False)), "horario.noupdate"
    Verificar (Not AtualizaDtProxTurno(False, True)), "horario.notentered"
End Sub
