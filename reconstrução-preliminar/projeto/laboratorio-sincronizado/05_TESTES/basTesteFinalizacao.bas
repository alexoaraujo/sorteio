Attribute VB_Name = "basTesteFinalizacao"
Option Explicit

' Testes puros de montagem de SQL; nao executam comandos.
Public Sub TestarMontagemFinalizacao()
    Debug.Assert MontarSqlAtualizaPremios(CCur(12.5), 42) = _
        "UPDATE Jogador SET Premios = Premios + 12.50 WHERE Cd_Jogador = 42"
    Debug.Assert InStr(1, DescricaoConsultaGanhadores(42), _
        "FROM GanhadoresRodada Gan LEFT JOIN Jogador Jog", vbTextCompare) > 0
    Debug.Assert InStr(1, DescricaoConsultaGanhadores(42), _
        "CadFranquia.EMail_FromName", vbTextCompare) > 0
    Debug.Assert Right$(DescricaoConsultaGanhadores(42), 24) = "WHERE Gan.ID_Rodada = 42"
    Debug.Assert InStr(1, ContratoFilaEmailGanhadores(42), _
        "Parameters(""ID_Rodada"").Value = 42", vbTextCompare) > 0
End Sub
