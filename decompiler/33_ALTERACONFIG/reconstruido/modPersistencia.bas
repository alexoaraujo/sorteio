Attribute VB_Name = "modPersistencia"
Option Explicit

' REV32-A — camada de persistencia reconstruida de AlteraConfig.
' Base estatica: frmConfigura.frm, cmdOk_Click (VA 004071F0).
' Usa as funcoes intrinsecas VB6 GetSetting/SaveSetting.
' Nao acessa o Registro diretamente e nao abre conexao com banco.

Public Const APP_LOTO As String = "LOTO"
Public Const APP_LOTOMANIA As String = "LOTOMANIA"

Public Const SEC_CONEXAO As String = "Conexao"
Public Const SEC_EMAIL As String = "EMail"
Public Const SEC_META As String = "META.INI"
Public Const SEC_META_LOTO As String = "LOTO"

Private Function PerfilValido(ByVal Perfil As String) As Boolean
    Perfil = UCase$(Trim$(Perfil))
    PerfilValido = (Perfil = APP_LOTO Or Perfil = APP_LOTOMANIA)
End Function

Private Sub ExigirPerfil(ByVal Perfil As String)
    If Not PerfilValido(Perfil) Then
        Err.Raise vbObjectError + 3201, "modPersistencia", _
                  "Perfil invalido. Use LOTO ou LOTOMANIA."
    End If
End Sub

' O chamador fornece o padrao porque os valores default originais
' ainda estao sendo inventariados; nao substituir por defaults inventados.
Public Function LerPreferencia(ByVal Perfil As String, _
                               ByVal Secao As String, _
                               ByVal Chave As String, _
                               ByVal Padrao As String) As String
    ExigirPerfil Perfil
    LerPreferencia = GetSetting(UCase$(Trim$(Perfil)), Secao, Chave, Padrao)
End Function

Public Sub GravarPreferencia(ByVal Perfil As String, _
                             ByVal Secao As String, _
                             ByVal Chave As String, _
                             ByVal Valor As String)
    ExigirPerfil Perfil
    SaveSetting UCase$(Trim$(Perfil)), Secao, Chave, Valor
End Sub

' Os cinco campos de conexao sao gravados no perfil selecionado.
' User e Password devem chegar aqui ja no formato transformado por CRIPTO,
' conforme cmdOk_Click do executavel original.
Public Sub SalvarConexao(ByVal Perfil As String, _
                         ByVal Nm_Server As String, _
                         ByVal Nm_Database As String, _
                         ByVal UsuarioCriptografado As String, _
                         ByVal SenhaCriptografada As String, _
                         ByVal StrConexao As String)
    ExigirPerfil Perfil

    SaveSetting UCase$(Trim$(Perfil)), SEC_CONEXAO, "Nm_Server", Nm_Server
    SaveSetting UCase$(Trim$(Perfil)), SEC_CONEXAO, "Nm_Database", Nm_Database
    SaveSetting UCase$(Trim$(Perfil)), SEC_CONEXAO, "User", UsuarioCriptografado
    SaveSetting UCase$(Trim$(Perfil)), SEC_CONEXAO, "Password", SenhaCriptografada
    SaveSetting UCase$(Trim$(Perfil)), SEC_CONEXAO, "StrConexao", StrConexao
End Sub

' Os cinco campos de email sao gravados no mesmo perfil de aplicacao.
Public Sub SalvarEmail(ByVal Perfil As String, _
                       ByVal FromName As String, _
                       ByVal FromAddress As String, _
                       ByVal RemoteHost As String, _
                       ByVal HTM As String, _
                       ByVal TXT As String)
    ExigirPerfil Perfil

    SaveSetting UCase$(Trim$(Perfil)), SEC_EMAIL, "FromName", FromName
    SaveSetting UCase$(Trim$(Perfil)), SEC_EMAIL, "FromAddress", FromAddress
    SaveSetting UCase$(Trim$(Perfil)), SEC_EMAIL, "RemoteHost", RemoteHost
    SaveSetting UCase$(Trim$(Perfil)), SEC_EMAIL, "HTM", HTM
    SaveSetting UCase$(Trim$(Perfil)), SEC_EMAIL, "TXT", TXT
End Sub

