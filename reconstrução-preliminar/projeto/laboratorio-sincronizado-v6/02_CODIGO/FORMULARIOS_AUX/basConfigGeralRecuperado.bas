Attribute VB_Name = "basConfigGeralRecuperado"
Option Explicit

' 0047B960: Boolean True -> DISPID 15, accessor +37C.
Public Function ConfigContratoCombo() As Variant
    ConfigContratoCombo = Array(&H37C&, 15&, True)
End Function

' 0047BCB0: recortes de predicados e ordem de propriedades; nenhum SQL.
Public Function ConfigUsaTurnoNull(ByVal Valor As Variant) As Boolean
    ConfigUsaTurnoNull = IsNull(Valor)
End Function

' 0047CE4C..0047CE69: pergunta somente se primeiro Word nao zero,
' segundo Word zero. 0047CEF5: aceita vbYes. Nomes dos slots nao provados.
Public Function ConfigPerguntaVenda(ByVal Resultado700 As Integer, _
    ByVal Resultado708 As Integer) As Boolean
    ConfigPerguntaVenda = (Resultado700 <> 0 And Resultado708 = 0)
End Function
Public Function ConfigConfirmaVenda(ByVal Resposta As Long) As Boolean
    ConfigConfirmaVenda = (Resposta = vbYes)
End Function

' 0047D3E0: contrato de fechamento candidato, nao chama COM real.
Public Function ConfigContratoFechar() As Variant
    ConfigContratoFechar = Array("004DCB20", &H10&, "Me")
End Function

' 0047D770: ambos Words nao zero produzem aviso de config inexistente.
Public Function ConfigInexistente(ByVal Resultado34 As Integer, _
    ByVal Resultado50 As Integer) As Boolean
    ConfigInexistente = (Resultado34 <> 0 And Resultado50 <> 0)
End Function

' Recortes de formatacao para entrada Currency ja convertida.
Public Function ConfigTextoMonetario(ByVal V As Currency) As String
    ConfigTextoMonetario = Format$(V, "#0.00")
End Function

' 0047FC00 HabilitaControles: 8 pares, um setter +94 e outro DISPID.
' Descreve os receptores e valor, sem chamar controles.
Public Function ConfigParesHabilitar(ByVal Habilitar As Boolean) As Variant
    ConfigParesHabilitar = Array( _
        Array(&H2FC&, &H32C&, Habilitar), Array(&H300&, &H334&, Habilitar), _
        Array(&H304&, &H33C&, Habilitar), Array(&H308&, &H344&, Habilitar), _
        Array(&H30C&, &H34C&, Habilitar), Array(&H310&, &H354&, Habilitar), _
        Array(&H314&, &H35C&, Habilitar), Array(&H318&, &H364&, Habilitar))
End Function

' 00480660, 004809A0, 00481000, 00481340, 00481680:
' os cinco eventos passam KeyAscii ByRef a Me+714. Corpo desse slot
' nao identificado. Nao altera KeyAscii neste catalogo.
Public Function ConfigSlotKeyPress(ByVal VA As String) As Long
    Select Case VA
        Case "00480660", "004809A0", "00481000", "00481340", "00481680"
            ConfigSlotKeyPress = &H714&
    End Select
End Function

' 00480CE0: caso separado; ponto ASCII vira virgula.
Public Sub ConfigCartelaKeyPress(ByRef KeyAscii As Integer)
    If KeyAscii = Asc(".") Then KeyAscii = Asc(",")
End Sub

' 004819C0: array com BSTR literal "Empty", nao VT_EMPTY.
Public Function ConfigRegistroVazio() As Variant
    ConfigRegistroVazio = Array("Empty")
End Function
