Attribute VB_Name = "basEquivSuites"
Option Explicit

' Generated from pinned original test modules; original files unchanged.

' SOURCE: 05_TESTES/basTesteCacheVBGuard.bas @ 3fe31210e887e75631c80dd9bcc229e0db19d36a

' Testes offline nao executados em VB6 nesta revisao.
Public Sub TestarCacheVBGuardEventos()
    Dim C As CacheADORecuperado
    Dim Acao As Long, B As Integer, M As String, T As String, S As Long
    Call Verificar((ContratoCacheADO("004A11E0", C)), "basTesteCacheVBGuard:8")
    Call Verificar((C.CommandOffset = 8 And C.RecordsetOffset = -1), "basTesteCacheVBGuard:9")
    Call Verificar((C.PrimeiroVA = C.SegundoVA), "basTesteCacheVBGuard:10")
    Call Verificar((ContratoCacheADO("004A7BA0", C)), "basTesteCacheVBGuard:11")
    Call Verificar((C.CommandOffset = &H58 And C.RecordsetOffset = &H5C), "basTesteCacheVBGuard:12")
    Call Verificar((C.CursorLocation = 3 And C.CursorType = 1 And C.LockType = 1), "basTesteCacheVBGuard:13")
    Call Verificar((C.PreparedObservado), "basTesteCacheVBGuard:14")
    Call Verificar((ContratoCacheADO("004A1DE0", C)), "basTesteCacheVBGuard:15")
    Call Verificar((C.RecordsetOffset = &H24 And C.CommandOffset = -1), "basTesteCacheVBGuard:16")
    Call Verificar((Not C.PreparedObservado), "basTesteCacheVBGuard:17")
    RegistrarAcaoVBGuard 0, Acao
    Call Verificar((RetornoVBGuard(Acao) = 3), "basTesteCacheVBGuard:19")
    RegistrarAcaoVBGuard 2, Acao
    Call Verificar((RetornoVBGuard(Acao) = 4), "basTesteCacheVBGuard:21")
    RegistrarAcaoVBGuard 1, Acao
    Call Verificar((RetornoVBGuard(Acao) = 5), "basTesteCacheVBGuard:23")
    RegistrarAcaoVBGuard 9, Acao
    Call Verificar((Acao = 5), "basTesteCacheVBGuard:25")
    Call Verificar((Not DeveSincronizarBookmark(True, True)), "basTesteCacheVBGuard:26")
    Call Verificar((DeveSincronizarBookmark(True, False)), "basTesteCacheVBGuard:27")
    Call Verificar((DeveSincronizarBookmark(False, True)), "basTesteCacheVBGuard:28")
    Call Verificar((DeveSincronizarBookmark(False, False)), "basTesteCacheVBGuard:29")
    Call Verificar((Not DecisaoVerVenda(-1, B, M, T, S)), "basTesteCacheVBGuard:30")
    Call Verificar((B = 2 And S = 0), "basTesteCacheVBGuard:31")
    Call Verificar((Not DecisaoVerVenda(10, B, M, T, S)), "basTesteCacheVBGuard:32")
    Call Verificar((B = 2), "basTesteCacheVBGuard:33")
    Call Verificar((DecisaoVerVenda(9, B, M, T, S)), "basTesteCacheVBGuard:34")
    Call Verificar((S = &H76C And B = 0), "basTesteCacheVBGuard:35")
End Sub


' SOURCE: 05_TESTES/basTesteCalcValores.bas @ 3be6d76e0c397c60524578c4d0b1bdef50340ffe

