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
  Begin PictureBox picFundo1 'Offset: 00030C19
    Picture = "frmFundo.frx":0
    Left = 105
    Top = 840
    Width = 1485
    Height = 645
    TabIndex = 1
    ScaleMode = 1
    AutoRedraw = False
    FontTransparent = True
  End
  Begin PictureBox picFundo0 'Offset: 00032FEB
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


Public Sub Proc_4_0_485D00
  loc_00485D22: var_4 = &H402818
  loc_00485D44: ReDim var_24(esi To esi)
  loc_00485D4D: var_2C = "Empty"
  loc_00485D54: var_34 = 8
  loc_00485D64: shl ecx, 04h
  loc_00485D6C: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_00485D6E: ecx = "Empty"
  loc_00485D87: call Erase(esi, var_24, esi, esi, esi, esi, esi, esi, esi)
  loc_00485D95: ecx = Array(var_24)
  loc_00485DA0: GoTo loc_00485DB8
  loc_00485DB7: Exit Sub
  loc_00485DB8: 
End Sub

