VERSION 1.0 CLASS
BEGIN
  MultiUse = -1  'True
  Persistable = 0  'NotPersistable
  DataBindingBehavior = 0  'vbNone
  DataSourceBehavior = 0  'vbNone
  MTSTransactionMode = 0  'NotAnMTSObject
END
Attribute VB_Name = "cSorteioRandomicoState"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = True
Attribute VB_PredeclaredId = False
Attribute VB_Exposed = False
Option Explicit

' DTO de estado parcial baseado no mapa estatico AUD-328/AUD-369.
' Esta classe nao representa o formulario original nem implementa eventos,
' timers, ADO, controles ou o slot COM ainda nao identificado (+0x7B4).

Private m_ID_Rodada As Long
Private m_QtBolaSorteada As Integer
Private m_NBolaAtual As String

Public Property Get ID_Rodada() As Long
    ID_Rodada = m_ID_Rodada
End Property

Public Property Let ID_Rodada(ByVal Value As Long)
    m_ID_Rodada = Value
End Property

Public Property Get QtBolaSorteada() As Integer
    QtBolaSorteada = m_QtBolaSorteada
End Property

Public Property Let QtBolaSorteada(ByVal Value As Integer)
    m_QtBolaSorteada = Value
End Property

Public Property Get NBolaAtual() As String
    NBolaAtual = m_NBolaAtual
End Property

Public Property Let NBolaAtual(ByVal Value As String)
    m_NBolaAtual = Value
End Property