' Testes offline, sem ADO, OCX, rede ou banco.
' Valores de entrada sinteticos; teste VB6 criado, ainda nao executado.
Public Sub TestarOitoCalcValores()
    Dim R As ResultadoCalcValoresReconstruido

    CalcPadraoOLD CCur(100), CCur(10), R
    Call Verificar((R.Vl_Meta = CCur(10)), "basTesteCalcValores:10")
    Call Verificar((R.Vl_IR = CCur(22.5)), "basTesteCalcValores:11")
    Call Verificar((R.Vl_ReceitaBruta = CCur(8)), "basTesteCalcValores:12")
    Call Verificar((R.Vl_Clube = CCur(7)), "basTesteCalcValores:13")
    Call Verificar((R.Vl_Linha = CCur(10.5)), "basTesteCalcValores:14")
    Call Verificar((R.Vl_Bingo = CCur(39.375)), "basTesteCalcValores:15")
    Call Verificar((R.Vl_Acumulado = CCur(12.625)), "basTesteCalcValores:16")

    CalcPadraoComIR CCur(100), CCur(10), R
    Call Verificar((R.Vl_IR = CCur(15)), "basTesteCalcValores:19")
    Call Verificar((R.Vl_Meta = CCur(3.5)), "basTesteCalcValores:20")
    Call Verificar((R.Vl_Clube = CCur(2.45)), "basTesteCalcValores:21")
    Call Verificar((R.Vl_ReceitaBruta = CCur(100)), "basTesteCalcValores:22")
    Call Verificar((R.Vl_Linha = CCur(11)), "basTesteCalcValores:23")
    Call Verificar((R.Vl_Bingo = CCur(38.5)), "basTesteCalcValores:24")
    Call Verificar((R.Vl_Acumulado = CCur(10.5)), "basTesteCalcValores:25")

    CalcPadraoSemIR CCur(100), CCur(10), R
    Call Verificar((R.Vl_IR = CCur(0)), "basTesteCalcValores:28")
    Call Verificar((R.Vl_Meta = CCur(3.5)), "basTesteCalcValores:29")
    Call Verificar((R.Vl_Clube = CCur(2.45)), "basTesteCalcValores:30")
    Call Verificar((R.Vl_ReceitaBruta = CCur(100)), "basTesteCalcValores:31")
    Call Verificar((R.Vl_Linha = CCur(13)), "basTesteCalcValores:32")
    Call Verificar((R.Vl_Bingo = CCur(51.35)), "basTesteCalcValores:33")
    Call Verificar((R.Vl_Acumulado = CCur(10.65)), "basTesteCalcValores:34")

    CalcPadraoSemIRAntigo CCur(100), CCur(10), R
    Call Verificar((R.Vl_IR = CCur(0)), "basTesteCalcValores:37")
    Call Verificar((R.Vl_Meta = CCur(0)), "basTesteCalcValores:38")
    Call Verificar((R.Vl_Clube = CCur(0)), "basTesteCalcValores:39")
    Call Verificar((R.Vl_ReceitaBruta = CCur(35)), "basTesteCalcValores:40")
    Call Verificar((R.Vl_Linha = CCur(13)), "basTesteCalcValores:41")
    Call Verificar((R.Vl_Bingo = CCur(48.75)), "basTesteCalcValores:42")
    Call Verificar((R.Vl_Acumulado = CCur(13.25)), "basTesteCalcValores:43")

    ' Os tres caminhos garantidos aplicam o piso configurado por Rodada_Config.
    CalcGarantido CCur(100), CCur(12), CCur(40), CCur(10), R
    Call Verificar((R.Vl_Linha = CCur(12)), "basTesteCalcValores:47")
    Call Verificar((R.Vl_Bingo = CCur(40)), "basTesteCalcValores:48")
    Call Verificar((R.Vl_Acumulado = CCur(12.625)), "basTesteCalcValores:49")

    CalcGarantidoComIR CCur(100), CCur(12), CCur(40), CCur(10), R
    Call Verificar((R.Vl_Linha = CCur(12)), "basTesteCalcValores:52")
    Call Verificar((R.Vl_Bingo = CCur(40)), "basTesteCalcValores:53")
    Call Verificar((R.Vl_Acumulado = CCur(10.5)), "basTesteCalcValores:54")

    CalcGarantidoSemIR CCur(100), CCur(12), CCur(40), CCur(10), R
    Call Verificar((R.Vl_Linha = CCur(13)), "basTesteCalcValores:57")
    Call Verificar((R.Vl_Bingo = CCur(51.35)), "basTesteCalcValores:58")
    Call Verificar((R.Vl_Acumulado = CCur(10.65)), "basTesteCalcValores:59")

    CalcGarantidoSemIRAntigo CCur(100), CCur(12), CCur(40), CCur(10), R
    Call Verificar((R.Vl_Linha = CCur(13)), "basTesteCalcValores:62")
    Call Verificar((R.Vl_Bingo = CCur(48.75)), "basTesteCalcValores:63")
    Call Verificar((R.Vl_Acumulado = CCur(13.25)), "basTesteCalcValores:64")
