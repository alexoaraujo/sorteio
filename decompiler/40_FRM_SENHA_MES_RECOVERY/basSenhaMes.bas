Attribute VB_Name = "basSenhaMes"
Option Explicit

' Scaffold isolado. Não implementa geração, derivação, validação ou persistência
' de senha. O adaptador real permanece deliberadamente desconectado.

Public Enum SenhaMesResult
    smNotConfigured = 0
End Enum

Public Function SenhaMes_SubmitMock(ByVal candidate As String) As SenhaMesResult
    ' O argumento é deliberadamente ignorado; não registrar nem persistir.
    SenhaMes_SubmitMock = smNotConfigured
End Function
