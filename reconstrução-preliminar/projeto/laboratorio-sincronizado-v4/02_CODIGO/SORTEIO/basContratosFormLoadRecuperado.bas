Attribute VB_Name = "basContratosFormLoadRecuperado"
Option Explicit

' Inventario offline: nao instancia Command nem executa SQL.
' Form_Load 004B4F50. Offsets identificam campos da instancia original.
' O valor inicial do Variant e distinto do tipo ADO.
Public Type ParamFormLoad
    Nome As String
    TipoADO As Long
    Direcao As Long
    Tamanho As Long
    TipoVariant As Integer
    CreateVA As String
End Type

Public Function ContratoFormLoad(ByVal Campo As String, ByRef Texto As String, _
    ByRef TipoComando As Long, ByRef P() As ParamFormLoad) As Boolean
    Texto = vbNullString
    TipoComando = 0
    Erase P
    Select Case UCase$(Campo)
        Case "B4"
            Texto = "INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)"
            TipoComando = 1
            ReDim P(1 To 1)
            Definir P(1), "ID_Rodada", 3, 1, 0, 10, "004B57B0"
        Case "A8"
            Texto = "sp_Creditos"
            TipoComando = 4
            ReDim P(1 To 6)
            Definir P(1), "Cd_Jogador", 3, 1, 4, 2, "004B5B81"
            Definir P(2), "Qt", 3, 1, 4, 2, "004B5D0C"
            Definir P(3), "Valor", 5, 1, 0, 2, "004B5E97"
            Definir P(4), "ID", 16, 1, 0, 2, "004B6022"
            Definir P(5), "Obs", 200, 1, 255, 8, "004B61B3"
            Definir P(6), "Cd_Usuario", 129, 1, 4, 8, "004B6341"
        Case "A4"
            Texto = "UPDATE Rodadas SET Dt_IniSorteio = ? WHERE ID_Rodada = ?"
            TipoComando = 1
            ReDim P(1 To 2)
            Definir P(1), "Dt_IniSorteio", 7, 1, 0, 10, "004B6711"
            Definir P(2), "ID_Rodada", 3, 1, 4, 10, "004B689C"
        Case Else
            Exit Function
    End Select
    ContratoFormLoad = True
End Function

Private Sub Definir(ByRef P As ParamFormLoad, ByVal Nome As String, _
    ByVal TipoADO As Long, ByVal Direcao As Long, ByVal Tamanho As Long, _
    ByVal VT As Integer, ByVal VA As String)
    P.Nome = Nome
    P.TipoADO = TipoADO
    P.Direcao = Direcao
    P.Tamanho = Tamanho
    P.TipoVariant = VT
    P.CreateVA = VA
End Sub
