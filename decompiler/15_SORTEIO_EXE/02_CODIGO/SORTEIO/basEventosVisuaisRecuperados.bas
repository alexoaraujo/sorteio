Attribute VB_Name = "basEventosVisuaisRecuperados"
Option Explicit

' Recortes de caminhos normais, exclusivamente dados sinteticos e mocks.
' Sem sorteio, persistencia, conexao real ou alteracao do formulario original.
' Offsets e nomes abaixo sao rotulos de analise, nao layout binario.

' 004B1690 / 004B3B00. O cmdDt ainda faz put DISPID &H8001000D
' em Me+408 antes do gate; esse efeito de interface fica fora deste helper.
Public Function PermiteAlterarProgramacao(ByVal F36 As Integer, ByVal F38 As Integer) As Boolean
    PermiteAlterarProgramacao = (F36 = 0 Or F38 <> 0)
End Function

' cmdDt_Click: 004B17D3/004B17D9, 004B182C, 004B1884.
' True significa seguir com o slot +7C0, legenda e comando +A4.
Public Function SelecionarDataAlterada(ByVal F36 As Integer, ByVal F38 As Integer, _
    ByVal TextoCombo As String, ByRef D44 As Date) As Boolean
    Dim D As Date
    If Not PermiteAlterarProgramacao(F36, F38) Then Exit Function
    D = CDate(TextoCombo)
    If D = D44 Then Exit Function
    D44 = D
    SelecionarDataAlterada = True
End Function

' cmdProgramacao_Click: 004B3B93 recarrega RS; +3A0/DISPID 3F1 e 2E.
' O texto fornecido aqui ja e o retornado apos essa selecao.
' 004B3CF9 testa Trim <> ""; 004B3D83 ou 004B3DB3/3DBC grava Date.
Public Function DataAposRecarregarProgramacao(ByVal F36 As Integer, _
    ByVal F38 As Integer, ByVal TextoCombo As String, ByVal RelogioGlobal As Date, _
    ByRef D44 As Date) As Boolean
    If Not PermiteAlterarProgramacao(F36, F38) Then Exit Function
    If Trim$(TextoCombo) <> vbNullString Then
        D44 = CDate(TextoCombo)
    Else
        D44 = RelogioGlobal
    End If
    DataAposRecarregarProgramacao = True
End Function

Public Function LegendaProximaData(ByVal D44 As Date) As String
    LegendaProximaData = "Pr" & ChrW(243) & "x " & Format$(D44, "dd/mm - hh:mm:ss")
End Function

' 004B1BB2 / 004B1D5E e 004B40CF / 004B427B.
' Representacao dos argumentos, nao executa Command.Execute.
Public Sub ValoresComandoData(ByVal ID70 As Long, ByVal D44 As Date, _
    ByRef IDParametro As Variant, ByRef DataParametro As Variant)
    IDParametro = ID70
    DataParametro = D44
End Sub

' 004BCDF0: parte final de LimpaTela, com interfaces proprias confirmadas
' pela TypeLib. Os 15 setters Caption vazios e demais controles anteriores
' estao catalogados no relatorio; nao presumir nome para cada accessor.
Public Sub LimpaControlesProprios(ByVal BilheteMock As Object, ByVal PainelMock As Object)
    BilheteMock.Inicializa ' 004BDD2F, DISPID 60030009
    PainelMock.CorSorteada = &HFFFFFF ' 004BDDA9, DISPID 68030002
    PainelMock.CorUltimaSorteada = &HFFFFFF ' 004BDDF3, DISPID 68030001
    PainelMock.CorNaoSorteada = &HC0C0C0 ' 004BDE3D, DISPID 68030000
    PainelMock.ZeraPainel ' 004BDE58, DISPID 60030006
End Sub

' 004BF5E0: cinco campos de moeda com a mesma mascara; quatro
' contadores recebem StrZero(valor, 5). Sem consultar DataEnvironment.
Public Function LegendaValorVenda(ByVal Valor As Variant) As String
    LegendaValorVenda = "R$ " & Format$(Valor, "#0.00")
End Function
Public Function LegendaContadorVenda(ByVal Valor As Variant) As String
    LegendaContadorVenda = CStr(Format(Valor, String$(5, "0")))
End Function

