Attribute VB_Name = "basEquivTimerValores"
Option Explicit

Public Sub TestarTimerValores()
    Dim Controle As String, Enabled As Boolean, Achou As Boolean
    Achou = ContratoTimerValor(&H004B08E6, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = False), "timer.004B08E6"
    Achou = ContratoTimerValor(&H004B735F, Controle, Enabled)
    Verificar (Achou And Controle = "tmrHora" And Enabled = False), "timer.004B735F"
    Achou = ContratoTimerValor(&H004B73E1, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = False), "timer.004B73E1"
    Achou = ContratoTimerValor(&H004B7463, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = False), "timer.004B7463"
    Achou = ContratoTimerValor(&H004B77D3, Controle, Enabled)
    Verificar (Achou And Controle = "tmrRelogio" And Enabled = False), "timer.004B77D3"
    Achou = ContratoTimerValor(&H004B7984, Controle, Enabled)
    Verificar (Achou And Controle = "tmrRelogio" And Enabled = True), "timer.004B7984"
    Achou = ContratoTimerValor(&H004B7CF3, Controle, Enabled)
    Verificar (Achou And Controle = "tmrHora" And Enabled = False), "timer.004B7CF3"
    Achou = ContratoTimerValor(&H004B898B, Controle, Enabled)
    Verificar (Achou And Controle = "tmrHora" And Enabled = True), "timer.004B898B"
    Achou = ContratoTimerValor(&H004B8D23, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = False), "timer.004B8D23"
    Achou = ContratoTimerValor(&H004B93E0, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = True), "timer.004B93E0"
    Achou = ContratoTimerValor(&H004B95FE, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = False), "timer.004B95FE"
    Achou = ContratoTimerValor(&H004B97F0, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = True), "timer.004B97F0"
    Achou = ContratoTimerValor(&H004B9B21, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = True), "timer.004B9B21"
    Achou = ContratoTimerValor(&H004B9EE3, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = False), "timer.004B9EE3"
    Achou = ContratoTimerValor(&H004B9FB9, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = True), "timer.004B9FB9"
    Achou = ContratoTimerValor(&H004BAE5E, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = False), "timer.004BAE5E"
    Achou = ContratoTimerValor(&H004BC517, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = True), "timer.004BC517"
    Achou = ContratoTimerValor(&H004D07DC, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = False), "timer.004D07DC"
    Achou = ContratoTimerValor(&H004D1789, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = True), "timer.004D1789"
    Achou = ContratoTimerValor(&H004D1EE7, Controle, Enabled)
    Verificar (Achou And Controle = "tmrSorteio" And Enabled = False), "timer.004D1EE7"
    Achou = ContratoTimerValor(&H004D34D9, Controle, Enabled)
    Verificar (Achou And Controle = "tmrIniSorteio" And Enabled = True), "timer.004D34D9"
    Achou = ContratoTimerValor(&H4D0A2D, Controle, Enabled)
    Verificar (Not Achou And Controle = vbNullString And Not Enabled), "timer.reject_offset_only"
    Achou = ContratoTimerValor(0, Controle, Enabled)
    Verificar (Not Achou), "timer.reject_unknown"
End Sub
