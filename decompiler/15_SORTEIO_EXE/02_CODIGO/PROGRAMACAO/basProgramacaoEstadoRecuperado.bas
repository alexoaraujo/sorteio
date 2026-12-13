Attribute VB_Name = "basProgramacaoEstadoRecuperado"
Option Explicit

' Modelos offline, sem banco, registro do Windows ou controles reais.
' Os nomes dos accessors permanecem numericos quando a TypeLib nao foi resolvida.
' 00490BB0: 00490C22..00490C70, VT_BOOL True, DISPID 15, receptor +36C.
Public Function ContratoTipoRodadaKeyPress() As Variant
    ContratoTipoRodadaKeyPress = Array(&H36C&, 15&, True)
End Function

' 00490F00: 00490FED..00491080; datas derivadas de Empty.
' Nao exclui programacao nem chama slot +738.
Public Function ConfirmaApagarProgramacao(ByVal Resposta As Long, _
    ByRef Inicio As Date, ByRef Fim As Date) As Boolean
    If Resposta <> vbYes Then Exit Function
    Inicio = CDate(Empty)
    Fim = CDate(Empty)
    ConfirmaApagarProgramacao = True
End Function

' 00493D60: limite I2 = 7*60; DateDiff em segundos.
' A data anterior zero pula o teste; NAO altera o Recordset.
Public Function ClassificarIntervaloProgramacao(ByVal Anterior As Date, _
    ByVal Atual As Date, ByRef Inconsistente As Integer) As Boolean
    If Anterior = CDate("00:00:00") Then Exit Function
    If DateDiff("s", Anterior, Atual) < 420 Then
        Inconsistente = -1
    Else
        Inconsistente = 0
    End If
    ClassificarIntervaloProgramacao = True
End Function

' 00494A40: receptor global 004DCB20, slot +10, argumento Me.
' Nome Unload candidato por assinatura; nao executar.
Public Function ContratoFecharProgramacao() As Variant
    ContratoFecharProgramacao = Array("004DCB20", &H10&, "Me")
End Function

' 00496850: ramo Fl_Definir, 004968C5; formata quatro controles.
' Entradas ja convertidas/fornecidas pelo teste.
Public Sub PeriodoVisualizacao(ByVal DataInicial As Variant, ByVal HoraInicial As Variant, _
    ByVal DataFinal As Variant, ByVal HoraFinal As Variant, _
    ByRef Inicio As Date, ByRef Fim As Date)
    Inicio = CDate(Format(DataInicial, "DD/MM/YYYY") & " " & Format(HoraInicial, "HH:MM:SS"))
    Fim = CDate(Format(DataFinal, "DD/MM/YYYY") & " " & Format(HoraFinal, "HH:MM:SS"))
End Sub

' 00496C22/00496CAB e 00497197: efeitos isolados, sem chamada COM.
Public Function TextoSelecaoProgramacao(ByVal Definindo As Boolean) As String
    If Definindo Then
        TextoSelecaoProgramacao = "&Nova Sele" & ChrW(231) & ChrW(227) & "o"
    Else
        TextoSelecaoProgramacao = "Definir &Programa" & ChrW(231) & ChrW(227) & "o"
    End If
End Function

' 00499870: oito SaveSetting, aplicativo BINGO, secao ProgDiaria.
' Catalogo apenas, nao grava no registro do Windows.
Public Function ChavesProgramacaoUnload() As Variant
    ChavesProgramacaoUnload = Array("Vl_Cartela", "Vl_Serie", "Vl_Linha", _
        "Vl_Bingo", "BolaMaxima", "TipoRodada", "TipoSerie", "Qt_CartJogador")
End Function

' 00499ED0: subtracao I2 e singular/plural; zero produz texto vazio.
Public Function ContadorAposDelete(ByRef Qt_Rodada As Integer) As String
    Qt_Rodada = Qt_Rodada - 1
    If Qt_Rodada = 0 Then Exit Function
    ContadorAposDelete = CStr(Qt_Rodada) & " Rodada"
    If Qt_Rodada > 1 Then ContadorAposDelete = ContadorAposDelete & "s"
End Function

' 0049A830: Val, nao CInt; dois limites e foco se invalido.
' Retorno -1/0/1 e convencao de teste, nao enum nativo.
Public Function ClassificarBolaMaxima(ByVal Texto As String) As Integer
    Dim Valor As Double
    Valor = Val(Texto)
    If Valor < 15 Then
        ClassificarBolaMaxima = -1
    ElseIf Valor > 90 Then
        ClassificarBolaMaxima = 1
    End If
End Function

' 0049BB10: Date zero abre esquema sem linhas, senao periodo inclusivo.
' Retorna apenas a decisao, sem construir ou executar SQL.
Public Function AbreSomenteEsquema(ByVal Inicio As Date) As Boolean
    AbreSomenteEsquema = (Inicio = CDate(Empty))
End Function

' 0049E0A0: 22 setters DISPID 8001000D; 4 NOT(arg_C), 18 arg_C.
' Retorna offsets e valores, nao altera propriedades reais.
Public Sub ContratoHabilitar(ByVal Habilitar As Boolean, ByRef Offsets As Variant, _
    ByRef Valores As Variant)
    Dim V(0 To 21) As Boolean, I As Integer
    Offsets = Array(&H34C&, &H354&, &H398&, &H358&, &H35C&, &H364&, _
        &H368&, &H374&, &H360&, &H370&, &H378&, &H36C&, &H39C&, _
        &H384&, &H3A0&, &H388&, &H380&, &H3A8&, &H37C&, &H38C&, &H3A4&, &H394&)
    For I = 0 To 21
        If I < 4 Then
            V(I) = Not Habilitar
        Else
            V(I) = Habilitar
        End If
    Next I
    Valores = V