End Sub


' SOURCE: 05_TESTES/basTesteCicloMetadados.bas @ 074a6d1ece6edf7ad26e9d345b3cc84b1f858164

' Casos sinteticos, sem ADO, OCX, memoria nativa ou banco.
' Criados para futuro teste VB6; nao executados nesta revisao.
Public Sub TestarCicloMetadados()
    Dim E As EstadoCicloRecuperado, C As CampoFormularioRecuperado
    Dim I As Integer, A As Boolean, B As Boolean, D As Boolean
    Dim L As String, Jogador As Long, Qt As Integer
    For I = 0 To 25
        Call Verificar((CampoFormulario(I, C)), "basTesteCicloMetadados:11")
        Call Verificar((Len(C.Nome) > 0), "basTesteCicloMetadados:12")
    Next I
    Call Verificar((Not CampoFormulario(26, C)), "basTesteCicloMetadados:14")
    Call Verificar((CampoFormulario(0, C)), "basTesteCicloMetadados:15")
    Call Verificar((C.Nome = "Fl_AguardandoInicio" And C.Offset = &H34), "basTesteCicloMetadados:16")
    Call Verificar((C.TipoVariant = &H400B), "basTesteCicloMetadados:17")
    Call Verificar((CampoFormulario(18, C)), "basTesteCicloMetadados:18")
    Call Verificar((C.Offset = &H84 And C.TipoVariant = &H6008), "basTesteCicloMetadados:19")
    Call Verificar((CampoFormulario(25, C)), "basTesteCicloMetadados:20")
    Call Verificar((C.Offset = &HB4 And C.TipoVariant = &H4009), "basTesteCicloMetadados:21")
    Call Verificar((ConfirmacaoInterrupcao(vbYes)), "basTesteCicloMetadados:22")
    Call Verificar((Not ConfirmacaoInterrupcao(vbNo)), "basTesteCicloMetadados:23")
    Call Verificar((ConfirmacaoInterrupcao(vbNo, False)), "basTesteCicloMetadados:24")
    E.Fl_RodadaEmAndamento = True
    E.Fl_SorteioEmAndamento = True
    EstadoPause E, A, B, L
    Call Verificar((E.Fl_Pausa And Not A And B), "basTesteCicloMetadados:28")
    Call Verificar((EstadoPlayRodadaAtiva(E, A, B, D)), "basTesteCicloMetadados:29")
    Call Verificar((Not E.Fl_Pausa And A And Not B And D), "basTesteCicloMetadados:30")
    EstadoAposInterrupcao E
    Call Verificar((E.Fl_AguardandoInicio And Not E.Fl_RodadaEmAndamento And Not E.Fl_SorteioEmAndamento), "basTesteCicloMetadados:32")
    Call Verificar((Not EstadoPlayRodadaAtiva(E, A, B, D)), "basTesteCicloMetadados:33")
    Call Verificar((ProgramacaoVazia(True, True)), "basTesteCicloMetadados:34")
    Call Verificar((Not ProgramacaoVazia(False, True)), "basTesteCicloMetadados:35")
    Call Verificar((Not EstadoAntesSlot75C(vbNo, E)), "basTesteCicloMetadados:36")
    Call Verificar((EstadoAntesSlot75C(vbYes, E)), "basTesteCicloMetadados:37")
    Call Verificar((E.Fl_PrimeiraRodada), "basTesteCicloMetadados:38")
    Call Verificar((TipoNoRamoAcumulado(2) And TipoNoRamoAcumulado(3)), "basTesteCicloMetadados:39")
    Call Verificar((Not TipoNoRamoAcumulado(4)), "basTesteCicloMetadados:40")
    ConverterCamposPreReserva CLng(1), CInt(2), Jogador, Qt
    Call Verificar((Jogador = 1 And Qt = 2), "basTesteCicloMetadados:42")
