Attribute VB_Name = "basBindersConsultaRecuperados"
Option Explicit

' Caminhos normais de seis binders de consulta. Exclusivamente mocks
' injetados: Fabrica.NovoComando / NovoRecordset, Conexao de teste.
' Nao instanciar ADODB ou usar conexao real; erros propagam ao teste.
' ContratoCacheADO e ObterComando sao as matrizes ja verificadas.
' Recordset e Command devem ter caches distintos por VA.
Private Function ConsultaCacheRecuperada(ByVal VA As String, _
    ByRef Cmd As Object, ByRef RS As Object, ByVal Fabrica As Object, _
    ByVal Conexao As Object, ByVal IDRodada As Variant) As Object
    Dim C As CacheADORecuperado, P() As ParametroRecuperado
    Dim Contexto As String, Texto As String, Tipo As Integer
    Dim Param As Object
    Select Case VA
        Case "004A1DE0", "004A25E0", "004A7190", "004A7BA0", "004A8C20", "004AC310"
        Case Else: Err.Raise 5
    End Select
    If Not ContratoCacheADO(VA, C) Then Err.Raise 5
    If Not ObterComando(VA, Contexto, Texto, Tipo, P) Then Err.Raise 5
    If RS Is Nothing Then
        If Tipo <> 0 Then
            Set Cmd = Fabrica.NovoComando()
            Set Cmd.ActiveConnection = Conexao
            Cmd.CommandType = Tipo
            Cmd.CommandText = Texto
            If VA = "004A25E0" Or VA = "004A7BA0" Then
                Set Param = Cmd.CreateParameter(P(1).Nome, P(1).TipoADO, P(1).Direcao, P(1).Tamanho, IDRodada)
                Cmd.Parameters.Append Param
            End If
            If C.PreparedObservado Then Cmd.Prepared = True
        End If
        Set RS = Fabrica.NovoRecordset()
        Set RS.ActiveConnection = Conexao
        RS.CursorLocation = C.CursorLocation
        RS.CursorType = C.CursorType
        RS.LockType = C.LockType
        ' Open usa ActiveConnection Missing e os tres enums -1.
        If Tipo = 0 Then
            RS.Open Texto, , -1, -1, -1
        Else
            RS.Open Cmd, , -1, -1, -1
        End If
    Else
        If VA = "004A25E0" Or VA = "004A7BA0" Then
            Cmd.Parameters("ID_Rodada").Value = IDRodada
        End If
        RS.Requery -1
    End If
    If VA = "004A25E0" Then
        ' 004A2F20: Recordset20.Clone(-1), cast em 004A2F73.
        Set ConsultaCacheRecuperada = RS.Clone(-1)
    Else
        Set ConsultaCacheRecuperada = RS
    End If
End Function

' 004A1DE0: sem Command, Recordset +24.
Public Function DtServidorCacheRecuperado(ByRef RS As Object, ByVal Fabrica As Object, _
    ByVal Conexao As Object) As Date
    Dim Cmd As Object, R As Object
    Set R = ConsultaCacheRecuperada("004A1DE0", Cmd, RS, Fabrica, Conexao, Empty)
    DtServidorCacheRecuperado = CDate(R.Fields("Dt_Atual").Value)
End Function

' 004A25E0: ID de entrada Variant; Clone, nao o cache original.
Public Function RsPausaCacheRecuperado(ByRef Cmd As Object, ByRef RS As Object, _
    ByVal Fabrica As Object, ByVal Conexao As Object, ByRef IDRodada As Variant) As Object
    Set RsPausaCacheRecuperado = ConsultaCacheRecuperada("004A25E0", Cmd, RS, Fabrica, Conexao, IDRodada)
End Function

' 004A7BA0: ID Long; Dt Date ByRef escrito antes do retorno Long.
Public Function VerStatusRodadaCacheRecuperado(ByRef Cmd As Object, ByRef RS As Object, _
    ByVal Fabrica As Object, ByVal Conexao As Object, ByRef IDRodada As Long, _
    ByRef Dt As Date) As Long
    Dim R As Object, V As Variant
    Set R = ConsultaCacheRecuperada("004A7BA0", Cmd, RS, Fabrica, Conexao, IDRodada)
    Dt = CDate(R.Fields("Dt").Value) ' 004A869B
    V = R.Fields("StatusRodada").Value
    If IsNull(V) Then
        VerStatusRodadaCacheRecuperado = -1
    Else
        VerStatusRodadaCacheRecuperado = CLng(V)
    End If
End Function

' 004A7190, 004A8C20, 004AC310: devolvem a propria referencia em cache.
Public Function RsConsultaSemParametroRecuperada(ByVal VA As String, _
    ByRef Cmd As Object, ByRef RS As Object, ByVal Fabrica As Object, _
    ByVal Conexao As Object) As Object
    Select Case UCase$(VA)
        Case "004A7190", "004A8C20", "004AC310"
            Set RsConsultaSemParametroRecuperada = ConsultaCacheRecuperada(UCase$(VA), Cmd, RS, Fabrica, Conexao, Empty)
        Case Else: Err.Raise 5
    End Select
End Function
