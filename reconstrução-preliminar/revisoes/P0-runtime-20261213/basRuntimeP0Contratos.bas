' Projeções de contrato, sem chamadas COM ou SQL.
' Fonte: revisão P0-runtime-20261213. Não é fonte original VB6.
Attribute VB_Name = "basRuntimeP0Contratos"
Option Explicit
Public Const RuntimeSlot30Target As Long = &H660851EF
Public Const RuntimeCleanupBytes As Long = 32
Public Const RuntimeCleanupBstrCount As Long = 3
Public Const RuntimeErrorInfoFactory As Long = &H660D8351
Public Const RuntimeConstructor As Long = &H660850C6
Public Const ConnectionPointAdviseSlotABI As Long = &H14
' Não mapear slot ABI para callsite sem receptor demonstrado.
Public Function ClassificarSlot30(ByVal Arg1 As Long) As String
    Select Case Arg1
        Case &H2D: ClassificarSlot30 = "66074B39; condicional 660516EB"
        Case &H44: ClassificarSlot30 = "66084D9A"
        Case Else: ClassificarSlot30 = "6603488A"
    End Select
End Function
' Nenhuma projeção de efeito de negócio ou ownership dinâmico.