End Sub


' SOURCE: 05_TESTES/basTesteEventosVisuais.bas @ c65e332a4c3b0ddeb3f5d4191ec8191f15842c9d

' Casos de regressao para projeto VB6 de teste, ainda nao executados.
' Somente escalares e strings sinteticas; sem ADO ou controles reais.
Public Sub TestarEventosVisuaisRecuperados()
    Dim D As Date, Relogio As Date, Id As String, Mascara As Integer
    Dim Numeros() As String, L As String, Qt As Integer, Texto As String
    Dim V As Variant, VData As Variant
    Relogio = DateSerial(2026, 12, 13) + TimeSerial(10, 0, 0)
    D = Relogio
    Call Verificar((PermiteAlterarProgramacao(0, 0)), "basTesteEventosVisuais:12")
    Call Verificar((Not PermiteAlterarProgramacao(-1, 0)), "basTesteEventosVisuais:13")
    Call Verificar((PermiteAlterarProgramacao(-1, -1)), "basTesteEventosVisuais:14")
    Call Verificar((Not SelecionarDataAlterada(-1, 0, CStr(Relogio), D)), "basTesteEventosVisuais:15")
    Call Verificar((Not SelecionarDataAlterada(0, 0, CStr(Relogio), D)), "basTesteEventosVisuais:16")
    Call Verificar((DataAposRecarregarProgramacao(0, 0, " ", Relogio, D)), "basTesteEventosVisuais:17")
    Call Verificar((D = Relogio), "basTesteEventosVisuais:18")
    Call Verificar((SelecionarDataAlterada(0, 0, CStr(DateAdd("n", 5, Relogio)), D)), "basTesteEventosVisuais:19")
    Call Verificar((DiferencaMinutosHorario(Relogio, D) = 5), "basTesteEventosVisuais:20")
    ValoresComandoData 42, D, V, VData
    Call Verificar((VarType(V) = vbLong And V = 42), "basTesteEventosVisuais:22")
    Call Verificar((VarType(VData) = vbDate And VData = D), "basTesteEventosVisuais:23")
    Call Verificar((LegendaContadorVenda(17) = "00017"), "basTesteEventosVisuais:24")
    Call Verificar((LegendaValorVenda(1.5) = "R$ " & Format$(1.5, "#0.00")), "basTesteEventosVisuais:25")
    Call Verificar((ConsultaJogoVazia(True, True)), "basTesteEventosVisuais:26")
    Call Verificar((Not ConsultaJogoVazia(True, False)), "basTesteEventosVisuais:27")
    Call Verificar((Not ConsultaJogoVazia(False, True)), "basTesteEventosVisuais:28")
    Call Verificar((Not DecodificarBilheteVisual(" ", Id, Mascara, Numeros)), "basTesteEventosVisuais:29")
    Texto = "12345:" & "010203040506070809101112131415" & "0000000003"
    Call Verificar((DecodificarBilheteVisual(Texto, Id, Mascara, Numeros)), "basTesteEventosVisuais:31")
    Call Verificar((Id = "12345" And Mascara = 3), "basTesteEventosVisuais:32")
    Call Verificar((LBound(Numeros) = 0 And UBound(Numeros) = 15), "basTesteEventosVisuais:33")
    Call Verificar((Numeros(1) = "01" And Numeros(15) = "15"), "basTesteEventosVisuais:34")
    Call Verificar((ConsultaJogadoresPendente(10, 3) = 0), "basTesteEventosVisuais:35")
    Call Verificar((ConsultaJogadoresPendente(10, 4) = 1), "basTesteEventosVisuais:36")
    Call Verificar((ConsultaJogadoresPendente(11, 13) = 0), "basTesteEventosVisuais:37")
    Call Verificar((ConsultaJogadoresPendente(11, 14) = 2), "basTesteEventosVisuais:38")
    Call Verificar((ConsultaJogadoresPendente(12, 90) = 0), "basTesteEventosVisuais:39")
    Call Verificar((LegendaJogadoresPendente(1, 2, Qt, L)), "basTesteEventosVisuais:40")
    Call Verificar((Qt = 2 And L = "2 para bater a Linha"), "basTesteEventosVisuais:41")
    Call Verificar((Not LegendaJogadoresPendente(2, 0, Qt, L)), "basTesteEventosVisuais:42")
    Call Verificar((Qt = 0), "basTesteEventosVisuais:43")
