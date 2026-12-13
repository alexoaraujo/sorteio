VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoFieldsMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Private Itens As Collection
Private Sub Class_Initialize()
    Set Itens = New Collection
End Sub
Public Sub Adicionar(ByVal Nome As String, ByVal V As Variant)
    Dim F As clsAdoFieldMock
    Set F = New clsAdoFieldMock
    F.Nome = Nome
    F.Value = V
    Itens.Add F, Nome
End Sub
Public Property Get Item(ByVal Chave As Variant) As clsAdoFieldMock
Attribute Item.VB_UserMemId = 0
    ' ADO Fields usa indices numericos base zero; Collection usa base um.
    If VarType(Chave) = vbString Then
        Set Item = Itens.Item(Chave)
    Else
        Set Item = Itens.Item(CLng(Chave) + 1)
    End If
End Property
Public Property Get Count() As Long
    Count = Itens.Count
End Property
