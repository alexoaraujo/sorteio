Attribute VB_Name = "AlteraConfig_ComCripto"
Option Explicit

' AlteraConfig - SQL Server / dbBINGO - modo CRIPTO legado.
'
' Dependencia: incluir no mesmo projeto o modulo modCRIPTO.bas recuperado
' do AlteraConfig original. A funcao CRIPTO deve ser a implementacao
' compativel com a rotina frmConfigura.CRIPTO (chave default CCLSW).
'
' User e Password sao testados em claro e gravados transformados por
' CRIPTO. Sorteio.exe e Gerencial.exe aplicam CRIPTO novamente ao ler,
' recuperando os valores originais por simetria do XOR.

Private Const APP_LOTO As String = "LOTO"
Private Const APP_LOTOMANIA As String = "LOTOMANIA"
Private Const SEC_CONEXAO As String = "Conexao"
Private Const DB_PADRAO As String = "dbBINGO"
Private Const TEMPLATE_LEGADO As String = _
    "driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];"

Private Sub ValidarPerfil(ByVal Perfil As String)
    Perfil = UCase$(Trim$(Perfil))
    If Perfil <> APP_LOTO And Perfil <> APP_LOTOMANIA Then
        Err.Raise vbObjectError + 5201, "AlteraConfig_ComCripto", _
                  "Perfil invalido. Use LOTO ou LOTOMANIA."
    End If
End Sub

Private Sub ValidarCampoODBC(ByVal Nome As String, ByVal Valor As String, _
                             Optional ByVal Obrigatorio As Boolean = True)
    If Obrigatorio And Len(Valor) = 0 Then
        Err.Raise vbObjectError + 5202, "AlteraConfig_ComCripto", _
                  "O campo " & Nome & " e obrigatorio."
    End If
    If InStr(1, Valor, ";", vbBinaryCompare) > 0 Or _
       InStr(1, Valor, vbCr, vbBinaryCompare) > 0 Or _
       InStr(1, Valor, vbLf, vbBinaryCompare) > 0 Then
        Err.Raise vbObjectError + 5203, "AlteraConfig_ComCripto", _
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
    Err.Raise vbObjectError + 5204, "AlteraConfig_ComCripto.TestarSQLServer", _
              "Falha ao testar SQL Server. Verifique servidor, driver, " & _
              "banco, usuario, senha e permissao. Detalhe: " & DescricaoErro
End Sub

Public Sub ConfigurarDbBingoComCripto( _
        ByVal Perfil As String, _
        ByVal Servidor As String, _
        ByVal Usuario As String, _
        ByVal Senha As String, _
        Optional ByVal Banco As String = DB_PADRAO)

    On Error GoTo Falha

    Perfil = UCase$(Trim$(Perfil))
    Servidor = Trim$(Servidor)
    Banco = Trim$(Banco)
    Usuario = Trim$(Usuario)

    ValidarPerfil Perfil
    ValidarCampoODBC "Servidor", Servidor
    ValidarCampoODBC "Banco", Banco
    ValidarCampoODBC "Usuario", Usuario
    ValidarCampoODBC "Senha", Senha, False

    ' Testa com as credenciais em claro, antes de transforma-las.
    TestarSQLServer Servidor, Banco, Usuario, Senha

    ' Mesma transformacao XOR/ANSI do AlteraConfig original.
    ' O segundo argumento e omitido intencionalmente para usar CCLSW.
    SaveSetting Perfil, SEC_CONEXAO, "Nm_Server", Servidor
    SaveSetting Perfil, SEC_CONEXAO, "Nm_Database", Banco
    SaveSetting Perfil, SEC_CONEXAO, "User", CRIPTO(Usuario)
    SaveSetting Perfil, SEC_CONEXAO, "Password", CRIPTO(Senha)
    SaveSetting Perfil, SEC_CONEXAO, "StrConexao", TEMPLATE_LEGADO

    Exit Sub

Falha:
    Dim NumeroErro As Long
    Dim DescricaoErro As String
    NumeroErro = Err.Number
    DescricaoErro = Err.Description
    Err.Raise NumeroErro, "AlteraConfig_ComCripto.ConfigurarDbBingoComCripto", _
              DescricaoErro
End Sub