End Sub


' SOURCE: 05_TESTES/basTesteFinalizacao.bas @ 6b09ae2f926fbb8b1e5bc93ac74db3614a8cac2c

' Testes puros de montagem de SQL; nao executam comandos.
Public Sub TestarMontagemFinalizacao()
    Call Verificar((MontarSqlAtualizaPremios(CCur(12.5), 42) = "UPDATE Jogador SET Premios = Premios + 12.50 WHERE Cd_Jogador = 42"), "basTesteFinalizacao:6")
    Call Verificar((InStr(1, DescricaoConsultaGanhadores(42), "FROM GanhadoresRodada Gan LEFT JOIN Jogador Jog", vbTextCompare) > 0), "basTesteFinalizacao:8")
    Call Verificar((InStr(1, DescricaoConsultaGanhadores(42), "CadFranquia.EMail_FromName", vbTextCompare) > 0), "basTesteFinalizacao:10")
    Call Verificar((Right$(DescricaoConsultaGanhadores(42), 24) = "WHERE Gan.ID_Rodada = 42"), "basTesteFinalizacao:12")
    Call Verificar((InStr(1, ContratoFilaEmailGanhadores(42), "Parameters(""ID_Rodada"").Value = 42", vbTextCompare) > 0), "basTesteFinalizacao:13")
End Sub


' SOURCE: 05_TESTES/basTesteProgramacaoAuxiliares.bas @ d60d77394945140c9be636ea8a1d85d780fc420b

