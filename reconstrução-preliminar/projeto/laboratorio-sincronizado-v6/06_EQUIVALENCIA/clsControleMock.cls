VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsControleMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Private ValorEnabled As Boolean
Private ValorTexto As String
Public FalharTexto As Boolean
Public Property Let Enabled(ByVal V As Boolean)
    ValorEnabled = V
    If V Then
        RegistrarTraceMock "Enabled=True"
    Else
        RegistrarTraceMock "Enabled=False"
    End If
End Property
Public Property Get Enabled() As Boolean
    Enabled = ValorEnabled
End Property
Public Property Let Text(ByVal V As String)
    If FalharTexto Then Err.Raise 5, "clsControleMock", "Injected failure"
    ValorTexto = V
    RegistrarTraceMock "Text=" & V
End Property
Public Property Get Text() As String
    Text = ValorTexto
End Property
