VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
END
Attribute VB_Name = "clsAdoComandoMock"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit
Private Colecao As clsAdoParametrosMock
Public ActiveConnection As Object
Public CommandType As Long
Public CommandText As String
Public Prepared As Boolean
Public TotalExecute As Long
Public FalharExecute As Boolean
Private Sub Class_Initialize()
    Set Colecao = New clsAdoParametrosMock
End Sub
Public Property Get Parameters() As clsAdoParametrosMock
    Set Parameters = Colecao
End Property
Public Function CreateParameter(ByVal Nome As String, ByVal Tipo As Long, _
    ByVal Direcao As Long, ByVal Tamanho As Long, _
    Optional ByVal Valor As Variant) As clsAdoParametroMock
    Dim P As clsAdoParametroMock
    Set P = New clsAdoParametroMock
    P.Nome = Nome
    P.TipoADO = Tipo
    P.Direcao = Direcao
    P.Tamanho = Tamanho
    RegistrarTraceMock "Create:" & Nome
    If Not IsMissing(Valor) Then P.Value = Valor
    Set CreateParameter = P
End Function
Public Function Execute(Optional ByVal Afetados As Variant, _
    Optional ByVal Params As Variant, Optional ByVal Opcoes As Variant) As Object
    ' Somente registra a chamada; nao interpreta nem executa CommandText.
    TotalExecute = TotalExecute + 1
    RegistrarTraceMock "Execute"
    If FalharExecute Then Err.Raise 5, "clsAdoComandoMock"
    Set Execute = Nothing
End Function
