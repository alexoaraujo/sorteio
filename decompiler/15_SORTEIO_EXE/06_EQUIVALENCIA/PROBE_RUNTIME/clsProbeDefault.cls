VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsProbeDefault"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Private Dado As Variant
Public Leituras As Long
Public Falhar As Boolean
Public Sub Configurar(ByVal V As Variant)
    Dado = V
    Leituras = 0
End Sub
Public Property Get Value() As Variant
Attribute Value.VB_UserMemId = 0
    Leituras = Leituras + 1
    If Falhar Then Err.Raise 5, "clsProbeDefault.Value"
    Value = Dado
End Property

Private Sub Class_Terminate()
    ProbeTerminacoes = ProbeTerminacoes + 1
End Sub