' Casos sinteticos, sem SQL, registro, OCX ou dados de producao.
' Testes VB6 criados, nao executados.
Public Sub TestarProgramacaoAuxiliares()
    Dim A As Date, B As Date, Qt As Integer, Inconsistente As Integer
    Dim O As Variant, V As Variant, C As Variant
    Dim ISG As Boolean, Grade As Boolean, F0 As Boolean, F1 As Boolean
    A = DateSerial(2026, 12, 13) + TimeSerial(8, 0, 0)
    B = DateAdd("s", 419, A)
    Call Verificar((ClassificarIntervaloProgramacao(A, B, Inconsistente)), "basTesteProgramacaoAuxiliares:12")
    Call Verificar((Inconsistente = -1), "basTesteProgramacaoAuxiliares:13")
    B = DateAdd("s", 420, A)
    Call Verificar((ClassificarIntervaloProgramacao(A, B, Inconsistente)), "basTesteProgramacaoAuxiliares:15")
    Call Verificar((Inconsistente = 0), "basTesteProgramacaoAuxiliares:16")
    Inconsistente = 8
    Call Verificar((Not ClassificarIntervaloProgramacao(CDate(Empty), A, Inconsistente)), "basTesteProgramacaoAuxiliares:18")
    Call Verificar((Inconsistente = 8), "basTesteProgramacaoAuxiliares:19")
    Call Verificar((ClassificarBolaMaxima("14") = -1), "basTesteProgramacaoAuxiliares:20")
    Call Verificar((ClassificarBolaMaxima("15") = 0), "basTesteProgramacaoAuxiliares:21")
    Call Verificar((ClassificarBolaMaxima("90") = 0), "basTesteProgramacaoAuxiliares:22")
    Call Verificar((ClassificarBolaMaxima("91") = 1), "basTesteProgramacaoAuxiliares:23")
    Call Verificar((ClassificarBolaMaxima("15xyz") = 0), "basTesteProgramacaoAuxiliares:24")
    Qt = 3
    Call Verificar((ContadorAposDelete(Qt) = "2 Rodadas"), "basTesteProgramacaoAuxiliares:26")
    Call Verificar((ContadorAposDelete(Qt) = "1 Rodada"), "basTesteProgramacaoAuxiliares:27")
    Call Verificar((ContadorAposDelete(Qt) = ""), "basTesteProgramacaoAuxiliares:28")
    Call Verificar((ContadorAposDelete(Qt) = "-1 Rodada"), "basTesteProgramacaoAuxiliares:29")
    Call Verificar((Not ConfirmaApagarProgramacao(vbNo, A, B)), "basTesteProgramacaoAuxiliares:30")
    Call Verificar((ConfirmaApagarProgramacao(vbYes, A, B)), "basTesteProgramacaoAuxiliares:31")
    Call Verificar((AbreSomenteEsquema(A) And AbreSomenteEsquema(B)), "basTesteProgramacaoAuxiliares:32")
    ContratoHabilitar True, O, V
    Call Verificar((UBound(O) = 21 And UBound(V) = 21), "basTesteProgramacaoAuxiliares:34")
    Call Verificar((Not V(0) And Not V(3) And V(4) And V(21)), "basTesteProgramacaoAuxiliares:35")
    ContratoHabilitar False, O, V
    Call Verificar((V(0) And V(3) And Not V(4) And Not V(21)), "basTesteProgramacaoAuxiliares:37")
    C = CamposNativosProgramacao()
    Call Verificar((UBound(C) = 3), "basTesteProgramacaoAuxiliares:39")
    Call Verificar((C(2)(0) = "Qt_Rodada" And C(2)(1) = &H3A), "basTesteProgramacaoAuxiliares:40")
    C = ChavesProgramacaoUnload()
    Call Verificar((UBound(C) = 7), "basTesteProgramacaoAuxiliares:42")
    ClassificarTagSQL "isgdata;tdbgrid;F=1", ISG, Grade, F0, F1
    Call Verificar((ISG And Grade And Not F0 And F1), "basTesteProgramacaoAuxiliares:44")
    Call Verificar((TextoVersao(1, 2, 3) = "1.2.3"), "basTesteProgramacaoAuxiliares:45")
    Call Verificar((VersoesTextuaisIguais("1.2.3", "1.2.3")), "basTesteProgramacaoAuxiliares:46")
    Call Verificar((Not VersoesTextuaisIguais("1.2.3", "1.2.4")), "basTesteProgramacaoAuxiliares:47")
    Call Verificar((HexTextoASCIIRecuperado("A" & Chr$(10)) = "410A"), "basTesteProgramacaoAuxiliares:48")
    Call Verificar((HexTextoASCIIRecuperado("") = ""), "basTesteProgramacaoAuxiliares:49")
End Sub


' SOURCE: 05_TESTES/basTesteReconstrucao.bas @ 8d0ff89fc337fdda899caa69dbfccac88b511468