' 004CE2B0: gate BOF AND EOF (004CE663), nao uma verificacao OR.
' A rotina completa tambem altera o estado e o banco; nao reproduzido.
Public Function ConsultaJogoVazia(ByVal BOFValor As Boolean, ByVal EOFValor As Boolean) As Boolean
    ConsultaJogoVazia = (BOFValor And EOFValor)
End Function

' 004CF553: Cd_Jogada convertido a Long e armazenado em +7C.
Public Sub EstadoJogoAtual(ByVal CodigoJogada As Variant, ByRef Status7C As Long)
    Status7C = CLng(CodigoJogada)
End Sub

' 004D38A0: argumentos originais sao BSTR ByRef. Nao interpretar os
' quinze pares como uma regra de premio; apenas dados para exibicao.
' O SAFEARRAY nativo e indexado de 0 a 15, com posicao 0 nao preenchida.
Public Function DecodificarBilheteVisual(ByVal Texto As String, _
    ByRef Identificador As String, ByRef Mascara As Integer, _
    ByRef Numeros() As String) As Boolean
    Dim Corpo As String, i As Integer
    If Trim$(Texto) = vbNullString Then Exit Function ' 004D394F
    Corpo = Mid$(Texto, 7, Len(Texto) - 10) ' 004D3987 / 004D39BE
    Mascara = CInt(Right$(Texto, 10)) ' 004D3A13 / 004D3A1D
    ReDim Numeros(0 To 15)
    For i = 1 To 15
        Numeros(i) = CStr(Format(Mid$(Corpo, 1 + (i - 1) * 2, 2), "00"))
    Next i ' 004D3AE1 / 004D3B37
    Identificador = Mid$(Texto, 1, 5) ' 004D3BF0
    DecodificarBilheteVisual = True
    ' 004D3C99: Bilhete.NumerosCartela(Numeros, Mascara, Identificador).
End Function

' 004D4230: selecao da consulta por status e contador; sem executar SQL.
' Valores 0/1/2 sao convencoes deste adaptador, nao enums do PE.
Public Function ConsultaJogadoresPendente(ByVal Status7C As Long, ByVal Contador9C As Integer) As Integer
    If Status7C = 10 And Contador9C >= 4 Then
        ConsultaJogadoresPendente = 1 ' QtJogadoresLinha
    ElseIf Status7C = 11 And Contador9C >= 14 Then
        ConsultaJogadoresPendente = 2 ' QtJogadoresBingo
    End If
End Function

' 004D4588 / 004D4A28: copyback a global I2 antes do teste > 0.
' False indica chamar slot +1C8 do label, nao apagar Caption.
Public Function LegendaJogadoresPendente(ByVal TipoConsulta As Integer, _
    ByVal Valor As Variant, ByRef GlobalI2 As Integer, ByRef Legenda As String) As Boolean
    GlobalI2 = CInt(Valor)
    If GlobalI2 <= 0 Then Exit Function
    Select Case TipoConsulta
        Case 1: Legenda = CStr(GlobalI2) & " para bater a Linha"
        Case 2: Legenda = CStr(GlobalI2) & " para bater o Bingo"
        Case Else: Err.Raise 5
    End Select
    LegendaJogadoresPendente = True
End Function

' 004D64C0: DateDiff n em dois pontos, com nova leitura do servidor.
' Somente o valor escalar; a direcao do predicado COM e os efeitos de
' persistencia devem ser confirmados antes de integrar o evento.
Public Function DiferencaMinutosHorario(ByVal DataServidor As Date, ByVal D44 As Date) As Long
    DiferencaMinutosHorario = DateDiff("n", DataServidor, D44)
End Function

' AchaJogoRodadaAtual: logical values only, not native VARIANT layout.
Public Function JogoArgumentoID(ByRef IDRodada As Long) As Variant
    JogoArgumentoID = IDRodada
End Function
Public Function JogoArgumentoCodigo(ByVal ValorCampo As Variant) As Variant
    JogoArgumentoCodigo = CLng(ValorCampo)
End Function
Public Function JogoRetornoNormal(ByVal Sucesso As Boolean) As Variant
    JogoRetornoNormal = Sucesso
