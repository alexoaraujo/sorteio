Attribute VB_Name = "basEnvJogoBingoRecuperado"
Option Explicit

' 0047B890: inicializa Variant global 004DC038.
' 0047B8DD VT_BSTR "Empty", nao o valor vbEmpty.
Public Function EstadoInicialAmbiente() As Variant
    EstadoInicialAmbiente = Array("Empty") ' 0047B90C / 0047B925
End Function

' 0047ACD0: nomes das propriedades do DataEnvironment_Initialize.
' Sem valores de conexao, sem abrir conexao; o designer nao foi recriado.
Public Function PropriedadesConexaoRecuperadas() As Variant
    PropriedadesConexaoRecuperadas = Array("Data Source", "Initial Catalog", "User ID", "Password")
End Function

' 0047ACD0: static normal-path projection, no actual ADO calls.
Public Function SlotsInicializacaoAmbiente() As Variant
    SlotsInicializacaoAmbiente = Array(&H1C&, &H28&, &H20&, &H1C&, &H28&, &H20&, &H1C&, &H28&, &H20&, &H1C&, &H28&, &H20&, &H20&, &H50&)
End Function

Public Function OpcoesAberturaAmbiente() As Long
    OpcoesAberturaAmbiente = -1 ' 0047B587
End Function

' Slots 6F8/6FC are still candidates; native destinations are verified.
Public Function DestinosMethodLinkAmbiente() As Variant
    DestinosMethodLinkAmbiente = Array(&H47ACD0, &H47B890)
End Function

' Original VBA _ErrObject TypeLib, 0047B720 / 0047B787.
Public Function SlotsErroAmbiente() As Variant
    SlotsErroAmbiente = Array(&H1C&, &H44&)
End Function

' Projection of the re-raise argument contract; no actual Err.Raise.
Public Function NumeroRepropagadoAmbiente(ByVal Numero As Long) As Long
    NumeroRepropagadoAmbiente = Numero
End Function

' Projection of recovered IDispatch flags; not an invocation implementation.
Public Function FlagsDespachoRecuperado(ByVal ComRetorno As Boolean, ByVal Setter As Boolean) As Long
    If Setter Then
        FlagsDespachoRecuperado = 4
    ElseIf ComRetorno Then
        FlagsDespachoRecuperado = 3
    Else
        FlagsDespachoRecuperado = 1
    End If
End Function

' Contract projection only: HRESULTs that trigger the property-put fallback.
Public Function RequerFallbackPropertyPut(ByVal Resultado As Long) As Boolean
    RequerFallbackPropertyPut = (Resultado = &H80020003 Or Resultado = &H8002000E)
End Function

' IRecordInfo x86 field access slots, not IDispatch.
Public Function SlotsRecordInfoRecuperados() As Variant
    SlotsRecordInfoRecuperados = Array(&H28&, &H2C&, &H30&)
End Function

' ADO 2.5 original FUNCDESC: Properties.Item +28h, Property.Value Let +20h.
Public Function SlotsPropriedadeAdoOriginal() As Variant
    SlotsPropriedadeAdoOriginal = Array(&H28&, &H1C&, &H20&)
End Function

' Connection15.Open: original explicit TypeLib defaults, not connection values.
Public Function DefaultsOpenAdoOriginal() As Variant
    DefaultsOpenAdoOriginal = Array("", "", "", -1&)
End Function
