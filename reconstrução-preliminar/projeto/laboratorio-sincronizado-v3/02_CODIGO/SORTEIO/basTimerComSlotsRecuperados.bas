Attribute VB_Name = "basTimerComSlotsRecuperados"
Option Explicit

' Adaptadores tardios para testes com mocks/objetos fornecidos pelo chamador.
' Correspondem a slots resolvidos no PE; nao instanciam controles nem ADO.
' Timer.Enabled: VB6._Timer +5C; Label.Caption: VB6._Label +54;
' TextBox.Text: VB6._TextBox +A4.

Public Sub TimerEnabled(ByVal TimerControl As Object, ByVal Enabled As Boolean)
    TimerControl.Enabled = Enabled
End Sub

Public Sub LabelCaption(ByVal LabelControl As Object, ByVal Caption As String)
    LabelControl.Caption = Caption
End Sub

Public Sub TextBoxText(ByVal TextBoxControl As Object, ByVal Texto As String)
    TextBoxControl.Text = Texto
End Sub

' ADODB.Recordset15: BOF +34, EOF +50, MoveFirst +98.
Public Function RecordsetHasCurrentRow(ByVal RS As Object) As Boolean
    RecordsetHasCurrentRow = (Not CBool(RS.BOF)) And (Not CBool(RS.EOF))
End Function

Public Function RecordsetFieldValue(ByVal RS As Object, ByVal NomeCampo As String) As Variant
    RecordsetFieldValue = RS.Fields(NomeCampo).Value
End Function

Public Sub RecordsetMoveFirst(ByVal RS As Object)
    RS.MoveFirst
End Sub
