Attribute VB_Name = "basTimerFluxoRecuperado"
Option Explicit

' Direct branch graph projection; path ids are analytical, not native values.
' No COM calls. Empty sequence is valid only when function returns True.
Public Function CaminhoTimer(ByVal Entrada As Long, ByVal Caminho As Integer, ByRef Sequencia As String) As Boolean
    Sequencia = vbNullString
    Select Case Entrada
        Case &H004B0730
            Select Case Caminho
                Case 1: Sequencia = ""
                Case 2: Sequencia = "004B08E6"
                Case Else: Exit Function
            End Select
        Case &H004B6F90
            Select Case Caminho
                Case 1: Sequencia = ""
                Case 2: Sequencia = "004B735F;004B73E1;004B7463"
                Case Else: Exit Function
            End Select
        Case &H004B7730
            Select Case Caminho
                Case 1: Sequencia = "004B77D3;004B7984"
                Case Else: Exit Function
            End Select
        Case &H004B7C50
            Select Case Caminho
                Case 1: Sequencia = "004B7CF3;004B898B"
                Case Else: Exit Function
            End Select
        Case &H004B8C80
            Select Case Caminho
                Case 1: Sequencia = "004B8D23"
                Case 2: Sequencia = "004B8D23;004B93E0"
                Case 3: Sequencia = "004B8D23;004B95FE;004B97F0"
                Case 4: Sequencia = "004B8D23;004B9B21"
                Case Else: Exit Function
            End Select
        Case &H004B9E10
            Select Case Caminho
                Case 1: Sequencia = ""
                Case 2: Sequencia = "004B9EE3"
                Case 3: Sequencia = "004B9EE3;004B9FB9"
                Case Else: Exit Function
            End Select
        Case &H004BA3C0
            Select Case Caminho
                Case 1: Sequencia = ""
                Case 2: Sequencia = "004BAE5E"
                Case 3: Sequencia = "004BC517"
                Case Else: Exit Function
            End Select
        Case &H004D0750
            Select Case Caminho
                Case 1: Sequencia = "004D07DC;004D1789"
                Case 2: Sequencia = "004D07DC"
                Case Else: Exit Function
            End Select
        Case &H004D1D50
            Select Case Caminho
                Case 1: Sequencia = "004D1EE7;004D34D9"
                Case 2: Sequencia = "004D1EE7"
                Case Else: Exit Function
            End Select
        Case Else: Exit Function
    End Select
    CaminhoTimer = True
End Function

' Inputs are observations at branch points, not a snapshot of form state.
Public Function CaminhoIniTimer(ByVal Campo36 As Integer, ByVal V100 As Integer, ByVal V118 As Integer) As Integer
    If Campo36 = 0 Then
        CaminhoIniTimer = 1
    ElseIf V100 = 0 Then
        CaminhoIniTimer = 4
    ElseIf V118 = 0 Then
        CaminhoIniTimer = 3
    Else
        CaminhoIniTimer = 2
    End If
End Function
Public Function CaminhoUnloadTimer(ByVal Campo36 As Integer, ByVal Resposta As Long) As Integer
    CaminhoUnloadTimer = 2
    If Campo36 <> 0 And Resposta = 7 Then CaminhoUnloadTimer = 1
End Function
Public Function CaminhoSortearTimer(ByVal V2C As Integer) As Integer
    CaminhoSortearTimer = 1
    If V2C <> 0 Then CaminhoSortearTimer = 2
End Function
Public Function CaminhoTickTimer(ByVal Contador As Integer, ByVal Campo6C As Integer) As Integer
    If Contador < 90 Then
        CaminhoTickTimer = 1
    ElseIf Campo6C <> 0 Then
        CaminhoTickTimer = 2
    Else
        CaminhoTickTimer = 3
    End If
End Function
Public Function CaminhoCancelarTimer(ByVal Confirmar As Boolean, ByVal Resposta As Long) As Integer
    CaminhoCancelarTimer = 2
    If Confirmar And Resposta <> 6 Then CaminhoCancelarTimer = 1
End Function
Public Function CaminhoFinalizarTimer(ByVal Campo6C As Integer, ByVal V13C As Integer) As Integer
    CaminhoFinalizarTimer = 2
    If Campo6C = 0 And V13C <> 0 Then CaminhoFinalizarTimer = 1
End Function
