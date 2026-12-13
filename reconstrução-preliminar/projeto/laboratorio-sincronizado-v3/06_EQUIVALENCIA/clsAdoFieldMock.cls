VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoFieldMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Public Nome As String
Public FalharLeitura As Boolean
Private V As Variant
Public Property Let Value(ByVal Novo As Variant)
    V = Novo
End Property
Public Property Get Value() As Variant
    RegistrarTraceMock "Field:" & Nome
    If FalharLeitura Then Err.Raise 5, "clsAdoFieldMock"
    Value = V
End Property
