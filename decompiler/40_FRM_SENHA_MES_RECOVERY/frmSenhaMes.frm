VERSION 5.00
Begin VB.Form frmSenhaMes
  Caption = "Senha do Mês"
  ScaleMode = 1
  AutoRedraw = 0
  FontTransparent = -1
  BorderStyle = 3
  LinkTopic = "Form1"
  MaxButton = 0
  MinButton = 0
  ClientLeft = 45
  ClientTop = 330
  ClientWidth = 3255
  ClientHeight = 1050
  ShowInTaskbar = 0
  StartUpPosition = 2
  Begin VB.CommandButton cmdOK
    Caption = "&OK"
    Left = 2400
    Top = 600
    Width = 735
    Height = 375
    TabIndex = 1
    Default = -1
  End
  Begin VB.TextBox txtSenha
    Left = 120
    Top = 120
    Width = 3015
    Height = 375
    TabIndex = 0
  End
End
Attribute VB_Name = "frmSenhaMes"

Option Explicit

' Mantido como campo público observado no formulário original.
' Não é reinicializado no Form_Load: o original o consulta para compor o título.
Public Tentativa As Integer

Private Sub Form_Load()
    If Tentativa > 1 Then
        Me.Caption = "Senha do Mês (" & CStr(Tentativa) & "ª tentativa)"
    End If
End Sub

Private Sub cmdOK_Click()
    Dim submittedText As String
    Dim result As SenhaMesResult

    submittedText = txtSenha.Text
    result = SenhaMes_SubmitMock(submittedText)
    submittedText = vbNullString
    txtSenha.Text = vbNullString

    Select Case result
        Case smNotConfigured
            MsgBox "Adaptador de validação não configurado. Nenhuma autenticação foi realizada.", vbInformation, "Ambiente de reconstrução"
        Case Else
            MsgBox "Resultado de teste não reconhecido.", vbExclamation, "Ambiente de reconstrução"
    End Select
End Sub
