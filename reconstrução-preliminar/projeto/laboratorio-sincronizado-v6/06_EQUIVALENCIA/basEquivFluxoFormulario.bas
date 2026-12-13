Attribute VB_Name = "basEquivFluxoFormulario"
Option Explicit

' Somente os recortes escalares e contratos recuperados. Sem persistencia.
Public Sub TestarFluxoFormularioContrato()
    Dim E As EstadoFormularioRecuperado, P() As ParamFormLoad
    Dim S As String, Tipo As Long, D As Date
    D = DateSerial(2026, 12, 13) + TimeSerial(9, 0, 0)
    Call Verificar((ContratoFormLoad("B4", S, Tipo, P)), "flow:load-b4")
    Call Verificar((Tipo = 1 And UBound(P) = 1 And P(1).Nome = "ID_Rodada"), "flow:load-b4-params")
    Call Verificar((ContratoFormLoad("A8", S, Tipo, P)), "flow:load-a8")
    Call Verificar((Tipo = 4 And UBound(P) = 6 And P(5).Tamanho = 255), "flow:load-a8-params")
    Call Verificar((ContratoFormLoad("A4", S, Tipo, P)), "flow:load-a4")
    Call Verificar((Tipo = 1 And UBound(P) = 2 And P(1).Nome = "Dt_IniSorteio" And P(2).Nome = "ID_Rodada"), "flow:load-a4-params")
    EstadoFormLoad E
    Call Verificar((E.F34 = -1 And E.F3A = -1 And E.F36 = 0), "flow:initial")
    EstadoProgramacaoInicial E, 42, 3, D
    Call Verificar((E.F34 = 0 And E.ID5C = 42 And E.Cd64 = 3 And E.D44 = D And E.D4C = D), "flow:schedule")
    EstadoDadosRodada E, 51, D, 3, 2
    Call Verificar((E.ID70 = 51 And E.D3C = D And E.Cd74 = 3 And E.Tipo78 = 2), "flow:round-data")
    E.F36 = -1: E.F38 = -1: E.F6C = -1
    EstadoFalhaInicializacao E
    Call Verificar((E.F3A = -1 And E.F36 = 0 And E.F38 = 0 And E.F6C = 0), "flow:init-failure")
    E.F36 = -1: E.F38 = -1
    EstadoPosFinalizacao E
    Call Verificar((E.F36 = 0 And E.F38 = 0 And E.ID70 = 51), "flow:final-flags")
End Sub