End Function
Public Function JogoArgumentoVT(ByVal CallVA As Long, ByVal Posicao As Integer) As Long
    JogoArgumentoVT = -1
    Select Case CallVA
        Case &H4CE535
            If Posicao = 1 Then JogoArgumentoVT = &H4003
        Case &H4CEBB6
            If Posicao = 1 Then JogoArgumentoVT = &H4003
            If Posicao = 2 Then JogoArgumentoVT = &H3
        Case &H4CF383
            If Posicao = 1 Then JogoArgumentoVT = &H3
    End Select
End Function

' Numeric normal-path projection only; no VARIANT coercion/Null inference.
Public Function JogoCodigo255(ByVal Codigo As Integer) As Boolean
    JogoCodigo255 = (Codigo = 255)
End Function
Public Function JogoCadastroNaoVazio(ByVal BOFValor As Boolean, ByVal EOFValor As Boolean) As Boolean
    JogoCadastroNaoVazio = Not (BOFValor And EOFValor)
End Function
Public Function JogoLegendaSemCadastro() As String
    JogoLegendaSemCadastro = "Sem Jogo"
End Function
' 004CE92D: logical arguments only; no SQL/COM call.
Public Sub JogoArgumentosStatus(ByVal CodigoCampo As Variant, ByVal IDRodada As Long, _
    ByRef StatusRodada As Integer, ByRef FlInterrompida As Boolean, ByRef IDParametro As Long)
    StatusRodada = CInt(CodigoCampo)
    FlInterrompida = False
    IDParametro = IDRodada
End Sub

' Raw state-table lookup: index 1..83, not a Resume implementation.
Public Function JogoEnderecoEstado(ByVal Indice As Integer) As Long
    Select Case Indice
        Case 1: JogoEnderecoEstado = &H004CE2FA
        Case 2: JogoEnderecoEstado = &H004CE30A
        Case 3, 4: JogoEnderecoEstado = &H004CE319
        Case 5, 6: JogoEnderecoEstado = &H004CE365
        Case 7: JogoEnderecoEstado = &H004CE437
        Case 8, 9, 10: JogoEnderecoEstado = &H004CE4DE
        Case 11, 12: JogoEnderecoEstado = &H004CE53E
        Case 13, 14: JogoEnderecoEstado = &H004CE6AD
        Case 15, 16: JogoEnderecoEstado = &H004CE6BA
        Case 17, 18: JogoEnderecoEstado = &H004CE6C7
        Case 19, 20: JogoEnderecoEstado = &H004CE76C
        Case 21, 22, 23, 24: JogoEnderecoEstado = &H004CE771
        Case 25, 26: JogoEnderecoEstado = &H004CE95C
        Case 27, 28: JogoEnderecoEstado = &H004CEBE9
        Case 29, 30: JogoEnderecoEstado = &H004CEDDE
        Case 31, 32: JogoEnderecoEstado = &H004CEDEB
        Case 33, 34: JogoEnderecoEstado = &H004CEDF8
        Case 35, 36: JogoEnderecoEstado = &H004CF011
        Case 37, 38: JogoEnderecoEstado = &H004CF01E
        Case 39, 40, 41, 42: JogoEnderecoEstado = &H004CF023
        Case 43: JogoEnderecoEstado = &H004CF0F5
        Case 44, 45, 46: JogoEnderecoEstado = &H004CF19C
        Case 47, 48: JogoEnderecoEstado = &H004CF3B6
        Case 49, 50: JogoEnderecoEstado = &H004CF580
        Case 51, 52: JogoEnderecoEstado = &H004CF6F2
        Case 53, 54: JogoEnderecoEstado = &H004CF90B
        Case 55, 56: JogoEnderecoEstado = &H004CF990
        Case 57, 58: JogoEnderecoEstado = &H004CF995
        Case 59, 60, 61, 62: JogoEnderecoEstado = &H004CFA1A
        Case 63, 64: JogoEnderecoEstado = &H004CFA30
        Case 65, 66: JogoEnderecoEstado = &H004CFA5A
        Case 67, 68, 69, 70: JogoEnderecoEstado = &H004CFA5C
        Case 71, 72, 73: JogoEnderecoEstado = &H004CFA86
        Case 74, 75: JogoEnderecoEstado = &H004CFA8B
        Case 76: JogoEnderecoEstado = &H004CFB08
        Case 77: JogoEnderecoEstado = &H004CFB0D
        Case 78: JogoEnderecoEstado = &H004CFC6F
        Case 79: JogoEnderecoEstado = &H004CFC71
        Case 80: JogoEnderecoEstado = &H004CFC80
        Case 81: JogoEnderecoEstado = &H004CFC82
        Case 82, 83: JogoEnderecoEstado = &H004CFC91
    End Select
