Attribute VB_Name = "basEstadoFormularioRecuperado"
Option Explicit

' Recortes offline do frmSorteioRandomico, sem dependencias OCX/ADO.
' Os nomes Fxx/Dxx sao rotulos por offset, NAO layout binario da UDT.
' Nao usar CopyMemory nem mapear esta UDT sobre a instancia COM.
Public Type EstadoFormularioRecuperado
    F34 As Integer
    F36 As Integer
    F38 As Integer
    F3A As Integer
    D3C As Date
    D44 As Date
    D4C As Date
    ID5C As Long
    Cd64 As Integer
    F6C As Integer
    ID70 As Long
    Cd74 As Integer
    Tipo78 As Long
    Contador9C As Integer
End Type

' 004B4F50: somente inicializacao dos escalares, na ordem observada.
Public Sub EstadoFormLoad(ByRef E As EstadoFormularioRecuperado)
    E.F34 = -1 ' 004B54A8
    E.F3A = -1 ' 004B54B8
    E.F36 = 0  ' 004B54C8
    E.F38 = 0  ' 004B54D8
    E.F6C = 0  ' 004B54E8
    E.Cd74 = 0 ' 004B54F8
End Sub

' 004B7C50: predicados do primeiro trecho do timer.
' DataInterna deve ser a data JA sincronizada quando a condicao exige.
' Chamadas externas omitidas; os tres resultados sao sinais independentes.
Public Function RequerSincronizarRelogio(ByRef E As EstadoFormularioRecuperado) As Boolean
    RequerSincronizarRelogio = (E.F34 <> 0 Or E.F38 <> 0)
End Function

Public Function RequerSlot740(ByRef E As EstadoFormularioRecuperado) As Boolean
    RequerSlot740 = (E.F36 <> 0 And E.F38 = 0) ' 004B7D76..004B7D99
End Function

Public Function RequerVerificarPausa(ByRef E As EstadoFormularioRecuperado, _
    ByVal DataInterna As Date) As Boolean
    If RequerSlot740(E) Then Exit Function ' ramo exclusivo, 004B7DDB
    If E.F38 = 0 Then Exit Function
    RequerVerificarPausa = (Second(DataInterna) = 0 Or Second(DataInterna) = 30)
    ' 004B7E1C..004B7EF1
End Function

' 004BA3C0: recorte da leitura da programacao; valores ja convertidos.
Public Sub EstadoProgramacaoInicial(ByRef E As EstadoFormularioRecuperado, _
    ByVal IDProgramacao As Long, ByVal CdRodada As Integer, ByVal Dt As Date)
    E.F34 = 0 ' 004BA53F
    E.ID5C = IDProgramacao ' 004BA6AA
    E.Cd64 = CdRodada ' 004BA82E
    E.D44 = Dt ' 004BA9B3
    E.D4C = E.D44 ' 004BA9E2 / 004BA9E8
End Sub

' Recorte do ramo de falha em IniciaRodada (004BAEB2..004BAEE2).
Public Sub EstadoFalhaInicializacao(ByRef E As EstadoFormularioRecuperado)
    E.F3A = -1
    E.F36 = 0
    E.F38 = 0
    E.F6C = 0
End Sub

' 004BB379..004BB806: valores lidos do resultado de rsInfoRodadaAtual.
Public Sub EstadoDadosRodada(ByRef E As EstadoFormularioRecuperado, _
    ByVal IDRodada As Long, ByVal DtIni As Date, ByVal CdRodada As Integer, ByVal Tipo As Long)
    E.ID70 = IDRodada
    E.D3C = DtIni
    E.Cd74 = CdRodada
    E.Tipo78 = Tipo
End Sub

' 004D4E40: AtuInfoRodada, recorte de leitura dos tres campos.
Public Sub EstadoAtualizaInfo(ByRef E As EstadoFormularioRecuperado, _
    ByVal IDRodada As Long, ByVal CdRodada As Integer, ByVal Tipo As Long)
    E.ID70 = IDRodada ' 004D51E3
    E.Cd74 = CdRodada ' 004D5367
    E.Tipo78 = Tipo ' 004D54EC
End Sub

' 004D1D50: recorte APOS as operacoes de persistencia nao reproduzidas.
Public Sub EstadoPosFinalizacao(ByRef E As EstadoFormularioRecuperado)
    E.F36 = 0 ' 004D2C78
    E.F38 = 0 ' 004D2C88
End Sub


' 004BABAE..004BABF2: arg_C != 0 desvia da criacao.
' Quando arg_C = 0, slot Me+7C0 deve retornar True para chamar
' sp_NovaRodada; o significado funcional do slot continua sem nome.
Public Function DeveChamarSpNovaRodada(ByVal ArgC As Integer, _
    ByVal ResultadoSlot7C0 As Boolean) As Boolean
    DeveChamarSpNovaRodada = (ArgC = 0 And ResultadoSlot7C0)
End Function
