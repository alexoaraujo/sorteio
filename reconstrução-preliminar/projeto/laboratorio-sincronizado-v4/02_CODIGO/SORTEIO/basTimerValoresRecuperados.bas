Attribute VB_Name = "basTimerValoresRecuperados"
Option Explicit

' Contrato estatico: nao chama controles, nao representa caminho executado.
' frmSorteioRandomico.frm blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840
Public Function ContratoTimerValor(ByVal CallVA As Long, ByRef Controle As String, ByRef Enabled As Boolean) As Boolean
    Controle = vbNullString
    Enabled = False
    Select Case CallVA
        Case &H004B08E6: Controle = "tmrSorteio": Enabled = False ' push 004B08D5
        Case &H004B735F: Controle = "tmrHora": Enabled = False ' push 004B734E
        Case &H004B73E1: Controle = "tmrIniSorteio": Enabled = False ' push 004B73D0
        Case &H004B7463: Controle = "tmrSorteio": Enabled = False ' push 004B7452
        Case &H004B77D3: Controle = "tmrRelogio": Enabled = False ' push 004B77C2
        Case &H004B7984: Controle = "tmrRelogio": Enabled = True ' push 004B7973
        Case &H004B7CF3: Controle = "tmrHora": Enabled = False ' push 004B7CE2
        Case &H004B898B: Controle = "tmrHora": Enabled = True ' push 004B897A
        Case &H004B8D23: Controle = "tmrIniSorteio": Enabled = False ' push 004B8D12
        Case &H004B93E0: Controle = "tmrIniSorteio": Enabled = True ' push 004B93CF
        Case &H004B95FE: Controle = "tmrIniSorteio": Enabled = False ' push 004B95ED
        Case &H004B97F0: Controle = "tmrSorteio": Enabled = True ' push 004B97DF
        Case &H004B9B21: Controle = "tmrIniSorteio": Enabled = True ' push 004B9B10
        Case &H004B9EE3: Controle = "tmrSorteio": Enabled = False ' push 004B9ED2
        Case &H004B9FB9: Controle = "tmrIniSorteio": Enabled = True ' push 004B9FA8
        Case &H004BAE5E: Controle = "tmrSorteio": Enabled = False ' push 004BAE4D
        Case &H004BC517: Controle = "tmrIniSorteio": Enabled = True ' push 004BC506
        Case &H004D07DC: Controle = "tmrSorteio": Enabled = False ' push 004D07CB
        Case &H004D1789: Controle = "tmrSorteio": Enabled = True ' push 004D1778
        Case &H004D1EE7: Controle = "tmrSorteio": Enabled = False ' push 004D1ED6
        Case &H004D34D9: Controle = "tmrIniSorteio": Enabled = True ' push 004D34C8
        Case Else: Exit Function
    End Select
    ContratoTimerValor = True
End Function
