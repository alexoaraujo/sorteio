VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoParametrosMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Private Itens As Collection
Private Sub Class_Initialize()
    Set Itens = New Collection
End Sub
Public Sub Append(ByVal P As clsAdoParametroMock)
    Itens.Add P, P.Nome
    RegistrarTraceMock "Append:" & P.Nome
End Sub
Public Property Get Item(ByVal Chave As Variant) As clsAdoParametroMock
Attribute Item.VB_UserMemId = 0
    ' ADO ordinal zero; Collection ordinal um.
    If VarType(Chave) = vbString Then
        Set Item = Itens.Item(Chave)
    Else
        Set Item = Itens.Item(CLng(Chave) + 1)
    End If
End Property
Public Property Get Count() As Long
    Count = Itens.Count
End Property
