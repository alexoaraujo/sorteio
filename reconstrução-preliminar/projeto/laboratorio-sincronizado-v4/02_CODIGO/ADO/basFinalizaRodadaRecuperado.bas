Attribute VB_Name = "basFinalizaRodadaRecuperado"
Option Explicit

' 004A3EE0: caminho normal de sp_FinalizaRodada, com cache.
' Adaptador de teste: Fabrica.NovoComando deve devolver um mock de Command.
' Nao cria conexoes, nao instancia ADODB, nao fornece credenciais.
' Nao ligar ao banco de producao: handler, transacoes e SQL servidor pendentes.
Public Sub FinalizaRodadaRecuperada(ByRef Cache As Object, ByVal Fabrica As Object, _
    ByVal Conexao As Object, ByRef ID_Rodada As Long)
    Dim Cmd As Object
    Dim P As Object
    Dim Resultado As Object
    If Cache Is Nothing Then ' 004A3F46 / 004A3F51
        Set Cache = Fabrica.NovoComando() ' 004A3F63 / 004A3F7F
        Set Cmd = Cache
        Set Cmd.ActiveConnection = Conexao ' 004A402C
        Cmd.CommandType = 4 ' 004A4085
        Cmd.CommandText = "sp_FinalizaRodada" ' 004A40E1
        Set P = Cmd.CreateParameter("ID_Rodada", 3, 1, 4, ID_Rodada) ' 004A41DC
        Cmd.Parameters.Append P ' 004A424E
        Set Resultado = Cmd.Execute(, , -1) ' 004A42EB
    Else ' 004A4363
        Set Cmd = Cache
        Cmd.Parameters("ID_Rodada").Value = ID_Rodada ' 004A442F / 004A44CC
        Set Resultado = Cmd.Execute(, , -1) ' 004A4569
    End If ' 004A45DC
    Set Resultado = Nothing
    Set P = Nothing
    Set Cmd = Nothing
    ' Cache permanece; primeira chamada e reutilizacao sao ramos exclusivos.
    ' Erros propagados pelo adaptador; handler original ainda nao reproduzido.
End Sub
