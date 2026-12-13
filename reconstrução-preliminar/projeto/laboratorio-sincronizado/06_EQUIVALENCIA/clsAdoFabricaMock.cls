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
Public TotalRecordsets As Long
Public ProximoRecordset As clsAdoRecordsetMock
Public Function NovoComando() As Object
    Dim C As clsAdoComandoMock
    Set C = New clsAdoComandoMock
    TotalCriado = TotalCriado + 1
    RegistrarTraceMock "NovoComando"
    Set NovoComando = C
End Function

Public Function NovoRecordset() As Object
    Dim R As clsAdoRecordsetMock
    If ProximoRecordset Is Nothing Then
        Set R = New clsAdoRecordsetMock
    Else
        Set R = ProximoRecordset
        Set ProximoRecordset = Nothing
    End If
    TotalRecordsets = TotalRecordsets + 1
    RegistrarTraceMock "NovoRecordset"
    Set NovoRecordset = R
End Function
