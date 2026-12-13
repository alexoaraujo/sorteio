Attribute VB_Name = "basBindersComandoRecuperados"
Option Explicit

' Adaptadores dos caminhos normais. Usar exclusivamente mocks injetados.
' Fabrica.NovoComando retorna mock; Conexao e mock; nao cria ADODB nem SQL real.
' Os handlers VBGuard/Resume sao contratos separados; nao repetir automaticamente.
' Cache e ByRef, preservando a referencia criada entre invocacoes.

' 004A11E0: Command cache +08; criacao 004A1263; ramo comum 004A1739.
Public Sub NovaRodadaRecuperada(ByRef Cache As Object, ByVal Fabrica As Object, _
    ByVal Conexao As Object, ByRef CdRodada As Integer, ByRef DataInicio As Date)
    Dim P As Object, RS As Object
    If Cache Is Nothing Then
        Set Cache = Fabrica.NovoComando()
        Set Cache.ActiveConnection = Conexao
        Cache.CommandType = 4
        Cache.CommandText = "sp_NovaRodada"
        ' VT_ERROR / DISP_E_PARAMNOTFOUND nos dois valores iniciais.
        Set P = Cache.CreateParameter("Cd_Rodada", 3, 1, 0)
        Cache.Parameters.Append P ' 004A14DB
        Set P = Cache.CreateParameter("Dt_IniSorteio", 135, 1, 0)
        Cache.Parameters.Append P ' 004A165D
    End If
    Cache.Parameters("Cd_Rodada").Value = CdRodada ' 004A18A3
    Cache.Parameters("Dt_IniSorteio").Value = DataInicio ' 004A1A4B
    Set RS = Cache.Execute(, , -1) ' 004A1AE8
    Set RS = Nothing
    Set P = Nothing
End Sub

' 004AA570 / 004AAF50 / 004AB930: mesma estrutura, caches distintos.
' Criacao: parametro ID_Rodada VT_I4; Prepared=True; Execute.
' Reuso: atualiza ID_Rodada e Execute; nunca executa os dois caminhos.
Public Sub ComandoIDRodadaRecuperado(ByVal Entrada As String, _
    ByRef Cache As Object, ByVal Fabrica As Object, ByVal Conexao As Object, _
    ByRef IDRodada As Long)
    Dim Texto As String, P As Object, RS As Object
    Select Case UCase$(Entrada)
        Case "004AA570": Texto = "sp_InterrompeRodada" ' cache +6C
        Case "004AAF50": Texto = "sp_RestartaVendaRodada" ' cache +70
        Case "004AB930": Texto = "sp_AtuTempoRodada" ' cache +74
        Case Else: Err.Raise 5
    End Select
    If Cache Is Nothing Then
        Set Cache = Fabrica.NovoComando()
        Set Cache.ActiveConnection = Conexao
        Cache.CommandType = 4
        Cache.CommandText = Texto
        Set P = Cache.CreateParameter("ID_Rodada", 3, 1, 4, IDRodada)
        Cache.Parameters.Append P
        Cache.Prepared = True ' 004AA94A / 004AB32A / 004ABD0A
    Else
        Cache.Parameters("ID_Rodada").Value = IDRodada ' 004AABB4 / 004AB594 / 004ABF74
    End If
    Set RS = Cache.Execute(, , -1) ' call sites distintos no PE (ver CSV)
    Set RS = Nothing
    Set P = Nothing
End Sub