' Executar somente em projeto de teste VB6 isolado.
' Nenhum acesso a ADO, rede, banco, arquivos ou sorteio real.
Public Sub TestarCaminhosRecuperados()
    Dim A As Integer
    Dim B As Integer
    Dim Desabilitar As Boolean
    Dim V As Variant
    Dim Data As Date
    Data = DateSerial(2026, 12, 13)
    Call Verificar((TextoContagemInicio(Data, DateAdd("s", 65, Data)) = "01:05"), "basTesteReconstrucao:13")
    Call Verificar((SlotCalcValores(2) = &H784), "basTesteReconstrucao:14")
    Call Verificar((SlotCalcValores(3) = &H794), "basTesteReconstrucao:15")
    Call Verificar((SlotCalcValores(4) = &H794), "basTesteReconstrucao:16")
    Call Verificar((SlotCalcValores(1) = 0), "basTesteReconstrucao:17")
    B = -1
    Call Verificar((ClassificarTick(90, 1, Desabilitar, B) = TickSemAcao), "basTesteReconstrucao:19")
    Call Verificar((Desabilitar And B = 0), "basTesteReconstrucao:20")
    Call Verificar((ClassificarTick(90, 0, Desabilitar, B) = TickFinalizar), "basTesteReconstrucao:21")
    Call Verificar((ClassificarTick(89, 0, Desabilitar, B) = TickConsumir), "basTesteReconstrucao:22")
    Call Verificar((DeveChamarSpNovaRodada(0, True)), "basTesteReconstrucao:23")
    Call Verificar((Not DeveChamarSpNovaRodada(0, False)), "basTesteReconstrucao:24")
    Call Verificar((Not DeveChamarSpNovaRodada(1, True)), "basTesteReconstrucao:25")
    A = Asc(".")
    TxtVlCartelaKeyPress A
    Call Verificar((A = Asc(",")), "basTesteReconstrucao:28")
    Call Verificar((RetornoStatusRodada(Null) = -1), "basTesteReconstrucao:29")
    Call Verificar((RetornoStatusRodada(4) = 4), "basTesteReconstrucao:30")
    Call Verificar((FSQLRecuperado("O'Brien", "", Null, 15) = "'O''Brien',Null,Null,15"), "basTesteReconstrucao:31")
    Call Verificar((FSQLRecuperado(Data) = "'2026-12-13'"), "basTesteReconstrucao:32")
    Call Verificar((FSQLRecuperado(CDate(Data + TimeSerial(12, 34, 56))) = "'2026-12-13 12:34:56'"), "basTesteReconstrucao:33")
    Call Verificar((FormataDataRecuperada(Data) = Format(Data, "mm/dd/yyyy")), "basTesteReconstrucao:34")
    Call Verificar((FormataDataRecuperada(Data + TimeSerial(12, 34, 56)) = Format(Data + TimeSerial(12, 34, 56), "mm/dd/yyyy hh:mm:ss")), "basTesteReconstrucao:35")
    V = EstadoInicialAmbiente()
    Call Verificar((IsArray(V)), "basTesteReconstrucao:37")
    Call Verificar((LBound(V) = 0 And UBound(V) = 0), "basTesteReconstrucao:38")
    Call Verificar((VarType(V(0)) = vbString And V(0) = "Empty"), "basTesteReconstrucao:39")
End Sub


Public Sub TestarEstadoRelogioMock()
    Dim E As EstadoFormularioRecuperado
    Dim TimerMock As clsControleMock, TextoMock As clsControleMock
    Dim D As Date, NumeroErro As Long
    E.F36 = -1: E.F38 = -1: E.F6C = -1: E.Cd74 = 7
    EstadoFormLoad E
    Call Verificar((E.F34 = -1 And E.F3A = -1), "estado:load-flags")
    Call Verificar((E.F36 = 0 And E.F38 = 0 And E.F6C = 0 And E.Cd74 = 0), "estado:load-reset")
    Call Verificar((RequerSincronizarRelogio(E)), "estado:sync")
    E.F34 = 0: E.F36 = -1
    Call Verificar((RequerSlot740(E)), "estado:slot740")
    E.F38 = -1
    Call Verificar((Not RequerSlot740(E)), "estado:slot740-exclusive")
    Call Verificar((RequerVerificarPausa(E, TimeSerial(0, 0, 30))), "estado:pause-30")
    Call Verificar((Not RequerVerificarPausa(E, TimeSerial(0, 0, 31))), "estado:pause-31")
    EstadoPosFinalizacao E
    Call Verificar((E.F36 = 0 And E.F38 = 0), "estado:final")
    Set TimerMock = New clsControleMock
    Set TextoMock = New clsControleMock
    D = DateSerial(2026, 12, 13) + TimeSerial(23, 59, 59)
    LimparTraceMock
    RelogioTick D, TimerMock, TextoMock
    Call Verificar((D = DateSerial(2026, 12, 14)), "relogio:midnight")
    Call Verificar((TraceMock() = "Enabled=False|Text=00:00:00|Enabled=True|"), "relogio:order")
    Call Verificar((TimerMock.Enabled), "relogio:enabled")
    TextoMock.FalharTexto = True
    LimparTraceMock
    On Error Resume Next
    RelogioTick D, TimerMock, TextoMock
    NumeroErro = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((NumeroErro = 5), "relogio:mock-error")
    Call Verificar((Not TimerMock.Enabled), "relogio:adapter-no-handler")
    Call Verificar((D = DateSerial(2026, 12, 14) + TimeSerial(0, 0, 1)), "relogio:partial-effect")
End Sub
