Attribute VB_Name = "basMetadadosFormularioRecuperado"
Option Explicit

' 004D7D70: 26 pares nome / referencia, 52 elementos (0..51).
' Este catalogo NAO cria Variant ByRef, nao acessa memoria e nao substitui
' o registro original em 004DC038. Retorna apenas descritores estaticos.
Public Type CampoFormularioRecuperado
    Nome As String
    Offset As Long
    TipoVariant As Long
    VANome As String
    VACampo As String
    VATipo As String
End Type

Public Function CampoFormulario(ByVal Indice As Integer, ByRef C As CampoFormularioRecuperado) As Boolean
    Select Case Indice
        Case 0
            C.Nome = "Fl_AguardandoInicio"
            C.Offset = &H00000034&
            C.TipoVariant = &H0000400B&
            C.VANome = "004D7EFC"
            C.VACampo = "004D7F32"
            C.VATipo = "004D7F2B"
        Case 1
            C.Nome = "Fl_RodadaEmAndamento"
            C.Offset = &H00000036&
            C.TipoVariant = &H0000400B&
            C.VANome = "004D7F63"
            C.VACampo = "004D7F82"
            C.VATipo = "004D7F8D"
        Case 2
            C.Nome = "Fl_SorteioEmAndamento"
            C.Offset = &H00000038&
            C.TipoVariant = &H0000400B&
            C.VANome = "004D7FAE"
            C.VACampo = "004D7FD3"
            C.VATipo = "004D7FE1"
        Case 3
            C.Nome = "Fl_PrimeiraRodada"
            C.Offset = &H0000003A&
            C.TipoVariant = &H0000400B&
            C.VANome = "004D8008"
            C.VACampo = "004D802D"
            C.VATipo = "004D803E"
        Case 4
            C.Nome = "Dt_IniRodada"
            C.Offset = &H0000003C&
            C.TipoVariant = &H00004007&
            C.VANome = "004D8065"
            C.VACampo = "004D8089"
            C.VATipo = "004D8097"
        Case 5
            C.Nome = "Dt_IniProxSorteio"
            C.Offset = &H00000044&
            C.TipoVariant = &H00004007&
            C.VANome = "004D80BE"
            C.VACampo = "004D80E6"
            C.VATipo = "004D80F4"
        Case 6
            C.Nome = "Dt_IniSorteioAtual"
            C.Offset = &H0000004C&
            C.TipoVariant = &H00004007&
            C.VANome = "004D811B"
            C.VACampo = "004D8140"
            C.VATipo = "004D8151"
        Case 7
            C.Nome = "Dt_UltSorteio"
            C.Offset = &H00000054&
            C.TipoVariant = &H00004007&
            C.VANome = "004D8178"
            C.VACampo = "004D81A0"
            C.VATipo = "004D81AE"
        Case 8
            C.Nome = "ID_ProgramacaoAtual"
            C.Offset = &H0000005C&
            C.TipoVariant = &H00004003&
            C.VANome = "004D81D5"
            C.VACampo = "004D81FA"
            C.VATipo = "004D820B"
        Case 9
            C.Nome = "ID_ProxProgramacao"
            C.Offset = &H00000060&
            C.TipoVariant = &H00004003&
            C.VANome = "004D8232"
            C.VACampo = "004D8257"
            C.VATipo = "004D8268"
        Case 10
            C.Nome = "Cd_RodadaProgramacao"
            C.Offset = &H00000064&
            C.TipoVariant = &H00004002&
            C.VANome = "004D828F"
            C.VACampo = "004D82B7"
            C.VATipo = "004D82C5"
        Case 11
            C.Nome = "Cd_RodadaProxProgramacao"
            C.Offset = &H00000066&
            C.TipoVariant = &H00004002&
            C.VANome = "004D82EC"
            C.VACampo = "004D8314"
            C.VATipo = "004D8322"
        Case 12
            C.Nome = "rsProgramacao"
            C.Offset = &H00000068&
            C.TipoVariant = &H00004009&
            C.VANome = "004D8349"
            C.VACampo = "004D836E"
            C.VATipo = "004D8395"
        Case 13
            C.Nome = "Fl_Pausa"
            C.Offset = &H0000006C&
            C.TipoVariant = &H0000400B&
            C.VANome = "004D83BC"
            C.VACampo = "004D83E1"
            C.VATipo = "004D83F2"
        Case 14
            C.Nome = "ID_Rodada"
            C.Offset = &H00000070&
            C.TipoVariant = &H00004003&
            C.VANome = "004D8419"
            C.VACampo = "004D8441"
            C.VATipo = "004D844F"
        Case 15
            C.Nome = "Cd_Rodada"
            C.Offset = &H00000074&
            C.TipoVariant = &H00004002&
            C.VANome = "004D8476"
            C.VACampo = "004D849E"
            C.VATipo = "004D84AC"
        Case 16
            C.Nome = "TipoRodada"
            C.Offset = &H00000078&
            C.TipoVariant = &H00004003&
            C.VANome = "004D84D3"
            C.VACampo = "004D84F8"
            C.VATipo = "004D84FB"
        Case 17
            C.Nome = "StatusRodada"
            C.Offset = &H0000007C&
            C.TipoVariant = &H00004003&
            C.VANome = "004D8530"
            C.VACampo = "004D8558"
            C.VATipo = "004D8566"
        Case 18
            C.Nome = "matBolasSorteadas"
            C.Offset = &H00000084&
            C.TipoVariant = &H00006008&
            C.VANome = "004D858D"
            C.VACampo = "004D85B8"
            C.VATipo = "004D85D2"
        Case 19
            C.Nome = "QtBolaSorteada"
            C.Offset = &H0000009C&
            C.TipoVariant = &H00004002&
            C.VANome = "004D85F9"
            C.VACampo = "004D8621"
            C.VATipo = "004D8632"
        Case 20
            C.Nome = "NBolaAtual"
            C.Offset = &H000000A0&
            C.TipoVariant = &H00004008&
            C.VANome = "004D8659"
            C.VACampo = "004D8681"
            C.VATipo = "004D8692"
        Case 21
            C.Nome = "qryAtu_DtHrSorteio"
            C.Offset = &H000000A4&
            C.TipoVariant = &H00004009&
            C.VANome = "004D86B9"
            C.VACampo = "004D86DE"
            C.VATipo = "004D8708"
        Case 22
            C.Nome = "sp_Creditos"
            C.Offset = &H000000A8&
            C.TipoVariant = &H00004009&
            C.VANome = "004D872F"
            C.VACampo = "004D8754"
            C.VATipo = "004D877E"
        Case 23
            C.Nome = "TextoEmail_HTM"
            C.Offset = &H000000AC&
            C.TipoVariant = &H00004008&
            C.VANome = "004D87A5"
            C.VACampo = "004D87CA"
            C.VATipo = "004D87DE"
        Case 24
            C.Nome = "TextoEmail_TXT"
            C.Offset = &H000000B0&
            C.TipoVariant = &H00004008&
            C.VANome = "004D8805"
            C.VACampo = "004D882D"
            C.VATipo = "004D883E"
        Case 25
            C.Nome = "qryRodada_EmailGanhador"
            C.Offset = &H000000B4&
            C.TipoVariant = &H00004009&
            C.VANome = "004D8865"
            C.VACampo = "004D888A"
            C.VATipo = "004D88B3"
        Case Else
            Exit Function
    End Select
    CampoFormulario = True
End Function
