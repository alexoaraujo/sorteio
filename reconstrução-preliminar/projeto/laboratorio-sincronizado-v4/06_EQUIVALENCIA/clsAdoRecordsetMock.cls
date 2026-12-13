VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoRecordsetMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Private Linhas As Collection
Private Posicao As Long
Private Aberto As Boolean
Public ActiveConnection As Object
Public CursorLocation As Long
Public CursorType As Long
Public LockType As Long
Public TotalOpen As Long
Public TotalClose As Long
Public FalharClose As Boolean
Public TotalRequery As Long
Public TotalClone As Long
Public FalharOpen As Boolean
Public FalharRequery As Boolean
Public FalharClone As Boolean
Public UltimaOpcao As Variant
Public FonteTexto As String
Public FonteObjeto As Object
Private Sub Class_Initialize()
    Set Linhas = New Collection
End Sub
Public Sub AdicionarLinha(ByVal F As clsAdoFieldsMock)
    Linhas.Add F
End Sub
Public Sub Open(ByVal Source As Variant, Optional ByVal Conexao As Variant, _
    Optional ByVal Cursor As Variant, Optional ByVal Lock As Variant, _
    Optional ByVal Opcoes As Variant)
    TotalOpen = TotalOpen + 1
    RegistrarTraceMock "RS.Open"
    If FalharOpen Then Err.Raise 5, "clsAdoRecordsetMock.Open"
    If Aberto Then Err.Raise 5, "clsAdoRecordsetMock.Open"
    If IsObject(Source) Then
        Set FonteObjeto = Source
    Else
        FonteTexto = CStr(Source)
    End If
    UltimaOpcao = Opcoes
    Aberto = True
    Posicao = 1
End Sub
Private Sub ExigirAberto()
    If Not Aberto Then Err.Raise 5, "clsAdoRecordsetMock"
End Sub
Public Property Get BOF() As Boolean
    ExigirAberto
    BOF = (Linhas.Count = 0 Or Posicao < 1)
End Property
Public Property Get EOF() As Boolean
    ExigirAberto
    EOF = (Linhas.Count = 0 Or Posicao > Linhas.Count)
End Property
Public Property Get Fields() As clsAdoFieldsMock
    ExigirAberto
    If BOF Or EOF Then Err.Raise 5, "clsAdoRecordsetMock.Fields"
    Set Fields = Linhas.Item(Posicao)
End Property
Public Sub MoveNext()
    ExigirAberto
    If EOF Then Err.Raise 5, "clsAdoRecordsetMock.MoveNext"
    Posicao = Posicao + 1
    RegistrarTraceMock "RS.MoveNext"
End Sub
Public Sub Requery(Optional ByVal Opcoes As Variant)
    ExigirAberto
    TotalRequery = TotalRequery + 1
    RegistrarTraceMock "RS.Requery"
    If FalharRequery Then Err.Raise 5, "clsAdoRecordsetMock.Requery"
    UltimaOpcao = Opcoes
    Posicao = 1
End Sub
Public Function Clone(Optional ByVal Lock As Variant) As Object
    Dim R As clsAdoRecordsetMock, F As clsAdoFieldsMock
    ExigirAberto
    TotalClone = TotalClone + 1
    RegistrarTraceMock "RS.Clone"
    If FalharClone Then Err.Raise 5, "clsAdoRecordsetMock.Clone"
    Set R = New clsAdoRecordsetMock
    For Each F In Linhas
        R.AdicionarLinha F
    Next F
    R.CursorLocation = CursorLocation
    R.CursorType = CursorType
    R.LockType = LockType
    Set R.ActiveConnection = ActiveConnection
    R.IniciarClone
    Set Clone = R
End Function
Public Sub IniciarClone()
    ' Convencao do mock: cursor independente, linhas compartilhadas.
    Aberto = True
    Posicao = 1
End Sub

' Fixture models only closed/open (0/1), not asynchronous state flags.
Public Property Get State() As Long
    If Aberto Then State = 1
End Property
Public Sub Close()
    TotalClose = TotalClose + 1
    RegistrarTraceMock "RS.Close"
    If FalharClose Then Err.Raise 5, "clsAdoRecordsetMock.Close"
    ExigirAberto
    Aberto = False
    Posicao = 0
End Sub
