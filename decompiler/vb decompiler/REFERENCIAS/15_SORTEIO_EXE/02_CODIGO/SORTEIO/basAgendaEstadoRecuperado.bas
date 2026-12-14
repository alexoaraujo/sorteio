Attribute VB_Name = "basAgendaEstadoRecuperado"
Option Explicit

' Recortes puros: entradas ja obtidas dos mocks, nenhuma operacao ADO.
' Os nomes por offset sao analiticos, nao representam layout de memoria.
Public Type EstadoAgendaRecuperado
    D44 As Date
    ID5C As Long
    ID60 As Long
    Cd64 As Integer
    Cd66 As Integer
End Type

' Form_Unload 004B6F90: flags/decisao do MsgBox.
' 004B7005-004B700B: +36 != 0 exibe mensagem; 004B70AD: &H124.
' 004B70E2-004B7131: vbNo cancela e salta a limpeza.
' 004B7158: demais respostas, slot +724 com VT_BOOL False.
Public Sub DecisaoUnload(ByVal Flag36 As Integer, ByVal Resposta As Long, _
    ByRef Cancel As Integer, ByRef ChamarSlot724 As Boolean, ByRef Prosseguir As Boolean)
    ChamarSlot724 = False
    Prosseguir = True
    If Flag36 <> 0 Then
        If Resposta = vbNo Then
            Cancel = -1
            Prosseguir = False
            Exit Sub
        End If
        ChamarSlot724 = True
    End If
End Sub

' 004B735F, 004B73E1, 004B7463: desabilita apenas estes tres timers,
' APOS as duas chamadas VBGlobal.Unload ainda nao reproduzidas.
' Este helper representa os tres efeitos, nao executa o evento de unload.
Public Sub EfeitosTimersUnload(ByRef Hora As Boolean, ByRef Inicio As Boolean, _
    ByRef Sorteio As Boolean)
    Hora = False
    Inicio = False
    Sorteio = False
End Sub

' 004CFD50: recorte apos a leitura do campo StatusRodada.
' 004D0345 grava +7C antes da comparacao. 10 e 11 aceitos.
' Retorno nativo VT_BOOL dentro de Variant; nao retorna Long.
Public Function VerRodadaJogoValidoRecuperado(ByVal Valor As Variant, _
    ByRef Status7C As Long) As Variant
    Status7C = CLng(Valor)
    VerRodadaJogoValidoRecuperado = CBool(Status7C >= 10 And Status7C <= 11)
End Function

' 004D5EC0: apos copybacks de sp_AtuInfoRodada_Config.
' +60/+66 sao argumentos ByRef; o codigo os copia a +5C/+64.
Public Sub EstadoProxSorteio(ByRef E As EstadoAgendaRecuperado, _
    ByVal DataRetornada As Date, ByVal IDRetornado As Long, ByVal CdRetornado As Integer)
    E.ID60 = IDRetornado
    E.Cd66 = CdRetornado
    E.D44 = DataRetornada ' 004D5F62 / 004D5F68
    E.Cd64 = E.Cd66       ' 004D5F7C
    E.ID5C = E.ID60       ' 004D5F90
End Sub

' 004D6173-004D6216: compara Trim(data local) a BSTR vazio.
' A data e convertida para texto pelo runtime/locale; nao testar zero numerico.
Public Function ResultadoProxSorteio(ByVal DataRetornada As Date) As Boolean
    ResultadoProxSorteio = (Trim$(CStr(DataRetornada)) <> vbNullString)
End Function

' 004D6DA0: recorte de estado apos atualizacao do binder e Recordset.EOF.
' DataSelecionada vem do texto retornado pelo DISPID -517 do combo.
' O ramo EOF nao altera +5C ou +64.
Public Sub EstadoProximaProgramacao(ByRef E As EstadoAgendaRecuperado, _
    ByVal EOFValor As Boolean, ByVal IDSelecionado As Variant, _
    ByVal CdSelecionado As Variant, ByVal TextoData As String, ByRef Legenda As String)
    If EOFValor Then
        E.Cd66 = 0 ' 004D776C
        E.ID60 = 0 ' 004D777C
        E.D44 = CDate(Empty) ' 004D77A4
        Legenda = "Pr" & ChrW$(243) & "x "
    Else
        E.Cd66 = CInt(CdSelecionado) ' 004D72FD
        E.ID60 = CLng(IDSelecionado) ' 004D7482
        E.D44 = CDate(TextoData) ' 004D74F3
        Legenda = "Pr" & ChrW$(243) & "x " & Format$(E.D44, "dd/mm") & " - " & Format$(E.D44, "hh:mm:ss")
    End If
End Sub

' Form_Load 004B5002..004B5412: BSTR get/put no proprio Me.
' Caption e o nome candidato; Major/Minor/Revision em Integer.
Public Function TituloComVersaoRecuperado(ByVal TituloAnterior As String, _
    ByVal Major As Integer, ByVal Minor As Integer, ByVal Revision As Integer) As String
    TituloComVersaoRecuperado = TituloAnterior & " (" & CStr(Major) & "." & CStr(Minor) & "." & CStr(Revision) & ")"
End Function
