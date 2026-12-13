Attribute VB_Name = "basFinalizaRodadaClienteRecuperado"
Option Explicit

' Reconstrucao isolada do trecho cliente de FinalizarRodada (004D1D50).
' Nao executa SQL. O chamador e responsavel por fornecer os valores do
' Recordset de GanhadoresRodada e por executar o texto se estiver testando.
'
' 004D2586: UPDATE Jogador SET Premios = Premios +
' 004D2591: substitui separador decimal local por ponto.
' 004D2614: WHERE Cd_Jogador = 
' 004D284F: Connection.Execute.
Public Function MontarSqlAtualizaPremios(ByVal VlPremio As Currency, _
    ByVal CdJogador As Long) As String
    Dim TextoPremio As String
    TextoPremio = Format$(VlPremio, "#0.00")
    TextoPremio = Replace$(TextoPremio, ",", ".")
    MontarSqlAtualizaPremios = "UPDATE Jogador SET Premios = Premios + " & _
        TextoPremio & " WHERE Cd_Jogador = " & CStr(CdJogador)
End Function

' 004D215E..004D2191: consulta os ganhadores e dados de email.
' 004D22E4 abre Recordset; 004D23D9 testa EOF; 004D28C5 MoveNext;
' 004D2927 fecha Recordset. O loop cliente atualiza Premios para cada linha.
Public Function DescricaoConsultaGanhadores(ByVal IDRodada As Long) As String
    DescricaoConsultaGanhadores = _
        "SELECT Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail, " & _
        "Gan.Cd_Jogada, Gan.Vl_Premio, CadFranquia.EMail_FromName, " & _
        "CadFranquia.EMail_FromAddress, CadFranquia.EMail_RemoteHost " & _
        "FROM GanhadoresRodada Gan LEFT JOIN Jogador Jog " & _
        "ON Jog.Cd_Jogador = Gan.Cd_Jogador LEFT JOIN CadFranquia " & _
        "ON CadFranquia.Cd_Franquia = Jog.Cd_Franquia " & _
        "WHERE Gan.ID_Rodada = " & CStr(IDRodada)
End Function

' 004D2A01..004D2C0B: se o membro tardio Me+3AC / DISPID 0x2F
' retornar diferente de zero, reutiliza o Command em Me+B4 criado no
' Form_Load, define Parameters("ID_Rodada").Value e executa.
' O membro +3AC ainda nao tem nome/tipo resolvido; nao presumir o flag.
Public Function ContratoFilaEmailGanhadores(ByVal IDRodada As Long) As String
    ContratoFilaEmailGanhadores = _
        "If LateBound(Me+3AC, DISPID 0x2F) <> 0 Then " & _
        "Command(Me+B4).Parameters(""ID_Rodada"").Value = " & _
        CStr(IDRodada) & "; Execute"
End Function

' Ordem comprovada no cliente: primeiro sp_FinalizaRodada (004D1F3F),
' depois percorre GanhadoresRodada e atualiza Jogador.Premios.
' A fila de email e condicional ao membro tardio ainda nao resolvido.
' Flags +36 e +38 sao zeradas em 004D2C78 e 004D2C88.