End Function

' Only the three recovered normal-path gates, conditional on successful
' prior COM calls. Returns destination VA, not a business status.
Public Function JogoDestinoPredicado(ByVal Site As Long, ByVal Condicao As Boolean) As Long
    Select Case Site
        Case &H4CE6A7 ' BOF And EOF
            If Condicao Then JogoDestinoPredicado = &H4CE6AD Else JogoDestinoPredicado = &H4CE771
        Case &H4CEDD8 ' Cd_Jogada = 255
            If Condicao Then JogoDestinoPredicado = &H4CEDDE Else JogoDestinoPredicado = &H4CF023
        Case &H4CF6EC ' Not (BOF And EOF)
            If Condicao Then JogoDestinoPredicado = &H4CF6F2 Else JogoDestinoPredicado = &H4CF995
    End Select
End Function

' 004CE403 / 004CF0C1: compare the full ADO State Long to zero.
Public Function JogoRecordsetPrecisaFechar(ByVal Estado As Long) As Boolean
    JogoRecordsetPrecisaFechar = (Estado <> 0)
End Function

' Auxiliary WORD indexed alongside native state addresses; raw metadata.
' -1 means invalid index, not a native line value.
Public Function JogoEstadoAuxWord(ByVal Indice As Integer) As Long
    JogoEstadoAuxWord = -1
    Select Case Indice
        Case 1, 2: JogoEstadoAuxWord = 104
        Case 3, 4, 5, 6: JogoEstadoAuxWord = 105
        Case 7, 8: JogoEstadoAuxWord = 106
        Case 9, 10: JogoEstadoAuxWord = 108
        Case 11, 12: JogoEstadoAuxWord = 109
        Case 13, 14: JogoEstadoAuxWord = 110
        Case 15, 16: JogoEstadoAuxWord = 111
        Case 17, 18: JogoEstadoAuxWord = 113
        Case 19, 20: JogoEstadoAuxWord = 114
        Case 21, 22: JogoEstadoAuxWord = 118
        Case 23, 24: JogoEstadoAuxWord = 121
        Case 25, 26: JogoEstadoAuxWord = 124
        Case 27, 28: JogoEstadoAuxWord = 125
        Case 29, 30: JogoEstadoAuxWord = 126
        Case 31, 32: JogoEstadoAuxWord = 127
        Case 33, 34: JogoEstadoAuxWord = 128
        Case 35, 36: JogoEstadoAuxWord = 130
        Case 37, 38: JogoEstadoAuxWord = 131
        Case 39, 40, 41, 42: JogoEstadoAuxWord = 133
        Case 43, 44: JogoEstadoAuxWord = 134
        Case 45, 46: JogoEstadoAuxWord = 135
        Case 47, 48: JogoEstadoAuxWord = 136
        Case 49, 50: JogoEstadoAuxWord = 137
        Case 51, 52: JogoEstadoAuxWord = 138
        Case 53, 54: JogoEstadoAuxWord = 139
        Case 55, 56: JogoEstadoAuxWord = 140
        Case 57, 58: JogoEstadoAuxWord = 141
        Case 59, 60: JogoEstadoAuxWord = 142
        Case 61, 62: JogoEstadoAuxWord = 145
        Case 63, 64: JogoEstadoAuxWord = 146
        Case 65, 66: JogoEstadoAuxWord = 148
        Case 67, 68: JogoEstadoAuxWord = 149
        Case 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81: JogoEstadoAuxWord = 151
        Case 82, 83: JogoEstadoAuxWord = 0
    End Select
End Function

' rtcGetErl mapping from distributed runtime, not raw auxiliary slice.
Public Function JogoErlEstado(ByVal Indice As Integer) As Long
    JogoErlEstado = -1
    If Indice < 1 Or Indice > 83 Then Exit Function
    If Indice <= 2 Then
        JogoErlEstado = 0
    Else
        JogoErlEstado = JogoEstadoAuxWord(Indice - 2)
    End If
