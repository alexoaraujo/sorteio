VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoFabricaMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Public TotalCriado As Long
Public Function NovoComando() As Object
    Dim C As clsAdoComandoMock
    Set C = New clsAdoComandoMock
    TotalCriado = TotalCriado + 1
    RegistrarTraceMock "NovoComando"
    Set NovoComando = C
End Function
