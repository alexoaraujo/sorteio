Attribute VB_Name = "AlteraConfig_SemCripto"
Option Explicit

' AlteraConfig - SQL Server / dbBINGO - modo sem CRIPTO.
'
' IMPORTANTE:
' Este modulo grava User e Password em texto puro no Registro VB6.
' So pode ser usado com builds de Sorteio.exe e Gerencial.exe nos quais
' o caminho IniVarConexao foi alterado para NAO chamar CRIPTO ao ler
' as chaves User e Password.
'
' Os executaveis originais aplicam CRIPTO na recuperacao. Portanto,
' nao use este modulo com os EXEs originais: as credenciais serao
' interpretadas incorretamente.
'
' O teste ADO abaixo usa late binding; nao exige referencia ADODB no VBP.

Private Const APP_LOTO As String = "LOTO"
Private Const APP_LOTOMANIA As String = "LOTOMANIA"
Private Const SEC_CONEXAO As String = "Conexao"
Private Const DB_PADRAO As String = "dbBINGO"
Private Const TEMPLATE_LEGADO As String = _
    "driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];"

Private Sub ValidarPerfil(ByVal Perfil As String)
    Perfil = UCase$(Trim$(Perfil))
    If Perfil <> APP_LOTO And Perfil <> APP_LOTOMANIA Then
        Err.Raise vbObjectError + 5101, "AlteraConfig_SemCripto", _
                  "Perfil invalido. Use LOTO ou LOTOMANIA."
    End If
End Sub

Private Sub ValidarCampoODBC(ByVal Nome As String, ByVal Valor As String, _
                             Optional ByVal Obrigatorio As Boolean = True)
    If Obrigatorio And Len(Valor) = 0 Then
        Err.Raise vbObjectError + 5102, "AlteraConfig_SemCripto", _
                  "O campo " & Nome & " e obrigatorio."
    End If
    If InStr(1, Valor, ";", vbBinaryCompare) > 0 Or _
       InStr(1, Valor, vbCr, vbBinaryCompare) > 0 Or _
       InStr(1, Valor, vbLf, vbBinaryCompare) > 0 Then
        Err.Raise vbObjectError + 5103, "AlteraConfig_SemCripto", _
                  "O campo " & Nome & " contem delimitador nao suportado " & _
                  "pelo parser legado de StrConexao."
    End If
End Sub

Private Function MontarStringTeste(ByVal Servidor As String, _
                                   ByVal Banco As String, _
                                   ByVal Usuario As String, _
                                   ByVal Senha As String) As String
    MontarStringTeste = "Provider=MSDASQL;" & _
                        "Driver={SQL SERVER};" & _
                        "Server=" & Servidor & ";" & _
                        "Database=" & Banco & ";" & _
                        "Uid=" & Usuario & ";" & _
                        "Pwd=" & Senha & ";"
End Function

Private Sub TestarSQLServer(ByVal Servidor As String, ByVal Banco As String, _
                            ByVal Usuario As String, ByVal Senha As String)
    Dim cn As Object
    On Error GoTo Falha

    Set cn = CreateObject("ADODB.Connection")
    cn.ConnectionTimeout = 10
    cn.CommandTimeout = 10
    cn.Open MontarStringTeste(Servidor, Banco, Usuario, Senha)
    cn.Close
    Set cn = Nothing
    Exit Sub

Falha:
    Dim NumeroErro As Long
    Dim DescricaoErro As String
    NumeroErro = Err.Number
    DescricaoErro = Err.Description
    On Error Resume Next
    If Not cn Is Nothing Then
        If cn.State <> 0 Then cn.Close
    End If
    Set cn = Nothing
    Err.Raise vbObjectError + 5104, "AlteraConfig_SemCripto.TestarSQLServer", _
              "Falha ao testar SQL Server. Verifique servidor, driver, " & _
              "banco, usuario, senha e permissao. Detalhe: " & DescricaoErro
End Sub

' ClientesSemCriptoAtualizados deve ser True somente depois que Sorteio
' e Gerencial tiverem sido recompilados sem a chamada CRIPTO na leitura.
Public Sub ConfigurarDbBingoSemCripto( _
        ByVal Perfil As String, _
        ByVal Servidor As String, _
        ByVal Usuario As String, _
        ByVal Senha As String, _
        Optional ByVal Banco As String = DB_PADRAO, _
        Optional ByVal ClientesSemCriptoAtualizados As Boolean = False)

    On Error GoTo Falha

    Perfil = UCase$(Trim$(Perfil))
    Servidor = Trim$(Servidor)
    Banco = Trim$(Banco)
    Usuario = Trim$(Usuario)

    ValidarPerfil Perfil

    If Not ClientesSemCriptoAtualizados Then
        Err.Raise vbObjectError + 5105, "AlteraConfig_SemCripto", _
                  "Operacao bloqueada: os EXEs originais aplicam CRIPTO " & _
                  "ao recuperar User/Password. Recompile Sorteio e Gerencial " & _
                  "sem essa chamada antes de gravar credenciais em texto puro."
    End If

    ValidarCampoODBC "Servidor", Servidor
    ValidarCampoODBC "Banco", Banco
    ValidarCampoODBC "Usuario", Usuario
    ValidarCampoODBC "Senha", Senha, False

    ' Testa antes de alterar o Registro.
    TestarSQLServer Servidor, Banco, Usuario, Senha

    ' Contrato de Registro compartilhado pelos dois aplicativos.
    SaveSetting Perfil, SEC_CONEXAO, "Nm_Server", Servidor
    SaveSetting Perfil, SEC_CONEXAO, "Nm_Database", Banco
    SaveSetting Perfil, SEC_CONEXAO, "User", Usuario
    SaveSetting Perfil, SEC_CONEXAO, "Password", Senha
    SaveSetting Perfil, SEC_CONEXAO, "StrConexao", TEMPLATE_LEGADO

    Exit Sub

Falha:
    Dim NumeroErro As Long
    Dim DescricaoErro As String
    NumeroErro = Err.Number
    DescricaoErro = Err.Description
    Err.Raise NumeroErro, "AlteraConfig_SemCripto.ConfigurarDbBingoSemCripto", _
              DescricaoErro
End Sub