End Function

' Offline metadata lookup only; no execution or error resumption.
Public Function JogoDestinoResume(ByVal EstadoSalvo As Integer, ByVal Modo As Long) As Long
    If EstadoSalvo < 1 Or EstadoSalvo > 83 Then Exit Function
    Select Case Modo
        Case -2: JogoDestinoResume = JogoEnderecoEstado(EstadoSalvo)
        Case -1
            If EstadoSalvo < 83 Then JogoDestinoResume = JogoEnderecoEstado(EstadoSalvo + 1)
    End Select
End Function

' Normal-path visual projection on synthetic data, not an operational form.
' Descricao is a resolved scalar Field.Value; default-member dispatch itself,
' COM failures and DoEvents reentrancy are not emulated.
Public Function JogoProjecaoVisual(ByVal CaminhoVA As Long, ByVal Descricao As Variant, _
    ByRef LegendaStatus As String, ByRef LegendaArmado As String, _
    ByRef Trilha As String) As Variant
    Select Case CaminhoVA
        Case &H4CE6AD
            Trilha = "Beep|Beep|MsgBox"
            JogoProjecaoVisual = False
        Case &H4CEDDE
            LegendaStatus = JogoDescricaoCaption(Descricao)
            Trilha = "Beep|Beep|lblStatus.Caption|DoEvents"
            JogoProjecaoVisual = False
        Case &H4CF6F2
            LegendaStatus = JogoDescricaoCaption(Descricao)
            LegendaArmado = vbNullString
            Trilha = "lblStatus.Caption|lblQtArmado.Caption"
            JogoProjecaoVisual = True
        Case &H4CF995
            LegendaStatus = "Sem Jogo"
            Trilha = "lblStatus.Caption"
            JogoProjecaoVisual = True
        Case Else
            Err.Raise 5, "JogoProjecaoVisual"
    End Select
End Function

' Address metadata for the two independent description sources.
Public Function JogoDescricaoRecordset(ByVal SetterVA As Long) As Long
    Select Case SetterVA
        Case &H4CEF99: JogoDescricaoRecordset = &H583
        Case &H4CF893: JogoDescricaoRecordset = &H4E1
    End Select
End Function

' Integrated normal-path projection. Only typed in-memory fixtures; no ADO provider,
' SQL, real binder, form, or runtime handler calls. Open means fixture reset.
' Binder and designer command arguments are recorded, not sent to a database.
Public Function AchaJogoRodadaAtualMock(ByVal Rodada As clsAdoRecordsetMock, _
    ByVal Cadastro As clsAdoRecordsetMock, ByRef IDRodada As Long, _
    ByRef Estado7C As Long, ByRef LegendaStatus As String, _
    ByRef LegendaArmado As String) As Variant
    Dim Roteiro As Collection
    AchaJogoRodadaAtualMock = AchaJogoRodadaAtualRoteiroMock(Rodada, Cadastro, IDRodada, Estado7C, LegendaStatus, LegendaArmado, Roteiro)
End Function

