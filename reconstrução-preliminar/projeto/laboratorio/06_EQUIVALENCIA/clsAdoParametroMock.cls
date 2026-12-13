VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoParametroMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Public Nome As String
Public TipoADO As Long
Public Direcao As Long
Public Tamanho As Long
Private V As Variant
Public FalharLeitura As Boolean
Public Property Let Value(ByVal Novo As Variant)
    V = Novo
    RegistrarTraceMock "Value:" & Nome & ":" & CStr(VarType(V))
End Property
Public Property Get Value() As Variant
    RegistrarTraceMock "Read:" & Nome
    If FalharLeitura Then Err.Raise 5, "clsAdoParametroMock"
    Value = V
End Property