End Sub

' 0049EC60: catalogo de nomes / offsets / VARTYPE.
' O original cria referencias ByRef e grava 004DC038; aqui nao.
Public Function CamposNativosProgramacao() As Variant
    CamposNativosProgramacao = Array( _
        Array("rsGrid", &H34&, &H4009&), _
        Array("Fl_Definir", &H38&, &H400B&), _
        Array("Qt_Rodada", &H3A&, &H4002&), _
        Array("qryInsereProgramacao", &H3C&, &H4009&))
End Function

' 0049E0A0 Habilitar, 22 ordered assignments, same raw member ID.
' Returns native VARIANT type only, not an actual ByRef VARIANT.
Public Function HabilitarTipoArgumento(ByVal Ordem As Long) As Long
    If Ordem < 0 Or Ordem > 21 Then Err.Raise 5
    If Ordem < 4 Then
        HabilitarTipoArgumento = &HB&
    Else
        HabilitarTipoArgumento = &H400B&
    End If
End Function

' 004BBFA0/004BBFAE/004BBFC0: native literal boolean True,
' accessor cboProgramacao. Name of DISPID is not yet confirmed.
Public Function ContratoComboIniciaRodada() As Variant
    ContratoComboIniciaRodada = Array(&H3A0&, &H8001000D, &HB&, -1)
End Function

' Abre_rsGrid normal-path projections; not actual ADO calls.
Public Function OpcoesOpenOrigemRsGrid() As Variant
    OpcoesOpenOrigemRsGrid = Array(-1&, -1&, -1&)
End Function

Public Function OpcoesOpenDestinoRsGrid() As Variant
    OpcoesOpenDestinoRsGrid = Array(-1&, 4&, -1&)
End Function

' Pure predicate from 0049D15B/0049D2F9. DateDiff interval s; not a full ADO routine.
Public Function FlagInconsistenciaRsGrid(ByVal DataAnteriorZero As Boolean, ByVal Segundos As Long) As Integer
    If Not DataAnteriorZero Then
        If Segundos < 420 Then FlagInconsistenciaRsGrid = -1
    End If
End Function

' 0049D943..0049D95F: predicate only, both getters evaluated by caller.
Public Function RsGridDeveMoveFirst(ByVal BOF As Boolean, ByVal EOF As Boolean) As Boolean
    RsGridDeveMoveFirst = (Not BOF) Or (Not EOF)
End Function

' 0049DA22..0049DBB7: native StrI2 and plural/zero conditions.
Public Function TextoQuantidadeRsGrid(ByVal RecordCount As Long) As String
    Dim Qt_Rodada As Integer
    Qt_Rodada = CInt(RecordCount)
    If Qt_Rodada = 0 Then Exit Function
    TextoQuantidadeRsGrid = Str$(Qt_Rodada) & " Rodada"
    If Qt_Rodada > 1 Then TextoQuantidadeRsGrid = TextoQuantidadeRsGrid & "s"
End Function

' 0049CBF4..0049DD52. Synthetic normal path only: dates already supplied,
' no real ADO, field ownership, error resumption, SQL or grid mutation.
' Trace names represent projected observable operations, not COM identities.
Public Sub ProjetarAbreRsGrid(ByVal Datas As Variant, ByVal RecordCount As Long, _
    ByVal BOF As Boolean, ByVal EOF As Boolean, ByRef Flags As Variant, _
    ByRef Caption As String, ByRef Trace As String)
    Dim F() As Integer, I As Long, Anterior As Date, Atual As Date
    Dim Segundos As Long
    Flags = Empty
    Caption = vbNullString
    Trace = "OpenOrigem|DesconectarOrigem|CopiarEsquema|OpenDestino|"
    If Not IsEmpty(Datas) Then
        ReDim F(LBound(Datas) To UBound(Datas))
        For I = LBound(Datas) To UBound(Datas)
            Atual = CDate(Datas(I))
            Segundos = 0
            If Anterior <> CDate(Empty) Then Segundos = DateDiff("s", Anterior, Atual)
            F(I) = FlagInconsistenciaRsGrid(Anterior = CDate(Empty), Segundos)
            Trace = Trace & "AddNew|CopiarCampos|Flag|Update|DataAnterior|DoEvents|MoveNext|"
            Anterior = Atual
        Next I
        Flags = F
    End If
    Trace = Trace & "BOF|EOF|"
    If RsGridDeveMoveFirst(BOF, EOF) Then Trace = Trace & "MoveFirst|"
    Trace = Trace & "RecordCount|"
    If RecordCount < -32768 Or RecordCount > 32767 Then Err.Raise 6
    Caption = TextoQuantidadeRsGrid(RecordCount)
    Trace = Trace & "Qt_Rodada|Caption|LimparAlias|CloseOrigem|NothingOrigem|DataSource|"
End Sub

' Handler selection only; never perform Resume outside the original frame.
Public Function AcaoGuardRsGrid(ByVal Resultado As Long) As String
    Select Case Resultado
        Case 3: AcaoGuardRsGrid = "Raise"
        Case 4: AcaoGuardRsGrid = "Resume"
        Case 5: AcaoGuardRsGrid = "ResumeNext"
        Case Else: AcaoGuardRsGrid = "ExitProc"
    End Select
End Function
