Attribute VB_Name = "basFluxoProgramacaoRecuperado"
Option Explicit
' Reconstrucao semantica parcial, nao fonte original.
' Usar somente com recordsets de teste; nao conectado ao VBP original.
' Adaptacao: valores de controles e formatacao SQL recebidos do chamador.
Public Function CamposProgramacao() As Variant
    CamposProgramacao = Array("Data", "Vl_Cartela", "Vl_Serie", "Vl_Linha", "Vl_Bingo", "Qt_BolaMaxima", "TipoSerie", "Qt_CartJogador", "TipoRodada", "Fl_HabilitarPreVenda", "Situacao")
End Function

' Form_Load 00497xxx; CreateParameter +48, 004985ED..00499501.
Public Sub ConfigurarInsercao(ByVal cmd As Object)
    Dim nomes As Variant, tipos As Variant, tamanhos As Variant, i As Long
    nomes = CamposProgramacao()
    tipos = Array(7, 6, 6, 6, 6, 2, 16, 3, 16, 2, 16)
    tamanhos = Array(0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0)
    cmd.CommandType = 1
    cmd.CommandText = "INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, " & _
        "Qt_BolaMaxima, TipoSerie, Qt_CartJogador, TipoRodada, Fl_habilitarPreVenda, Situacao) " & _
        "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)"
    For i = 0 To 10
        cmd.Parameters.Append cmd.CreateParameter(CStr(nomes(i)), CLng(tipos(i)), 1, CLng(tamanhos(i)))
    Next i
End Sub

' 00495356 Filter; 004953CC EOF; 004954B8 AddNew.
' 004957CD..004961A3 atribuicoes; 00496286 Update.
' Uma iteracao isolada. O filtro SQL e fornecido externamente.
Public Sub GerarRegistro(ByVal rs As Object, ByVal instante As Date, _
    ByVal filtroData As String, ByVal valores As Variant, ByRef quantidade As Long)
    Dim nomes As Variant, i As Long
    nomes = CamposProgramacao()
    rs.Filter = filtroData
    If rs.EOF Then
        rs.AddNew
        quantidade = quantidade + 1
    End If
    rs.Fields("Data").Value = instante
    For i = 1 To 8
        rs.Fields(CStr(nomes(i))).Value = valores(i - 1)
    Next i
    rs.Fields("Fl_HabilitarPreVenda").Value = True
    rs.Fields("Situacao").Value = 0
    rs.Update
End Sub

' 00495276..00495281: limite inclusivo.
Public Function DentroDoPeriodo(ByVal atual As Date, ByVal final As Date) As Boolean
    DentroDoPeriodo = (atual <= final)
End Function

' 00496340 rtcDateAdd; 00496350 copyback; 0049636F backedge.
Public Function ProximoHorario(ByVal atual As Date, ByVal intervalo As Double) As Date
    ProximoHorario = DateAdd("n", intervalo, atual)
End Function

' 004918E8 Clone; 00491AA0 EOF; 00493892 Execute; 00493912 MoveNext.
' Nucleo de copia somente; DELETE e confirmacao deliberadamente excluidos.
' Destino deve ser um comando de teste previamente configurado.
Public Sub CopiarProgramacao(ByVal rs As Object, ByVal cmd As Object)
    Dim copia As Object, nomes As Variant, i As Long
    nomes = CamposProgramacao()
    Set copia = rs.Clone
    If Not (copia.BOF And copia.EOF) Then copia.MoveFirst
    Do Until copia.EOF
        For i = 0 To 10
            cmd.Parameters(CStr(nomes(i))).Value = copia.Fields(CStr(nomes(i))).Value
        Next i
        cmd.Execute , , -1
        DoEvents
        copia.MoveNext
    Loop
    Set copia = Nothing
End Sub

' 0049A4CF..0049A50F dispatch; 0049A53A Sort.
Public Sub OrdenarPelaColuna(ByVal rs As Object, ByVal grd As Object, ByVal indice As Integer)
    rs.Sort = grd.Columns(indice).DataField
End Sub
