Attribute VB_Name = "basAdoCopybacksRecuperados"
Option Explicit

' Adaptadores puros das conversoes de saida dos binders ADO.
' Os argumentos Variant devem ser os valores ja lidos de Parameter.Value.
' Nenhuma conexao, Command ou procedure SQL e criada/executada aqui.

' sp_SORTEIO (0049EF10): quatro parametros Direction=adParamOutput.
' Copybacks nativos: 004A0ABD, 004A0C39, 004A0DB9 e 004A0F3A.
Public Sub CopiarSaidasSpSorteio(ByVal VCdJogada As Variant, _
    ByVal VQtJogadoresParaBater As Variant, ByVal VCartela As Variant, _
    ByVal VFimRodada As Variant, ByRef CdJogada As Integer, _
    ByRef QtJogadoresParaBater As Integer, ByRef Cartela As String, _
    ByRef FimRodada As Boolean)
    CdJogada = CInt(VCdJogada) ' __vbaI2Var
    QtJogadoresParaBater = CInt(VQtJogadoresParaBater) ' __vbaI2Var
    Cartela = CStr(VCartela) ' __vbaStrVarMove / __vbaStrMove
    FimRodada = CBool(VFimRodada) ' __vbaBoolVar
End Sub

' sp_AtuInfoRodada_Config (004A4860): tres parametros Direction=adParamInputOutput.
' Copybacks nativos: 004A5772, 004A58FC e 004A5A88.
Public Sub CopiarSaidasAtuInfoRodadaConfig(ByVal VData As Variant, _
    ByVal VIdProgramacao As Variant, ByVal VCdRodada As Variant, _
    ByRef Data As Date, ByRef IdProgramacao As Long, ByRef CdRodada As Integer)
    Data = CDate(VData) ' __vbaDateVar
    IdProgramacao = CLng(VIdProgramacao) ' __vbaI4Var
    CdRodada = CInt(VCdRodada) ' __vbaI2Var
End Sub

' 004A0FE0: Err.Number lido em +1C e passado a Err.Raise em +44.
' O binario passa Missing nos quatro argumentos opcionais.
Public Sub ReemitirErroOriginal(ByVal Numero As Long)
    Err.Raise Numero
End Sub