' O executavel original grava quatro metadados em appname "META.INI",
' secao "LOTO". Os valores variam conforme o ramo do codigo; por isso
' sao parametros e nao constantes embutidas nesta reconstrucao.
Public Sub SalvarMetadadosLoto(ByVal Cd_Cliente As String, _
                               ByVal Cliente As String, _
                               ByVal CopyRight As String, _
                               ByVal Sistema As String)
    SaveSetting SEC_META, SEC_META_LOTO, "Cd_Cliente", Cd_Cliente
    SaveSetting SEC_META, SEC_META_LOTO, "Cliente", Cliente
    SaveSetting SEC_META, SEC_META_LOTO, "CopyRight", CopyRight
    SaveSetting SEC_META, SEC_META_LOTO, "Sistema", Sistema
End Sub


' Leitura dos campos de conexao. Os defaults sao parametros para evitar
' embutir aqui valores de ambiente/credenciais do executavel original.
' DefaultsUsuarioCriptografado e DefaultsSenhaCriptografada devem ser
' fornecidos ja no formato retornado por CRIPTO(default, chave ausente).
Public Sub CarregarConexao(ByVal Perfil As String, _
                           ByVal DefaultServidor As String, _
                           ByVal DefaultBanco As String, _
                           ByVal DefaultUsuarioCriptografado As String, _
                           ByVal DefaultSenhaCriptografada As String, _
                           ByVal DefaultTemplate As String, _
                           ByRef Nm_Server As String, _
                           ByRef Nm_Database As String, _
                           ByRef Usuario As String, _
                           ByRef Senha As String, _
                           ByRef StrConexao As String)
    ExigirPerfil Perfil

    Nm_Server = GetSetting(UCase$(Trim$(Perfil)), SEC_CONEXAO, _
                           "Nm_Server", DefaultServidor)
    Nm_Database = GetSetting(UCase$(Trim$(Perfil)), SEC_CONEXAO, _
                             "Nm_Database", DefaultBanco)
    Usuario = GetSetting(UCase$(Trim$(Perfil)), SEC_CONEXAO, _
                         "User", DefaultUsuarioCriptografado)
    Senha = GetSetting(UCase$(Trim$(Perfil)), SEC_CONEXAO, _
                       "Password", DefaultSenhaCriptografada)
    StrConexao = GetSetting(UCase$(Trim$(Perfil)), SEC_CONEXAO, _
                            "StrConexao", DefaultTemplate)

    ' CRIPTO e XOR simetrico: a mesma rotina desfaz a transformacao
    ' aplicada antes do SaveSetting no executavel original.
    Usuario = CRIPTO(Usuario)
    Senha = CRIPTO(Senha)

    ' Esta expansao cobre os quatro marcadores documentados no template.
    ' A equivalencia integral com a rotina de varredura original ainda
    ' depende de teste VB6 x86, especialmente para UID=/PWD= customizados.
    StrConexao = Replace(StrConexao, "[Nm_Server]", Nm_Server)
    StrConexao = Replace(StrConexao, "[Nm_Database]", Nm_Database)
    StrConexao = Replace(StrConexao, "[User]", Usuario)
    StrConexao = Replace(StrConexao, "[Password]", Senha)
End Sub

Public Sub CarregarEmail(ByVal Perfil As String, _
                         ByVal DefaultEmail As String, _
                         ByRef FromName As String, _
                         ByRef FromAddress As String, _
                         ByRef RemoteHost As String, _
                         ByRef HTM As String, _
                         ByRef TXT As String)
    ExigirPerfil Perfil

    FromName = GetSetting(UCase$(Trim$(Perfil)), SEC_EMAIL, _
                          "FromName", DefaultEmail)
    FromAddress = GetSetting(UCase$(Trim$(Perfil)), SEC_EMAIL, _
                             "FromAddress", DefaultEmail)
    RemoteHost = GetSetting(UCase$(Trim$(Perfil)), SEC_EMAIL, _
                            "RemoteHost", DefaultEmail)
    HTM = GetSetting(UCase$(Trim$(Perfil)), SEC_EMAIL, _
                     "HTM", DefaultEmail)
    TXT = GetSetting(UCase$(Trim$(Perfil)), SEC_EMAIL, _
                     "TXT", DefaultEmail)
End Sub