' Scripted reacquisition: only synthetic recordsets, no SQL/provider refresh.
Public Function AchaJogoRodadaAtualRoteiroMock(ByVal Rodada As clsAdoRecordsetMock, _
    ByVal Cadastro As clsAdoRecordsetMock, ByRef IDRodada As Long, _
    ByRef Estado7C As Long, ByRef LegendaStatus As String, _
    ByRef LegendaArmado As String, ByVal Roteiro As Collection) As Variant
    Dim Codigo As Variant, CodigoI2 As Integer, CodigoI4 As Long
    Dim Flag As Boolean, IDParametro As Long, TrilhaVisual As String
    Dim R As clsAdoRecordsetMock, BOFR As Boolean, EOFR As Boolean
    RegistrarTraceMock "State.Rodada"
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CE383)
    If JogoRecordsetPrecisaFechar(R.State) Then
        RegistrarTraceMock "Close.Rodada"
        Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CE455)
        R.Close
    End If
    RegistrarTraceMock "04D6:" & CStr(IDRodada)
    Rodada.Open "fixture:04D6"
    RegistrarTraceMock "BOF_EOF.Rodada"
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CE55C)
    BOFR = R.BOF
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CE5EB)
    EOFR = R.EOF
    If ConsultaJogoVazia(BOFR, EOFR) Then
        AchaJogoRodadaAtualRoteiroMock = JogoProjecaoVisual(&H4CE6AD, "", LegendaStatus, LegendaArmado, TrilhaVisual)
        RegistrarTraceMock TrilhaVisual
        Exit Function
    End If
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CE78F)
    Codigo = R.Fields.Item("Cd_Jogada").Value
    JogoArgumentosStatus Codigo, IDRodada, CodigoI2, Flag, IDParametro
    RegistrarTraceMock "Binder:" & CStr(CodigoI2) & ":" & CStr(CLng(Flag)) & ":" & CStr(IDParametro)
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CE98D)
    CodigoI4 = CLng(R.Fields.Item("Cd_Jogada").Value)
    RegistrarTraceMock "04F1:" & CStr(IDRodada) & ":" & CStr(CodigoI4)
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CEC07)
    Codigo = R.Fields.Item("Cd_Jogada").Value
    RegistrarTraceMock "Eq255"
    If Codigo = 255 Then
        ' Scalar Value projection; the original resolves DISPID 0 on Field.
        Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CEE16)
        AchaJogoRodadaAtualRoteiroMock = JogoProjecaoVisual(&H4CEDDE, _
            R.Fields.Item("Descricao").Value, LegendaStatus, LegendaArmado, TrilhaVisual)
        RegistrarTraceMock TrilhaVisual
        Exit Function
    End If
    RegistrarTraceMock "State.Cadastro"
    Set R = JogoReobterRecordset(Cadastro, Roteiro, &H4CF041)
    If JogoRecordsetPrecisaFechar(R.State) Then
        RegistrarTraceMock "Close.Cadastro"
        Set R = JogoReobterRecordset(Cadastro, Roteiro, &H4CF113)
        R.Close
    End If
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CF1BA)
    CodigoI4 = CLng(R.Fields.Item("Cd_Jogada").Value)
    RegistrarTraceMock "04DC:" & CStr(CodigoI4)
    Cadastro.Open "fixture:04DC"
    Set R = JogoReobterRecordset(Rodada, Roteiro, &H4CF3D4)
    EstadoJogoAtual R.Fields.Item("Cd_Jogada").Value, Estado7C
    RegistrarTraceMock "Estado7C:" & CStr(Estado7C)
    RegistrarTraceMock "BOF_EOF.Cadastro"
    Set R = JogoReobterRecordset(Cadastro, Roteiro, &H4CF59E)
    BOFR = R.BOF
    Set R = JogoReobterRecordset(Cadastro, Roteiro, &H4CF62D)
    EOFR = R.EOF
    If JogoCadastroNaoVazio(BOFR, EOFR) Then
        Set R = JogoReobterRecordset(Cadastro, Roteiro, &H4CF710)
        AchaJogoRodadaAtualRoteiroMock = JogoProjecaoVisual(&H4CF6F2, _
            R.Fields.Item("Descricao").Value, LegendaStatus, LegendaArmado, TrilhaVisual)
    Else
        AchaJogoRodadaAtualRoteiroMock = JogoProjecaoVisual(&H4CF995, "", LegendaStatus, LegendaArmado, TrilhaVisual)
    End If
    RegistrarTraceMock TrilhaVisual
End Function

' Two separate language-level stages for a scalar Field.Value fixture.
' Not a declaration or direct call of the DLL exports; native ABI and
' object identity/default-member dispatch are outside this mock.
Public Function JogoDescricaoLeftVar(ByVal Valor As Variant) As Variant
    JogoDescricaoLeftVar = Left(Valor, 10)
End Function

Public Function JogoDescricaoCaption(ByVal Valor As Variant) As String
    JogoDescricaoCaption = CStr(JogoDescricaoLeftVar(Valor))
End Function

