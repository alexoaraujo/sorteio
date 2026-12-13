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
