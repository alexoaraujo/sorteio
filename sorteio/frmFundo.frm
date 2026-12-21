VERSION 5.00
Begin VB.Form frmFundo 'Offset: 00030BD6
  Caption = "Fundos"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 1710
  ClientHeight = 1590
  StartUpPosition = 3 'Windows Default
  Begin VB.PictureBox picFundo1 'Offset: 00030C19
    Picture = "frmFundo.frx":0000
    Left = 105
    Top = 840
    Width = 1485
    Height = 645
    TabIndex = 1
    ScaleMode = 1
    AutoRedraw = False
    FontTransparent = True
  End
  Begin VB.PictureBox picFundo0 'Offset: 00032FEB
    Picture = "frmFundo.frx":23AC
    Left = 105
    Top = 105
    Width = 1485
    Height = 645
    TabIndex = 0
    ScaleMode = 1
    AutoRedraw = False
    FontTransparent = True
  End
End

Attribute VB_Name = "frmFundo"


Private Sub Proc_4_0_485D00
  loc_00485D44: ReDim var_24(0 To 0)
  loc_00485D95: global_004DC038 = Array("Empty")
  loc_00485DA0: GoTo loc_00485DB8
  loc_00485DB7: Exit Sub
  loc_00485DB8: ' Referenced from: 00485DA0
End Sub