' Optional fixture overrides keyed by "VA" & Hex$(getter VA).
' Missing key uses base fixture; no inference about provider identity.
Public Function JogoReobterRecordset(ByVal Padrao As clsAdoRecordsetMock, _
    ByVal Roteiro As Collection, ByVal Site As Long) As clsAdoRecordsetMock
    Dim Numero As Long, Fonte As String, Descricao As String
    Set JogoReobterRecordset = Padrao
    If Roteiro Is Nothing Then Exit Function
    On Error GoTo Ausente
    Set JogoReobterRecordset = Roteiro.Item("VA" & Hex$(Site))
    Exit Function
Ausente:
    Numero = Err.Number: Fonte = Err.Source: Descricao = Err.Description
    If Numero = 5 Or Numero = 9 Then
        Err.Clear
        Set JogoReobterRecordset = Padrao
    Else
        Err.Raise Numero, Fonte, Descricao
    End If
End Function

Public Function JogoRecordsetDISPID(ByVal Site As Long) As Long
    Select Case Site
        Case &H4CE383, &H4CE455, &H4CE55C, &H4CE5EB, &H4CE78F, &H4CE98D, &H4CEC07, &H4CEE16, &H4CF1BA, &H4CF3D4: JogoRecordsetDISPID = &H583
        Case &H4CF041, &H4CF113, &H4CF59E, &H4CF62D, &H4CF710: JogoRecordsetDISPID = &H4E1
    End Select
End Function

' Metadata only: x86 Invoke wrapper physical argument offsets from EBP.
' No pointer calls, no COM activation or database operations.
Public Function JogoInvokeOffset(ByVal Indice As Integer) As Long
    If Indice < 1 Or Indice > 9 Then Exit Function
    JogoInvokeOffset = 4 + 4 * CLng(Indice)
End Function

Public Function JogoInvokeDefaultFlags() As Long
    JogoInvokeDefaultFlags = 3
End Function

Public Function JogoInvokeDefaultDISPID() As Long
    JogoInvokeDefaultDISPID = 0
End Function

Public Function JogoInvokeDefaultArgCount() As Long
    JogoInvokeDefaultArgCount = 0
End Function

' Metadata only: first cleanup route, not a call through a pointer.
' Raw VARTYPE is unsigned 16-bit; -1 denotes invalid input to this model.
Public Function JogoFreeVarDestino(ByVal Tipo As Long) As Long
    If Tipo < 0 Or Tipo > 65535 Then
        JogoFreeVarDestino = -1
        Exit Function
    End If
    If Tipo < 8 Or (Tipo And &H4000&) <> 0 Then
        JogoFreeVarDestino = &H660FEA5C
        Exit Function
    End If
    Tipo = Tipo And &H7FFF&
    Select Case Tipo
        Case 8: JogoFreeVarDestino = &H66103985
        Case 9, 13: JogoFreeVarDestino = &H6610399F
        Case 12, 15, 16: JogoFreeVarDestino = &H661039B8
        Case 0 To 7, 10, 11, 14, 17: JogoFreeVarDestino = &H660FEA5C
        Case Else: JogoFreeVarDestino = &H661039B8
    End Select
End Function

' Assignment mode of the common helper; not an actual COM reference count.
Public Function JogoObjSetAdquireReferencia(ByVal Ordinal As Long) As Boolean
    JogoObjSetAdquireReferencia = (Ordinal = 350)
End Function

' Static x86 EXCEPINFO metadata only; never dereference or free pointers.
Public Function JogoExcepInfoOffset(ByVal Campo As Integer) As Long
    JogoExcepInfoOffset = -1
    Select Case Campo
        Case 1: JogoExcepInfoOffset = 0
        Case 2: JogoExcepInfoOffset = 2
        Case 3 To 9: JogoExcepInfoOffset = (CLng(Campo) - 2) * 4
    End Select
End Function
Public Function JogoExcepInfoTamanho() As Long
    JogoExcepInfoTamanho = 32
End Function
Public Function JogoInvokeFalhou(ByVal HResult As Long) As Boolean
    JogoInvokeFalhou = (HResult < 0)
End Function
' Classification only, not a simulation of Err.Raise.
Public Function JogoInvokeTemExcepInfo(ByVal HResult As Long) As Boolean
    JogoInvokeTemExcepInfo = (HResult = &H80020009)
End Function
' Candidate reference version from WORDs adjacent to ADODB descriptor.
Public Function JogoADOVersaoReferenciada() As String
    JogoADOVersaoReferenciada = "2.5"
End Function
