VERSION 5.00
Object = "{49CBFCC0-1337-11D2-9BBF-00A024695830}#1.0#0"; "tinumb6.ocx"
Object = "{66A5AC41-25A9-11D2-9BBF-00A024695830}#1.0#0"; "titime6.ocx"
Object = "{A49CE0E0-C0F9-11D2-B0EA-00A024695830}#1.0#0"; "tidate6.ocx"
Begin VB.Form frmConfigGeralRodada 
   Caption         =   "Configura��o Padr�o da Rodada"
   ClientHeight    =   6750
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   9690
   ClipControls    =   0   'False
   ControlBox      =   0   'False
   LinkTopic       =   "Form1"
   ScaleHeight     =   6750
   ScaleWidth      =   9690
   StartUpPosition =   2  'CenterScreen
   Begin TDBNumber6Ctl.TDBNumber txtVl_Cartela 
      Height          =   375
      Left            =   4560
      TabIndex        =   0
      Top             =   4920
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":0000
      Caption         =   "frmConfigGeralRodada.frx":0020
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":008C
      Keys            =   "frmConfigGeralRodada.frx":00AA
      Spin            =   "frmConfigGeralRodada.frx":00F4
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   5
      MinValueVT      =   5
   End
   Begin TDBNumber6Ctl.TDBNumber txtVl_Serie 
      Height          =   375
      Left            =   2160
      TabIndex        =   1
      Top             =   2880
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":011C
      Caption         =   "frmConfigGeralRodada.frx":013C
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":01A8
      Keys            =   "frmConfigGeralRodada.frx":01C6
      Spin            =   "frmConfigGeralRodada.frx":0210
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   875954181
      MinValueVT      =   1129250821
   End
   Begin TDBNumber6Ctl.TDBNumber txtVl_Linha 
      Height          =   375
      Left            =   2520
      TabIndex        =   2
      Top             =   960
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":0238
      Caption         =   "frmConfigGeralRodada.frx":0258
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":02C4
      Keys            =   "frmConfigGeralRodada.frx":02E2
      Spin            =   "frmConfigGeralRodada.frx":032C
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   1027932165
      MinValueVT      =   1313406981
   End
   Begin TDBNumber6Ctl.TDBNumber txtVl_Bingo 
      Height          =   375
      Left            =   6600
      TabIndex        =   3
      Top             =   2280
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":0354
      Caption         =   "frmConfigGeralRodada.frx":0374
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":03E0
      Keys            =   "frmConfigGeralRodada.frx":03FE
      Spin            =   "frmConfigGeralRodada.frx":0448
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   5
      MinValueVT      =   5
   End
   Begin TDBNumber6Ctl.TDBNumber txtVl_Acumulado 
      Height          =   375
      Left            =   6240
      TabIndex        =   6
      Top             =   840
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":0470
      Caption         =   "frmConfigGeralRodada.frx":0490
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":04FC
      Keys            =   "frmConfigGeralRodada.frx":051A
      Spin            =   "frmConfigGeralRodada.frx":0564
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   5
      MinValueVT      =   5
   End
   Begin TDBNumber6Ctl.TDBNumber txtVl_SuperBingo 
      Height          =   375
      Left            =   2640
      TabIndex        =   7
      Top             =   1440
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":058C
      Caption         =   "frmConfigGeralRodada.frx":05AC
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":0618
      Keys            =   "frmConfigGeralRodada.frx":0636
      Spin            =   "frmConfigGeralRodada.frx":0680
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   5
      MinValueVT      =   5
   End
   Begin TDBNumber6Ctl.TDBNumber txtQt_BolaMaxima 
      Height          =   375
      Left            =   7320
      TabIndex        =   8
      Top             =   1680
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":06A8
      Caption         =   "frmConfigGeralRodada.frx":06C8
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":0734
      Keys            =   "frmConfigGeralRodada.frx":0752
      Spin            =   "frmConfigGeralRodada.frx":079C
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   5
      MinValueVT      =   5
   End
   Begin TDBNumber6Ctl.TDBNumber txtQt_CartJogador 
      Height          =   375
      Left            =   5040
      TabIndex        =   10
      Top             =   5400
      Width           =   1455
      _Version        =   65536
      _ExtentX        =   2566
      _ExtentY        =   661
      Calculator      =   "frmConfigGeralRodada.frx":07C4
      Caption         =   "frmConfigGeralRodada.frx":07E4
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":0850
      Keys            =   "frmConfigGeralRodada.frx":086E
      Spin            =   "frmConfigGeralRodada.frx":08B8
      AlignHorizontal =   1
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      ClearAction     =   0
      DecimalPoint    =   ","
      DisplayFormat   =   "####0;;Null"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "####0"
      HighlightText   =   0
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxValue        =   99999
      MinValue        =   -99999
      MousePointer    =   0
      MoveOnLRKey     =   0
      NegativeColor   =   255
      OLEDragMode     =   0
      OLEDropMode     =   0
      ReadOnly        =   0
      Separator       =   "."
      ShowContextMenu =   -1
      ValueVT         =   -234815483
      Value           =   0
      MaxValueVT      =   5
      MinValueVT      =   5
   End
   Begin TDBTime6Ctl.TDBTime txtHr_ProxTurno 
      Height          =   285
      Left            =   1800
      TabIndex        =   4
      Top             =   3840
      Width           =   1095
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Caption         =   "frmConfigGeralRodada.frx":08E0
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Keys            =   "frmConfigGeralRodada.frx":094C
      Spin            =   "frmConfigGeralRodada.frx":099C
      AlignHorizontal =   0
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      ClipMode        =   0
      CursorPosition  =   0
      DataProperty    =   0
      DisplayFormat   =   "hh:nn:ss"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "hh:nn:ss"
      HighlightText   =   0
      Hour12Mode      =   1
      IMEMode         =   3
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxTime         =   0.99999
      MidnightMode    =   0
      MinTime         =   0
      MousePointer    =   0
      MoveOnLRKey     =   0
      OLEDragMode     =   0
      OLEDropMode     =   0
      PromptChar      =   "_"
      ReadOnly        =   0
      ShowContextMenu =   -1
      ShowLiterals    =   0
      TabAction       =   0
      Text            =   "21:50:22"
      ValidateMode    =   0
      ValueVT         =   7
      Value           =   0.909976851851852
   End
   Begin TDBDate6Ctl.TDBDate txtDt_ProxTurno 
      Height          =   285
      Left            =   120
      TabIndex        =   5
      Top             =   3840
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calendar        =   "frmConfigGeralRodada.frx":09C4
      Caption         =   "frmConfigGeralRodada.frx":0ADC
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmConfigGeralRodada.frx":0B48
      Keys            =   "frmConfigGeralRodada.frx":0B66
      Spin            =   "frmConfigGeralRodada.frx":0BC4
      AlignHorizontal =   0
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      CursorPosition  =   0
      DataProperty    =   0
      DisplayFormat   =   "mm/dd/yyyy"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      FirstMonth      =   4
      ForeColor       =   -2147483640
      Format          =   "mm/dd/yyyy"
      HighlightText   =   0
      IMEMode         =   3
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxDate         =   2958465
      MinDate         =   -657434
      MousePointer    =   0
      MoveOnLRKey     =   0
      OLEDragMode     =   0
      OLEDropMode     =   0
      PromptChar      =   "_"
      ReadOnly        =   0
      ShowContextMenu =   -1
      ShowLiterals    =   0
      TabAction       =   0
      Text            =   "12/31/2026"
      ValidateMode    =   0
      ValueVT         =   7
      Value           =   46387
      CenturyMode     =   0
   End
   Begin VB.Label lblVl_Cartela 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Valor da Cartela:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   2400
      TabIndex        =   15
      Top             =   5040
      Width           =   1935
   End
   Begin VB.Label lblVl_Serie 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Valor da S�rie:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   600
      TabIndex        =   17
      Top             =   3000
      Width           =   1455
   End
   Begin VB.Label lblVl_Linha 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Valor da Linha:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   360
      TabIndex        =   19
      Top             =   840
      Width           =   1935
   End
   Begin VB.Label lblVl_Bingo 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Valor do Bingo:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   4560
      TabIndex        =   9
      Top             =   2280
      Width           =   1815
   End
   Begin VB.Label lblVl_Acumulado 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Valor do Acumulado:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   4200
      TabIndex        =   11
      Top             =   960
      Width           =   1935
   End
   Begin VB.Label lblVl_SuperBingo 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Valor do Super Bingo:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   480
      TabIndex        =   12
      Top             =   1560
      Width           =   1935
   End
   Begin VB.Label lblQt_BolaMaxima 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Qtde p/ Bola M�xima:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   5040
      TabIndex        =   13
      Top             =   1680
      Width           =   1935
   End
   Begin VB.Label lblTipoSerie 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Tipo da S�rie p/ Rodada:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   360
      TabIndex        =   14
      Top             =   2400
      Width           =   2055
   End
   Begin VB.Label lblQt_CartJogador 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Qtde Cartelas Jogador:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   2760
      TabIndex        =   16
      Top             =   5520
      Width           =   2055
   End
   Begin VB.Label Label1 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "Tipo da Rodada"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   1320
      TabIndex        =   18
      Top             =   2040
      Width           =   1335
   End
End
Attribute VB_Name = "frmConfigGeralRodada"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False



Private Sub Form_Activate() '47D770
  loc_0047D770: 55                    push ebp
  loc_0047D771: 8BEC                  mov ebp, esp
  loc_0047D773: 83EC18                sub esp, 00000018h
  loc_0047D776: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047D77B: 64A100000000          mov eax, fs:[00000000h]
  loc_0047D781: 50                    push eax
  loc_0047D782: 64892500000000        mov fs:[00000000h], esp
  loc_0047D789: B8AC010000            mov eax, 000001ACh
  loc_0047D78E: E8FDEEF8FF            call 0040C690h ; __vbaChkstk
  loc_0047D793: 53                    push ebx
  loc_0047D794: 56                    push esi
  loc_0047D795: 57                    push edi
  loc_0047D796: 8965E8                mov var_18, esp
  loc_0047D799: C745EC281A4000        mov var_14, 00401A28h
  loc_0047D7A0: 8B4508                mov eax, arg_8
  loc_0047D7A3: 83E001                and eax, 00000001h
  loc_0047D7A6: 8945F0                mov var_10, eax
  loc_0047D7A9: 8B4D08                mov ecx, arg_8
  loc_0047D7AC: 83E1FE                and ecx, FFFFFFFEh
  loc_0047D7AF: 894D08                mov arg_8, ecx
  loc_0047D7B2: C745F400000000        mov var_C, 00000000h
  loc_0047D7B9: 8B5508                mov edx, arg_8
  loc_0047D7BC: 8B02                  mov eax, [edx]
  loc_0047D7BE: 8B4D08                mov ecx, arg_8
  loc_0047D7C1: 51                    push ecx
  loc_0047D7C2: FF5004                call [eax+00000004h]
  loc_0047D7C5: C745FC01000000        mov var_4, 00000001h
  loc_0047D7CC: C745FC02000000        mov var_4, 00000002h
  loc_0047D7D3: 6A01                  push 00000001h
  loc_0047D7D5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047D7DB: C745FC04000000        mov var_4, 00000004h
  loc_0047D7E2: 6828894100            push 00418928h
  loc_0047D7E7: 8B5508                mov edx, arg_8
  loc_0047D7EA: 52                    push edx
  loc_0047D7EB: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_0047D7F1: 50                    push eax
  loc_0047D7F2: 8D45D4                lea eax, var_2C
  loc_0047D7F5: 50                    push eax
  loc_0047D7F6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D7FC: 8D4DD4                lea ecx, var_2C
  loc_0047D7FF: 51                    push ecx
  loc_0047D800: E88B420000            call 00481A90h
  loc_0047D805: 8D4DD4                lea ecx, var_2C
  loc_0047D808: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047D80E: C745FC06000000        mov var_4, 00000006h
  loc_0047D815: 66C78548FFFFFF0000    mov var_B8, 0000h
  loc_0047D81E: 8D9548FFFFFF          lea edx, var_B8
  loc_0047D824: 52                    push edx
  loc_0047D825: 8B4508                mov eax, arg_8
  loc_0047D828: 8B08                  mov ecx, [eax]
  loc_0047D82A: 8B5508                mov edx, arg_8
  loc_0047D82D: 52                    push edx
  loc_0047D82E: FF9108070000          call [ecx+00000708h]
  loc_0047D834: C745FC08000000        mov var_4, 00000008h
  loc_0047D83B: 833D64C04D0000        cmp [004DC064h], 00000000h
  loc_0047D842: 751C                  jnz 0047D860h
  loc_0047D844: 6864C04D00            push 004DC064h
  loc_0047D849: 68DCED4000            push 0040EDDCh
  loc_0047D84E: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047D854: C785D4FEFFFF64C04D00  mov var_12C, 004DC064h
  loc_0047D85E: EB0A                  jmp 0047D86Ah
  loc_0047D860: C785D4FEFFFF64C04D00  mov var_12C, 004DC064h
  loc_0047D86A: 68BC9C4100            push 00419CBCh
  loc_0047D86F: 6A00                  push 00000000h
  loc_0047D871: 6858050000            push 00000558h
  loc_0047D876: 8B85D4FEFFFF          mov eax, var_12C
  loc_0047D87C: 8B08                  mov ecx, [eax]
  loc_0047D87E: 51                    push ecx
  loc_0047D87F: 8D55BC                lea edx, var_44
  loc_0047D882: 52                    push edx
  loc_0047D883: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047D889: 83C410                add esp, 00000010h
  loc_0047D88C: 50                    push eax
  loc_0047D88D: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047D893: 50                    push eax
  loc_0047D894: 8D8524FFFFFF          lea eax, var_DC
  loc_0047D89A: 50                    push eax
  loc_0047D89B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D8A1: 8D4DBC                lea ecx, var_44
  loc_0047D8A4: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047D8AA: C745FC0A000000        mov var_4, 0000000Ah
  loc_0047D8B1: 8D8D40FFFFFF          lea ecx, var_C0
  loc_0047D8B7: 51                    push ecx
  loc_0047D8B8: 8B9524FFFFFF          mov edx, var_DC
  loc_0047D8BE: 8B02                  mov eax, [edx]
  loc_0047D8C0: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047D8C6: 51                    push ecx
  loc_0047D8C7: FF90DC000000          call [eax+000000DCh]
loc_0047D8CD:   DBE2 fnclex
  loc_0047D8CF: 89853CFFFFFF          mov var_C4, eax
  loc_0047D8D5: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047D8DC: 7D26                  jge 0047D904h
  loc_0047D8DE: 68DC000000            push 000000DCh
  loc_0047D8E3: 68CC9C4100            push 00419CCCh
  loc_0047D8E8: 8B9524FFFFFF          mov edx, var_DC
  loc_0047D8EE: 52                    push edx
  loc_0047D8EF: 8B853CFFFFFF          mov eax, var_C4
  loc_0047D8F5: 50                    push eax
  loc_0047D8F6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D8FC: 8985D0FEFFFF          mov var_130, eax
  loc_0047D902: EB0A                  jmp 0047D90Eh
  loc_0047D904: C785D0FEFFFF00000000  mov var_130, 00000000h
  loc_0047D90E: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_0047D915: 745D                  jz 0047D974h
  loc_0047D917: C745FC0B000000        mov var_4, 0000000Bh
  loc_0047D91E: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047D924: 8B11                  mov edx, [ecx]
  loc_0047D926: 8B8524FFFFFF          mov eax, var_DC
  loc_0047D92C: 50                    push eax
  loc_0047D92D: FF9280000000          call [edx+00000080h]
loc_0047D933:   DBE2 fnclex
  loc_0047D935: 89853CFFFFFF          mov var_C4, eax
  loc_0047D93B: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047D942: 7D26                  jge 0047D96Ah
  loc_0047D944: 6880000000            push 00000080h
  loc_0047D949: 68CC9C4100            push 00419CCCh
  loc_0047D94E: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047D954: 51                    push ecx
  loc_0047D955: 8B953CFFFFFF          mov edx, var_C4
  loc_0047D95B: 52                    push edx
  loc_0047D95C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D962: 8985CCFEFFFF          mov var_134, eax
  loc_0047D968: EB0A                  jmp 0047D974h
  loc_0047D96A: C785CCFEFFFF00000000  mov var_134, 00000000h
  loc_0047D974: C745FC0E000000        mov var_4, 0000000Eh
  loc_0047D97B: 833D64C04D0000        cmp [004DC064h], 00000000h
  loc_0047D982: 751C                  jnz 0047D9A0h
  loc_0047D984: 6864C04D00            push 004DC064h
  loc_0047D989: 68DCED4000            push 0040EDDCh
  loc_0047D98E: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047D994: C785C8FEFFFF64C04D00  mov var_138, 004DC064h
  loc_0047D99E: EB0A                  jmp 0047D9AAh
  loc_0047D9A0: C785C8FEFFFF64C04D00  mov var_138, 004DC064h
  loc_0047D9AA: 6A00                  push 00000000h
  loc_0047D9AC: 68AC040000            push 000004ACh
  loc_0047D9B1: 8B85C8FEFFFF          mov eax, var_138
  loc_0047D9B7: 8B08                  mov ecx, [eax]
  loc_0047D9B9: 51                    push ecx
  loc_0047D9BA: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_0047D9C0: 83C40C                add esp, 0000000Ch
  loc_0047D9C3: C745FC10000000        mov var_4, 00000010h
  loc_0047D9CA: 8D9548FFFFFF          lea edx, var_B8
  loc_0047D9D0: 52                    push edx
  loc_0047D9D1: 8B8524FFFFFF          mov eax, var_DC
  loc_0047D9D7: 8B08                  mov ecx, [eax]
  loc_0047D9D9: 8B9524FFFFFF          mov edx, var_DC
  loc_0047D9DF: 52                    push edx
  loc_0047D9E0: FF5134                call [ecx+00000034h]
loc_0047D9E3:   DBE2 fnclex
  loc_0047D9E5: 89853CFFFFFF          mov var_C4, eax
  loc_0047D9EB: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047D9F2: 7D23                  jge 0047DA17h
  loc_0047D9F4: 6A34                  push 00000034h
  loc_0047D9F6: 68CC9C4100            push 00419CCCh
  loc_0047D9FB: 8B8524FFFFFF          mov eax, var_DC
  loc_0047DA01: 50                    push eax
  loc_0047DA02: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047DA08: 51                    push ecx
  loc_0047DA09: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DA0F: 8985C4FEFFFF          mov var_13C, eax
  loc_0047DA15: EB0A                  jmp 0047DA21h
  loc_0047DA17: C785C4FEFFFF00000000  mov var_13C, 00000000h
  loc_0047DA21: 8D9544FFFFFF          lea edx, var_BC
  loc_0047DA27: 52                    push edx
  loc_0047DA28: 8B8524FFFFFF          mov eax, var_DC
  loc_0047DA2E: 8B08                  mov ecx, [eax]
  loc_0047DA30: 8B9524FFFFFF          mov edx, var_DC
  loc_0047DA36: 52                    push edx
  loc_0047DA37: FF5150                call [ecx+00000050h]
loc_0047DA3A:   DBE2 fnclex
  loc_0047DA3C: 898538FFFFFF          mov var_C8, eax
  loc_0047DA42: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_0047DA49: 7D23                  jge 0047DA6Eh
  loc_0047DA4B: 6A50                  push 00000050h
  loc_0047DA4D: 68CC9C4100            push 00419CCCh
  loc_0047DA52: 8B8524FFFFFF          mov eax, var_DC
  loc_0047DA58: 50                    push eax
  loc_0047DA59: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047DA5F: 51                    push ecx
  loc_0047DA60: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DA66: 8985C0FEFFFF          mov var_140, eax
  loc_0047DA6C: EB0A                  jmp 0047DA78h
  loc_0047DA6E: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_0047DA78: 0FBF9548FFFFFF        movsx edx, var_B8
  loc_0047DA7F: F7DA                  neg edx
  loc_0047DA81: 1BD2                  sbb edx, edx
  loc_0047DA83: 42                    inc edx
  loc_0047DA84: 0FBF8544FFFFFF        movsx eax, var_BC
  loc_0047DA8B: F7D8                  neg eax
  loc_0047DA8D: 1BC0                  sbb eax, eax
  loc_0047DA8F: 40                    inc eax
  loc_0047DA90: 0BD0                  or edx, eax
  loc_0047DA92: 85D2                  test edx, edx
  loc_0047DA94: 0F85B8000000          jnz 0047DB52h
  loc_0047DA9A: C745FC12000000        mov var_4, 00000012h
  loc_0047DAA1: FF1570124000          call [00401270h] ; rtcBeep
  loc_0047DAA7: C745FC14000000        mov var_4, 00000014h
  loc_0047DAAE: FF1570124000          call [00401270h] ; rtcBeep
  loc_0047DAB4: C745FC16000000        mov var_4, 00000016h
  loc_0047DABB: C7459404000280        mov var_6C, 80020004h
  loc_0047DAC2: C7458C0A000000        mov var_74, 0000000Ah
  loc_0047DAC9: C745A404000280        mov var_5C, 80020004h
  loc_0047DAD0: C7459C0A000000        mov var_64, 0000000Ah
  loc_0047DAD7: C78574FFFFFF549D4100  mov var_8C, 00419D54h ; "CONFIG. RODADA ATUAL"
  loc_0047DAE1: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047DAEB: 8D956CFFFFFF          lea edx, var_94
  loc_0047DAF1: 8D4DAC                lea ecx, var_54
  loc_0047DAF4: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047DAFA: C74584149D4100        mov var_7C, 00419D14h ; "Configuração Inexistente !!!"
  loc_0047DB01: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047DB0B: 8D957CFFFFFF          lea edx, var_84
  loc_0047DB11: 8D4DBC                lea ecx, var_44
  loc_0047DB14: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047DB1A: 8D4D8C                lea ecx, var_74
  loc_0047DB1D: 51                    push ecx
  loc_0047DB1E: 8D559C                lea edx, var_64
  loc_0047DB21: 52                    push edx
  loc_0047DB22: 8D45AC                lea eax, var_54
  loc_0047DB25: 50                    push eax
  loc_0047DB26: 6A40                  push 00000040h
  loc_0047DB28: 8D4DBC                lea ecx, var_44
  loc_0047DB2B: 51                    push ecx
  loc_0047DB2C: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_0047DB32: 8D558C                lea edx, var_74
  loc_0047DB35: 52                    push edx
  loc_0047DB36: 8D459C                lea eax, var_64
  loc_0047DB39: 50                    push eax
  loc_0047DB3A: 8D4DAC                lea ecx, var_54
  loc_0047DB3D: 51                    push ecx
  loc_0047DB3E: 8D55BC                lea edx, var_44
  loc_0047DB41: 52                    push edx
  loc_0047DB42: 6A04                  push 00000004h
  loc_0047DB44: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047DB4A: 83C414                add esp, 00000014h
  loc_0047DB4D: E9EF1D0000            jmp 0047F941h
  loc_0047DB52: C745FC1C000000        mov var_4, 0000001Ch
  loc_0047DB59: 8D45D4                lea eax, var_2C
  loc_0047DB5C: 50                    push eax
  loc_0047DB5D: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047DB63: 8B11                  mov edx, [ecx]
  loc_0047DB65: 8B8524FFFFFF          mov eax, var_DC
  loc_0047DB6B: 50                    push eax
  loc_0047DB6C: FF5254                call [edx+00000054h]
loc_0047DB6F:   DBE2 fnclex
  loc_0047DB71: 89853CFFFFFF          mov var_C4, eax
  loc_0047DB77: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047DB7E: 7D23                  jge 0047DBA3h
  loc_0047DB80: 6A54                  push 00000054h
  loc_0047DB82: 68CC9C4100            push 00419CCCh
  loc_0047DB87: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047DB8D: 51                    push ecx
  loc_0047DB8E: 8B953CFFFFFF          mov edx, var_C4
  loc_0047DB94: 52                    push edx
  loc_0047DB95: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DB9B: 8985BCFEFFFF          mov var_144, eax
  loc_0047DBA1: EB0A                  jmp 0047DBADh
  loc_0047DBA3: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_0047DBAD: 8B45D4                mov eax, var_2C
  loc_0047DBB0: 898538FFFFFF          mov var_C8, eax
  loc_0047DBB6: C74584849D4100        mov var_7C, 00419D84h ; "Vl_Cartela"
  loc_0047DBBD: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047DBC7: 8D4DD0                lea ecx, var_30
  loc_0047DBCA: 51                    push ecx
  loc_0047DBCB: B810000000            mov eax, 00000010h
  loc_0047DBD0: E8BBEAF8FF            call 0040C690h ; __vbaChkstk
  loc_0047DBD5: 8BD4                  mov edx, esp
  loc_0047DBD7: 8B857CFFFFFF          mov eax, var_84
  loc_0047DBDD: 8902                  mov [edx], eax
  loc_0047DBDF: 8B4D80                mov ecx, var_80
  loc_0047DBE2: 894A04                mov [edx+00000004h], ecx
  loc_0047DBE5: 8B4584                mov eax, var_7C
  loc_0047DBE8: 894208                mov [edx+00000008h], eax
  loc_0047DBEB: 8B4D88                mov ecx, var_78
  loc_0047DBEE: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047DBF1: 8B9538FFFFFF          mov edx, var_C8
  loc_0047DBF7: 8B02                  mov eax, [edx]
  loc_0047DBF9: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047DBFF: 51                    push ecx
  loc_0047DC00: FF5028                call [eax+00000028h]
loc_0047DC03:   DBE2 fnclex
  loc_0047DC05: 898534FFFFFF          mov var_CC, eax
  loc_0047DC0B: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047DC12: 7D23                  jge 0047DC37h
  loc_0047DC14: 6A28                  push 00000028h
  loc_0047DC16: 689C9D4100            push 00419D9Ch
  loc_0047DC1B: 8B9538FFFFFF          mov edx, var_C8
  loc_0047DC21: 52                    push edx
  loc_0047DC22: 8B8534FFFFFF          mov eax, var_CC
  loc_0047DC28: 50                    push eax
  loc_0047DC29: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DC2F: 8985B8FEFFFF          mov var_148, eax
  loc_0047DC35: EB0A                  jmp 0047DC41h
  loc_0047DC37: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_0047DC41: C78574FFFFFFB09D4100  mov var_8C, 00419DB0h ; "#0.00"
  loc_0047DC4B: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047DC55: 8D956CFFFFFF          lea edx, var_94
  loc_0047DC5B: 8D4DAC                lea ecx, var_54
  loc_0047DC5E: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047DC64: 8B4DD0                mov ecx, var_30
  loc_0047DC67: 898D08FFFFFF          mov var_F8, ecx
  loc_0047DC6D: C745D000000000        mov var_30, 00000000h
  loc_0047DC74: 8B9508FFFFFF          mov edx, var_F8
  loc_0047DC7A: 8955C4                mov var_3C, edx
  loc_0047DC7D: C745BC09000000        mov var_44, 00000009h
  loc_0047DC84: 6A01                  push 00000001h
  loc_0047DC86: 6A01                  push 00000001h
  loc_0047DC88: 8D45AC                lea eax, var_54
  loc_0047DC8B: 50                    push eax
  loc_0047DC8C: 8D4DBC                lea ecx, var_44
  loc_0047DC8F: 51                    push ecx
  loc_0047DC90: 8D559C                lea edx, var_64
  loc_0047DC93: 52                    push edx
  loc_0047DC94: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047DC9A: 8D459C                lea eax, var_64
  loc_0047DC9D: 50                    push eax
  loc_0047DC9E: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047DCA4: 894594                mov var_6C, eax
  loc_0047DCA7: C7458C08000000        mov var_74, 00000008h
  loc_0047DCAE: B810000000            mov eax, 00000010h
  loc_0047DCB3: E8D8E9F8FF            call 0040C690h ; __vbaChkstk
  loc_0047DCB8: 8BCC                  mov ecx, esp
  loc_0047DCBA: 8B558C                mov edx, var_74
  loc_0047DCBD: 8911                  mov [ecx], edx
  loc_0047DCBF: 8B4590                mov eax, var_70
  loc_0047DCC2: 894104                mov [ecx+00000004h], eax
  loc_0047DCC5: 8B5594                mov edx, var_6C
  loc_0047DCC8: 895108                mov [ecx+00000008h], edx
  loc_0047DCCB: 8B4598                mov eax, var_68
  loc_0047DCCE: 89410C                mov [ecx+0000000Ch], eax
  loc_0047DCD1: 6A44                  push 00000044h
  loc_0047DCD3: 8B4D08                mov ecx, arg_8
  loc_0047DCD6: 8B11                  mov edx, [ecx]
  loc_0047DCD8: 8B4508                mov eax, arg_8
  loc_0047DCDB: 50                    push eax
  loc_0047DCDC: FF922C030000          call [edx+0000032Ch]
  loc_0047DCE2: 50                    push eax
  loc_0047DCE3: 8D4DCC                lea ecx, var_34
  loc_0047DCE6: 51                    push ecx
  loc_0047DCE7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047DCED: 50                    push eax
  loc_0047DCEE: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047DCF4: 8D55CC                lea edx, var_34
  loc_0047DCF7: 52                    push edx
  loc_0047DCF8: 8D45D4                lea eax, var_2C
  loc_0047DCFB: 50                    push eax
  loc_0047DCFC: 6A02                  push 00000002h
  loc_0047DCFE: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047DD04: 83C40C                add esp, 0000000Ch
  loc_0047DD07: 8D4D8C                lea ecx, var_74
  loc_0047DD0A: 51                    push ecx
  loc_0047DD0B: 8D559C                lea edx, var_64
  loc_0047DD0E: 52                    push edx
  loc_0047DD0F: 8D45AC                lea eax, var_54
  loc_0047DD12: 50                    push eax
  loc_0047DD13: 8D4DBC                lea ecx, var_44
  loc_0047DD16: 51                    push ecx
  loc_0047DD17: 6A04                  push 00000004h
  loc_0047DD19: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047DD1F: 83C414                add esp, 00000014h
  loc_0047DD22: C745FC1E000000        mov var_4, 0000001Eh
  loc_0047DD29: 8D55D4                lea edx, var_2C
  loc_0047DD2C: 52                    push edx
  loc_0047DD2D: 8B8524FFFFFF          mov eax, var_DC
  loc_0047DD33: 8B08                  mov ecx, [eax]
  loc_0047DD35: 8B9524FFFFFF          mov edx, var_DC
  loc_0047DD3B: 52                    push edx
  loc_0047DD3C: FF5154                call [ecx+00000054h]
loc_0047DD3F:   DBE2 fnclex
  loc_0047DD41: 89853CFFFFFF          mov var_C4, eax
  loc_0047DD47: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047DD4E: 7D23                  jge 0047DD73h
  loc_0047DD50: 6A54                  push 00000054h
  loc_0047DD52: 68CC9C4100            push 00419CCCh
  loc_0047DD57: 8B8524FFFFFF          mov eax, var_DC
  loc_0047DD5D: 50                    push eax
  loc_0047DD5E: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047DD64: 51                    push ecx
  loc_0047DD65: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DD6B: 8985B4FEFFFF          mov var_14C, eax
  loc_0047DD71: EB0A                  jmp 0047DD7Dh
  loc_0047DD73: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_0047DD7D: 8B55D4                mov edx, var_2C
  loc_0047DD80: 899538FFFFFF          mov var_C8, edx
  loc_0047DD86: C74584C09D4100        mov var_7C, 00419DC0h ; "Vl_Serie"
  loc_0047DD8D: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047DD97: 8D45D0                lea eax, var_30
  loc_0047DD9A: 50                    push eax
  loc_0047DD9B: B810000000            mov eax, 00000010h
  loc_0047DDA0: E8EBE8F8FF            call 0040C690h ; __vbaChkstk
  loc_0047DDA5: 8BCC                  mov ecx, esp
  loc_0047DDA7: 8B957CFFFFFF          mov edx, var_84
  loc_0047DDAD: 8911                  mov [ecx], edx
  loc_0047DDAF: 8B4580                mov eax, var_80
  loc_0047DDB2: 894104                mov [ecx+00000004h], eax
  loc_0047DDB5: 8B5584                mov edx, var_7C
  loc_0047DDB8: 895108                mov [ecx+00000008h], edx
  loc_0047DDBB: 8B4588                mov eax, var_78
  loc_0047DDBE: 89410C                mov [ecx+0000000Ch], eax
  loc_0047DDC1: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047DDC7: 8B11                  mov edx, [ecx]
  loc_0047DDC9: 8B8538FFFFFF          mov eax, var_C8
  loc_0047DDCF: 50                    push eax
  loc_0047DDD0: FF5228                call [edx+00000028h]
loc_0047DDD3:   DBE2 fnclex
  loc_0047DDD5: 898534FFFFFF          mov var_CC, eax
  loc_0047DDDB: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047DDE2: 7D23                  jge 0047DE07h
  loc_0047DDE4: 6A28                  push 00000028h
  loc_0047DDE6: 689C9D4100            push 00419D9Ch
  loc_0047DDEB: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047DDF1: 51                    push ecx
  loc_0047DDF2: 8B9534FFFFFF          mov edx, var_CC
  loc_0047DDF8: 52                    push edx
  loc_0047DDF9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DDFF: 8985B0FEFFFF          mov var_150, eax
  loc_0047DE05: EB0A                  jmp 0047DE11h
  loc_0047DE07: C785B0FEFFFF00000000  mov var_150, 00000000h
  loc_0047DE11: C78574FFFFFFB09D4100  mov var_8C, 00419DB0h ; "#0.00"
  loc_0047DE1B: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047DE25: 8D956CFFFFFF          lea edx, var_94
  loc_0047DE2B: 8D4DAC                lea ecx, var_54
  loc_0047DE2E: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047DE34: 8B45D0                mov eax, var_30
  loc_0047DE37: 898504FFFFFF          mov var_FC, eax
  loc_0047DE3D: C745D000000000        mov var_30, 00000000h
  loc_0047DE44: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0047DE4A: 894DC4                mov var_3C, ecx
  loc_0047DE4D: C745BC09000000        mov var_44, 00000009h
  loc_0047DE54: 6A01                  push 00000001h
  loc_0047DE56: 6A01                  push 00000001h
  loc_0047DE58: 8D55AC                lea edx, var_54
  loc_0047DE5B: 52                    push edx
  loc_0047DE5C: 8D45BC                lea eax, var_44
  loc_0047DE5F: 50                    push eax
  loc_0047DE60: 8D4D9C                lea ecx, var_64
  loc_0047DE63: 51                    push ecx
  loc_0047DE64: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047DE6A: 8D559C                lea edx, var_64
  loc_0047DE6D: 52                    push edx
  loc_0047DE6E: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047DE74: 894594                mov var_6C, eax
  loc_0047DE77: C7458C08000000        mov var_74, 00000008h
  loc_0047DE7E: B810000000            mov eax, 00000010h
  loc_0047DE83: E808E8F8FF            call 0040C690h ; __vbaChkstk
  loc_0047DE88: 8BC4                  mov eax, esp
  loc_0047DE8A: 8B4D8C                mov ecx, var_74
  loc_0047DE8D: 8908                  mov [eax], ecx
  loc_0047DE8F: 8B5590                mov edx, var_70
  loc_0047DE92: 895004                mov [eax+00000004h], edx
  loc_0047DE95: 8B4D94                mov ecx, var_6C
  loc_0047DE98: 894808                mov [eax+00000008h], ecx
  loc_0047DE9B: 8B5598                mov edx, var_68
  loc_0047DE9E: 89500C                mov [eax+0000000Ch], edx
  loc_0047DEA1: 6A44                  push 00000044h
  loc_0047DEA3: 8B4508                mov eax, arg_8
  loc_0047DEA6: 8B08                  mov ecx, [eax]
  loc_0047DEA8: 8B5508                mov edx, arg_8
  loc_0047DEAB: 52                    push edx
  loc_0047DEAC: FF9134030000          call [ecx+00000334h]
  loc_0047DEB2: 50                    push eax
  loc_0047DEB3: 8D45CC                lea eax, var_34
  loc_0047DEB6: 50                    push eax
  loc_0047DEB7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047DEBD: 50                    push eax
  loc_0047DEBE: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047DEC4: 8D4DCC                lea ecx, var_34
  loc_0047DEC7: 51                    push ecx
  loc_0047DEC8: 8D55D4                lea edx, var_2C
  loc_0047DECB: 52                    push edx
  loc_0047DECC: 6A02                  push 00000002h
  loc_0047DECE: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047DED4: 83C40C                add esp, 0000000Ch
  loc_0047DED7: 8D458C                lea eax, var_74
  loc_0047DEDA: 50                    push eax
  loc_0047DEDB: 8D4D9C                lea ecx, var_64
  loc_0047DEDE: 51                    push ecx
  loc_0047DEDF: 8D55AC                lea edx, var_54
  loc_0047DEE2: 52                    push edx
  loc_0047DEE3: 8D45BC                lea eax, var_44
  loc_0047DEE6: 50                    push eax
  loc_0047DEE7: 6A04                  push 00000004h
  loc_0047DEE9: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047DEEF: 83C414                add esp, 00000014h
  loc_0047DEF2: C745FC20000000        mov var_4, 00000020h
  loc_0047DEF9: 8D4DD4                lea ecx, var_2C
  loc_0047DEFC: 51                    push ecx
  loc_0047DEFD: 8B9524FFFFFF          mov edx, var_DC
  loc_0047DF03: 8B02                  mov eax, [edx]
  loc_0047DF05: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047DF0B: 51                    push ecx
  loc_0047DF0C: FF5054                call [eax+00000054h]
loc_0047DF0F:   DBE2 fnclex
  loc_0047DF11: 89853CFFFFFF          mov var_C4, eax
  loc_0047DF17: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047DF1E: 7D23                  jge 0047DF43h
  loc_0047DF20: 6A54                  push 00000054h
  loc_0047DF22: 68CC9C4100            push 00419CCCh
  loc_0047DF27: 8B9524FFFFFF          mov edx, var_DC
  loc_0047DF2D: 52                    push edx
  loc_0047DF2E: 8B853CFFFFFF          mov eax, var_C4
  loc_0047DF34: 50                    push eax
  loc_0047DF35: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DF3B: 8985ACFEFFFF          mov var_154, eax
  loc_0047DF41: EB0A                  jmp 0047DF4Dh
  loc_0047DF43: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_0047DF4D: 8B4DD4                mov ecx, var_2C
  loc_0047DF50: 898D38FFFFFF          mov var_C8, ecx
  loc_0047DF56: C74584D89D4100        mov var_7C, 00419DD8h ; "TipoRodada"
  loc_0047DF5D: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047DF67: 8D55D0                lea edx, var_30
  loc_0047DF6A: 52                    push edx
  loc_0047DF6B: B810000000            mov eax, 00000010h
  loc_0047DF70: E81BE7F8FF            call 0040C690h ; __vbaChkstk
  loc_0047DF75: 8BC4                  mov eax, esp
  loc_0047DF77: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0047DF7D: 8908                  mov [eax], ecx
  loc_0047DF7F: 8B5580                mov edx, var_80
  loc_0047DF82: 895004                mov [eax+00000004h], edx
  loc_0047DF85: 8B4D84                mov ecx, var_7C
  loc_0047DF88: 894808                mov [eax+00000008h], ecx
  loc_0047DF8B: 8B5588                mov edx, var_78
  loc_0047DF8E: 89500C                mov [eax+0000000Ch], edx
  loc_0047DF91: 8B8538FFFFFF          mov eax, var_C8
  loc_0047DF97: 8B08                  mov ecx, [eax]
  loc_0047DF99: 8B9538FFFFFF          mov edx, var_C8
  loc_0047DF9F: 52                    push edx
  loc_0047DFA0: FF5128                call [ecx+00000028h]
loc_0047DFA3:   DBE2 fnclex
  loc_0047DFA5: 898534FFFFFF          mov var_CC, eax
  loc_0047DFAB: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047DFB2: 7D23                  jge 0047DFD7h
  loc_0047DFB4: 6A28                  push 00000028h
  loc_0047DFB6: 689C9D4100            push 00419D9Ch
  loc_0047DFBB: 8B8538FFFFFF          mov eax, var_C8
  loc_0047DFC1: 50                    push eax
  loc_0047DFC2: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0047DFC8: 51                    push ecx
  loc_0047DFC9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DFCF: 8985A8FEFFFF          mov var_158, eax
  loc_0047DFD5: EB0A                  jmp 0047DFE1h
  loc_0047DFD7: C785A8FEFFFF00000000  mov var_158, 00000000h
  loc_0047DFE1: 8B55D0                mov edx, var_30
  loc_0047DFE4: 899500FFFFFF          mov var_100, edx
  loc_0047DFEA: C745D000000000        mov var_30, 00000000h
  loc_0047DFF1: 8B8500FFFFFF          mov eax, var_100
  loc_0047DFF7: 8945C4                mov var_3C, eax
  loc_0047DFFA: C745BC09000000        mov var_44, 00000009h
  loc_0047E001: B810000000            mov eax, 00000010h
  loc_0047E006: E885E6F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E00B: 8BCC                  mov ecx, esp
  loc_0047E00D: 8B55BC                mov edx, var_44
  loc_0047E010: 8911                  mov [ecx], edx
  loc_0047E012: 8B45C0                mov eax, var_40
  loc_0047E015: 894104                mov [ecx+00000004h], eax
  loc_0047E018: 8B55C4                mov edx, var_3C
  loc_0047E01B: 895108                mov [ecx+00000008h], edx
  loc_0047E01E: 8B45C8                mov eax, var_38
  loc_0047E021: 89410C                mov [ecx+0000000Ch], eax
  loc_0047E024: 6A2E                  push 0000002Eh
  loc_0047E026: 8B4D08                mov ecx, arg_8
  loc_0047E029: 8B11                  mov edx, [ecx]
  loc_0047E02B: 8B4508                mov eax, arg_8
  loc_0047E02E: 50                    push eax
  loc_0047E02F: FF927C030000          call [edx+0000037Ch]
  loc_0047E035: 50                    push eax
  loc_0047E036: 8D4DCC                lea ecx, var_34
  loc_0047E039: 51                    push ecx
  loc_0047E03A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047E040: 50                    push eax
  loc_0047E041: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047E047: 8D55CC                lea edx, var_34
  loc_0047E04A: 52                    push edx
  loc_0047E04B: 8D45D4                lea eax, var_2C
  loc_0047E04E: 50                    push eax
  loc_0047E04F: 6A02                  push 00000002h
  loc_0047E051: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047E057: 83C40C                add esp, 0000000Ch
  loc_0047E05A: 8D4DBC                lea ecx, var_44
  loc_0047E05D: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047E063: C745FC22000000        mov var_4, 00000022h
  loc_0047E06A: 8D4DD4                lea ecx, var_2C
  loc_0047E06D: 51                    push ecx
  loc_0047E06E: 8B9524FFFFFF          mov edx, var_DC
  loc_0047E074: 8B02                  mov eax, [edx]
  loc_0047E076: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E07C: 51                    push ecx
  loc_0047E07D: FF5054                call [eax+00000054h]
loc_0047E080:   DBE2 fnclex
  loc_0047E082: 89853CFFFFFF          mov var_C4, eax
  loc_0047E088: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047E08F: 7D23                  jge 0047E0B4h
  loc_0047E091: 6A54                  push 00000054h
  loc_0047E093: 68CC9C4100            push 00419CCCh
  loc_0047E098: 8B9524FFFFFF          mov edx, var_DC
  loc_0047E09E: 52                    push edx
  loc_0047E09F: 8B853CFFFFFF          mov eax, var_C4
  loc_0047E0A5: 50                    push eax
  loc_0047E0A6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E0AC: 8985A4FEFFFF          mov var_15C, eax
  loc_0047E0B2: EB0A                  jmp 0047E0BEh
  loc_0047E0B4: C785A4FEFFFF00000000  mov var_15C, 00000000h
  loc_0047E0BE: 8B4DD4                mov ecx, var_2C
  loc_0047E0C1: 898D38FFFFFF          mov var_C8, ecx
  loc_0047E0C7: C74584F49D4100        mov var_7C, 00419DF4h ; "Vl_Linha"
  loc_0047E0CE: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047E0D8: 8D55D0                lea edx, var_30
  loc_0047E0DB: 52                    push edx
  loc_0047E0DC: B810000000            mov eax, 00000010h
  loc_0047E0E1: E8AAE5F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E0E6: 8BC4                  mov eax, esp
  loc_0047E0E8: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0047E0EE: 8908                  mov [eax], ecx
  loc_0047E0F0: 8B5580                mov edx, var_80
  loc_0047E0F3: 895004                mov [eax+00000004h], edx
  loc_0047E0F6: 8B4D84                mov ecx, var_7C
  loc_0047E0F9: 894808                mov [eax+00000008h], ecx
  loc_0047E0FC: 8B5588                mov edx, var_78
  loc_0047E0FF: 89500C                mov [eax+0000000Ch], edx
  loc_0047E102: 8B8538FFFFFF          mov eax, var_C8
  loc_0047E108: 8B08                  mov ecx, [eax]
  loc_0047E10A: 8B9538FFFFFF          mov edx, var_C8
  loc_0047E110: 52                    push edx
  loc_0047E111: FF5128                call [ecx+00000028h]
loc_0047E114:   DBE2 fnclex
  loc_0047E116: 898534FFFFFF          mov var_CC, eax
  loc_0047E11C: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047E123: 7D23                  jge 0047E148h
  loc_0047E125: 6A28                  push 00000028h
  loc_0047E127: 689C9D4100            push 00419D9Ch
  loc_0047E12C: 8B8538FFFFFF          mov eax, var_C8
  loc_0047E132: 50                    push eax
  loc_0047E133: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0047E139: 51                    push ecx
  loc_0047E13A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E140: 8985A0FEFFFF          mov var_160, eax
  loc_0047E146: EB0A                  jmp 0047E152h
  loc_0047E148: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_0047E152: C78574FFFFFFB09D4100  mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E15C: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047E166: 8D956CFFFFFF          lea edx, var_94
  loc_0047E16C: 8D4DAC                lea ecx, var_54
  loc_0047E16F: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047E175: 8B55D0                mov edx, var_30
  loc_0047E178: 8995FCFEFFFF          mov var_104, edx
  loc_0047E17E: C745D000000000        mov var_30, 00000000h
  loc_0047E185: 8B85FCFEFFFF          mov eax, var_104
  loc_0047E18B: 8945C4                mov var_3C, eax
  loc_0047E18E: C745BC09000000        mov var_44, 00000009h
  loc_0047E195: 6A01                  push 00000001h
  loc_0047E197: 6A01                  push 00000001h
  loc_0047E199: 8D4DAC                lea ecx, var_54
  loc_0047E19C: 51                    push ecx
  loc_0047E19D: 8D55BC                lea edx, var_44
  loc_0047E1A0: 52                    push edx
  loc_0047E1A1: 8D459C                lea eax, var_64
  loc_0047E1A4: 50                    push eax
  loc_0047E1A5: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047E1AB: 8D4D9C                lea ecx, var_64
  loc_0047E1AE: 51                    push ecx
  loc_0047E1AF: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047E1B5: 894594                mov var_6C, eax
  loc_0047E1B8: C7458C08000000        mov var_74, 00000008h
  loc_0047E1BF: B810000000            mov eax, 00000010h
  loc_0047E1C4: E8C7E4F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E1C9: 8BD4                  mov edx, esp
  loc_0047E1CB: 8B458C                mov eax, var_74
  loc_0047E1CE: 8902                  mov [edx], eax
  loc_0047E1D0: 8B4D90                mov ecx, var_70
  loc_0047E1D3: 894A04                mov [edx+00000004h], ecx
  loc_0047E1D6: 8B4594                mov eax, var_6C
  loc_0047E1D9: 894208                mov [edx+00000008h], eax
  loc_0047E1DC: 8B4D98                mov ecx, var_68
  loc_0047E1DF: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047E1E2: 6A44                  push 00000044h
  loc_0047E1E4: 8B5508                mov edx, arg_8
  loc_0047E1E7: 8B02                  mov eax, [edx]
  loc_0047E1E9: 8B4D08                mov ecx, arg_8
  loc_0047E1EC: 51                    push ecx
  loc_0047E1ED: FF903C030000          call [eax+0000033Ch]
  loc_0047E1F3: 50                    push eax
  loc_0047E1F4: 8D55CC                lea edx, var_34
  loc_0047E1F7: 52                    push edx
  loc_0047E1F8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047E1FE: 50                    push eax
  loc_0047E1FF: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047E205: 8D45CC                lea eax, var_34
  loc_0047E208: 50                    push eax
  loc_0047E209: 8D4DD4                lea ecx, var_2C
  loc_0047E20C: 51                    push ecx
  loc_0047E20D: 6A02                  push 00000002h
  loc_0047E20F: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047E215: 83C40C                add esp, 0000000Ch
  loc_0047E218: 8D558C                lea edx, var_74
  loc_0047E21B: 52                    push edx
  loc_0047E21C: 8D459C                lea eax, var_64
  loc_0047E21F: 50                    push eax
  loc_0047E220: 8D4DAC                lea ecx, var_54
  loc_0047E223: 51                    push ecx
  loc_0047E224: 8D55BC                lea edx, var_44
  loc_0047E227: 52                    push edx
  loc_0047E228: 6A04                  push 00000004h
  loc_0047E22A: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047E230: 83C414                add esp, 00000014h
  loc_0047E233: C745FC24000000        mov var_4, 00000024h
  loc_0047E23A: 8D45D4                lea eax, var_2C
  loc_0047E23D: 50                    push eax
  loc_0047E23E: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E244: 8B11                  mov edx, [ecx]
  loc_0047E246: 8B8524FFFFFF          mov eax, var_DC
  loc_0047E24C: 50                    push eax
  loc_0047E24D: FF5254                call [edx+00000054h]
loc_0047E250:   DBE2 fnclex
  loc_0047E252: 89853CFFFFFF          mov var_C4, eax
  loc_0047E258: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047E25F: 7D23                  jge 0047E284h
  loc_0047E261: 6A54                  push 00000054h
  loc_0047E263: 68CC9C4100            push 00419CCCh
  loc_0047E268: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E26E: 51                    push ecx
  loc_0047E26F: 8B953CFFFFFF          mov edx, var_C4
  loc_0047E275: 52                    push edx
  loc_0047E276: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E27C: 89859CFEFFFF          mov var_164, eax
  loc_0047E282: EB0A                  jmp 0047E28Eh
  loc_0047E284: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_0047E28E: 8B45D4                mov eax, var_2C
  loc_0047E291: 898538FFFFFF          mov var_C8, eax
  loc_0047E297: C745840C9E4100        mov var_7C, 00419E0Ch ; "Vl_Bingo"
  loc_0047E29E: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047E2A8: 8D4DD0                lea ecx, var_30
  loc_0047E2AB: 51                    push ecx
  loc_0047E2AC: B810000000            mov eax, 00000010h
  loc_0047E2B1: E8DAE3F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E2B6: 8BD4                  mov edx, esp
  loc_0047E2B8: 8B857CFFFFFF          mov eax, var_84
  loc_0047E2BE: 8902                  mov [edx], eax
  loc_0047E2C0: 8B4D80                mov ecx, var_80
  loc_0047E2C3: 894A04                mov [edx+00000004h], ecx
  loc_0047E2C6: 8B4584                mov eax, var_7C
  loc_0047E2C9: 894208                mov [edx+00000008h], eax
  loc_0047E2CC: 8B4D88                mov ecx, var_78
  loc_0047E2CF: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047E2D2: 8B9538FFFFFF          mov edx, var_C8
  loc_0047E2D8: 8B02                  mov eax, [edx]
  loc_0047E2DA: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047E2E0: 51                    push ecx
  loc_0047E2E1: FF5028                call [eax+00000028h]
loc_0047E2E4:   DBE2 fnclex
  loc_0047E2E6: 898534FFFFFF          mov var_CC, eax
  loc_0047E2EC: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047E2F3: 7D23                  jge 0047E318h
  loc_0047E2F5: 6A28                  push 00000028h
  loc_0047E2F7: 689C9D4100            push 00419D9Ch
  loc_0047E2FC: 8B9538FFFFFF          mov edx, var_C8
  loc_0047E302: 52                    push edx
  loc_0047E303: 8B8534FFFFFF          mov eax, var_CC
  loc_0047E309: 50                    push eax
  loc_0047E30A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E310: 898598FEFFFF          mov var_168, eax
  loc_0047E316: EB0A                  jmp 0047E322h
  loc_0047E318: C78598FEFFFF00000000  mov var_168, 00000000h
  loc_0047E322: C78574FFFFFFB09D4100  mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E32C: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047E336: 8D956CFFFFFF          lea edx, var_94
  loc_0047E33C: 8D4DAC                lea ecx, var_54
  loc_0047E33F: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047E345: 8B4DD0                mov ecx, var_30
  loc_0047E348: 898DF8FEFFFF          mov var_108, ecx
  loc_0047E34E: C745D000000000        mov var_30, 00000000h
  loc_0047E355: 8B95F8FEFFFF          mov edx, var_108
  loc_0047E35B: 8955C4                mov var_3C, edx
  loc_0047E35E: C745BC09000000        mov var_44, 00000009h
  loc_0047E365: 6A01                  push 00000001h
  loc_0047E367: 6A01                  push 00000001h
  loc_0047E369: 8D45AC                lea eax, var_54
  loc_0047E36C: 50                    push eax
  loc_0047E36D: 8D4DBC                lea ecx, var_44
  loc_0047E370: 51                    push ecx
  loc_0047E371: 8D559C                lea edx, var_64
  loc_0047E374: 52                    push edx
  loc_0047E375: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047E37B: 8D459C                lea eax, var_64
  loc_0047E37E: 50                    push eax
  loc_0047E37F: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047E385: 894594                mov var_6C, eax
  loc_0047E388: C7458C08000000        mov var_74, 00000008h
  loc_0047E38F: B810000000            mov eax, 00000010h
  loc_0047E394: E8F7E2F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E399: 8BCC                  mov ecx, esp
  loc_0047E39B: 8B558C                mov edx, var_74
  loc_0047E39E: 8911                  mov [ecx], edx
  loc_0047E3A0: 8B4590                mov eax, var_70
  loc_0047E3A3: 894104                mov [ecx+00000004h], eax
  loc_0047E3A6: 8B5594                mov edx, var_6C
  loc_0047E3A9: 895108                mov [ecx+00000008h], edx
  loc_0047E3AC: 8B4598                mov eax, var_68
  loc_0047E3AF: 89410C                mov [ecx+0000000Ch], eax
  loc_0047E3B2: 6A44                  push 00000044h
  loc_0047E3B4: 8B4D08                mov ecx, arg_8
  loc_0047E3B7: 8B11                  mov edx, [ecx]
  loc_0047E3B9: 8B4508                mov eax, arg_8
  loc_0047E3BC: 50                    push eax
  loc_0047E3BD: FF9244030000          call [edx+00000344h]
  loc_0047E3C3: 50                    push eax
  loc_0047E3C4: 8D4DCC                lea ecx, var_34
  loc_0047E3C7: 51                    push ecx
  loc_0047E3C8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047E3CE: 50                    push eax
  loc_0047E3CF: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047E3D5: 8D55CC                lea edx, var_34
  loc_0047E3D8: 52                    push edx
  loc_0047E3D9: 8D45D4                lea eax, var_2C
  loc_0047E3DC: 50                    push eax
  loc_0047E3DD: 6A02                  push 00000002h
  loc_0047E3DF: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047E3E5: 83C40C                add esp, 0000000Ch
  loc_0047E3E8: 8D4D8C                lea ecx, var_74
  loc_0047E3EB: 51                    push ecx
  loc_0047E3EC: 8D559C                lea edx, var_64
  loc_0047E3EF: 52                    push edx
  loc_0047E3F0: 8D45AC                lea eax, var_54
  loc_0047E3F3: 50                    push eax
  loc_0047E3F4: 8D4DBC                lea ecx, var_44
  loc_0047E3F7: 51                    push ecx
  loc_0047E3F8: 6A04                  push 00000004h
  loc_0047E3FA: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047E400: 83C414                add esp, 00000014h
  loc_0047E403: C745FC26000000        mov var_4, 00000026h
  loc_0047E40A: 8D55D4                lea edx, var_2C
  loc_0047E40D: 52                    push edx
  loc_0047E40E: 8B8524FFFFFF          mov eax, var_DC
  loc_0047E414: 8B08                  mov ecx, [eax]
  loc_0047E416: 8B9524FFFFFF          mov edx, var_DC
  loc_0047E41C: 52                    push edx
  loc_0047E41D: FF5154                call [ecx+00000054h]
loc_0047E420:   DBE2 fnclex
  loc_0047E422: 89853CFFFFFF          mov var_C4, eax
  loc_0047E428: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047E42F: 7D23                  jge 0047E454h
  loc_0047E431: 6A54                  push 00000054h
  loc_0047E433: 68CC9C4100            push 00419CCCh
  loc_0047E438: 8B8524FFFFFF          mov eax, var_DC
  loc_0047E43E: 50                    push eax
  loc_0047E43F: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047E445: 51                    push ecx
  loc_0047E446: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E44C: 898594FEFFFF          mov var_16C, eax
  loc_0047E452: EB0A                  jmp 0047E45Eh
  loc_0047E454: C78594FEFFFF00000000  mov var_16C, 00000000h
  loc_0047E45E: 8B55D4                mov edx, var_2C
  loc_0047E461: 899538FFFFFF          mov var_C8, edx
  loc_0047E467: C74584249E4100        mov var_7C, 00419E24h ; "Vl_Acumulado"
  loc_0047E46E: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047E478: 8D45D0                lea eax, var_30
  loc_0047E47B: 50                    push eax
  loc_0047E47C: B810000000            mov eax, 00000010h
  loc_0047E481: E80AE2F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E486: 8BCC                  mov ecx, esp
  loc_0047E488: 8B957CFFFFFF          mov edx, var_84
  loc_0047E48E: 8911                  mov [ecx], edx
  loc_0047E490: 8B4580                mov eax, var_80
  loc_0047E493: 894104                mov [ecx+00000004h], eax
  loc_0047E496: 8B5584                mov edx, var_7C
  loc_0047E499: 895108                mov [ecx+00000008h], edx
  loc_0047E49C: 8B4588                mov eax, var_78
  loc_0047E49F: 89410C                mov [ecx+0000000Ch], eax
  loc_0047E4A2: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047E4A8: 8B11                  mov edx, [ecx]
  loc_0047E4AA: 8B8538FFFFFF          mov eax, var_C8
  loc_0047E4B0: 50                    push eax
  loc_0047E4B1: FF5228                call [edx+00000028h]
loc_0047E4B4:   DBE2 fnclex
  loc_0047E4B6: 898534FFFFFF          mov var_CC, eax
  loc_0047E4BC: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047E4C3: 7D23                  jge 0047E4E8h
  loc_0047E4C5: 6A28                  push 00000028h
  loc_0047E4C7: 689C9D4100            push 00419D9Ch
  loc_0047E4CC: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047E4D2: 51                    push ecx
  loc_0047E4D3: 8B9534FFFFFF          mov edx, var_CC
  loc_0047E4D9: 52                    push edx
  loc_0047E4DA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E4E0: 898590FEFFFF          mov var_170, eax
  loc_0047E4E6: EB0A                  jmp 0047E4F2h
  loc_0047E4E8: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_0047E4F2: C78574FFFFFFB09D4100  mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E4FC: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047E506: 8D956CFFFFFF          lea edx, var_94
  loc_0047E50C: 8D4DAC                lea ecx, var_54
  loc_0047E50F: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047E515: 8B45D0                mov eax, var_30
  loc_0047E518: 8985F4FEFFFF          mov var_10C, eax
  loc_0047E51E: C745D000000000        mov var_30, 00000000h
  loc_0047E525: 8B8DF4FEFFFF          mov ecx, var_10C
  loc_0047E52B: 894DC4                mov var_3C, ecx
  loc_0047E52E: C745BC09000000        mov var_44, 00000009h
  loc_0047E535: 6A01                  push 00000001h
  loc_0047E537: 6A01                  push 00000001h
  loc_0047E539: 8D55AC                lea edx, var_54
  loc_0047E53C: 52                    push edx
  loc_0047E53D: 8D45BC                lea eax, var_44
  loc_0047E540: 50                    push eax
  loc_0047E541: 8D4D9C                lea ecx, var_64
  loc_0047E544: 51                    push ecx
  loc_0047E545: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047E54B: 8D559C                lea edx, var_64
  loc_0047E54E: 52                    push edx
  loc_0047E54F: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047E555: 894594                mov var_6C, eax
  loc_0047E558: C7458C08000000        mov var_74, 00000008h
  loc_0047E55F: B810000000            mov eax, 00000010h
  loc_0047E564: E827E1F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E569: 8BC4                  mov eax, esp
  loc_0047E56B: 8B4D8C                mov ecx, var_74
  loc_0047E56E: 8908                  mov [eax], ecx
  loc_0047E570: 8B5590                mov edx, var_70
  loc_0047E573: 895004                mov [eax+00000004h], edx
  loc_0047E576: 8B4D94                mov ecx, var_6C
  loc_0047E579: 894808                mov [eax+00000008h], ecx
  loc_0047E57C: 8B5598                mov edx, var_68
  loc_0047E57F: 89500C                mov [eax+0000000Ch], edx
  loc_0047E582: 6A44                  push 00000044h
  loc_0047E584: 8B4508                mov eax, arg_8
  loc_0047E587: 8B08                  mov ecx, [eax]
  loc_0047E589: 8B5508                mov edx, arg_8
  loc_0047E58C: 52                    push edx
  loc_0047E58D: FF914C030000          call [ecx+0000034Ch]
  loc_0047E593: 50                    push eax
  loc_0047E594: 8D45CC                lea eax, var_34
  loc_0047E597: 50                    push eax
  loc_0047E598: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047E59E: 50                    push eax
  loc_0047E59F: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047E5A5: 8D4DCC                lea ecx, var_34
  loc_0047E5A8: 51                    push ecx
  loc_0047E5A9: 8D55D4                lea edx, var_2C
  loc_0047E5AC: 52                    push edx
  loc_0047E5AD: 6A02                  push 00000002h
  loc_0047E5AF: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047E5B5: 83C40C                add esp, 0000000Ch
  loc_0047E5B8: 8D458C                lea eax, var_74
  loc_0047E5BB: 50                    push eax
  loc_0047E5BC: 8D4D9C                lea ecx, var_64
  loc_0047E5BF: 51                    push ecx
  loc_0047E5C0: 8D55AC                lea edx, var_54
  loc_0047E5C3: 52                    push edx
  loc_0047E5C4: 8D45BC                lea eax, var_44
  loc_0047E5C7: 50                    push eax
  loc_0047E5C8: 6A04                  push 00000004h
  loc_0047E5CA: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047E5D0: 83C414                add esp, 00000014h
  loc_0047E5D3: C745FC28000000        mov var_4, 00000028h
  loc_0047E5DA: 8D4DD4                lea ecx, var_2C
  loc_0047E5DD: 51                    push ecx
  loc_0047E5DE: 8B9524FFFFFF          mov edx, var_DC
  loc_0047E5E4: 8B02                  mov eax, [edx]
  loc_0047E5E6: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E5EC: 51                    push ecx
  loc_0047E5ED: FF5054                call [eax+00000054h]
loc_0047E5F0:   DBE2 fnclex
  loc_0047E5F2: 89853CFFFFFF          mov var_C4, eax
  loc_0047E5F8: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047E5FF: 7D23                  jge 0047E624h
  loc_0047E601: 6A54                  push 00000054h
  loc_0047E603: 68CC9C4100            push 00419CCCh
  loc_0047E608: 8B9524FFFFFF          mov edx, var_DC
  loc_0047E60E: 52                    push edx
  loc_0047E60F: 8B853CFFFFFF          mov eax, var_C4
  loc_0047E615: 50                    push eax
  loc_0047E616: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E61C: 89858CFEFFFF          mov var_174, eax
  loc_0047E622: EB0A                  jmp 0047E62Eh
  loc_0047E624: C7858CFEFFFF00000000  mov var_174, 00000000h
  loc_0047E62E: 8B4DD4                mov ecx, var_2C
  loc_0047E631: 898D38FFFFFF          mov var_C8, ecx
  loc_0047E637: C74584449E4100        mov var_7C, 00419E44h ; "Vl_SuperBingo"
  loc_0047E63E: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047E648: 8D55D0                lea edx, var_30
  loc_0047E64B: 52                    push edx
  loc_0047E64C: B810000000            mov eax, 00000010h
  loc_0047E651: E83AE0F8FF            call 0040C690h ; __vbaChkstk
  loc_0047E656: 8BC4                  mov eax, esp
  loc_0047E658: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0047E65E: 8908                  mov [eax], ecx
  loc_0047E660: 8B5580                mov edx, var_80
  loc_0047E663: 895004                mov [eax+00000004h], edx
  loc_0047E666: 8B4D84                mov ecx, var_7C
  loc_0047E669: 894808                mov [eax+00000008h], ecx
  loc_0047E66C: 8B5588                mov edx, var_78
  loc_0047E66F: 89500C                mov [eax+0000000Ch], edx
  loc_0047E672: 8B8538FFFFFF          mov eax, var_C8
  loc_0047E678: 8B08                  mov ecx, [eax]
  loc_0047E67A: 8B9538FFFFFF          mov edx, var_C8
  loc_0047E680: 52                    push edx
  loc_0047E681: FF5128                call [ecx+00000028h]
loc_0047E684:   DBE2 fnclex
  loc_0047E686: 898534FFFFFF          mov var_CC, eax
  loc_0047E68C: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047E693: 7D23                  jge 0047E6B8h
  loc_0047E695: 6A28                  push 00000028h
  loc_0047E697: 689C9D4100            push 00419D9Ch
  loc_0047E69C: 8B8538FFFFFF          mov eax, var_C8
  loc_0047E6A2: 50                    push eax
  loc_0047E6A3: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0047E6A9: 51                    push ecx
  loc_0047E6AA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E6B0: 898588FEFFFF          mov var_178, eax
  loc_0047E6B6: EB0A                  jmp 0047E6C2h
  loc_0047E6B8: C78588FEFFFF00000000  mov var_178, 00000000h
  loc_0047E6C2: C78574FFFFFFB09D4100  mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E6CC: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047E6D6: 8D956CFFFFFF          lea edx, var_94
  loc_0047E6DC: 8D4DAC                lea ecx, var_54
  loc_0047E6DF: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047E6E5: 8B55D0                mov edx, var_30
  loc_0047E6E8: 8995F0FEFFFF          mov var_110, edx
  loc_0047E6EE: C745D000000000        mov var_30, 00000000h
  loc_0047E6F5: 8B85F0FEFFFF          mov eax, var_110
  loc_0047E6FB: 8945C4                mov var_3C, eax
  loc_0047E6FE: C745BC09000000        mov var_44, 00000009h
  loc_0047E705: 6A01                  push 00000001h
  loc_0047E707: 6A01                  push 00000001h
  loc_0047E709: 8D4DAC                lea ecx, var_54
  loc_0047E70C: 51                    push ecx
  loc_0047E70D: 8D55BC                lea edx, var_44
  loc_0047E710: 52                    push edx
  loc_0047E711: 8D459C                lea eax, var_64
  loc_0047E714: 50                    push eax
  loc_0047E715: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047E71B: 8D4D9C                lea ecx, var_64
  loc_0047E71E: 51                    push ecx
  loc_0047E71F: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047E725: 894594                mov var_6C, eax
  loc_0047E728: C7458C08000000        mov var_74, 00000008h
  loc_0047E72F: B810000000            mov eax, 00000010h
  loc_0047E734: E857DFF8FF            call 0040C690h ; __vbaChkstk
  loc_0047E739: 8BD4                  mov edx, esp
  loc_0047E73B: 8B458C                mov eax, var_74
  loc_0047E73E: 8902                  mov [edx], eax
  loc_0047E740: 8B4D90                mov ecx, var_70
  loc_0047E743: 894A04                mov [edx+00000004h], ecx
  loc_0047E746: 8B4594                mov eax, var_6C
  loc_0047E749: 894208                mov [edx+00000008h], eax
  loc_0047E74C: 8B4D98                mov ecx, var_68
  loc_0047E74F: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047E752: 6A44                  push 00000044h
  loc_0047E754: 8B5508                mov edx, arg_8
  loc_0047E757: 8B02                  mov eax, [edx]
  loc_0047E759: 8B4D08                mov ecx, arg_8
  loc_0047E75C: 51                    push ecx
  loc_0047E75D: FF9054030000          call [eax+00000354h]
  loc_0047E763: 50                    push eax
  loc_0047E764: 8D55CC                lea edx, var_34
  loc_0047E767: 52                    push edx
  loc_0047E768: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047E76E: 50                    push eax
  loc_0047E76F: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047E775: 8D45CC                lea eax, var_34
  loc_0047E778: 50                    push eax
  loc_0047E779: 8D4DD4                lea ecx, var_2C
  loc_0047E77C: 51                    push ecx
  loc_0047E77D: 6A02                  push 00000002h
  loc_0047E77F: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047E785: 83C40C                add esp, 0000000Ch
  loc_0047E788: 8D558C                lea edx, var_74
  loc_0047E78B: 52                    push edx
  loc_0047E78C: 8D459C                lea eax, var_64
  loc_0047E78F: 50                    push eax
  loc_0047E790: 8D4DAC                lea ecx, var_54
  loc_0047E793: 51                    push ecx
  loc_0047E794: 8D55BC                lea edx, var_44
  loc_0047E797: 52                    push edx
  loc_0047E798: 6A04                  push 00000004h
  loc_0047E79A: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047E7A0: 83C414                add esp, 00000014h
  loc_0047E7A3: C745FC2A000000        mov var_4, 0000002Ah
  loc_0047E7AA: 8D45D4                lea eax, var_2C
  loc_0047E7AD: 50                    push eax
  loc_0047E7AE: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E7B4: 8B11                  mov edx, [ecx]
  loc_0047E7B6: 8B8524FFFFFF          mov eax, var_DC
  loc_0047E7BC: 50                    push eax
  loc_0047E7BD: FF5254                call [edx+00000054h]
loc_0047E7C0:   DBE2 fnclex
  loc_0047E7C2: 89853CFFFFFF          mov var_C4, eax
  loc_0047E7C8: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047E7CF: 7D23                  jge 0047E7F4h
  loc_0047E7D1: 6A54                  push 00000054h
  loc_0047E7D3: 68CC9C4100            push 00419CCCh
  loc_0047E7D8: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E7DE: 51                    push ecx
  loc_0047E7DF: 8B953CFFFFFF          mov edx, var_C4
  loc_0047E7E5: 52                    push edx
  loc_0047E7E6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E7EC: 898584FEFFFF          mov var_17C, eax
  loc_0047E7F2: EB0A                  jmp 0047E7FEh
  loc_0047E7F4: C78584FEFFFF00000000  mov var_17C, 00000000h
  loc_0047E7FE: 8B45D4                mov eax, var_2C
  loc_0047E801: 898538FFFFFF          mov var_C8, eax
  loc_0047E807: C74584649E4100        mov var_7C, 00419E64h ; "Qt_BolaMaxima"
  loc_0047E80E: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047E818: 8D4DD0                lea ecx, var_30
  loc_0047E81B: 51                    push ecx
  loc_0047E81C: B810000000            mov eax, 00000010h
  loc_0047E821: E86ADEF8FF            call 0040C690h ; __vbaChkstk
  loc_0047E826: 8BD4                  mov edx, esp
  loc_0047E828: 8B857CFFFFFF          mov eax, var_84
  loc_0047E82E: 8902                  mov [edx], eax
  loc_0047E830: 8B4D80                mov ecx, var_80
  loc_0047E833: 894A04                mov [edx+00000004h], ecx
  loc_0047E836: 8B4584                mov eax, var_7C
  loc_0047E839: 894208                mov [edx+00000008h], eax
  loc_0047E83C: 8B4D88                mov ecx, var_78
  loc_0047E83F: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047E842: 8B9538FFFFFF          mov edx, var_C8
  loc_0047E848: 8B02                  mov eax, [edx]
  loc_0047E84A: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047E850: 51                    push ecx
  loc_0047E851: FF5028                call [eax+00000028h]
loc_0047E854:   DBE2 fnclex
  loc_0047E856: 898534FFFFFF          mov var_CC, eax
  loc_0047E85C: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047E863: 7D23                  jge 0047E888h
  loc_0047E865: 6A28                  push 00000028h
  loc_0047E867: 689C9D4100            push 00419D9Ch
  loc_0047E86C: 8B9538FFFFFF          mov edx, var_C8
  loc_0047E872: 52                    push edx
  loc_0047E873: 8B8534FFFFFF          mov eax, var_CC
  loc_0047E879: 50                    push eax
  loc_0047E87A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E880: 898580FEFFFF          mov var_180, eax
  loc_0047E886: EB0A                  jmp 0047E892h
  loc_0047E888: C78580FEFFFF00000000  mov var_180, 00000000h
  loc_0047E892: C78574FFFFFF849E4100  mov var_8C, 00419E84h ; "#0"
  loc_0047E89C: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047E8A6: 8D956CFFFFFF          lea edx, var_94
  loc_0047E8AC: 8D4DAC                lea ecx, var_54
  loc_0047E8AF: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047E8B5: 8B4DD0                mov ecx, var_30
  loc_0047E8B8: 898DECFEFFFF          mov var_114, ecx
  loc_0047E8BE: C745D000000000        mov var_30, 00000000h
  loc_0047E8C5: 8B95ECFEFFFF          mov edx, var_114
  loc_0047E8CB: 8955C4                mov var_3C, edx
  loc_0047E8CE: C745BC09000000        mov var_44, 00000009h
  loc_0047E8D5: 6A01                  push 00000001h
  loc_0047E8D7: 6A01                  push 00000001h
  loc_0047E8D9: 8D45AC                lea eax, var_54
  loc_0047E8DC: 50                    push eax
  loc_0047E8DD: 8D4DBC                lea ecx, var_44
  loc_0047E8E0: 51                    push ecx
  loc_0047E8E1: 8D559C                lea edx, var_64
  loc_0047E8E4: 52                    push edx
  loc_0047E8E5: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047E8EB: B810000000            mov eax, 00000010h
  loc_0047E8F0: E89BDDF8FF            call 0040C690h ; __vbaChkstk
  loc_0047E8F5: 8BC4                  mov eax, esp
  loc_0047E8F7: 8B4D9C                mov ecx, var_64
  loc_0047E8FA: 8908                  mov [eax], ecx
  loc_0047E8FC: 8B55A0                mov edx, var_60
  loc_0047E8FF: 895004                mov [eax+00000004h], edx
  loc_0047E902: 8B4DA4                mov ecx, var_5C
  loc_0047E905: 894808                mov [eax+00000008h], ecx
  loc_0047E908: 8B55A8                mov edx, var_58
  loc_0047E90B: 89500C                mov [eax+0000000Ch], edx
  loc_0047E90E: 6A00                  push 00000000h
  loc_0047E910: 8B4508                mov eax, arg_8
  loc_0047E913: 8B08                  mov ecx, [eax]
  loc_0047E915: 8B5508                mov edx, arg_8
  loc_0047E918: 52                    push edx
  loc_0047E919: FF915C030000          call [ecx+0000035Ch]
  loc_0047E91F: 50                    push eax
  loc_0047E920: 8D45CC                lea eax, var_34
  loc_0047E923: 50                    push eax
  loc_0047E924: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047E92A: 50                    push eax
  loc_0047E92B: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047E931: 8D4DCC                lea ecx, var_34
  loc_0047E934: 51                    push ecx
  loc_0047E935: 8D55D4                lea edx, var_2C
  loc_0047E938: 52                    push edx
  loc_0047E939: 6A02                  push 00000002h
  loc_0047E93B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047E941: 83C40C                add esp, 0000000Ch
  loc_0047E944: 8D459C                lea eax, var_64
  loc_0047E947: 50                    push eax
  loc_0047E948: 8D4DAC                lea ecx, var_54
  loc_0047E94B: 51                    push ecx
  loc_0047E94C: 8D55BC                lea edx, var_44
  loc_0047E94F: 52                    push edx
  loc_0047E950: 6A03                  push 00000003h
  loc_0047E952: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047E958: 83C410                add esp, 00000010h
  loc_0047E95B: C745FC2C000000        mov var_4, 0000002Ch
  loc_0047E962: 8D45D4                lea eax, var_2C
  loc_0047E965: 50                    push eax
  loc_0047E966: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E96C: 8B11                  mov edx, [ecx]
  loc_0047E96E: 8B8524FFFFFF          mov eax, var_DC
  loc_0047E974: 50                    push eax
  loc_0047E975: FF5254                call [edx+00000054h]
loc_0047E978:   DBE2 fnclex
  loc_0047E97A: 89853CFFFFFF          mov var_C4, eax
  loc_0047E980: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047E987: 7D23                  jge 0047E9ACh
  loc_0047E989: 6A54                  push 00000054h
  loc_0047E98B: 68CC9C4100            push 00419CCCh
  loc_0047E990: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047E996: 51                    push ecx
  loc_0047E997: 8B953CFFFFFF          mov edx, var_C4
  loc_0047E99D: 52                    push edx
  loc_0047E99E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E9A4: 89857CFEFFFF          mov var_184, eax
  loc_0047E9AA: EB0A                  jmp 0047E9B6h
  loc_0047E9AC: C7857CFEFFFF00000000  mov var_184, 00000000h
  loc_0047E9B6: 8B45D4                mov eax, var_2C
  loc_0047E9B9: 898538FFFFFF          mov var_C8, eax
  loc_0047E9BF: C74584909E4100        mov var_7C, 00419E90h ; "Qt_CartJogador"
  loc_0047E9C6: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047E9D0: 8D4DD0                lea ecx, var_30
  loc_0047E9D3: 51                    push ecx
  loc_0047E9D4: B810000000            mov eax, 00000010h
  loc_0047E9D9: E8B2DCF8FF            call 0040C690h ; __vbaChkstk
  loc_0047E9DE: 8BD4                  mov edx, esp
  loc_0047E9E0: 8B857CFFFFFF          mov eax, var_84
  loc_0047E9E6: 8902                  mov [edx], eax
  loc_0047E9E8: 8B4D80                mov ecx, var_80
  loc_0047E9EB: 894A04                mov [edx+00000004h], ecx
  loc_0047E9EE: 8B4584                mov eax, var_7C
  loc_0047E9F1: 894208                mov [edx+00000008h], eax
  loc_0047E9F4: 8B4D88                mov ecx, var_78
  loc_0047E9F7: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047E9FA: 8B9538FFFFFF          mov edx, var_C8
  loc_0047EA00: 8B02                  mov eax, [edx]
  loc_0047EA02: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047EA08: 51                    push ecx
  loc_0047EA09: FF5028                call [eax+00000028h]
loc_0047EA0C:   DBE2 fnclex
  loc_0047EA0E: 898534FFFFFF          mov var_CC, eax
  loc_0047EA14: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047EA1B: 7D23                  jge 0047EA40h
  loc_0047EA1D: 6A28                  push 00000028h
  loc_0047EA1F: 689C9D4100            push 00419D9Ch
  loc_0047EA24: 8B9538FFFFFF          mov edx, var_C8
  loc_0047EA2A: 52                    push edx
  loc_0047EA2B: 8B8534FFFFFF          mov eax, var_CC
  loc_0047EA31: 50                    push eax
  loc_0047EA32: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EA38: 898578FEFFFF          mov var_188, eax
  loc_0047EA3E: EB0A                  jmp 0047EA4Ah
  loc_0047EA40: C78578FEFFFF00000000  mov var_188, 00000000h
  loc_0047EA4A: C78574FFFFFF849E4100  mov var_8C, 00419E84h ; "#0"
  loc_0047EA54: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0047EA5E: 8D956CFFFFFF          lea edx, var_94
  loc_0047EA64: 8D4DAC                lea ecx, var_54
  loc_0047EA67: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047EA6D: 8B4DD0                mov ecx, var_30
  loc_0047EA70: 898DE8FEFFFF          mov var_118, ecx
  loc_0047EA76: C745D000000000        mov var_30, 00000000h
  loc_0047EA7D: 8B95E8FEFFFF          mov edx, var_118
  loc_0047EA83: 8955C4                mov var_3C, edx
  loc_0047EA86: C745BC09000000        mov var_44, 00000009h
  loc_0047EA8D: 6A01                  push 00000001h
  loc_0047EA8F: 6A01                  push 00000001h
  loc_0047EA91: 8D45AC                lea eax, var_54
  loc_0047EA94: 50                    push eax
  loc_0047EA95: 8D4DBC                lea ecx, var_44
  loc_0047EA98: 51                    push ecx
  loc_0047EA99: 8D559C                lea edx, var_64
  loc_0047EA9C: 52                    push edx
  loc_0047EA9D: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047EAA3: 8D459C                lea eax, var_64
  loc_0047EAA6: 50                    push eax
  loc_0047EAA7: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047EAAD: 894594                mov var_6C, eax
  loc_0047EAB0: C7458C08000000        mov var_74, 00000008h
  loc_0047EAB7: B810000000            mov eax, 00000010h
  loc_0047EABC: E8CFDBF8FF            call 0040C690h ; __vbaChkstk
  loc_0047EAC1: 8BCC                  mov ecx, esp
  loc_0047EAC3: 8B558C                mov edx, var_74
  loc_0047EAC6: 8911                  mov [ecx], edx
  loc_0047EAC8: 8B4590                mov eax, var_70
  loc_0047EACB: 894104                mov [ecx+00000004h], eax
  loc_0047EACE: 8B5594                mov edx, var_6C
  loc_0047EAD1: 895108                mov [ecx+00000008h], edx
  loc_0047EAD4: 8B4598                mov eax, var_68
  loc_0047EAD7: 89410C                mov [ecx+0000000Ch], eax
  loc_0047EADA: 6A44                  push 00000044h
  loc_0047EADC: 8B4D08                mov ecx, arg_8
  loc_0047EADF: 8B11                  mov edx, [ecx]
  loc_0047EAE1: 8B4508                mov eax, arg_8
  loc_0047EAE4: 50                    push eax
  loc_0047EAE5: FF9274030000          call [edx+00000374h]
  loc_0047EAEB: 50                    push eax
  loc_0047EAEC: 8D4DCC                lea ecx, var_34
  loc_0047EAEF: 51                    push ecx
  loc_0047EAF0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047EAF6: 50                    push eax
  loc_0047EAF7: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047EAFD: 8D55CC                lea edx, var_34
  loc_0047EB00: 52                    push edx
  loc_0047EB01: 8D45D4                lea eax, var_2C
  loc_0047EB04: 50                    push eax
  loc_0047EB05: 6A02                  push 00000002h
  loc_0047EB07: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047EB0D: 83C40C                add esp, 0000000Ch
  loc_0047EB10: 8D4D8C                lea ecx, var_74
  loc_0047EB13: 51                    push ecx
  loc_0047EB14: 8D559C                lea edx, var_64
  loc_0047EB17: 52                    push edx
  loc_0047EB18: 8D45AC                lea eax, var_54
  loc_0047EB1B: 50                    push eax
  loc_0047EB1C: 8D4DBC                lea ecx, var_44
  loc_0047EB1F: 51                    push ecx
  loc_0047EB20: 6A04                  push 00000004h
  loc_0047EB22: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047EB28: 83C414                add esp, 00000014h
  loc_0047EB2B: C745FC2E000000        mov var_4, 0000002Eh
  loc_0047EB32: 8D55D4                lea edx, var_2C
  loc_0047EB35: 52                    push edx
  loc_0047EB36: 8B8524FFFFFF          mov eax, var_DC
  loc_0047EB3C: 8B08                  mov ecx, [eax]
  loc_0047EB3E: 8B9524FFFFFF          mov edx, var_DC
  loc_0047EB44: 52                    push edx
  loc_0047EB45: FF5154                call [ecx+00000054h]
loc_0047EB48:   DBE2 fnclex
  loc_0047EB4A: 89853CFFFFFF          mov var_C4, eax
  loc_0047EB50: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047EB57: 7D23                  jge 0047EB7Ch
  loc_0047EB59: 6A54                  push 00000054h
  loc_0047EB5B: 68CC9C4100            push 00419CCCh
  loc_0047EB60: 8B8524FFFFFF          mov eax, var_DC
  loc_0047EB66: 50                    push eax
  loc_0047EB67: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047EB6D: 51                    push ecx
  loc_0047EB6E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EB74: 898574FEFFFF          mov var_18C, eax
  loc_0047EB7A: EB0A                  jmp 0047EB86h
  loc_0047EB7C: C78574FEFFFF00000000  mov var_18C, 00000000h
  loc_0047EB86: 8B55D4                mov edx, var_2C
  loc_0047EB89: 899538FFFFFF          mov var_C8, edx
  loc_0047EB8F: C74584B49E4100        mov var_7C, 00419EB4h ; "TipoSerie"
  loc_0047EB96: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047EBA0: 8D45D0                lea eax, var_30
  loc_0047EBA3: 50                    push eax
  loc_0047EBA4: B810000000            mov eax, 00000010h
  loc_0047EBA9: E8E2DAF8FF            call 0040C690h ; __vbaChkstk
  loc_0047EBAE: 8BCC                  mov ecx, esp
  loc_0047EBB0: 8B957CFFFFFF          mov edx, var_84
  loc_0047EBB6: 8911                  mov [ecx], edx
  loc_0047EBB8: 8B4580                mov eax, var_80
  loc_0047EBBB: 894104                mov [ecx+00000004h], eax
  loc_0047EBBE: 8B5584                mov edx, var_7C
  loc_0047EBC1: 895108                mov [ecx+00000008h], edx
  loc_0047EBC4: 8B4588                mov eax, var_78
  loc_0047EBC7: 89410C                mov [ecx+0000000Ch], eax
  loc_0047EBCA: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047EBD0: 8B11                  mov edx, [ecx]
  loc_0047EBD2: 8B8538FFFFFF          mov eax, var_C8
  loc_0047EBD8: 50                    push eax
  loc_0047EBD9: FF5228                call [edx+00000028h]
loc_0047EBDC:   DBE2 fnclex
  loc_0047EBDE: 898534FFFFFF          mov var_CC, eax
  loc_0047EBE4: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047EBEB: 7D23                  jge 0047EC10h
  loc_0047EBED: 6A28                  push 00000028h
  loc_0047EBEF: 689C9D4100            push 00419D9Ch
  loc_0047EBF4: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047EBFA: 51                    push ecx
  loc_0047EBFB: 8B9534FFFFFF          mov edx, var_CC
  loc_0047EC01: 52                    push edx
  loc_0047EC02: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EC08: 898570FEFFFF          mov var_190, eax
  loc_0047EC0E: EB0A                  jmp 0047EC1Ah
  loc_0047EC10: C78570FEFFFF00000000  mov var_190, 00000000h
  loc_0047EC1A: 8B45D0                mov eax, var_30
  loc_0047EC1D: 898530FFFFFF          mov var_D0, eax
  loc_0047EC23: 8D4DBC                lea ecx, var_44
  loc_0047EC26: 51                    push ecx
  loc_0047EC27: 8B9530FFFFFF          mov edx, var_D0
  loc_0047EC2D: 8B02                  mov eax, [edx]
  loc_0047EC2F: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0047EC35: 51                    push ecx
  loc_0047EC36: FF5034                call [eax+00000034h]
loc_0047EC39:   DBE2 fnclex
  loc_0047EC3B: 89852CFFFFFF          mov var_D4, eax
  loc_0047EC41: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0047EC48: 7D23                  jge 0047EC6Dh
  loc_0047EC4A: 6A34                  push 00000034h
  loc_0047EC4C: 68DC9C4100            push 00419CDCh
  loc_0047EC51: 8B9530FFFFFF          mov edx, var_D0
  loc_0047EC57: 52                    push edx
  loc_0047EC58: 8B852CFFFFFF          mov eax, var_D4
  loc_0047EC5E: 50                    push eax
  loc_0047EC5F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EC65: 89856CFEFFFF          mov var_194, eax
  loc_0047EC6B: EB0A                  jmp 0047EC77h
  loc_0047EC6D: C7856CFEFFFF00000000  mov var_194, 00000000h
  loc_0047EC77: C78574FFFFFFA8854100  mov var_8C, 004185A8h
  loc_0047EC81: C7856CFFFFFF08800000  mov var_94, 00008008h
  loc_0047EC8B: 8D4DBC                lea ecx, var_44
  loc_0047EC8E: 51                    push ecx
  loc_0047EC8F: 8D956CFFFFFF          lea edx, var_94
  loc_0047EC95: 52                    push edx
  loc_0047EC96: FF1598114000          call [00401198h] ; __vbaVarTstEq
  loc_0047EC9C: 66898528FFFFFF        mov var_D8, ax
  loc_0047ECA3: 8D45D0                lea eax, var_30
  loc_0047ECA6: 50                    push eax
  loc_0047ECA7: 8D4DD4                lea ecx, var_2C
  loc_0047ECAA: 51                    push ecx
  loc_0047ECAB: 6A02                  push 00000002h
  loc_0047ECAD: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047ECB3: 83C40C                add esp, 0000000Ch
  loc_0047ECB6: 8D4DBC                lea ecx, var_44
  loc_0047ECB9: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047ECBF: 0FBF9528FFFFFF        movsx edx, var_D8
  loc_0047ECC6: 85D2                  test edx, edx
  loc_0047ECC8: 0F8495010000          jz 0047EE63h
  loc_0047ECCE: C745FC30000000        mov var_4, 00000030h
  loc_0047ECD5: C78564FFFFFFA8854100  mov var_9C, 004185A8h
  loc_0047ECDF: C7855CFFFFFF08000000  mov var_A4, 00000008h
  loc_0047ECE9: C7458400000000        mov var_7C, 00000000h
  loc_0047ECF0: C7857CFFFFFF02000000  mov var_84, 00000002h
  loc_0047ECFA: B810000000            mov eax, 00000010h
  loc_0047ECFF: E88CD9F8FF            call 0040C690h ; __vbaChkstk
  loc_0047ED04: 8BC4                  mov eax, esp
  loc_0047ED06: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_0047ED0C: 8908                  mov [eax], ecx
  loc_0047ED0E: 8B9560FFFFFF          mov edx, var_A0
  loc_0047ED14: 895004                mov [eax+00000004h], edx
  loc_0047ED17: 8B8D64FFFFFF          mov ecx, var_9C
  loc_0047ED1D: 894808                mov [eax+00000008h], ecx
  loc_0047ED20: 8B9568FFFFFF          mov edx, var_98
  loc_0047ED26: 89500C                mov [eax+0000000Ch], edx
  loc_0047ED29: 6A10                  push 00000010h
  loc_0047ED2B: 68E8944100            push 004194E8h ; "‖㺐ᇒ⾂က鹋ꄇ"""
  loc_0047ED30: B810000000            mov eax, 00000010h
  loc_0047ED35: E856D9F8FF            call 0040C690h ; __vbaChkstk
  loc_0047ED3A: 8BC4                  mov eax, esp
  loc_0047ED3C: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0047ED42: 8908                  mov [eax], ecx
  loc_0047ED44: 8B5580                mov edx, var_80
  loc_0047ED47: 895004                mov [eax+00000004h], edx
  loc_0047ED4A: 8B4D84                mov ecx, var_7C
  loc_0047ED4D: 894808                mov [eax+00000008h], ecx
  loc_0047ED50: 8B5588                mov edx, var_78
  loc_0047ED53: 89500C                mov [eax+0000000Ch], edx
  loc_0047ED56: 6A01                  push 00000001h
  loc_0047ED58: 6A00                  push 00000000h
  loc_0047ED5A: 68D8944100            push 004194D8h ; "ꚠ䩊㹯ᇒ⾂က鹋ꄇ‖㺐ᇒ⾂က鹋ꄇ"""
  loc_0047ED5F: 6A00                  push 00000000h
  loc_0047ED61: 68E9030000            push 000003E9h
  loc_0047ED66: 8B4508                mov eax, arg_8
  loc_0047ED69: 8B08                  mov ecx, [eax]
  loc_0047ED6B: 8B5508                mov edx, arg_8
  loc_0047ED6E: 52                    push edx
  loc_0047ED6F: FF9164030000          call [ecx+00000364h]
  loc_0047ED75: 50                    push eax
  loc_0047ED76: 8D45D4                lea eax, var_2C
  loc_0047ED79: 50                    push eax
  loc_0047ED7A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047ED80: 50                    push eax
  loc_0047ED81: 8D4DBC                lea ecx, var_44
  loc_0047ED84: 51                    push ecx
  loc_0047ED85: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047ED8B: 83C410                add esp, 00000010h
  loc_0047ED8E: 50                    push eax
  loc_0047ED8F: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047ED95: 50                    push eax
  loc_0047ED96: 8D55D0                lea edx, var_30
  loc_0047ED99: 52                    push edx
  loc_0047ED9A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047EDA0: 50                    push eax
  loc_0047EDA1: 8D45AC                lea eax, var_54
  loc_0047EDA4: 50                    push eax
  loc_0047EDA5: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047EDAB: 83C420                add esp, 00000020h
  loc_0047EDAE: 50                    push eax
  loc_0047EDAF: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047EDB5: 50                    push eax
  loc_0047EDB6: 8D4DCC                lea ecx, var_34
  loc_0047EDB9: 51                    push ecx
  loc_0047EDBA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047EDC0: 50                    push eax
  loc_0047EDC1: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047EDC7: 8D55CC                lea edx, var_34
  loc_0047EDCA: 52                    push edx
  loc_0047EDCB: 8D45D0                lea eax, var_30
  loc_0047EDCE: 50                    push eax
  loc_0047EDCF: 8D4DD4                lea ecx, var_2C
  loc_0047EDD2: 51                    push ecx
  loc_0047EDD3: 6A03                  push 00000003h
  loc_0047EDD5: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047EDDB: 83C410                add esp, 00000010h
  loc_0047EDDE: 8D55AC                lea edx, var_54
  loc_0047EDE1: 52                    push edx
  loc_0047EDE2: 8D45BC                lea eax, var_44
  loc_0047EDE5: 50                    push eax
  loc_0047EDE6: 6A02                  push 00000002h
  loc_0047EDE8: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047EDEE: 83C40C                add esp, 0000000Ch
  loc_0047EDF1: C745FC32000000        mov var_4, 00000032h
  loc_0047EDF8: C74584F09C4100        mov var_7C, 00419CF0h ; "12000 cartelas"
  loc_0047EDFF: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047EE09: B810000000            mov eax, 00000010h
  loc_0047EE0E: E87DD8F8FF            call 0040C690h ; __vbaChkstk
  loc_0047EE13: 8BCC                  mov ecx, esp
  loc_0047EE15: 8B957CFFFFFF          mov edx, var_84
  loc_0047EE1B: 8911                  mov [ecx], edx
  loc_0047EE1D: 8B4580                mov eax, var_80
  loc_0047EE20: 894104                mov [ecx+00000004h], eax
  loc_0047EE23: 8B5584                mov edx, var_7C
  loc_0047EE26: 895108                mov [ecx+00000008h], edx
  loc_0047EE29: 8B4588                mov eax, var_78
  loc_0047EE2C: 89410C                mov [ecx+0000000Ch], eax
  loc_0047EE2F: 68FBFDFFFF            push FFFFFDFBh
  loc_0047EE34: 8B4D08                mov ecx, arg_8
  loc_0047EE37: 8B11                  mov edx, [ecx]
  loc_0047EE39: 8B4508                mov eax, arg_8
  loc_0047EE3C: 50                    push eax
  loc_0047EE3D: FF9264030000          call [edx+00000364h]
  loc_0047EE43: 50                    push eax
  loc_0047EE44: 8D4DD4                lea ecx, var_2C
  loc_0047EE47: 51                    push ecx
  loc_0047EE48: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047EE4E: 50                    push eax
  loc_0047EE4F: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047EE55: 8D4DD4                lea ecx, var_2C
  loc_0047EE58: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047EE5E: E9A2030000            jmp 0047F205h
  loc_0047EE63: C745FC34000000        mov var_4, 00000034h
  loc_0047EE6A: 8D55D4                lea edx, var_2C
  loc_0047EE6D: 52                    push edx
  loc_0047EE6E: 8B8524FFFFFF          mov eax, var_DC
  loc_0047EE74: 8B08                  mov ecx, [eax]
  loc_0047EE76: 8B9524FFFFFF          mov edx, var_DC
  loc_0047EE7C: 52                    push edx
  loc_0047EE7D: FF5154                call [ecx+00000054h]
loc_0047EE80:   DBE2 fnclex
  loc_0047EE82: 89853CFFFFFF          mov var_C4, eax
  loc_0047EE88: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047EE8F: 7D23                  jge 0047EEB4h
  loc_0047EE91: 6A54                  push 00000054h
  loc_0047EE93: 68CC9C4100            push 00419CCCh
  loc_0047EE98: 8B8524FFFFFF          mov eax, var_DC
  loc_0047EE9E: 50                    push eax
  loc_0047EE9F: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047EEA5: 51                    push ecx
  loc_0047EEA6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EEAC: 898568FEFFFF          mov var_198, eax
  loc_0047EEB2: EB0A                  jmp 0047EEBEh
  loc_0047EEB4: C78568FEFFFF00000000  mov var_198, 00000000h
  loc_0047EEBE: 8B55D4                mov edx, var_2C
  loc_0047EEC1: 899538FFFFFF          mov var_C8, edx
  loc_0047EEC7: C74584B49E4100        mov var_7C, 00419EB4h ; "TipoSerie"
  loc_0047EECE: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047EED8: 8D45D0                lea eax, var_30
  loc_0047EEDB: 50                    push eax
  loc_0047EEDC: B810000000            mov eax, 00000010h
  loc_0047EEE1: E8AAD7F8FF            call 0040C690h ; __vbaChkstk
  loc_0047EEE6: 8BCC                  mov ecx, esp
  loc_0047EEE8: 8B957CFFFFFF          mov edx, var_84
  loc_0047EEEE: 8911                  mov [ecx], edx
  loc_0047EEF0: 8B4580                mov eax, var_80
  loc_0047EEF3: 894104                mov [ecx+00000004h], eax
  loc_0047EEF6: 8B5584                mov edx, var_7C
  loc_0047EEF9: 895108                mov [ecx+00000008h], edx
  loc_0047EEFC: 8B4588                mov eax, var_78
  loc_0047EEFF: 89410C                mov [ecx+0000000Ch], eax
  loc_0047EF02: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047EF08: 8B11                  mov edx, [ecx]
  loc_0047EF0A: 8B8538FFFFFF          mov eax, var_C8
  loc_0047EF10: 50                    push eax
  loc_0047EF11: FF5228                call [edx+00000028h]
loc_0047EF14:   DBE2 fnclex
  loc_0047EF16: 898534FFFFFF          mov var_CC, eax
  loc_0047EF1C: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047EF23: 7D23                  jge 0047EF48h
  loc_0047EF25: 6A28                  push 00000028h
  loc_0047EF27: 689C9D4100            push 00419D9Ch
  loc_0047EF2C: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047EF32: 51                    push ecx
  loc_0047EF33: 8B9534FFFFFF          mov edx, var_CC
  loc_0047EF39: 52                    push edx
  loc_0047EF3A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EF40: 898564FEFFFF          mov var_19C, eax
  loc_0047EF46: EB0A                  jmp 0047EF52h
  loc_0047EF48: C78564FEFFFF00000000  mov var_19C, 00000000h
  loc_0047EF52: 8B45D0                mov eax, var_30
  loc_0047EF55: 898530FFFFFF          mov var_D0, eax
  loc_0047EF5B: 8D4DBC                lea ecx, var_44
  loc_0047EF5E: 51                    push ecx
  loc_0047EF5F: 8B9530FFFFFF          mov edx, var_D0
  loc_0047EF65: 8B02                  mov eax, [edx]
  loc_0047EF67: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0047EF6D: 51                    push ecx
  loc_0047EF6E: FF5034                call [eax+00000034h]
loc_0047EF71:   DBE2 fnclex
  loc_0047EF73: 89852CFFFFFF          mov var_D4, eax
  loc_0047EF79: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0047EF80: 7D23                  jge 0047EFA5h
  loc_0047EF82: 6A34                  push 00000034h
  loc_0047EF84: 68DC9C4100            push 00419CDCh
  loc_0047EF89: 8B9530FFFFFF          mov edx, var_D0
  loc_0047EF8F: 52                    push edx
  loc_0047EF90: 8B852CFFFFFF          mov eax, var_D4
  loc_0047EF96: 50                    push eax
  loc_0047EF97: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EF9D: 898560FEFFFF          mov var_1A0, eax
  loc_0047EFA3: EB0A                  jmp 0047EFAFh
  loc_0047EFA5: C78560FEFFFF00000000  mov var_1A0, 00000000h
  loc_0047EFAF: C78574FFFFFFCC9E4100  mov var_8C, 00419ECCh
  loc_0047EFB9: C7856CFFFFFF08800000  mov var_94, 00008008h
  loc_0047EFC3: 8D4DBC                lea ecx, var_44
  loc_0047EFC6: 51                    push ecx
  loc_0047EFC7: 8D956CFFFFFF          lea edx, var_94
  loc_0047EFCD: 52                    push edx
  loc_0047EFCE: FF1598114000          call [00401198h] ; __vbaVarTstEq
  loc_0047EFD4: 66898528FFFFFF        mov var_D8, ax
  loc_0047EFDB: 8D45D0                lea eax, var_30
  loc_0047EFDE: 50                    push eax
  loc_0047EFDF: 8D4DD4                lea ecx, var_2C
  loc_0047EFE2: 51                    push ecx
  loc_0047EFE3: 6A02                  push 00000002h
  loc_0047EFE5: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047EFEB: 83C40C                add esp, 0000000Ch
  loc_0047EFEE: 8D4DBC                lea ecx, var_44
  loc_0047EFF1: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047EFF7: 0FBF9528FFFFFF        movsx edx, var_D8
  loc_0047EFFE: 85D2                  test edx, edx
  loc_0047F000: 0F8492010000          jz 0047F198h
  loc_0047F006: C745FC36000000        mov var_4, 00000036h
  loc_0047F00D: C78564FFFFFFCC9E4100  mov var_9C, 00419ECCh
  loc_0047F017: C7855CFFFFFF08000000  mov var_A4, 00000008h
  loc_0047F021: C7458400000000        mov var_7C, 00000000h
  loc_0047F028: C7857CFFFFFF02000000  mov var_84, 00000002h
  loc_0047F032: B810000000            mov eax, 00000010h
  loc_0047F037: E854D6F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F03C: 8BC4                  mov eax, esp
  loc_0047F03E: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_0047F044: 8908                  mov [eax], ecx
  loc_0047F046: 8B9560FFFFFF          mov edx, var_A0
  loc_0047F04C: 895004                mov [eax+00000004h], edx
  loc_0047F04F: 8B8D64FFFFFF          mov ecx, var_9C
  loc_0047F055: 894808                mov [eax+00000008h], ecx
  loc_0047F058: 8B9568FFFFFF          mov edx, var_98
  loc_0047F05E: 89500C                mov [eax+0000000Ch], edx
  loc_0047F061: 6A10                  push 00000010h
  loc_0047F063: 68E8944100            push 004194E8h ; "‖㺐ᇒ⾂က鹋ꄇ"""
  loc_0047F068: B810000000            mov eax, 00000010h
  loc_0047F06D: E81ED6F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F072: 8BC4                  mov eax, esp
  loc_0047F074: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0047F07A: 8908                  mov [eax], ecx
  loc_0047F07C: 8B5580                mov edx, var_80
  loc_0047F07F: 895004                mov [eax+00000004h], edx
  loc_0047F082: 8B4D84                mov ecx, var_7C
  loc_0047F085: 894808                mov [eax+00000008h], ecx
  loc_0047F088: 8B5588                mov edx, var_78
  loc_0047F08B: 89500C                mov [eax+0000000Ch], edx
  loc_0047F08E: 6A01                  push 00000001h
  loc_0047F090: 6A00                  push 00000000h
  loc_0047F092: 68D8944100            push 004194D8h ; "ꚠ䩊㹯ᇒ⾂က鹋ꄇ‖㺐ᇒ⾂က鹋ꄇ"""
  loc_0047F097: 6A00                  push 00000000h
  loc_0047F099: 68E9030000            push 000003E9h
  loc_0047F09E: 8B4508                mov eax, arg_8
  loc_0047F0A1: 8B08                  mov ecx, [eax]
  loc_0047F0A3: 8B5508                mov edx, arg_8
  loc_0047F0A6: 52                    push edx
  loc_0047F0A7: FF9164030000          call [ecx+00000364h]
  loc_0047F0AD: 50                    push eax
  loc_0047F0AE: 8D45D4                lea eax, var_2C
  loc_0047F0B1: 50                    push eax
  loc_0047F0B2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F0B8: 50                    push eax
  loc_0047F0B9: 8D4DBC                lea ecx, var_44
  loc_0047F0BC: 51                    push ecx
  loc_0047F0BD: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047F0C3: 83C410                add esp, 00000010h
  loc_0047F0C6: 50                    push eax
  loc_0047F0C7: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047F0CD: 50                    push eax
  loc_0047F0CE: 8D55D0                lea edx, var_30
  loc_0047F0D1: 52                    push edx
  loc_0047F0D2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F0D8: 50                    push eax
  loc_0047F0D9: 8D45AC                lea eax, var_54
  loc_0047F0DC: 50                    push eax
  loc_0047F0DD: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047F0E3: 83C420                add esp, 00000020h
  loc_0047F0E6: 50                    push eax
  loc_0047F0E7: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047F0ED: 50                    push eax
  loc_0047F0EE: 8D4DCC                lea ecx, var_34
  loc_0047F0F1: 51                    push ecx
  loc_0047F0F2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F0F8: 50                    push eax
  loc_0047F0F9: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F0FF: 8D55CC                lea edx, var_34
  loc_0047F102: 52                    push edx
  loc_0047F103: 8D45D0                lea eax, var_30
  loc_0047F106: 50                    push eax
  loc_0047F107: 8D4DD4                lea ecx, var_2C
  loc_0047F10A: 51                    push ecx
  loc_0047F10B: 6A03                  push 00000003h
  loc_0047F10D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047F113: 83C410                add esp, 00000010h
  loc_0047F116: 8D55AC                lea edx, var_54
  loc_0047F119: 52                    push edx
  loc_0047F11A: 8D45BC                lea eax, var_44
  loc_0047F11D: 50                    push eax
  loc_0047F11E: 6A02                  push 00000002h
  loc_0047F120: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047F126: 83C40C                add esp, 0000000Ch
  loc_0047F129: C745FC38000000        mov var_4, 00000038h
  loc_0047F130: C74584D49E4100        mov var_7C, 00419ED4h ; "24000 cartelas"
  loc_0047F137: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047F141: B810000000            mov eax, 00000010h
  loc_0047F146: E845D5F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F14B: 8BCC                  mov ecx, esp
  loc_0047F14D: 8B957CFFFFFF          mov edx, var_84
  loc_0047F153: 8911                  mov [ecx], edx
  loc_0047F155: 8B4580                mov eax, var_80
  loc_0047F158: 894104                mov [ecx+00000004h], eax
  loc_0047F15B: 8B5584                mov edx, var_7C
  loc_0047F15E: 895108                mov [ecx+00000008h], edx
  loc_0047F161: 8B4588                mov eax, var_78
  loc_0047F164: 89410C                mov [ecx+0000000Ch], eax
  loc_0047F167: 68FBFDFFFF            push FFFFFDFBh
  loc_0047F16C: 8B4D08                mov ecx, arg_8
  loc_0047F16F: 8B11                  mov edx, [ecx]
  loc_0047F171: 8B4508                mov eax, arg_8
  loc_0047F174: 50                    push eax
  loc_0047F175: FF9264030000          call [edx+00000364h]
  loc_0047F17B: 50                    push eax
  loc_0047F17C: 8D4DD4                lea ecx, var_2C
  loc_0047F17F: 51                    push ecx
  loc_0047F180: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F186: 50                    push eax
  loc_0047F187: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F18D: 8D4DD4                lea ecx, var_2C
  loc_0047F190: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F196: EB6D                  jmp 0047F205h
  loc_0047F198: C745FC3C000000        mov var_4, 0000003Ch
  loc_0047F19F: C74584588F4100        mov var_7C, 00418F58h
  loc_0047F1A6: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047F1B0: B810000000            mov eax, 00000010h
  loc_0047F1B5: E8D6D4F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F1BA: 8BD4                  mov edx, esp
  loc_0047F1BC: 8B857CFFFFFF          mov eax, var_84
  loc_0047F1C2: 8902                  mov [edx], eax
  loc_0047F1C4: 8B4D80                mov ecx, var_80
  loc_0047F1C7: 894A04                mov [edx+00000004h], ecx
  loc_0047F1CA: 8B4584                mov eax, var_7C
  loc_0047F1CD: 894208                mov [edx+00000008h], eax
  loc_0047F1D0: 8B4D88                mov ecx, var_78
  loc_0047F1D3: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047F1D6: 68FBFDFFFF            push FFFFFDFBh
  loc_0047F1DB: 8B5508                mov edx, arg_8
  loc_0047F1DE: 8B02                  mov eax, [edx]
  loc_0047F1E0: 8B4D08                mov ecx, arg_8
  loc_0047F1E3: 51                    push ecx
  loc_0047F1E4: FF9064030000          call [eax+00000364h]
  loc_0047F1EA: 50                    push eax
  loc_0047F1EB: 8D55D4                lea edx, var_2C
  loc_0047F1EE: 52                    push edx
  loc_0047F1EF: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F1F5: 50                    push eax
  loc_0047F1F6: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F1FC: 8D4DD4                lea ecx, var_2C
  loc_0047F1FF: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F205: C745FC40000000        mov var_4, 00000040h
  loc_0047F20C: 8D45D4                lea eax, var_2C
  loc_0047F20F: 50                    push eax
  loc_0047F210: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047F216: 8B11                  mov edx, [ecx]
  loc_0047F218: 8B8524FFFFFF          mov eax, var_DC
  loc_0047F21E: 50                    push eax
  loc_0047F21F: FF5254                call [edx+00000054h]
loc_0047F222:   DBE2 fnclex
  loc_0047F224: 89853CFFFFFF          mov var_C4, eax
  loc_0047F22A: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047F231: 7D23                  jge 0047F256h
  loc_0047F233: 6A54                  push 00000054h
  loc_0047F235: 68CC9C4100            push 00419CCCh
  loc_0047F23A: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047F240: 51                    push ecx
  loc_0047F241: 8B953CFFFFFF          mov edx, var_C4
  loc_0047F247: 52                    push edx
  loc_0047F248: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F24E: 89855CFEFFFF          mov var_1A4, eax
  loc_0047F254: EB0A                  jmp 0047F260h
  loc_0047F256: C7855CFEFFFF00000000  mov var_1A4, 00000000h
  loc_0047F260: 8B45D4                mov eax, var_2C
  loc_0047F263: 898538FFFFFF          mov var_C8, eax
  loc_0047F269: C74584F89E4100        mov var_7C, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_0047F270: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047F27A: 8D4DD0                lea ecx, var_30
  loc_0047F27D: 51                    push ecx
  loc_0047F27E: B810000000            mov eax, 00000010h
  loc_0047F283: E808D4F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F288: 8BD4                  mov edx, esp
  loc_0047F28A: 8B857CFFFFFF          mov eax, var_84
  loc_0047F290: 8902                  mov [edx], eax
  loc_0047F292: 8B4D80                mov ecx, var_80
  loc_0047F295: 894A04                mov [edx+00000004h], ecx
  loc_0047F298: 8B4584                mov eax, var_7C
  loc_0047F29B: 894208                mov [edx+00000008h], eax
  loc_0047F29E: 8B4D88                mov ecx, var_78
  loc_0047F2A1: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047F2A4: 8B9538FFFFFF          mov edx, var_C8
  loc_0047F2AA: 8B02                  mov eax, [edx]
  loc_0047F2AC: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047F2B2: 51                    push ecx
  loc_0047F2B3: FF5028                call [eax+00000028h]
loc_0047F2B6:   DBE2 fnclex
  loc_0047F2B8: 898534FFFFFF          mov var_CC, eax
  loc_0047F2BE: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047F2C5: 7D23                  jge 0047F2EAh
  loc_0047F2C7: 6A28                  push 00000028h
  loc_0047F2C9: 689C9D4100            push 00419D9Ch
  loc_0047F2CE: 8B9538FFFFFF          mov edx, var_C8
  loc_0047F2D4: 52                    push edx
  loc_0047F2D5: 8B8534FFFFFF          mov eax, var_CC
  loc_0047F2DB: 50                    push eax
  loc_0047F2DC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F2E2: 898558FEFFFF          mov var_1A8, eax
  loc_0047F2E8: EB0A                  jmp 0047F2F4h
  loc_0047F2EA: C78558FEFFFF00000000  mov var_1A8, 00000000h
  loc_0047F2F4: 8B4DD0                mov ecx, var_30
  loc_0047F2F7: 898DE4FEFFFF          mov var_11C, ecx
  loc_0047F2FD: C745D000000000        mov var_30, 00000000h
  loc_0047F304: 8B95E4FEFFFF          mov edx, var_11C
  loc_0047F30A: 8955C4                mov var_3C, edx
  loc_0047F30D: C745BC09000000        mov var_44, 00000009h
  loc_0047F314: B810000000            mov eax, 00000010h
  loc_0047F319: E872D3F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F31E: 8BC4                  mov eax, esp
  loc_0047F320: 8B4DBC                mov ecx, var_44
  loc_0047F323: 8908                  mov [eax], ecx
  loc_0047F325: 8B55C0                mov edx, var_40
  loc_0047F328: 895004                mov [eax+00000004h], edx
  loc_0047F32B: 8B4DC4                mov ecx, var_3C
  loc_0047F32E: 894808                mov [eax+00000008h], ecx
  loc_0047F331: 8B55C8                mov edx, var_38
  loc_0047F334: 89500C                mov [eax+0000000Ch], edx
  loc_0047F337: 6A2F                  push 0000002Fh
  loc_0047F339: 8B4508                mov eax, arg_8
  loc_0047F33C: 8B08                  mov ecx, [eax]
  loc_0047F33E: 8B5508                mov edx, arg_8
  loc_0047F341: 52                    push edx
  loc_0047F342: FF9180030000          call [ecx+00000380h]
  loc_0047F348: 50                    push eax
  loc_0047F349: 8D45CC                lea eax, var_34
  loc_0047F34C: 50                    push eax
  loc_0047F34D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F353: 50                    push eax
  loc_0047F354: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F35A: 8D4DCC                lea ecx, var_34
  loc_0047F35D: 51                    push ecx
  loc_0047F35E: 8D55D4                lea edx, var_2C
  loc_0047F361: 52                    push edx
  loc_0047F362: 6A02                  push 00000002h
  loc_0047F364: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047F36A: 83C40C                add esp, 0000000Ch
  loc_0047F36D: 8D4DBC                lea ecx, var_44
  loc_0047F370: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047F376: C745FC42000000        mov var_4, 00000042h
  loc_0047F37D: 8D45D4                lea eax, var_2C
  loc_0047F380: 50                    push eax
  loc_0047F381: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047F387: 8B11                  mov edx, [ecx]
  loc_0047F389: 8B8524FFFFFF          mov eax, var_DC
  loc_0047F38F: 50                    push eax
  loc_0047F390: FF5254                call [edx+00000054h]
loc_0047F393:   DBE2 fnclex
  loc_0047F395: 89853CFFFFFF          mov var_C4, eax
  loc_0047F39B: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047F3A2: 7D23                  jge 0047F3C7h
  loc_0047F3A4: 6A54                  push 00000054h
  loc_0047F3A6: 68CC9C4100            push 00419CCCh
  loc_0047F3AB: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0047F3B1: 51                    push ecx
  loc_0047F3B2: 8B953CFFFFFF          mov edx, var_C4
  loc_0047F3B8: 52                    push edx
  loc_0047F3B9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F3BF: 898554FEFFFF          mov var_1AC, eax
  loc_0047F3C5: EB0A                  jmp 0047F3D1h
  loc_0047F3C7: C78554FEFFFF00000000  mov var_1AC, 00000000h
  loc_0047F3D1: 8B45D4                mov eax, var_2C
  loc_0047F3D4: 898538FFFFFF          mov var_C8, eax
  loc_0047F3DA: C74584289F4100        mov var_7C, 00419F28h ; "Dt_ProxTurno"
  loc_0047F3E1: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047F3EB: 8D4DD0                lea ecx, var_30
  loc_0047F3EE: 51                    push ecx
  loc_0047F3EF: B810000000            mov eax, 00000010h
  loc_0047F3F4: E897D2F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F3F9: 8BD4                  mov edx, esp
  loc_0047F3FB: 8B857CFFFFFF          mov eax, var_84
  loc_0047F401: 8902                  mov [edx], eax
  loc_0047F403: 8B4D80                mov ecx, var_80
  loc_0047F406: 894A04                mov [edx+00000004h], ecx
  loc_0047F409: 8B4584                mov eax, var_7C
  loc_0047F40C: 894208                mov [edx+00000008h], eax
  loc_0047F40F: 8B4D88                mov ecx, var_78
  loc_0047F412: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047F415: 8B9538FFFFFF          mov edx, var_C8
  loc_0047F41B: 8B02                  mov eax, [edx]
  loc_0047F41D: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047F423: 51                    push ecx
  loc_0047F424: FF5028                call [eax+00000028h]
loc_0047F427:   DBE2 fnclex
  loc_0047F429: 898534FFFFFF          mov var_CC, eax
  loc_0047F42F: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047F436: 7D23                  jge 0047F45Bh
  loc_0047F438: 6A28                  push 00000028h
  loc_0047F43A: 689C9D4100            push 00419D9Ch
  loc_0047F43F: 8B9538FFFFFF          mov edx, var_C8
  loc_0047F445: 52                    push edx
  loc_0047F446: 8B8534FFFFFF          mov eax, var_CC
  loc_0047F44C: 50                    push eax
  loc_0047F44D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F453: 898550FEFFFF          mov var_1B0, eax
  loc_0047F459: EB0A                  jmp 0047F465h
  loc_0047F45B: C78550FEFFFF00000000  mov var_1B0, 00000000h
  loc_0047F465: 8B4DD0                mov ecx, var_30
  loc_0047F468: 898DE0FEFFFF          mov var_120, ecx
  loc_0047F46E: C745D000000000        mov var_30, 00000000h
  loc_0047F475: 8B95E0FEFFFF          mov edx, var_120
  loc_0047F47B: 8955C4                mov var_3C, edx
  loc_0047F47E: C745BC09000000        mov var_44, 00000009h
  loc_0047F485: 8D45BC                lea eax, var_44
  loc_0047F488: 50                    push eax
  loc_0047F489: FF15A0114000          call [004011A0h] ; rtcIsNull
  loc_0047F48F: 66F7D0                not ax
  loc_0047F492: 66898530FFFFFF        mov var_D0, ax
  loc_0047F499: 8D4DD4                lea ecx, var_2C
  loc_0047F49C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F4A2: 8D4DBC                lea ecx, var_44
  loc_0047F4A5: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047F4AB: 0FBF8D30FFFFFF        movsx ecx, var_D0
  loc_0047F4B2: 85C9                  test ecx, ecx
  loc_0047F4B4: 0F84E7020000          jz 0047F7A1h
  loc_0047F4BA: C745FC44000000        mov var_4, 00000044h
  loc_0047F4C1: 8D55D4                lea edx, var_2C
  loc_0047F4C4: 52                    push edx
  loc_0047F4C5: 8B8524FFFFFF          mov eax, var_DC
  loc_0047F4CB: 8B08                  mov ecx, [eax]
  loc_0047F4CD: 8B9524FFFFFF          mov edx, var_DC
  loc_0047F4D3: 52                    push edx
  loc_0047F4D4: FF5154                call [ecx+00000054h]
loc_0047F4D7:   DBE2 fnclex
  loc_0047F4D9: 89853CFFFFFF          mov var_C4, eax
  loc_0047F4DF: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047F4E6: 7D23                  jge 0047F50Bh
  loc_0047F4E8: 6A54                  push 00000054h
  loc_0047F4EA: 68CC9C4100            push 00419CCCh
  loc_0047F4EF: 8B8524FFFFFF          mov eax, var_DC
  loc_0047F4F5: 50                    push eax
  loc_0047F4F6: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047F4FC: 51                    push ecx
  loc_0047F4FD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F503: 89854CFEFFFF          mov var_1B4, eax
  loc_0047F509: EB0A                  jmp 0047F515h
  loc_0047F50B: C7854CFEFFFF00000000  mov var_1B4, 00000000h
  loc_0047F515: 8B55D4                mov edx, var_2C
  loc_0047F518: 899538FFFFFF          mov var_C8, edx
  loc_0047F51E: C74584289F4100        mov var_7C, 00419F28h ; "Dt_ProxTurno"
  loc_0047F525: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047F52F: 8D45D0                lea eax, var_30
  loc_0047F532: 50                    push eax
  loc_0047F533: B810000000            mov eax, 00000010h
  loc_0047F538: E853D1F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F53D: 8BCC                  mov ecx, esp
  loc_0047F53F: 8B957CFFFFFF          mov edx, var_84
  loc_0047F545: 8911                  mov [ecx], edx
  loc_0047F547: 8B4580                mov eax, var_80
  loc_0047F54A: 894104                mov [ecx+00000004h], eax
  loc_0047F54D: 8B5584                mov edx, var_7C
  loc_0047F550: 895108                mov [ecx+00000008h], edx
  loc_0047F553: 8B4588                mov eax, var_78
  loc_0047F556: 89410C                mov [ecx+0000000Ch], eax
  loc_0047F559: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047F55F: 8B11                  mov edx, [ecx]
  loc_0047F561: 8B8538FFFFFF          mov eax, var_C8
  loc_0047F567: 50                    push eax
  loc_0047F568: FF5228                call [edx+00000028h]
loc_0047F56B:   DBE2 fnclex
  loc_0047F56D: 898534FFFFFF          mov var_CC, eax
  loc_0047F573: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047F57A: 7D23                  jge 0047F59Fh
  loc_0047F57C: 6A28                  push 00000028h
  loc_0047F57E: 689C9D4100            push 00419D9Ch
  loc_0047F583: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047F589: 51                    push ecx
  loc_0047F58A: 8B9534FFFFFF          mov edx, var_CC
  loc_0047F590: 52                    push edx
  loc_0047F591: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F597: 898548FEFFFF          mov var_1B8, eax
  loc_0047F59D: EB0A                  jmp 0047F5A9h
  loc_0047F59F: C78548FEFFFF00000000  mov var_1B8, 00000000h
  loc_0047F5A9: 8B45D0                mov eax, var_30
  loc_0047F5AC: 8985DCFEFFFF          mov var_124, eax
  loc_0047F5B2: C745D000000000        mov var_30, 00000000h
  loc_0047F5B9: 8B8DDCFEFFFF          mov ecx, var_124
  loc_0047F5BF: 894DC4                mov var_3C, ecx
  loc_0047F5C2: C745BC09000000        mov var_44, 00000009h
  loc_0047F5C9: B810000000            mov eax, 00000010h
  loc_0047F5CE: E8BDD0F8FF            call 0040C690h ; __vbaChkstk
  loc_0047F5D3: 8BD4                  mov edx, esp
  loc_0047F5D5: 8B45BC                mov eax, var_44
  loc_0047F5D8: 8902                  mov [edx], eax
  loc_0047F5DA: 8B4DC0                mov ecx, var_40
  loc_0047F5DD: 894A04                mov [edx+00000004h], ecx
  loc_0047F5E0: 8B45C4                mov eax, var_3C
  loc_0047F5E3: 894208                mov [edx+00000008h], eax
  loc_0047F5E6: 8B4DC8                mov ecx, var_38
  loc_0047F5E9: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047F5EC: 6A00                  push 00000000h
  loc_0047F5EE: 8B5508                mov edx, arg_8
  loc_0047F5F1: 8B02                  mov eax, [edx]
  loc_0047F5F3: 8B4D08                mov ecx, arg_8
  loc_0047F5F6: 51                    push ecx
  loc_0047F5F7: FF9088030000          call [eax+00000388h]
  loc_0047F5FD: 50                    push eax
  loc_0047F5FE: 8D55CC                lea edx, var_34
  loc_0047F601: 52                    push edx
  loc_0047F602: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F608: 50                    push eax
  loc_0047F609: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F60F: 8D45CC                lea eax, var_34
  loc_0047F612: 50                    push eax
  loc_0047F613: 8D4DD4                lea ecx, var_2C
  loc_0047F616: 51                    push ecx
  loc_0047F617: 6A02                  push 00000002h
  loc_0047F619: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047F61F: 83C40C                add esp, 0000000Ch
  loc_0047F622: 8D4DBC                lea ecx, var_44
  loc_0047F625: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047F62B: C745FC46000000        mov var_4, 00000046h
  loc_0047F632: 8D55D4                lea edx, var_2C
  loc_0047F635: 52                    push edx
  loc_0047F636: 8B8524FFFFFF          mov eax, var_DC
  loc_0047F63C: 8B08                  mov ecx, [eax]
  loc_0047F63E: 8B9524FFFFFF          mov edx, var_DC
  loc_0047F644: 52                    push edx
  loc_0047F645: FF5154                call [ecx+00000054h]
loc_0047F648:   DBE2 fnclex
  loc_0047F64A: 89853CFFFFFF          mov var_C4, eax
  loc_0047F650: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047F657: 7D23                  jge 0047F67Ch
  loc_0047F659: 6A54                  push 00000054h
  loc_0047F65B: 68CC9C4100            push 00419CCCh
  loc_0047F660: 8B8524FFFFFF          mov eax, var_DC
  loc_0047F666: 50                    push eax
  loc_0047F667: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047F66D: 51                    push ecx
  loc_0047F66E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F674: 898544FEFFFF          mov var_1BC, eax
  loc_0047F67A: EB0A                  jmp 0047F686h
  loc_0047F67C: C78544FEFFFF00000000  mov var_1BC, 00000000h
  loc_0047F686: 8B55D4                mov edx, var_2C
  loc_0047F689: 899538FFFFFF          mov var_C8, edx
  loc_0047F68F: C74584289F4100        mov var_7C, 00419F28h ; "Dt_ProxTurno"
  loc_0047F696: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0047F6A0: 8D45D0                lea eax, var_30
  loc_0047F6A3: 50                    push eax
  loc_0047F6A4: B810000000            mov eax, 00000010h
  loc_0047F6A9: E8E2CFF8FF            call 0040C690h ; __vbaChkstk
  loc_0047F6AE: 8BCC                  mov ecx, esp
  loc_0047F6B0: 8B957CFFFFFF          mov edx, var_84
  loc_0047F6B6: 8911                  mov [ecx], edx
  loc_0047F6B8: 8B4580                mov eax, var_80
  loc_0047F6BB: 894104                mov [ecx+00000004h], eax
  loc_0047F6BE: 8B5584                mov edx, var_7C
  loc_0047F6C1: 895108                mov [ecx+00000008h], edx
  loc_0047F6C4: 8B4588                mov eax, var_78
  loc_0047F6C7: 89410C                mov [ecx+0000000Ch], eax
  loc_0047F6CA: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047F6D0: 8B11                  mov edx, [ecx]
  loc_0047F6D2: 8B8538FFFFFF          mov eax, var_C8
  loc_0047F6D8: 50                    push eax
  loc_0047F6D9: FF5228                call [edx+00000028h]
loc_0047F6DC:   DBE2 fnclex
  loc_0047F6DE: 898534FFFFFF          mov var_CC, eax
  loc_0047F6E4: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047F6EB: 7D23                  jge 0047F710h
  loc_0047F6ED: 6A28                  push 00000028h
  loc_0047F6EF: 689C9D4100            push 00419D9Ch
  loc_0047F6F4: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047F6FA: 51                    push ecx
  loc_0047F6FB: 8B9534FFFFFF          mov edx, var_CC
  loc_0047F701: 52                    push edx
  loc_0047F702: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F708: 898540FEFFFF          mov var_1C0, eax
  loc_0047F70E: EB0A                  jmp 0047F71Ah
  loc_0047F710: C78540FEFFFF00000000  mov var_1C0, 00000000h
  loc_0047F71A: 8B45D0                mov eax, var_30
  loc_0047F71D: 8985D8FEFFFF          mov var_128, eax
  loc_0047F723: C745D000000000        mov var_30, 00000000h
  loc_0047F72A: 8B8DD8FEFFFF          mov ecx, var_128
  loc_0047F730: 894DC4                mov var_3C, ecx
  loc_0047F733: C745BC09000000        mov var_44, 00000009h
  loc_0047F73A: B810000000            mov eax, 00000010h
  loc_0047F73F: E84CCFF8FF            call 0040C690h ; __vbaChkstk
  loc_0047F744: 8BD4                  mov edx, esp
  loc_0047F746: 8B45BC                mov eax, var_44
  loc_0047F749: 8902                  mov [edx], eax
  loc_0047F74B: 8B4DC0                mov ecx, var_40
  loc_0047F74E: 894A04                mov [edx+00000004h], ecx
  loc_0047F751: 8B45C4                mov eax, var_3C
  loc_0047F754: 894208                mov [edx+00000008h], eax
  loc_0047F757: 8B4DC8                mov ecx, var_38
  loc_0047F75A: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047F75D: 6A00                  push 00000000h
  loc_0047F75F: 8B5508                mov edx, arg_8
  loc_0047F762: 8B02                  mov eax, [edx]
  loc_0047F764: 8B4D08                mov ecx, arg_8
  loc_0047F767: 51                    push ecx
  loc_0047F768: FF9084030000          call [eax+00000384h]
  loc_0047F76E: 50                    push eax
  loc_0047F76F: 8D55CC                lea edx, var_34
  loc_0047F772: 52                    push edx
  loc_0047F773: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F779: 50                    push eax
  loc_0047F77A: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F780: 8D45CC                lea eax, var_34
  loc_0047F783: 50                    push eax
  loc_0047F784: 8D4DD4                lea ecx, var_2C
  loc_0047F787: 51                    push ecx
  loc_0047F788: 6A02                  push 00000002h
  loc_0047F78A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047F790: 83C40C                add esp, 0000000Ch
  loc_0047F793: 8D4DBC                lea ecx, var_44
  loc_0047F796: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047F79C: E9C6000000            jmp 0047F867h
  loc_0047F7A1: C745FC4A000000        mov var_4, 0000004Ah
  loc_0047F7A8: C7857CFFFFFF01000000  mov var_84, 00000001h
  loc_0047F7B2: B810000000            mov eax, 00000010h
  loc_0047F7B7: E8D4CEF8FF            call 0040C690h ; __vbaChkstk
  loc_0047F7BC: 8BD4                  mov edx, esp
  loc_0047F7BE: 8B857CFFFFFF          mov eax, var_84
  loc_0047F7C4: 8902                  mov [edx], eax
  loc_0047F7C6: 8B4D80                mov ecx, var_80
  loc_0047F7C9: 894A04                mov [edx+00000004h], ecx
  loc_0047F7CC: 8B4584                mov eax, var_7C
  loc_0047F7CF: 894208                mov [edx+00000008h], eax
  loc_0047F7D2: 8B4D88                mov ecx, var_78
  loc_0047F7D5: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047F7D8: 6A00                  push 00000000h
  loc_0047F7DA: 8B5508                mov edx, arg_8
  loc_0047F7DD: 8B02                  mov eax, [edx]
  loc_0047F7DF: 8B4D08                mov ecx, arg_8
  loc_0047F7E2: 51                    push ecx
  loc_0047F7E3: FF9088030000          call [eax+00000388h]
  loc_0047F7E9: 50                    push eax
  loc_0047F7EA: 8D55D4                lea edx, var_2C
  loc_0047F7ED: 52                    push edx
  loc_0047F7EE: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F7F4: 50                    push eax
  loc_0047F7F5: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F7FB: 8D4DD4                lea ecx, var_2C
  loc_0047F7FE: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F804: C745FC4C000000        mov var_4, 0000004Ch
  loc_0047F80B: C7857CFFFFFF01000000  mov var_84, 00000001h
  loc_0047F815: B810000000            mov eax, 00000010h
  loc_0047F81A: E871CEF8FF            call 0040C690h ; __vbaChkstk
  loc_0047F81F: 8BC4                  mov eax, esp
  loc_0047F821: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0047F827: 8908                  mov [eax], ecx
  loc_0047F829: 8B5580                mov edx, var_80
  loc_0047F82C: 895004                mov [eax+00000004h], edx
  loc_0047F82F: 8B4D84                mov ecx, var_7C
  loc_0047F832: 894808                mov [eax+00000008h], ecx
  loc_0047F835: 8B5588                mov edx, var_78
  loc_0047F838: 89500C                mov [eax+0000000Ch], edx
  loc_0047F83B: 6A00                  push 00000000h
  loc_0047F83D: 8B4508                mov eax, arg_8
  loc_0047F840: 8B08                  mov ecx, [eax]
  loc_0047F842: 8B5508                mov edx, arg_8
  loc_0047F845: 52                    push edx
  loc_0047F846: FF9184030000          call [ecx+00000384h]
  loc_0047F84C: 50                    push eax
  loc_0047F84D: 8D45D4                lea eax, var_2C
  loc_0047F850: 50                    push eax
  loc_0047F851: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F857: 50                    push eax
  loc_0047F858: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047F85E: 8D4DD4                lea ecx, var_2C
  loc_0047F861: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F867: C745FC50000000        mov var_4, 00000050h
  loc_0047F86E: 6A00                  push 00000000h
  loc_0047F870: 8D8D24FFFFFF          lea ecx, var_DC
  loc_0047F876: 51                    push ecx
  loc_0047F877: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0047F87D: C745FC52000000        mov var_4, 00000052h
  loc_0047F884: 66C78548FFFFFFFFFF    mov var_B8, FFFFFFh
  loc_0047F88D: 8D9548FFFFFF          lea edx, var_B8
  loc_0047F893: 52                    push edx
  loc_0047F894: 8B4508                mov eax, arg_8
  loc_0047F897: 8B08                  mov ecx, [eax]
  loc_0047F899: 8B5508                mov edx, arg_8
  loc_0047F89C: 52                    push edx
  loc_0047F89D: FF9108070000          call [ecx+00000708h]
  loc_0047F8A3: C745FC54000000        mov var_4, 00000054h
  loc_0047F8AA: 6A00                  push 00000000h
  loc_0047F8AC: 680D000180            push 8001000Dh
  loc_0047F8B1: 8B4508                mov eax, arg_8
  loc_0047F8B4: 8B08                  mov ecx, [eax]
  loc_0047F8B6: 8B5508                mov edx, arg_8
  loc_0047F8B9: 52                    push edx
  loc_0047F8BA: FF912C030000          call [ecx+0000032Ch]
  loc_0047F8C0: 50                    push eax
  loc_0047F8C1: 8D45D4                lea eax, var_2C
  loc_0047F8C4: 50                    push eax
  loc_0047F8C5: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F8CB: 50                    push eax
  loc_0047F8CC: 8D4DBC                lea ecx, var_44
  loc_0047F8CF: 51                    push ecx
  loc_0047F8D0: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047F8D6: 83C410                add esp, 00000010h
  loc_0047F8D9: 50                    push eax
  loc_0047F8DA: FF1520114000          call [00401120h] ; __vbaBoolVar
  loc_0047F8E0: 6689853CFFFFFF        mov var_C4, ax
  loc_0047F8E7: 8D4DD4                lea ecx, var_2C
  loc_0047F8EA: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F8F0: 8D4DBC                lea ecx, var_44
  loc_0047F8F3: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047F8F9: 0FBF953CFFFFFF        movsx edx, var_C4
  loc_0047F900: 85D2                  test edx, edx
  loc_0047F902: 743B                  jz 0047F93Fh
  loc_0047F904: C745FC55000000        mov var_4, 00000055h
  loc_0047F90B: 6A00                  push 00000000h
  loc_0047F90D: 6800100180            push 80011000h
  loc_0047F912: 8B4508                mov eax, arg_8
  loc_0047F915: 8B08                  mov ecx, [eax]
  loc_0047F917: 8B5508                mov edx, arg_8
  loc_0047F91A: 52                    push edx
  loc_0047F91B: FF912C030000          call [ecx+0000032Ch]
  loc_0047F921: 50                    push eax
  loc_0047F922: 8D45D4                lea eax, var_2C
  loc_0047F925: 50                    push eax
  loc_0047F926: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F92C: 50                    push eax
  loc_0047F92D: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_0047F933: 83C40C                add esp, 0000000Ch
  loc_0047F936: 8D4DD4                lea ecx, var_2C
  loc_0047F939: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F93F: EB3B                  jmp 0047F97Ch
  loc_0047F941: C745FC5C000000        mov var_4, 0000005Ch
  loc_0047F948: 6A00                  push 00000000h
  loc_0047F94A: 6800100180            push 80011000h
  loc_0047F94F: 8B4D08                mov ecx, arg_8
  loc_0047F952: 8B11                  mov edx, [ecx]
  loc_0047F954: 8B4508                mov eax, arg_8
  loc_0047F957: 50                    push eax
  loc_0047F958: FF9268030000          call [edx+00000368h]
  loc_0047F95E: 50                    push eax
  loc_0047F95F: 8D4DD4                lea ecx, var_2C
  loc_0047F962: 51                    push ecx
  loc_0047F963: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047F969: 50                    push eax
  loc_0047F96A: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_0047F970: 83C40C                add esp, 0000000Ch
  loc_0047F973: 8D4DD4                lea ecx, var_2C
  loc_0047F976: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047F97C: E9FD010000            jmp 0047FB7Eh
  loc_0047F981: C745FC61000000        mov var_4, 00000061h
  loc_0047F988: BAA09C4100            mov edx, 00419CA0h ; "Form_Activate"
  loc_0047F98D: 8D4DD8                lea ecx, var_28
  loc_0047F990: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047F996: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047F99B: 8D4DDC                lea ecx, var_24
  loc_0047F99E: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047F9A4: 8D55D8                lea edx, var_28
  loc_0047F9A7: 52                    push edx
  loc_0047F9A8: 8D45DC                lea eax, var_24
  loc_0047F9AB: 50                    push eax
  loc_0047F9AC: E81F900500            call 004D89D0h
  loc_0047F9B1: 898520FFFFFF          mov var_E0, eax
  loc_0047F9B7: 8D4DD8                lea ecx, var_28
  loc_0047F9BA: 51                    push ecx
  loc_0047F9BB: 8D55DC                lea edx, var_24
  loc_0047F9BE: 52                    push edx
  loc_0047F9BF: 6A02                  push 00000002h
  loc_0047F9C1: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047F9C7: 83C40C                add esp, 0000000Ch
  loc_0047F9CA: 8B8520FFFFFF          mov eax, var_E0
  loc_0047F9D0: 89853CFEFFFF          mov var_1C4, eax
  loc_0047F9D6: 83BD3CFEFFFF03        cmp var_1C4, 00000003h
  loc_0047F9DD: 7424                  jz 0047FA03h
  loc_0047F9DF: 83BD3CFEFFFF04        cmp var_1C4, 00000004h
  loc_0047F9E6: 0F8472010000          jz 0047FB5Eh
  loc_0047F9EC: 83BD3CFEFFFF05        cmp var_1C4, 00000005h
  loc_0047F9F3: 0F8476010000          jz 0047FB6Fh
  loc_0047F9F9: E980010000            jmp 0047FB7Eh
  loc_0047F9FE: E97B010000            jmp 0047FB7Eh
  loc_0047FA03: C745FC63000000        mov var_4, 00000063h
  loc_0047FA0A: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047FA10: 50                    push eax
  loc_0047FA11: 8D4DD0                lea ecx, var_30
  loc_0047FA14: 51                    push ecx
  loc_0047FA15: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FA1B: 898534FFFFFF          mov var_CC, eax
  loc_0047FA21: C7459404000280        mov var_6C, 80020004h
  loc_0047FA28: C7458C0A000000        mov var_74, 0000000Ah
  loc_0047FA2F: C745A404000280        mov var_5C, 80020004h
  loc_0047FA36: C7459C0A000000        mov var_64, 0000000Ah
  loc_0047FA3D: C745B404000280        mov var_4C, 80020004h
  loc_0047FA44: C745AC0A000000        mov var_54, 0000000Ah
  loc_0047FA4B: C745C404000280        mov var_3C, 80020004h
  loc_0047FA52: C745BC0A000000        mov var_44, 0000000Ah
  loc_0047FA59: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047FA5F: 50                    push eax
  loc_0047FA60: 8D55D4                lea edx, var_2C
  loc_0047FA63: 52                    push edx
  loc_0047FA64: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FA6A: 89853CFFFFFF          mov var_C4, eax
  loc_0047FA70: 8D8540FFFFFF          lea eax, var_C0
  loc_0047FA76: 50                    push eax
  loc_0047FA77: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047FA7D: 8B11                  mov edx, [ecx]
  loc_0047FA7F: 8B853CFFFFFF          mov eax, var_C4
  loc_0047FA85: 50                    push eax
  loc_0047FA86: FF521C                call [edx+0000001Ch]
loc_0047FA89:   DBE2 fnclex
  loc_0047FA8B: 898538FFFFFF          mov var_C8, eax
  loc_0047FA91: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_0047FA98: 7D23                  jge 0047FABDh
  loc_0047FA9A: 6A1C                  push 0000001Ch
  loc_0047FA9C: 68D4884100            push 004188D4h
  loc_0047FAA1: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047FAA7: 51                    push ecx
  loc_0047FAA8: 8B9538FFFFFF          mov edx, var_C8
  loc_0047FAAE: 52                    push edx
  loc_0047FAAF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FAB5: 898538FEFFFF          mov var_1C8, eax
  loc_0047FABB: EB0A                  jmp 0047FAC7h
  loc_0047FABD: C78538FEFFFF00000000  mov var_1C8, 00000000h
  loc_0047FAC7: 8D458C                lea eax, var_74
  loc_0047FACA: 50                    push eax
  loc_0047FACB: 8D4D9C                lea ecx, var_64
  loc_0047FACE: 51                    push ecx
  loc_0047FACF: 8D55AC                lea edx, var_54
  loc_0047FAD2: 52                    push edx
  loc_0047FAD3: 8D45BC                lea eax, var_44
  loc_0047FAD6: 50                    push eax
  loc_0047FAD7: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0047FADD: 51                    push ecx
  loc_0047FADE: 8B9534FFFFFF          mov edx, var_CC
  loc_0047FAE4: 8B02                  mov eax, [edx]
  loc_0047FAE6: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0047FAEC: 51                    push ecx
  loc_0047FAED: FF5044                call [eax+00000044h]
loc_0047FAF0:   DBE2 fnclex
  loc_0047FAF2: 898530FFFFFF          mov var_D0, eax
  loc_0047FAF8: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_0047FAFF: 7D23                  jge 0047FB24h
  loc_0047FB01: 6A44                  push 00000044h
  loc_0047FB03: 68D4884100            push 004188D4h
  loc_0047FB08: 8B9534FFFFFF          mov edx, var_CC
  loc_0047FB0E: 52                    push edx
  loc_0047FB0F: 8B8530FFFFFF          mov eax, var_D0
  loc_0047FB15: 50                    push eax
  loc_0047FB16: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FB1C: 898534FEFFFF          mov var_1CC, eax
  loc_0047FB22: EB0A                  jmp 0047FB2Eh
  loc_0047FB24: C78534FEFFFF00000000  mov var_1CC, 00000000h
  loc_0047FB2E: 8D4DD0                lea ecx, var_30
  loc_0047FB31: 51                    push ecx
  loc_0047FB32: 8D55D4                lea edx, var_2C
  loc_0047FB35: 52                    push edx
  loc_0047FB36: 6A02                  push 00000002h
  loc_0047FB38: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047FB3E: 83C40C                add esp, 0000000Ch
  loc_0047FB41: 8D458C                lea eax, var_74
  loc_0047FB44: 50                    push eax
  loc_0047FB45: 8D4D9C                lea ecx, var_64
  loc_0047FB48: 51                    push ecx
  loc_0047FB49: 8D55AC                lea edx, var_54
  loc_0047FB4C: 52                    push edx
  loc_0047FB4D: 8D45BC                lea eax, var_44
  loc_0047FB50: 50                    push eax
  loc_0047FB51: 6A04                  push 00000004h
  loc_0047FB53: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047FB59: 83C414                add esp, 00000014h
  loc_0047FB5C: EB20                  jmp 0047FB7Eh
  loc_0047FB5E: C745FC65000000        mov var_4, 00000065h
  loc_0047FB65: 6AFE                  push FFFFFFFEh
  loc_0047FB67: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047FB6D: EB0F                  jmp 0047FB7Eh
  loc_0047FB6F: C745FC67000000        mov var_4, 00000067h
  loc_0047FB76: 6AFF                  push FFFFFFFFh
  loc_0047FB78: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047FB7E: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047FB84: 68DEFB4700            push 0047FBDEh ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_0047FB89: EB46                  jmp 0047FBD1h
  loc_0047FB8B: 8D4DD8                lea ecx, var_28
  loc_0047FB8E: 51                    push ecx
  loc_0047FB8F: 8D55DC                lea edx, var_24
  loc_0047FB92: 52                    push edx
  loc_0047FB93: 6A02                  push 00000002h
  loc_0047FB95: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047FB9B: 83C40C                add esp, 0000000Ch
  loc_0047FB9E: 8D45CC                lea eax, var_34
  loc_0047FBA1: 50                    push eax
  loc_0047FBA2: 8D4DD0                lea ecx, var_30
  loc_0047FBA5: 51                    push ecx
  loc_0047FBA6: 8D55D4                lea edx, var_2C
  loc_0047FBA9: 52                    push edx
  loc_0047FBAA: 6A03                  push 00000003h
  loc_0047FBAC: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047FBB2: 83C410                add esp, 00000010h
  loc_0047FBB5: 8D458C                lea eax, var_74
  loc_0047FBB8: 50                    push eax
  loc_0047FBB9: 8D4D9C                lea ecx, var_64
  loc_0047FBBC: 51                    push ecx
  loc_0047FBBD: 8D55AC                lea edx, var_54
  loc_0047FBC0: 52                    push edx
  loc_0047FBC1: 8D45BC                lea eax, var_44
  loc_0047FBC4: 50                    push eax
  loc_0047FBC5: 6A04                  push 00000004h
  loc_0047FBC7: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047FBCD: 83C414                add esp, 00000014h
loc_0047FBD0:   C3 ret
  loc_0047FBD1: 8D8D24FFFFFF          lea ecx, var_DC
  loc_0047FBD7: FF15AC134000          call [004013ACh] ; __vbaFreeObj
loc_0047FBDD:   C3 ret
  loc_0047FBDE: 8B4D08                mov ecx, arg_8
  loc_0047FBE1: 8B11                  mov edx, [ecx]
  loc_0047FBE3: 8B4508                mov eax, arg_8
  loc_0047FBE6: 50                    push eax
  loc_0047FBE7: FF5208                call [edx+00000008h]
  loc_0047FBEA: 8B45F0                mov eax, var_10
  loc_0047FBED: 8B4DE0                mov ecx, var_20
  loc_0047FBF0: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047FBF7: 5F                    pop edi
  loc_0047FBF8: 5E                    pop esi
  loc_0047FBF9: 5B                    pop ebx
  loc_0047FBFA: 8BE5                  mov esp, ebp
  loc_0047FBFC: 5D                    pop ebp
  loc_0047FBFD: C20400                retn 0004h
End Sub

Private Sub txtVl_Linha_UnknownEvent_11() '481000
  loc_00481000: 55                    push ebp
  loc_00481001: 8BEC                  mov ebp, esp
  loc_00481003: 83EC18                sub esp, 00000018h
  loc_00481006: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0048100B: 64A100000000          mov eax, fs:[00000000h]
  loc_00481011: 50                    push eax
  loc_00481012: 64892500000000        mov fs:[00000000h], esp
  loc_00481019: B8CC000000            mov eax, 000000CCh
  loc_0048101E: E86DB6F8FF            call 0040C690h ; __vbaChkstk
  loc_00481023: 53                    push ebx
  loc_00481024: 56                    push esi
  loc_00481025: 57                    push edi
  loc_00481026: 8965E8                mov var_18, esp
  loc_00481029: C745EC28204000        mov var_14, 00402028h
  loc_00481030: 8B4508                mov eax, arg_8
  loc_00481033: 83E001                and eax, 00000001h
  loc_00481036: 8945F0                mov var_10, eax
  loc_00481039: 8B4D08                mov ecx, arg_8
  loc_0048103C: 83E1FE                and ecx, FFFFFFFEh
  loc_0048103F: 894D08                mov arg_8, ecx
  loc_00481042: C745F400000000        mov var_C, 00000000h
  loc_00481049: 8B5508                mov edx, arg_8
  loc_0048104C: 8B02                  mov eax, [edx]
  loc_0048104E: 8B4D08                mov ecx, arg_8
  loc_00481051: 51                    push ecx
  loc_00481052: FF5004                call [eax+00000004h]
  loc_00481055: C745FC01000000        mov var_4, 00000001h
  loc_0048105C: C745FC02000000        mov var_4, 00000002h
  loc_00481063: 6A01                  push 00000001h
  loc_00481065: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0048106B: C745FC04000000        mov var_4, 00000004h
  loc_00481072: 8B550C                mov edx, arg_C
  loc_00481075: 52                    push edx
  loc_00481076: 8B4508                mov eax, arg_8
  loc_00481079: 8B08                  mov ecx, [eax]
  loc_0048107B: 8B5508                mov edx, arg_8
  loc_0048107E: 52                    push edx
  loc_0048107F: FF9114070000          call [ecx+00000714h]
  loc_00481085: 898548FFFFFF          mov var_B8, eax
  loc_0048108B: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_00481092: 7D23                  jge 004810B7h
  loc_00481094: 6814070000            push 00000714h
  loc_00481099: 68048A4100            push 00418A04h ; "秢㕭覵乀䆦夸汼�"
  loc_0048109E: 8B4508                mov eax, arg_8
  loc_004810A1: 50                    push eax
  loc_004810A2: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004810A8: 51                    push ecx
  loc_004810A9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004810AF: 898520FFFFFF          mov var_E0, eax
  loc_004810B5: EB0A                  jmp 004810C1h
  loc_004810B7: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_004810C1: E9FD010000            jmp 004812C3h
  loc_004810C6: C745FC07000000        mov var_4, 00000007h
  loc_004810CD: BA1CA04100            mov edx, 0041A01Ch ; "txtVl_Linha_KeyPress"
  loc_004810D2: 8D4DD8                lea ecx, var_28
  loc_004810D5: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004810DB: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_004810E0: 8D4DDC                lea ecx, var_24
  loc_004810E3: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004810E9: 8D55D8                lea edx, var_28
  loc_004810EC: 52                    push edx
  loc_004810ED: 8D45DC                lea eax, var_24
  loc_004810F0: 50                    push eax
  loc_004810F1: E8DA780500            call 004D89D0h
  loc_004810F6: 898538FFFFFF          mov var_C8, eax
  loc_004810FC: 8D4DD8                lea ecx, var_28
  loc_004810FF: 51                    push ecx
  loc_00481100: 8D55DC                lea edx, var_24
  loc_00481103: 52                    push edx
  loc_00481104: 6A02                  push 00000002h
  loc_00481106: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048110C: 83C40C                add esp, 0000000Ch
  loc_0048110F: 8B8538FFFFFF          mov eax, var_C8
  loc_00481115: 89851CFFFFFF          mov var_E4, eax
  loc_0048111B: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_00481122: 7424                  jz 00481148h
  loc_00481124: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0048112B: 0F8472010000          jz 004812A3h
  loc_00481131: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_00481138: 0F8476010000          jz 004812B4h
  loc_0048113E: E980010000            jmp 004812C3h
  loc_00481143: E97B010000            jmp 004812C3h
  loc_00481148: C745FC09000000        mov var_4, 00000009h
  loc_0048114F: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00481155: 50                    push eax
  loc_00481156: 8D4DD0                lea ecx, var_30
  loc_00481159: 51                    push ecx
  loc_0048115A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00481160: 898540FFFFFF          mov var_C0, eax
  loc_00481166: C7459804000280        mov var_68, 80020004h
  loc_0048116D: C745900A000000        mov var_70, 0000000Ah
  loc_00481174: C745A804000280        mov var_58, 80020004h
  loc_0048117B: C745A00A000000        mov var_60, 0000000Ah
  loc_00481182: C745B804000280        mov var_48, 80020004h
  loc_00481189: C745B00A000000        mov var_50, 0000000Ah
  loc_00481190: C745C804000280        mov var_38, 80020004h
  loc_00481197: C745C00A000000        mov var_40, 0000000Ah
  loc_0048119E: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004811A4: 50                    push eax
  loc_004811A5: 8D55D4                lea edx, var_2C
  loc_004811A8: 52                    push edx
  loc_004811A9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004811AF: 898548FFFFFF          mov var_B8, eax
  loc_004811B5: 8D854CFFFFFF          lea eax, var_B4
  loc_004811BB: 50                    push eax
  loc_004811BC: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004811C2: 8B11                  mov edx, [ecx]
  loc_004811C4: 8B8548FFFFFF          mov eax, var_B8
  loc_004811CA: 50                    push eax
  loc_004811CB: FF521C                call [edx+0000001Ch]
loc_004811CE:   DBE2 fnclex
  loc_004811D0: 898544FFFFFF          mov var_BC, eax
  loc_004811D6: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004811DD: 7D23                  jge 00481202h
  loc_004811DF: 6A1C                  push 0000001Ch
  loc_004811E1: 68D4884100            push 004188D4h
  loc_004811E6: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004811EC: 51                    push ecx
  loc_004811ED: 8B9544FFFFFF          mov edx, var_BC
  loc_004811F3: 52                    push edx
  loc_004811F4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004811FA: 898518FFFFFF          mov var_E8, eax
  loc_00481200: EB0A                  jmp 0048120Ch
  loc_00481202: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0048120C: 8D4590                lea eax, var_70
  loc_0048120F: 50                    push eax
  loc_00481210: 8D4DA0                lea ecx, var_60
  loc_00481213: 51                    push ecx
  loc_00481214: 8D55B0                lea edx, var_50
  loc_00481217: 52                    push edx
  loc_00481218: 8D45C0                lea eax, var_40
  loc_0048121B: 50                    push eax
  loc_0048121C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00481222: 51                    push ecx
  loc_00481223: 8B9540FFFFFF          mov edx, var_C0
  loc_00481229: 8B02                  mov eax, [edx]
  loc_0048122B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00481231: 51                    push ecx
  loc_00481232: FF5044                call [eax+00000044h]
loc_00481235:   DBE2 fnclex
  loc_00481237: 89853CFFFFFF          mov var_C4, eax
  loc_0048123D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00481244: 7D23                  jge 00481269h
  loc_00481246: 6A44                  push 00000044h
  loc_00481248: 68D4884100            push 004188D4h
  loc_0048124D: 8B9540FFFFFF          mov edx, var_C0
  loc_00481253: 52                    push edx
  loc_00481254: 8B853CFFFFFF          mov eax, var_C4
  loc_0048125A: 50                    push eax
  loc_0048125B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00481261: 898514FFFFFF          mov var_EC, eax
  loc_00481267: EB0A                  jmp 00481273h
  loc_00481269: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_00481273: 8D4DD0                lea ecx, var_30
  loc_00481276: 51                    push ecx
  loc_00481277: 8D55D4                lea edx, var_2C
  loc_0048127A: 52                    push edx
  loc_0048127B: 6A02                  push 00000002h
  loc_0048127D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00481283: 83C40C                add esp, 0000000Ch
  loc_00481286: 8D4590                lea eax, var_70
  loc_00481289: 50                    push eax
  loc_0048128A: 8D4DA0                lea ecx, var_60
  loc_0048128D: 51                    push ecx
  loc_0048128E: 8D55B0                lea edx, var_50
  loc_00481291: 52                    push edx
  loc_00481292: 8D45C0                lea eax, var_40
  loc_00481295: 50                    push eax
  loc_00481296: 6A04                  push 00000004h
  loc_00481298: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048129E: 83C414                add esp, 00000014h
  loc_004812A1: EB20                  jmp 004812C3h
  loc_004812A3: C745FC0B000000        mov var_4, 0000000Bh
  loc_004812AA: 6AFE                  push FFFFFFFEh
  loc_004812AC: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004812B2: EB0F                  jmp 004812C3h
  loc_004812B4: C745FC0D000000        mov var_4, 0000000Dh
  loc_004812BB: 6AFF                  push FFFFFFFFh
  loc_004812BD: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004812C3: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004812C9: 6813134800            push 00481313h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_004812CE: EB42                  jmp 00481312h
  loc_004812D0: 8D4DD8                lea ecx, var_28
  loc_004812D3: 51                    push ecx
  loc_004812D4: 8D55DC                lea edx, var_24
  loc_004812D7: 52                    push edx
  loc_004812D8: 6A02                  push 00000002h
  loc_004812DA: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004812E0: 83C40C                add esp, 0000000Ch
  loc_004812E3: 8D45D0                lea eax, var_30
  loc_004812E6: 50                    push eax
  loc_004812E7: 8D4DD4                lea ecx, var_2C
  loc_004812EA: 51                    push ecx
  loc_004812EB: 6A02                  push 00000002h
  loc_004812ED: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004812F3: 83C40C                add esp, 0000000Ch
  loc_004812F6: 8D5590                lea edx, var_70
  loc_004812F9: 52                    push edx
  loc_004812FA: 8D45A0                lea eax, var_60
  loc_004812FD: 50                    push eax
  loc_004812FE: 8D4DB0                lea ecx, var_50
  loc_00481301: 51                    push ecx
  loc_00481302: 8D55C0                lea edx, var_40
  loc_00481305: 52                    push edx
  loc_00481306: 6A04                  push 00000004h
  loc_00481308: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048130E: 83C414                add esp, 00000014h
loc_00481311:   C3 ret
loc_00481312:   C3 ret
  loc_00481313: 8B4508                mov eax, arg_8
  loc_00481316: 8B08                  mov ecx, [eax]
  loc_00481318: 8B5508                mov edx, arg_8
  loc_0048131B: 52                    push edx
  loc_0048131C: FF5108                call [ecx+00000008h]
  loc_0048131F: 8B45F0                mov eax, var_10
  loc_00481322: 8B4DE0                mov ecx, var_20
  loc_00481325: 64890D00000000        mov fs:[00000000h], ecx
  loc_0048132C: 5F                    pop edi
  loc_0048132D: 5E                    pop esi
  loc_0048132E: 5B                    pop ebx
  loc_0048132F: 8BE5                  mov esp, ebp
  loc_00481331: 5D                    pop ebp
  loc_00481332: C20800                retn 0008h
End Sub

Private Sub txtVl_Serie_UnknownEvent_11() '481340
  loc_00481340: 55                    push ebp
  loc_00481341: 8BEC                  mov ebp, esp
  loc_00481343: 83EC18                sub esp, 00000018h
  loc_00481346: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0048134B: 64A100000000          mov eax, fs:[00000000h]
  loc_00481351: 50                    push eax
  loc_00481352: 64892500000000        mov fs:[00000000h], esp
  loc_00481359: B8CC000000            mov eax, 000000CCh
  loc_0048135E: E82DB3F8FF            call 0040C690h ; __vbaChkstk
  loc_00481363: 53                    push ebx
  loc_00481364: 56                    push esi
  loc_00481365: 57                    push edi
  loc_00481366: 8965E8                mov var_18, esp
  loc_00481369: C745ECC8204000        mov var_14, 004020C8h
  loc_00481370: 8B4508                mov eax, arg_8
  loc_00481373: 83E001                and eax, 00000001h
  loc_00481376: 8945F0                mov var_10, eax
  loc_00481379: 8B4D08                mov ecx, arg_8
  loc_0048137C: 83E1FE                and ecx, FFFFFFFEh
  loc_0048137F: 894D08                mov arg_8, ecx
  loc_00481382: C745F400000000        mov var_C, 00000000h
  loc_00481389: 8B5508                mov edx, arg_8
  loc_0048138C: 8B02                  mov eax, [edx]
  loc_0048138E: 8B4D08                mov ecx, arg_8
  loc_00481391: 51                    push ecx
  loc_00481392: FF5004                call [eax+00000004h]
  loc_00481395: C745FC01000000        mov var_4, 00000001h
  loc_0048139C: C745FC02000000        mov var_4, 00000002h
  loc_004813A3: 6A01                  push 00000001h
  loc_004813A5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004813AB: C745FC04000000        mov var_4, 00000004h
  loc_004813B2: 8B550C                mov edx, arg_C
  loc_004813B5: 52                    push edx
  loc_004813B6: 8B4508                mov eax, arg_8
  loc_004813B9: 8B08                  mov ecx, [eax]
  loc_004813BB: 8B5508                mov edx, arg_8
  loc_004813BE: 52                    push edx
  loc_004813BF: FF9114070000          call [ecx+00000714h]
  loc_004813C5: 898548FFFFFF          mov var_B8, eax
  loc_004813CB: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_004813D2: 7D23                  jge 004813F7h
  loc_004813D4: 6814070000            push 00000714h
  loc_004813D9: 68048A4100            push 00418A04h ; "秢㕭覵乀䆦夸汼�"
  loc_004813DE: 8B4508                mov eax, arg_8
  loc_004813E1: 50                    push eax
  loc_004813E2: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004813E8: 51                    push ecx
  loc_004813E9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004813EF: 898520FFFFFF          mov var_E0, eax
  loc_004813F5: EB0A                  jmp 00481401h
  loc_004813F7: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_00481401: E9FD010000            jmp 00481603h
  loc_00481406: C745FC07000000        mov var_4, 00000007h
  loc_0048140D: BA4CA04100            mov edx, 0041A04Ch ; "txtVl_Serie_KeyPress"
  loc_00481412: 8D4DD8                lea ecx, var_28
  loc_00481415: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0048141B: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00481420: 8D4DDC                lea ecx, var_24
  loc_00481423: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00481429: 8D55D8                lea edx, var_28
  loc_0048142C: 52                    push edx
  loc_0048142D: 8D45DC                lea eax, var_24
  loc_00481430: 50                    push eax
  loc_00481431: E89A750500            call 004D89D0h
  loc_00481436: 898538FFFFFF          mov var_C8, eax
  loc_0048143C: 8D4DD8                lea ecx, var_28
  loc_0048143F: 51                    push ecx
  loc_00481440: 8D55DC                lea edx, var_24
  loc_00481443: 52                    push edx
  loc_00481444: 6A02                  push 00000002h
  loc_00481446: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048144C: 83C40C                add esp, 0000000Ch
  loc_0048144F: 8B8538FFFFFF          mov eax, var_C8
  loc_00481455: 89851CFFFFFF          mov var_E4, eax
  loc_0048145B: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_00481462: 7424                  jz 00481488h
  loc_00481464: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0048146B: 0F8472010000          jz 004815E3h
  loc_00481471: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_00481478: 0F8476010000          jz 004815F4h
  loc_0048147E: E980010000            jmp 00481603h
  loc_00481483: E97B010000            jmp 00481603h
  loc_00481488: C745FC09000000        mov var_4, 00000009h
  loc_0048148F: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00481495: 50                    push eax
  loc_00481496: 8D4DD0                lea ecx, var_30
  loc_00481499: 51                    push ecx
  loc_0048149A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004814A0: 898540FFFFFF          mov var_C0, eax
  loc_004814A6: C7459804000280        mov var_68, 80020004h
  loc_004814AD: C745900A000000        mov var_70, 0000000Ah
  loc_004814B4: C745A804000280        mov var_58, 80020004h
  loc_004814BB: C745A00A000000        mov var_60, 0000000Ah
  loc_004814C2: C745B804000280        mov var_48, 80020004h
  loc_004814C9: C745B00A000000        mov var_50, 0000000Ah
  loc_004814D0: C745C804000280        mov var_38, 80020004h
  loc_004814D7: C745C00A000000        mov var_40, 0000000Ah
  loc_004814DE: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004814E4: 50                    push eax
  loc_004814E5: 8D55D4                lea edx, var_2C
  loc_004814E8: 52                    push edx
  loc_004814E9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004814EF: 898548FFFFFF          mov var_B8, eax
  loc_004814F5: 8D854CFFFFFF          lea eax, var_B4
  loc_004814FB: 50                    push eax
  loc_004814FC: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00481502: 8B11                  mov edx, [ecx]
  loc_00481504: 8B8548FFFFFF          mov eax, var_B8
  loc_0048150A: 50                    push eax
  loc_0048150B: FF521C                call [edx+0000001Ch]
loc_0048150E:   DBE2 fnclex
  loc_00481510: 898544FFFFFF          mov var_BC, eax
  loc_00481516: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0048151D: 7D23                  jge 00481542h
  loc_0048151F: 6A1C                  push 0000001Ch
  loc_00481521: 68D4884100            push 004188D4h
  loc_00481526: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0048152C: 51                    push ecx
  loc_0048152D: 8B9544FFFFFF          mov edx, var_BC
  loc_00481533: 52                    push edx
  loc_00481534: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048153A: 898518FFFFFF          mov var_E8, eax
  loc_00481540: EB0A                  jmp 0048154Ch
  loc_00481542: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0048154C: 8D4590                lea eax, var_70
  loc_0048154F: 50                    push eax
  loc_00481550: 8D4DA0                lea ecx, var_60
  loc_00481553: 51                    push ecx
  loc_00481554: 8D55B0                lea edx, var_50
  loc_00481557: 52                    push edx
  loc_00481558: 8D45C0                lea eax, var_40
  loc_0048155B: 50                    push eax
  loc_0048155C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00481562: 51                    push ecx
  loc_00481563: 8B9540FFFFFF          mov edx, var_C0
  loc_00481569: 8B02                  mov eax, [edx]
  loc_0048156B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00481571: 51                    push ecx
  loc_00481572: FF5044                call [eax+00000044h]
loc_00481575:   DBE2 fnclex
  loc_00481577: 89853CFFFFFF          mov var_C4, eax
  loc_0048157D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00481584: 7D23                  jge 004815A9h
  loc_00481586: 6A44                  push 00000044h
  loc_00481588: 68D4884100            push 004188D4h
  loc_0048158D: 8B9540FFFFFF          mov edx, var_C0
  loc_00481593: 52                    push edx
  loc_00481594: 8B853CFFFFFF          mov eax, var_C4
  loc_0048159A: 50                    push eax
  loc_0048159B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004815A1: 898514FFFFFF          mov var_EC, eax
  loc_004815A7: EB0A                  jmp 004815B3h
  loc_004815A9: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004815B3: 8D4DD0                lea ecx, var_30
  loc_004815B6: 51                    push ecx
  loc_004815B7: 8D55D4                lea edx, var_2C
  loc_004815BA: 52                    push edx
  loc_004815BB: 6A02                  push 00000002h
  loc_004815BD: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004815C3: 83C40C                add esp, 0000000Ch
  loc_004815C6: 8D4590                lea eax, var_70
  loc_004815C9: 50                    push eax
  loc_004815CA: 8D4DA0                lea ecx, var_60
  loc_004815CD: 51                    push ecx
  loc_004815CE: 8D55B0                lea edx, var_50
  loc_004815D1: 52                    push edx
  loc_004815D2: 8D45C0                lea eax, var_40
  loc_004815D5: 50                    push eax
  loc_004815D6: 6A04                  push 00000004h
  loc_004815D8: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004815DE: 83C414                add esp, 00000014h
  loc_004815E1: EB20                  jmp 00481603h
  loc_004815E3: C745FC0B000000        mov var_4, 0000000Bh
  loc_004815EA: 6AFE                  push FFFFFFFEh
  loc_004815EC: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004815F2: EB0F                  jmp 00481603h
  loc_004815F4: C745FC0D000000        mov var_4, 0000000Dh
  loc_004815FB: 6AFF                  push FFFFFFFFh
  loc_004815FD: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00481603: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00481609: 6853164800            push 00481653h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0048160E: EB42                  jmp 00481652h
  loc_00481610: 8D4DD8                lea ecx, var_28
  loc_00481613: 51                    push ecx
  loc_00481614: 8D55DC                lea edx, var_24
  loc_00481617: 52                    push edx
  loc_00481618: 6A02                  push 00000002h
  loc_0048161A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00481620: 83C40C                add esp, 0000000Ch
  loc_00481623: 8D45D0                lea eax, var_30
  loc_00481626: 50                    push eax
  loc_00481627: 8D4DD4                lea ecx, var_2C
  loc_0048162A: 51                    push ecx
  loc_0048162B: 6A02                  push 00000002h
  loc_0048162D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00481633: 83C40C                add esp, 0000000Ch
  loc_00481636: 8D5590                lea edx, var_70
  loc_00481639: 52                    push edx
  loc_0048163A: 8D45A0                lea eax, var_60
  loc_0048163D: 50                    push eax
  loc_0048163E: 8D4DB0                lea ecx, var_50
  loc_00481641: 51                    push ecx
  loc_00481642: 8D55C0                lea edx, var_40
  loc_00481645: 52                    push edx
  loc_00481646: 6A04                  push 00000004h
  loc_00481648: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048164E: 83C414                add esp, 00000014h
loc_00481651:   C3 ret
loc_00481652:   C3 ret
  loc_00481653: 8B4508                mov eax, arg_8
  loc_00481656: 8B08                  mov ecx, [eax]
  loc_00481658: 8B5508                mov edx, arg_8
  loc_0048165B: 52                    push edx
  loc_0048165C: FF5108                call [ecx+00000008h]
  loc_0048165F: 8B45F0                mov eax, var_10
  loc_00481662: 8B4DE0                mov ecx, var_20
  loc_00481665: 64890D00000000        mov fs:[00000000h], ecx
  loc_0048166C: 5F                    pop edi
  loc_0048166D: 5E                    pop esi
  loc_0048166E: 5B                    pop ebx
  loc_0048166F: 8BE5                  mov esp, ebp
  loc_00481671: 5D                    pop ebp
  loc_00481672: C20800                retn 0008h
End Sub

Private Sub cboTipoRodada_UnknownEvent_10() '47B960
  loc_0047B960: 55                    push ebp
  loc_0047B961: 8BEC                  mov ebp, esp
  loc_0047B963: 83EC18                sub esp, 00000018h
  loc_0047B966: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047B96B: 64A100000000          mov eax, fs:[00000000h]
  loc_0047B971: 50                    push eax
  loc_0047B972: 64892500000000        mov fs:[00000000h], esp
  loc_0047B979: B8C8000000            mov eax, 000000C8h
  loc_0047B97E: E80D0DF9FF            call 0040C690h ; __vbaChkstk
  loc_0047B983: 53                    push ebx
  loc_0047B984: 56                    push esi
  loc_0047B985: 57                    push edi
  loc_0047B986: 8965E8                mov var_18, esp
  loc_0047B989: C745ECC8164000        mov var_14, 004016C8h
  loc_0047B990: 8B4508                mov eax, arg_8
  loc_0047B993: 83E001                and eax, 00000001h
  loc_0047B996: 8945F0                mov var_10, eax
  loc_0047B999: 8B4D08                mov ecx, arg_8
  loc_0047B99C: 83E1FE                and ecx, FFFFFFFEh
  loc_0047B99F: 894D08                mov arg_8, ecx
  loc_0047B9A2: C745F400000000        mov var_C, 00000000h
  loc_0047B9A9: 8B5508                mov edx, arg_8
  loc_0047B9AC: 8B02                  mov eax, [edx]
  loc_0047B9AE: 8B4D08                mov ecx, arg_8
  loc_0047B9B1: 51                    push ecx
  loc_0047B9B2: FF5004                call [eax+00000004h]
  loc_0047B9B5: C745FC01000000        mov var_4, 00000001h
  loc_0047B9BC: C745FC02000000        mov var_4, 00000002h
  loc_0047B9C3: 6A01                  push 00000001h
  loc_0047B9C5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047B9CB: C745FC04000000        mov var_4, 00000004h
  loc_0047B9D2: C74588FFFFFFFF        mov var_78, FFFFFFFFh
  loc_0047B9D9: C745800B000000        mov var_80, 0000000Bh
  loc_0047B9E0: B810000000            mov eax, 00000010h
  loc_0047B9E5: E8A60CF9FF            call 0040C690h ; __vbaChkstk
  loc_0047B9EA: 8BD4                  mov edx, esp
  loc_0047B9EC: 8B4580                mov eax, var_80
  loc_0047B9EF: 8902                  mov [edx], eax
  loc_0047B9F1: 8B4D84                mov ecx, var_7C
  loc_0047B9F4: 894A04                mov [edx+00000004h], ecx
  loc_0047B9F7: 8B4588                mov eax, var_78
  loc_0047B9FA: 894208                mov [edx+00000008h], eax
  loc_0047B9FD: 8B4D8C                mov ecx, var_74
  loc_0047BA00: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047BA03: 6A0F                  push 0000000Fh
  loc_0047BA05: 8B5508                mov edx, arg_8
  loc_0047BA08: 8B02                  mov eax, [edx]
  loc_0047BA0A: 8B4D08                mov ecx, arg_8
  loc_0047BA0D: 51                    push ecx
  loc_0047BA0E: FF907C030000          call [eax+0000037Ch]
  loc_0047BA14: 50                    push eax
  loc_0047BA15: 8D55D4                lea edx, var_2C
  loc_0047BA18: 52                    push edx
  loc_0047BA19: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BA1F: 50                    push eax
  loc_0047BA20: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047BA26: 8D4DD4                lea ecx, var_2C
  loc_0047BA29: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047BA2F: E9FD010000            jmp 0047BC31h
  loc_0047BA34: C745FC07000000        mov var_4, 00000007h
  loc_0047BA3B: BA14934100            mov edx, 00419314h ; "cboTipoRodada_KeyPress"
  loc_0047BA40: 8D4DD8                lea ecx, var_28
  loc_0047BA43: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047BA49: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047BA4E: 8D4DDC                lea ecx, var_24
  loc_0047BA51: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047BA57: 8D45D8                lea eax, var_28
  loc_0047BA5A: 50                    push eax
  loc_0047BA5B: 8D4DDC                lea ecx, var_24
  loc_0047BA5E: 51                    push ecx
  loc_0047BA5F: E86CCF0500            call 004D89D0h
  loc_0047BA64: 898538FFFFFF          mov var_C8, eax
  loc_0047BA6A: 8D55D8                lea edx, var_28
  loc_0047BA6D: 52                    push edx
  loc_0047BA6E: 8D45DC                lea eax, var_24
  loc_0047BA71: 50                    push eax
  loc_0047BA72: 6A02                  push 00000002h
  loc_0047BA74: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047BA7A: 83C40C                add esp, 0000000Ch
  loc_0047BA7D: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0047BA83: 898D20FFFFFF          mov var_E0, ecx
  loc_0047BA89: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_0047BA90: 7424                  jz 0047BAB6h
  loc_0047BA92: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_0047BA99: 0F8472010000          jz 0047BC11h
  loc_0047BA9F: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_0047BAA6: 0F8476010000          jz 0047BC22h
  loc_0047BAAC: E980010000            jmp 0047BC31h
  loc_0047BAB1: E97B010000            jmp 0047BC31h
  loc_0047BAB6: C745FC09000000        mov var_4, 00000009h
  loc_0047BABD: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047BAC3: 50                    push eax
  loc_0047BAC4: 8D55D0                lea edx, var_30
  loc_0047BAC7: 52                    push edx
  loc_0047BAC8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BACE: 898540FFFFFF          mov var_C0, eax
  loc_0047BAD4: C7459804000280        mov var_68, 80020004h
  loc_0047BADB: C745900A000000        mov var_70, 0000000Ah
  loc_0047BAE2: C745A804000280        mov var_58, 80020004h
  loc_0047BAE9: C745A00A000000        mov var_60, 0000000Ah
  loc_0047BAF0: C745B804000280        mov var_48, 80020004h
  loc_0047BAF7: C745B00A000000        mov var_50, 0000000Ah
  loc_0047BAFE: C745C804000280        mov var_38, 80020004h
  loc_0047BB05: C745C00A000000        mov var_40, 0000000Ah
  loc_0047BB0C: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047BB12: 50                    push eax
  loc_0047BB13: 8D45D4                lea eax, var_2C
  loc_0047BB16: 50                    push eax
  loc_0047BB17: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BB1D: 898548FFFFFF          mov var_B8, eax
  loc_0047BB23: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_0047BB29: 51                    push ecx
  loc_0047BB2A: 8B9548FFFFFF          mov edx, var_B8
  loc_0047BB30: 8B02                  mov eax, [edx]
  loc_0047BB32: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047BB38: 51                    push ecx
  loc_0047BB39: FF501C                call [eax+0000001Ch]
loc_0047BB3C:   DBE2 fnclex
  loc_0047BB3E: 898544FFFFFF          mov var_BC, eax
  loc_0047BB44: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047BB4B: 7D23                  jge 0047BB70h
  loc_0047BB4D: 6A1C                  push 0000001Ch
  loc_0047BB4F: 68D4884100            push 004188D4h
  loc_0047BB54: 8B9548FFFFFF          mov edx, var_B8
  loc_0047BB5A: 52                    push edx
  loc_0047BB5B: 8B8544FFFFFF          mov eax, var_BC
  loc_0047BB61: 50                    push eax
  loc_0047BB62: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047BB68: 89851CFFFFFF          mov var_E4, eax
  loc_0047BB6E: EB0A                  jmp 0047BB7Ah
  loc_0047BB70: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0047BB7A: 8D4D90                lea ecx, var_70
  loc_0047BB7D: 51                    push ecx
  loc_0047BB7E: 8D55A0                lea edx, var_60
  loc_0047BB81: 52                    push edx
  loc_0047BB82: 8D45B0                lea eax, var_50
  loc_0047BB85: 50                    push eax
  loc_0047BB86: 8D4DC0                lea ecx, var_40
  loc_0047BB89: 51                    push ecx
  loc_0047BB8A: 8B954CFFFFFF          mov edx, var_B4
  loc_0047BB90: 52                    push edx
  loc_0047BB91: 8B8540FFFFFF          mov eax, var_C0
  loc_0047BB97: 8B08                  mov ecx, [eax]
  loc_0047BB99: 8B9540FFFFFF          mov edx, var_C0
  loc_0047BB9F: 52                    push edx
  loc_0047BBA0: FF5144                call [ecx+00000044h]
loc_0047BBA3:   DBE2 fnclex
  loc_0047BBA5: 89853CFFFFFF          mov var_C4, eax
  loc_0047BBAB: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047BBB2: 7D23                  jge 0047BBD7h
  loc_0047BBB4: 6A44                  push 00000044h
  loc_0047BBB6: 68D4884100            push 004188D4h
  loc_0047BBBB: 8B8540FFFFFF          mov eax, var_C0
  loc_0047BBC1: 50                    push eax
  loc_0047BBC2: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0047BBC8: 51                    push ecx
  loc_0047BBC9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047BBCF: 898518FFFFFF          mov var_E8, eax
  loc_0047BBD5: EB0A                  jmp 0047BBE1h
  loc_0047BBD7: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0047BBE1: 8D55D0                lea edx, var_30
  loc_0047BBE4: 52                    push edx
  loc_0047BBE5: 8D45D4                lea eax, var_2C
  loc_0047BBE8: 50                    push eax
  loc_0047BBE9: 6A02                  push 00000002h
  loc_0047BBEB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047BBF1: 83C40C                add esp, 0000000Ch
  loc_0047BBF4: 8D4D90                lea ecx, var_70
  loc_0047BBF7: 51                    push ecx
  loc_0047BBF8: 8D55A0                lea edx, var_60
  loc_0047BBFB: 52                    push edx
  loc_0047BBFC: 8D45B0                lea eax, var_50
  loc_0047BBFF: 50                    push eax
  loc_0047BC00: 8D4DC0                lea ecx, var_40
  loc_0047BC03: 51                    push ecx
  loc_0047BC04: 6A04                  push 00000004h
  loc_0047BC06: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047BC0C: 83C414                add esp, 00000014h
  loc_0047BC0F: EB20                  jmp 0047BC31h
  loc_0047BC11: C745FC0B000000        mov var_4, 0000000Bh
  loc_0047BC18: 6AFE                  push FFFFFFFEh
  loc_0047BC1A: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047BC20: EB0F                  jmp 0047BC31h
  loc_0047BC22: C745FC0D000000        mov var_4, 0000000Dh
  loc_0047BC29: 6AFF                  push FFFFFFFFh
  loc_0047BC2B: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047BC31: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047BC37: 6881BC4700            push 0047BC81h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_0047BC3C: EB42                  jmp 0047BC80h
  loc_0047BC3E: 8D55D8                lea edx, var_28
  loc_0047BC41: 52                    push edx
  loc_0047BC42: 8D45DC                lea eax, var_24
  loc_0047BC45: 50                    push eax
  loc_0047BC46: 6A02                  push 00000002h
  loc_0047BC48: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047BC4E: 83C40C                add esp, 0000000Ch
  loc_0047BC51: 8D4DD0                lea ecx, var_30
  loc_0047BC54: 51                    push ecx
  loc_0047BC55: 8D55D4                lea edx, var_2C
  loc_0047BC58: 52                    push edx
  loc_0047BC59: 6A02                  push 00000002h
  loc_0047BC5B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047BC61: 83C40C                add esp, 0000000Ch
  loc_0047BC64: 8D4590                lea eax, var_70
  loc_0047BC67: 50                    push eax
  loc_0047BC68: 8D4DA0                lea ecx, var_60
  loc_0047BC6B: 51                    push ecx
  loc_0047BC6C: 8D55B0                lea edx, var_50
  loc_0047BC6F: 52                    push edx
  loc_0047BC70: 8D45C0                lea eax, var_40
  loc_0047BC73: 50                    push eax
  loc_0047BC74: 6A04                  push 00000004h
  loc_0047BC76: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047BC7C: 83C414                add esp, 00000014h
loc_0047BC7F:   C3 ret
loc_0047BC80:   C3 ret
  loc_0047BC81: 8B4D08                mov ecx, arg_8
  loc_0047BC84: 8B11                  mov edx, [ecx]
  loc_0047BC86: 8B4508                mov eax, arg_8
  loc_0047BC89: 50                    push eax
  loc_0047BC8A: FF5208                call [edx+00000008h]
  loc_0047BC8D: 8B45F0                mov eax, var_10
  loc_0047BC90: 8B4DE0                mov ecx, var_20
  loc_0047BC93: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047BC9A: 5F                    pop edi
  loc_0047BC9B: 5E                    pop esi
  loc_0047BC9C: 5B                    pop ebx
  loc_0047BC9D: 8BE5                  mov esp, ebp
  loc_0047BC9F: 5D                    pop ebp
  loc_0047BCA0: C20800                retn 0008h
End Sub

Private Sub cmdAtualizar_UnknownEvent_9() '47BCB0
  loc_0047BCB0: 55                    push ebp
  loc_0047BCB1: 8BEC                  mov ebp, esp
  loc_0047BCB3: 83EC18                sub esp, 00000018h
  loc_0047BCB6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047BCBB: 64A100000000          mov eax, fs:[00000000h]
  loc_0047BCC1: 50                    push eax
  loc_0047BCC2: 64892500000000        mov fs:[00000000h], esp
  loc_0047BCC9: B87C010000            mov eax, 0000017Ch
  loc_0047BCCE: E8BD09F9FF            call 0040C690h ; __vbaChkstk
  loc_0047BCD3: 53                    push ebx
  loc_0047BCD4: 56                    push esi
  loc_0047BCD5: 57                    push edi
  loc_0047BCD6: 8965E8                mov var_18, esp
  loc_0047BCD9: C745EC68174000        mov var_14, 00401768h
  loc_0047BCE0: 8B4508                mov eax, arg_8
  loc_0047BCE3: 83E001                and eax, 00000001h
  loc_0047BCE6: 8945F0                mov var_10, eax
  loc_0047BCE9: 8B4D08                mov ecx, arg_8
  loc_0047BCEC: 83E1FE                and ecx, FFFFFFFEh
  loc_0047BCEF: 894D08                mov arg_8, ecx
  loc_0047BCF2: C745F400000000        mov var_C, 00000000h
  loc_0047BCF9: 8B5508                mov edx, arg_8
  loc_0047BCFC: 8B02                  mov eax, [edx]
  loc_0047BCFE: 8B4D08                mov ecx, arg_8
  loc_0047BD01: 51                    push ecx
  loc_0047BD02: FF5004                call [eax+00000004h]
  loc_0047BD05: C745FC01000000        mov var_4, 00000001h
  loc_0047BD0C: C745FC02000000        mov var_4, 00000002h
  loc_0047BD13: 6A01                  push 00000001h
  loc_0047BD15: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047BD1B: C745FC04000000        mov var_4, 00000004h
  loc_0047BD22: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_0047BD2C: C785F4FEFFFF0B000000  mov var_10C, 0000000Bh
  loc_0047BD36: B810000000            mov eax, 00000010h
  loc_0047BD3B: E85009F9FF            call 0040C690h ; __vbaChkstk
  loc_0047BD40: 8BD4                  mov edx, esp
  loc_0047BD42: 8B85F4FEFFFF          mov eax, var_10C
  loc_0047BD48: 8902                  mov [edx], eax
  loc_0047BD4A: 8B8DF8FEFFFF          mov ecx, var_108
  loc_0047BD50: 894A04                mov [edx+00000004h], ecx
  loc_0047BD53: 8B85FCFEFFFF          mov eax, var_104
  loc_0047BD59: 894208                mov [edx+00000008h], eax
  loc_0047BD5C: 8B8D00FFFFFF          mov ecx, var_100
  loc_0047BD62: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047BD65: 680D000180            push 8001000Dh
  loc_0047BD6A: 8B5508                mov edx, arg_8
  loc_0047BD6D: 8B02                  mov eax, [edx]
  loc_0047BD6F: 8B4D08                mov ecx, arg_8
  loc_0047BD72: 51                    push ecx
  loc_0047BD73: FF906C030000          call [eax+0000036Ch]
  loc_0047BD79: 50                    push eax
  loc_0047BD7A: 8D55CC                lea edx, var_34
  loc_0047BD7D: 52                    push edx
  loc_0047BD7E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BD84: 50                    push eax
  loc_0047BD85: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047BD8B: 8D4DCC                lea ecx, var_34
  loc_0047BD8E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047BD94: C745FC06000000        mov var_4, 00000006h
  loc_0047BD9B: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_0047BDA5: C785F4FEFFFF0B000000  mov var_10C, 0000000Bh
  loc_0047BDAF: B810000000            mov eax, 00000010h
  loc_0047BDB4: E8D708F9FF            call 0040C690h ; __vbaChkstk
  loc_0047BDB9: 8BC4                  mov eax, esp
  loc_0047BDBB: 8B8DF4FEFFFF          mov ecx, var_10C
  loc_0047BDC1: 8908                  mov [eax], ecx
  loc_0047BDC3: 8B95F8FEFFFF          mov edx, var_108
  loc_0047BDC9: 895004                mov [eax+00000004h], edx
  loc_0047BDCC: 8B8DFCFEFFFF          mov ecx, var_104
  loc_0047BDD2: 894808                mov [eax+00000008h], ecx
  loc_0047BDD5: 8B9500FFFFFF          mov edx, var_100
  loc_0047BDDB: 89500C                mov [eax+0000000Ch], edx
  loc_0047BDDE: 680D000180            push 8001000Dh
  loc_0047BDE3: 8B4508                mov eax, arg_8
  loc_0047BDE6: 8B08                  mov ecx, [eax]
  loc_0047BDE8: 8B5508                mov edx, arg_8
  loc_0047BDEB: 52                    push edx
  loc_0047BDEC: FF9168030000          call [ecx+00000368h]
  loc_0047BDF2: 50                    push eax
  loc_0047BDF3: 8D45CC                lea eax, var_34
  loc_0047BDF6: 50                    push eax
  loc_0047BDF7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BDFD: 50                    push eax
  loc_0047BDFE: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047BE04: 8D4DCC                lea ecx, var_34
  loc_0047BE07: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047BE0D: C745FC08000000        mov var_4, 00000008h
  loc_0047BE14: 66C785C0FEFFFF0000    mov var_140, 0000h
  loc_0047BE1D: 8D8DC0FEFFFF          lea ecx, var_140
  loc_0047BE23: 51                    push ecx
  loc_0047BE24: 8B5508                mov edx, arg_8
  loc_0047BE27: 8B02                  mov eax, [edx]
  loc_0047BE29: 8B4D08                mov ecx, arg_8
  loc_0047BE2C: 51                    push ecx
  loc_0047BE2D: FF9008070000          call [eax+00000708h]
  loc_0047BE33: C745FC0A000000        mov var_4, 0000000Ah
  loc_0047BE3A: 6A00                  push 00000000h
  loc_0047BE3C: 6A00                  push 00000000h
  loc_0047BE3E: 8B5508                mov edx, arg_8
  loc_0047BE41: 8B02                  mov eax, [edx]
  loc_0047BE43: 8B4D08                mov ecx, arg_8
  loc_0047BE46: 51                    push ecx
  loc_0047BE47: FF902C030000          call [eax+0000032Ch]
  loc_0047BE4D: 50                    push eax
  loc_0047BE4E: 8D55CC                lea edx, var_34
  loc_0047BE51: 52                    push edx
  loc_0047BE52: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BE58: 50                    push eax
  loc_0047BE59: 8D45B4                lea eax, var_4C
  loc_0047BE5C: 50                    push eax
  loc_0047BE5D: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047BE63: 83C410                add esp, 00000010h
  loc_0047BE66: 6874934100            push 00419374h ; "Update Rodada_Config  Set Vl_Cartela = "
  loc_0047BE6B: 6A00                  push 00000000h
  loc_0047BE6D: 6AFF                  push FFFFFFFFh
  loc_0047BE6F: 6A01                  push 00000001h
  loc_0047BE71: 68D0934100            push 004193D0h ; "."
  loc_0047BE76: 68C8934100            push 004193C8h
  loc_0047BE7B: 8D4DB4                lea ecx, var_4C
  loc_0047BE7E: 51                    push ecx
  loc_0047BE7F: 8D55DC                lea edx, var_24
  loc_0047BE82: 52                    push edx
  loc_0047BE83: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0047BE89: 50                    push eax
  loc_0047BE8A: FF1530124000          call [00401230h] ; rtcReplace
  loc_0047BE90: 8BD0                  mov edx, eax
  loc_0047BE92: 8D4DD8                lea ecx, var_28
  loc_0047BE95: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BE9B: 50                    push eax
  loc_0047BE9C: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047BEA2: 8BD0                  mov edx, eax
  loc_0047BEA4: 8D4DD4                lea ecx, var_2C
  loc_0047BEA7: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BEAD: 50                    push eax
  loc_0047BEAE: 68D8934100            push 004193D8h ; ", "
  loc_0047BEB3: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047BEB9: 8BD0                  mov edx, eax
  loc_0047BEBB: B994C04D00            mov ecx, 004DC094h
  loc_0047BEC0: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BEC6: 8D45D4                lea eax, var_2C
  loc_0047BEC9: 50                    push eax
  loc_0047BECA: 8D4DD8                lea ecx, var_28
  loc_0047BECD: 51                    push ecx
  loc_0047BECE: 8D55DC                lea edx, var_24
  loc_0047BED1: 52                    push edx
  loc_0047BED2: 6A03                  push 00000003h
  loc_0047BED4: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047BEDA: 83C410                add esp, 00000010h
  loc_0047BEDD: 8D4DCC                lea ecx, var_34
  loc_0047BEE0: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047BEE6: 8D4DB4                lea ecx, var_4C
  loc_0047BEE9: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047BEEF: C745FC0C000000        mov var_4, 0000000Ch
  loc_0047BEF6: 6A00                  push 00000000h
  loc_0047BEF8: 6A00                  push 00000000h
  loc_0047BEFA: 8B4508                mov eax, arg_8
  loc_0047BEFD: 8B08                  mov ecx, [eax]
  loc_0047BEFF: 8B5508                mov edx, arg_8
  loc_0047BF02: 52                    push edx
  loc_0047BF03: FF9134030000          call [ecx+00000334h]
  loc_0047BF09: 50                    push eax
  loc_0047BF0A: 8D45CC                lea eax, var_34
  loc_0047BF0D: 50                    push eax
  loc_0047BF0E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BF14: 50                    push eax
  loc_0047BF15: 8D4DB4                lea ecx, var_4C
  loc_0047BF18: 51                    push ecx
  loc_0047BF19: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047BF1F: 83C410                add esp, 00000010h
  loc_0047BF22: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047BF28: 52                    push edx
  loc_0047BF29: 68E4934100            push 004193E4h ; "Vl_Serie = "
  loc_0047BF2E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047BF34: 8BD0                  mov edx, eax
  loc_0047BF36: 8D4DD8                lea ecx, var_28
  loc_0047BF39: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BF3F: 50                    push eax
  loc_0047BF40: 6A00                  push 00000000h
  loc_0047BF42: 6AFF                  push FFFFFFFFh
  loc_0047BF44: 6A01                  push 00000001h
  loc_0047BF46: 68D0934100            push 004193D0h ; "."
  loc_0047BF4B: 68C8934100            push 004193C8h
  loc_0047BF50: 8D45B4                lea eax, var_4C
  loc_0047BF53: 50                    push eax
  loc_0047BF54: 8D4DDC                lea ecx, var_24
  loc_0047BF57: 51                    push ecx
  loc_0047BF58: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0047BF5E: 50                    push eax
  loc_0047BF5F: FF1530124000          call [00401230h] ; rtcReplace
  loc_0047BF65: 8BD0                  mov edx, eax
  loc_0047BF67: 8D4DD4                lea ecx, var_2C
  loc_0047BF6A: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BF70: 50                    push eax
  loc_0047BF71: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047BF77: 8BD0                  mov edx, eax
  loc_0047BF79: 8D4DD0                lea ecx, var_30
  loc_0047BF7C: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BF82: 50                    push eax
  loc_0047BF83: 68D8934100            push 004193D8h ; ", "
  loc_0047BF88: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047BF8E: 8BD0                  mov edx, eax
  loc_0047BF90: B994C04D00            mov ecx, 004DC094h
  loc_0047BF95: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047BF9B: 8D55D0                lea edx, var_30
  loc_0047BF9E: 52                    push edx
  loc_0047BF9F: 8D45D4                lea eax, var_2C
  loc_0047BFA2: 50                    push eax
  loc_0047BFA3: 8D4DD8                lea ecx, var_28
  loc_0047BFA6: 51                    push ecx
  loc_0047BFA7: 8D55DC                lea edx, var_24
  loc_0047BFAA: 52                    push edx
  loc_0047BFAB: 6A04                  push 00000004h
  loc_0047BFAD: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047BFB3: 83C414                add esp, 00000014h
  loc_0047BFB6: 8D4DCC                lea ecx, var_34
  loc_0047BFB9: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047BFBF: 8D4DB4                lea ecx, var_4C
  loc_0047BFC2: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047BFC8: C745FC0E000000        mov var_4, 0000000Eh
  loc_0047BFCF: 6A00                  push 00000000h
  loc_0047BFD1: 6A00                  push 00000000h
  loc_0047BFD3: 8B4508                mov eax, arg_8
  loc_0047BFD6: 8B08                  mov ecx, [eax]
  loc_0047BFD8: 8B5508                mov edx, arg_8
  loc_0047BFDB: 52                    push edx
  loc_0047BFDC: FF913C030000          call [ecx+0000033Ch]
  loc_0047BFE2: 50                    push eax
  loc_0047BFE3: 8D45CC                lea eax, var_34
  loc_0047BFE6: 50                    push eax
  loc_0047BFE7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047BFED: 50                    push eax
  loc_0047BFEE: 8D4DB4                lea ecx, var_4C
  loc_0047BFF1: 51                    push ecx
  loc_0047BFF2: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047BFF8: 83C410                add esp, 00000010h
  loc_0047BFFB: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C001: 52                    push edx
  loc_0047C002: 6800944100            push 00419400h ; "Vl_Linha = "
  loc_0047C007: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C00D: 8BD0                  mov edx, eax
  loc_0047C00F: 8D4DD8                lea ecx, var_28
  loc_0047C012: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C018: 50                    push eax
  loc_0047C019: 6A00                  push 00000000h
  loc_0047C01B: 6AFF                  push FFFFFFFFh
  loc_0047C01D: 6A01                  push 00000001h
  loc_0047C01F: 68D0934100            push 004193D0h ; "."
  loc_0047C024: 68C8934100            push 004193C8h
  loc_0047C029: 8D45B4                lea eax, var_4C
  loc_0047C02C: 50                    push eax
  loc_0047C02D: 8D4DDC                lea ecx, var_24
  loc_0047C030: 51                    push ecx
  loc_0047C031: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0047C037: 50                    push eax
  loc_0047C038: FF1530124000          call [00401230h] ; rtcReplace
  loc_0047C03E: 8BD0                  mov edx, eax
  loc_0047C040: 8D4DD4                lea ecx, var_2C
  loc_0047C043: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C049: 50                    push eax
  loc_0047C04A: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C050: 8BD0                  mov edx, eax
  loc_0047C052: 8D4DD0                lea ecx, var_30
  loc_0047C055: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C05B: 50                    push eax
  loc_0047C05C: 68D8934100            push 004193D8h ; ", "
  loc_0047C061: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C067: 8BD0                  mov edx, eax
  loc_0047C069: B994C04D00            mov ecx, 004DC094h
  loc_0047C06E: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C074: 8D55D0                lea edx, var_30
  loc_0047C077: 52                    push edx
  loc_0047C078: 8D45D4                lea eax, var_2C
  loc_0047C07B: 50                    push eax
  loc_0047C07C: 8D4DD8                lea ecx, var_28
  loc_0047C07F: 51                    push ecx
  loc_0047C080: 8D55DC                lea edx, var_24
  loc_0047C083: 52                    push edx
  loc_0047C084: 6A04                  push 00000004h
  loc_0047C086: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047C08C: 83C414                add esp, 00000014h
  loc_0047C08F: 8D4DCC                lea ecx, var_34
  loc_0047C092: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C098: 8D4DB4                lea ecx, var_4C
  loc_0047C09B: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C0A1: C745FC10000000        mov var_4, 00000010h
  loc_0047C0A8: 6A00                  push 00000000h
  loc_0047C0AA: 6A00                  push 00000000h
  loc_0047C0AC: 8B4508                mov eax, arg_8
  loc_0047C0AF: 8B08                  mov ecx, [eax]
  loc_0047C0B1: 8B5508                mov edx, arg_8
  loc_0047C0B4: 52                    push edx
  loc_0047C0B5: FF9144030000          call [ecx+00000344h]
  loc_0047C0BB: 50                    push eax
  loc_0047C0BC: 8D45CC                lea eax, var_34
  loc_0047C0BF: 50                    push eax
  loc_0047C0C0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C0C6: 50                    push eax
  loc_0047C0C7: 8D4DB4                lea ecx, var_4C
  loc_0047C0CA: 51                    push ecx
  loc_0047C0CB: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C0D1: 83C410                add esp, 00000010h
  loc_0047C0D4: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C0DA: 52                    push edx
  loc_0047C0DB: 681C944100            push 0041941Ch ; "Vl_Bingo = "
  loc_0047C0E0: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C0E6: 8BD0                  mov edx, eax
  loc_0047C0E8: 8D4DD8                lea ecx, var_28
  loc_0047C0EB: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C0F1: 50                    push eax
  loc_0047C0F2: 6A00                  push 00000000h
  loc_0047C0F4: 6AFF                  push FFFFFFFFh
  loc_0047C0F6: 6A01                  push 00000001h
  loc_0047C0F8: 68D0934100            push 004193D0h ; "."
  loc_0047C0FD: 68C8934100            push 004193C8h
  loc_0047C102: 8D45B4                lea eax, var_4C
  loc_0047C105: 50                    push eax
  loc_0047C106: 8D4DDC                lea ecx, var_24
  loc_0047C109: 51                    push ecx
  loc_0047C10A: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0047C110: 50                    push eax
  loc_0047C111: FF1530124000          call [00401230h] ; rtcReplace
  loc_0047C117: 8BD0                  mov edx, eax
  loc_0047C119: 8D4DD4                lea ecx, var_2C
  loc_0047C11C: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C122: 50                    push eax
  loc_0047C123: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C129: 8BD0                  mov edx, eax
  loc_0047C12B: 8D4DD0                lea ecx, var_30
  loc_0047C12E: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C134: 50                    push eax
  loc_0047C135: 68D8934100            push 004193D8h ; ", "
  loc_0047C13A: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C140: 8BD0                  mov edx, eax
  loc_0047C142: B994C04D00            mov ecx, 004DC094h
  loc_0047C147: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C14D: 8D55D0                lea edx, var_30
  loc_0047C150: 52                    push edx
  loc_0047C151: 8D45D4                lea eax, var_2C
  loc_0047C154: 50                    push eax
  loc_0047C155: 8D4DD8                lea ecx, var_28
  loc_0047C158: 51                    push ecx
  loc_0047C159: 8D55DC                lea edx, var_24
  loc_0047C15C: 52                    push edx
  loc_0047C15D: 6A04                  push 00000004h
  loc_0047C15F: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047C165: 83C414                add esp, 00000014h
  loc_0047C168: 8D4DCC                lea ecx, var_34
  loc_0047C16B: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C171: 8D4DB4                lea ecx, var_4C
  loc_0047C174: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C17A: C745FC12000000        mov var_4, 00000012h
  loc_0047C181: 6A00                  push 00000000h
  loc_0047C183: 6A00                  push 00000000h
  loc_0047C185: 8B4508                mov eax, arg_8
  loc_0047C188: 8B08                  mov ecx, [eax]
  loc_0047C18A: 8B5508                mov edx, arg_8
  loc_0047C18D: 52                    push edx
  loc_0047C18E: FF914C030000          call [ecx+0000034Ch]
  loc_0047C194: 50                    push eax
  loc_0047C195: 8D45CC                lea eax, var_34
  loc_0047C198: 50                    push eax
  loc_0047C199: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C19F: 50                    push eax
  loc_0047C1A0: 8D4DB4                lea ecx, var_4C
  loc_0047C1A3: 51                    push ecx
  loc_0047C1A4: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C1AA: 83C410                add esp, 00000010h
  loc_0047C1AD: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C1B3: 52                    push edx
  loc_0047C1B4: 6838944100            push 00419438h ; "Vl_Acumulado = "
  loc_0047C1B9: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C1BF: 8BD0                  mov edx, eax
  loc_0047C1C1: 8D4DD8                lea ecx, var_28
  loc_0047C1C4: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C1CA: 50                    push eax
  loc_0047C1CB: 6A00                  push 00000000h
  loc_0047C1CD: 6AFF                  push FFFFFFFFh
  loc_0047C1CF: 6A01                  push 00000001h
  loc_0047C1D1: 68D0934100            push 004193D0h ; "."
  loc_0047C1D6: 68C8934100            push 004193C8h
  loc_0047C1DB: 8D45B4                lea eax, var_4C
  loc_0047C1DE: 50                    push eax
  loc_0047C1DF: 8D4DDC                lea ecx, var_24
  loc_0047C1E2: 51                    push ecx
  loc_0047C1E3: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0047C1E9: 50                    push eax
  loc_0047C1EA: FF1530124000          call [00401230h] ; rtcReplace
  loc_0047C1F0: 8BD0                  mov edx, eax
  loc_0047C1F2: 8D4DD4                lea ecx, var_2C
  loc_0047C1F5: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C1FB: 50                    push eax
  loc_0047C1FC: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C202: 8BD0                  mov edx, eax
  loc_0047C204: 8D4DD0                lea ecx, var_30
  loc_0047C207: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C20D: 50                    push eax
  loc_0047C20E: 68D8934100            push 004193D8h ; ", "
  loc_0047C213: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C219: 8BD0                  mov edx, eax
  loc_0047C21B: B994C04D00            mov ecx, 004DC094h
  loc_0047C220: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C226: 8D55D0                lea edx, var_30
  loc_0047C229: 52                    push edx
  loc_0047C22A: 8D45D4                lea eax, var_2C
  loc_0047C22D: 50                    push eax
  loc_0047C22E: 8D4DD8                lea ecx, var_28
  loc_0047C231: 51                    push ecx
  loc_0047C232: 8D55DC                lea edx, var_24
  loc_0047C235: 52                    push edx
  loc_0047C236: 6A04                  push 00000004h
  loc_0047C238: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047C23E: 83C414                add esp, 00000014h
  loc_0047C241: 8D4DCC                lea ecx, var_34
  loc_0047C244: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C24A: 8D4DB4                lea ecx, var_4C
  loc_0047C24D: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C253: C745FC14000000        mov var_4, 00000014h
  loc_0047C25A: 6A00                  push 00000000h
  loc_0047C25C: 6A00                  push 00000000h
  loc_0047C25E: 8B4508                mov eax, arg_8
  loc_0047C261: 8B08                  mov ecx, [eax]
  loc_0047C263: 8B5508                mov edx, arg_8
  loc_0047C266: 52                    push edx
  loc_0047C267: FF9154030000          call [ecx+00000354h]
  loc_0047C26D: 50                    push eax
  loc_0047C26E: 8D45CC                lea eax, var_34
  loc_0047C271: 50                    push eax
  loc_0047C272: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C278: 50                    push eax
  loc_0047C279: 8D4DB4                lea ecx, var_4C
  loc_0047C27C: 51                    push ecx
  loc_0047C27D: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C283: 83C410                add esp, 00000010h
  loc_0047C286: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C28C: 52                    push edx
  loc_0047C28D: 685C944100            push 0041945Ch ; "Vl_SuperBingo = "
  loc_0047C292: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C298: 8BD0                  mov edx, eax
  loc_0047C29A: 8D4DD8                lea ecx, var_28
  loc_0047C29D: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C2A3: 50                    push eax
  loc_0047C2A4: 6A00                  push 00000000h
  loc_0047C2A6: 6AFF                  push FFFFFFFFh
  loc_0047C2A8: 6A01                  push 00000001h
  loc_0047C2AA: 68D0934100            push 004193D0h ; "."
  loc_0047C2AF: 68C8934100            push 004193C8h
  loc_0047C2B4: 8D45B4                lea eax, var_4C
  loc_0047C2B7: 50                    push eax
  loc_0047C2B8: 8D4DDC                lea ecx, var_24
  loc_0047C2BB: 51                    push ecx
  loc_0047C2BC: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0047C2C2: 50                    push eax
  loc_0047C2C3: FF1530124000          call [00401230h] ; rtcReplace
  loc_0047C2C9: 8BD0                  mov edx, eax
  loc_0047C2CB: 8D4DD4                lea ecx, var_2C
  loc_0047C2CE: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C2D4: 50                    push eax
  loc_0047C2D5: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C2DB: 8BD0                  mov edx, eax
  loc_0047C2DD: 8D4DD0                lea ecx, var_30
  loc_0047C2E0: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C2E6: 50                    push eax
  loc_0047C2E7: 68D8934100            push 004193D8h ; ", "
  loc_0047C2EC: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C2F2: 8BD0                  mov edx, eax
  loc_0047C2F4: B994C04D00            mov ecx, 004DC094h
  loc_0047C2F9: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C2FF: 8D55D0                lea edx, var_30
  loc_0047C302: 52                    push edx
  loc_0047C303: 8D45D4                lea eax, var_2C
  loc_0047C306: 50                    push eax
  loc_0047C307: 8D4DD8                lea ecx, var_28
  loc_0047C30A: 51                    push ecx
  loc_0047C30B: 8D55DC                lea edx, var_24
  loc_0047C30E: 52                    push edx
  loc_0047C30F: 6A04                  push 00000004h
  loc_0047C311: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047C317: 83C414                add esp, 00000014h
  loc_0047C31A: 8D4DCC                lea ecx, var_34
  loc_0047C31D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C323: 8D4DB4                lea ecx, var_4C
  loc_0047C326: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C32C: C745FC16000000        mov var_4, 00000016h
  loc_0047C333: A194C04D00            mov eax, [004DC094h]
  loc_0047C338: 50                    push eax
  loc_0047C339: 6884944100            push 00419484h ; "Qt_BolaMaxima = "
  loc_0047C33E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C344: 8BD0                  mov edx, eax
  loc_0047C346: 8D4DDC                lea ecx, var_24
  loc_0047C349: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C34F: 50                    push eax
  loc_0047C350: 6A00                  push 00000000h
  loc_0047C352: 6A44                  push 00000044h
  loc_0047C354: 8B4D08                mov ecx, arg_8
  loc_0047C357: 8B11                  mov edx, [ecx]
  loc_0047C359: 8B4508                mov eax, arg_8
  loc_0047C35C: 50                    push eax
  loc_0047C35D: FF925C030000          call [edx+0000035Ch]
  loc_0047C363: 50                    push eax
  loc_0047C364: 8D4DCC                lea ecx, var_34
  loc_0047C367: 51                    push ecx
  loc_0047C368: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C36E: 50                    push eax
  loc_0047C36F: 8D55B4                lea edx, var_4C
  loc_0047C372: 52                    push edx
  loc_0047C373: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C379: 83C410                add esp, 00000010h
  loc_0047C37C: 50                    push eax
  loc_0047C37D: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047C383: 8BD0                  mov edx, eax
  loc_0047C385: 8D4DD8                lea ecx, var_28
  loc_0047C388: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C38E: 50                    push eax
  loc_0047C38F: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C395: 8BD0                  mov edx, eax
  loc_0047C397: 8D4DD4                lea ecx, var_2C
  loc_0047C39A: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C3A0: 50                    push eax
  loc_0047C3A1: 68D8934100            push 004193D8h ; ", "
  loc_0047C3A6: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C3AC: 8BD0                  mov edx, eax
  loc_0047C3AE: B994C04D00            mov ecx, 004DC094h
  loc_0047C3B3: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C3B9: 8D45D4                lea eax, var_2C
  loc_0047C3BC: 50                    push eax
  loc_0047C3BD: 8D4DD8                lea ecx, var_28
  loc_0047C3C0: 51                    push ecx
  loc_0047C3C1: 8D55DC                lea edx, var_24
  loc_0047C3C4: 52                    push edx
  loc_0047C3C5: 6A03                  push 00000003h
  loc_0047C3C7: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047C3CD: 83C410                add esp, 00000010h
  loc_0047C3D0: 8D4DCC                lea ecx, var_34
  loc_0047C3D3: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C3D9: 8D4DB4                lea ecx, var_4C
  loc_0047C3DC: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C3E2: C745FC18000000        mov var_4, 00000018h
  loc_0047C3E9: A194C04D00            mov eax, [004DC094h]
  loc_0047C3EE: 50                    push eax
  loc_0047C3EF: 68BC944100            push 004194BCh ; "TipoSerie = "
  loc_0047C3F4: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C3FA: 89459C                mov var_64, eax
  loc_0047C3FD: C7459408000000        mov var_6C, 00000008h
  loc_0047C404: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_0047C40E: C785F4FEFFFF02000000  mov var_10C, 00000002h
  loc_0047C418: C785DCFEFFFFD8934100  mov var_124, 004193D8h ; ", "
  loc_0047C422: C785D4FEFFFF08000000  mov var_12C, 00000008h
  loc_0047C42C: 8D4D94                lea ecx, var_6C
  loc_0047C42F: 51                    push ecx
  loc_0047C430: 6A00                  push 00000000h
  loc_0047C432: 6A10                  push 00000010h
  loc_0047C434: 68E8944100            push 004194E8h ; "‖㺐ᇒ⾂က鹋ꄇ"""
  loc_0047C439: B810000000            mov eax, 00000010h
  loc_0047C43E: E84D02F9FF            call 0040C690h ; __vbaChkstk
  loc_0047C443: 8BD4                  mov edx, esp
  loc_0047C445: 8B85F4FEFFFF          mov eax, var_10C
  loc_0047C44B: 8902                  mov [edx], eax
  loc_0047C44D: 8B8DF8FEFFFF          mov ecx, var_108
  loc_0047C453: 894A04                mov [edx+00000004h], ecx
  loc_0047C456: 8B85FCFEFFFF          mov eax, var_104
  loc_0047C45C: 894208                mov [edx+00000008h], eax
  loc_0047C45F: 8B8D00FFFFFF          mov ecx, var_100
  loc_0047C465: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047C468: 6A01                  push 00000001h
  loc_0047C46A: 6A00                  push 00000000h
  loc_0047C46C: 68D8944100            push 004194D8h ; "ꚠ䩊㹯ᇒ⾂က鹋ꄇ‖㺐ᇒ⾂က鹋ꄇ"""
  loc_0047C471: 6A00                  push 00000000h
  loc_0047C473: 68E9030000            push 000003E9h
  loc_0047C478: 8B5508                mov edx, arg_8
  loc_0047C47B: 8B02                  mov eax, [edx]
  loc_0047C47D: 8B4D08                mov ecx, arg_8
  loc_0047C480: 51                    push ecx
  loc_0047C481: FF9064030000          call [eax+00000364h]
  loc_0047C487: 50                    push eax
  loc_0047C488: 8D55CC                lea edx, var_34
  loc_0047C48B: 52                    push edx
  loc_0047C48C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C492: 50                    push eax
  loc_0047C493: 8D45B4                lea eax, var_4C
  loc_0047C496: 50                    push eax
  loc_0047C497: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C49D: 83C410                add esp, 00000010h
  loc_0047C4A0: 50                    push eax
  loc_0047C4A1: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047C4A7: 50                    push eax
  loc_0047C4A8: 8D4DC8                lea ecx, var_38
  loc_0047C4AB: 51                    push ecx
  loc_0047C4AC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C4B2: 50                    push eax
  loc_0047C4B3: 8D55A4                lea edx, var_5C
  loc_0047C4B6: 52                    push edx
  loc_0047C4B7: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C4BD: 83C420                add esp, 00000020h
  loc_0047C4C0: 50                    push eax
  loc_0047C4C1: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0047C4C7: 50                    push eax
  loc_0047C4C8: 8D45C4                lea eax, var_3C
  loc_0047C4CB: 50                    push eax
  loc_0047C4CC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C4D2: 50                    push eax
  loc_0047C4D3: 8D4D84                lea ecx, var_7C
  loc_0047C4D6: 51                    push ecx
  loc_0047C4D7: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C4DD: 83C410                add esp, 00000010h
  loc_0047C4E0: 50                    push eax
  loc_0047C4E1: 8D9574FFFFFF          lea edx, var_8C
  loc_0047C4E7: 52                    push edx
  loc_0047C4E8: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C4EE: 50                    push eax
  loc_0047C4EF: 8D85D4FEFFFF          lea eax, var_12C
  loc_0047C4F5: 50                    push eax
  loc_0047C4F6: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0047C4FC: 51                    push ecx
  loc_0047C4FD: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C503: 50                    push eax
  loc_0047C504: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047C50A: 8BD0                  mov edx, eax
  loc_0047C50C: B994C04D00            mov ecx, 004DC094h
  loc_0047C511: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C517: 8D55C4                lea edx, var_3C
  loc_0047C51A: 52                    push edx
  loc_0047C51B: 8D45C8                lea eax, var_38
  loc_0047C51E: 50                    push eax
  loc_0047C51F: 8D4DCC                lea ecx, var_34
  loc_0047C522: 51                    push ecx
  loc_0047C523: 6A03                  push 00000003h
  loc_0047C525: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047C52B: 83C410                add esp, 00000010h
  loc_0047C52E: 8D9564FFFFFF          lea edx, var_9C
  loc_0047C534: 52                    push edx
  loc_0047C535: 8D8574FFFFFF          lea eax, var_8C
  loc_0047C53B: 50                    push eax
  loc_0047C53C: 8D4D84                lea ecx, var_7C
  loc_0047C53F: 51                    push ecx
  loc_0047C540: 8D5594                lea edx, var_6C
  loc_0047C543: 52                    push edx
  loc_0047C544: 8D45A4                lea eax, var_5C
  loc_0047C547: 50                    push eax
  loc_0047C548: 8D4DB4                lea ecx, var_4C
  loc_0047C54B: 51                    push ecx
  loc_0047C54C: 6A06                  push 00000006h
  loc_0047C54E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047C554: 83C41C                add esp, 0000001Ch
  loc_0047C557: C745FC1A000000        mov var_4, 0000001Ah
  loc_0047C55E: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C564: 52                    push edx
  loc_0047C565: 68FC944100            push 004194FCh ; "Qt_CartJogador = "
  loc_0047C56A: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C570: 8945BC                mov var_44, eax
  loc_0047C573: C745B408000000        mov var_4C, 00000008h
  loc_0047C57A: C785FCFEFFFFD8934100  mov var_104, 004193D8h ; ", "
  loc_0047C584: C785F4FEFFFF08000000  mov var_10C, 00000008h
  loc_0047C58E: 8D45B4                lea eax, var_4C
  loc_0047C591: 50                    push eax
  loc_0047C592: 6A00                  push 00000000h
  loc_0047C594: 6A00                  push 00000000h
  loc_0047C596: 8B4D08                mov ecx, arg_8
  loc_0047C599: 8B11                  mov edx, [ecx]
  loc_0047C59B: 8B4508                mov eax, arg_8
  loc_0047C59E: 50                    push eax
  loc_0047C59F: FF9274030000          call [edx+00000374h]
  loc_0047C5A5: 50                    push eax
  loc_0047C5A6: 8D4DCC                lea ecx, var_34
  loc_0047C5A9: 51                    push ecx
  loc_0047C5AA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C5B0: 50                    push eax
  loc_0047C5B1: 8D55A4                lea edx, var_5C
  loc_0047C5B4: 52                    push edx
  loc_0047C5B5: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C5BB: 83C410                add esp, 00000010h
  loc_0047C5BE: 50                    push eax
  loc_0047C5BF: 8D4594                lea eax, var_6C
  loc_0047C5C2: 50                    push eax
  loc_0047C5C3: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C5C9: 50                    push eax
  loc_0047C5CA: 8D8DF4FEFFFF          lea ecx, var_10C
  loc_0047C5D0: 51                    push ecx
  loc_0047C5D1: 8D5584                lea edx, var_7C
  loc_0047C5D4: 52                    push edx
  loc_0047C5D5: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C5DB: 50                    push eax
  loc_0047C5DC: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047C5E2: 8BD0                  mov edx, eax
  loc_0047C5E4: B994C04D00            mov ecx, 004DC094h
  loc_0047C5E9: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C5EF: 8D4DCC                lea ecx, var_34
  loc_0047C5F2: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C5F8: 8D4584                lea eax, var_7C
  loc_0047C5FB: 50                    push eax
  loc_0047C5FC: 8D4D94                lea ecx, var_6C
  loc_0047C5FF: 51                    push ecx
  loc_0047C600: 8D55A4                lea edx, var_5C
  loc_0047C603: 52                    push edx
  loc_0047C604: 8D45B4                lea eax, var_4C
  loc_0047C607: 50                    push eax
  loc_0047C608: 6A04                  push 00000004h
  loc_0047C60A: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047C610: 83C414                add esp, 00000014h
  loc_0047C613: C745FC1C000000        mov var_4, 0000001Ch
  loc_0047C61A: 6A00                  push 00000000h
  loc_0047C61C: 6A2E                  push 0000002Eh
  loc_0047C61E: 8B4D08                mov ecx, arg_8
  loc_0047C621: 8B11                  mov edx, [ecx]
  loc_0047C623: 8B4508                mov eax, arg_8
  loc_0047C626: 50                    push eax
  loc_0047C627: FF927C030000          call [edx+0000037Ch]
  loc_0047C62D: 50                    push eax
  loc_0047C62E: 8D4DCC                lea ecx, var_34
  loc_0047C631: 51                    push ecx
  loc_0047C632: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C638: 50                    push eax
  loc_0047C639: 8D55B4                lea edx, var_4C
  loc_0047C63C: 52                    push edx
  loc_0047C63D: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C643: 83C410                add esp, 00000010h
  loc_0047C646: A194C04D00            mov eax, [004DC094h]
  loc_0047C64B: 50                    push eax
  loc_0047C64C: 6824954100            push 00419524h ; "Fl_ValorPremioFixo = "
  loc_0047C651: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C657: 89855CFFFFFF          mov var_A4, eax
  loc_0047C65D: C78554FFFFFF08000000  mov var_AC, 00000008h
  loc_0047C667: C7857CFFFFFF00000000  mov var_84, 00000000h
  loc_0047C671: C78574FFFFFF02000000  mov var_8C, 00000002h
  loc_0047C67B: C7458CFFFFFFFF        mov var_74, FFFFFFFFh
  loc_0047C682: C7458402000000        mov var_7C, 00000002h
  loc_0047C689: C785FCFEFFFF01000000  mov var_104, 00000001h
  loc_0047C693: C785F4FEFFFF03800000  mov var_10C, 00008003h
  loc_0047C69D: 8D4DB4                lea ecx, var_4C
  loc_0047C6A0: 51                    push ecx
  loc_0047C6A1: 8D95F4FEFFFF          lea edx, var_10C
  loc_0047C6A7: 52                    push edx
  loc_0047C6A8: 8D45A4                lea eax, var_5C
  loc_0047C6AB: 50                    push eax
  loc_0047C6AC: FF15F0124000          call [004012F0h] ; __vbaVarCmpEq
  loc_0047C6B2: 8BD0                  mov edx, eax
  loc_0047C6B4: 8D4D94                lea ecx, var_6C
  loc_0047C6B7: FF1528104000          call [00401028h] ; __vbaVarMove
  loc_0047C6BD: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0047C6C3: 51                    push ecx
  loc_0047C6C4: 8D5584                lea edx, var_7C
  loc_0047C6C7: 52                    push edx
  loc_0047C6C8: 8D4594                lea eax, var_6C
  loc_0047C6CB: 50                    push eax
  loc_0047C6CC: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0047C6D2: 51                    push ecx
  loc_0047C6D3: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_0047C6D9: C785CCFEFFFFD8934100  mov var_134, 004193D8h ; ", "
  loc_0047C6E3: C785C4FEFFFF08000000  mov var_13C, 00000008h
  loc_0047C6ED: 8D9554FFFFFF          lea edx, var_AC
  loc_0047C6F3: 52                    push edx
  loc_0047C6F4: 8D8564FFFFFF          lea eax, var_9C
  loc_0047C6FA: 50                    push eax
  loc_0047C6FB: 8D8D44FFFFFF          lea ecx, var_BC
  loc_0047C701: 51                    push ecx
  loc_0047C702: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C708: 50                    push eax
  loc_0047C709: 8D95C4FEFFFF          lea edx, var_13C
  loc_0047C70F: 52                    push edx
  loc_0047C710: 8D8534FFFFFF          lea eax, var_CC
  loc_0047C716: 50                    push eax
  loc_0047C717: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C71D: 50                    push eax
  loc_0047C71E: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047C724: 8BD0                  mov edx, eax
  loc_0047C726: B994C04D00            mov ecx, 004DC094h
  loc_0047C72B: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C731: 8D4DCC                lea ecx, var_34
  loc_0047C734: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C73A: 8D8D34FFFFFF          lea ecx, var_CC
  loc_0047C740: 51                    push ecx
  loc_0047C741: 8D9544FFFFFF          lea edx, var_BC
  loc_0047C747: 52                    push edx
  loc_0047C748: 8D8564FFFFFF          lea eax, var_9C
  loc_0047C74E: 50                    push eax
  loc_0047C74F: 8D8D54FFFFFF          lea ecx, var_AC
  loc_0047C755: 51                    push ecx
  loc_0047C756: 8D9574FFFFFF          lea edx, var_8C
  loc_0047C75C: 52                    push edx
  loc_0047C75D: 8D4584                lea eax, var_7C
  loc_0047C760: 50                    push eax
  loc_0047C761: 8D4D94                lea ecx, var_6C
  loc_0047C764: 51                    push ecx
  loc_0047C765: 8D55B4                lea edx, var_4C
  loc_0047C768: 52                    push edx
  loc_0047C769: 6A08                  push 00000008h
  loc_0047C76B: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047C771: 83C424                add esp, 00000024h
  loc_0047C774: C745FC1E000000        mov var_4, 0000001Eh
  loc_0047C77B: A194C04D00            mov eax, [004DC094h]
  loc_0047C780: 50                    push eax
  loc_0047C781: 6854954100            push 00419554h ; "TipoRodada = "
  loc_0047C786: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C78C: 8945BC                mov var_44, eax
  loc_0047C78F: C745B408000000        mov var_4C, 00000008h
  loc_0047C796: C785FCFEFFFFD8934100  mov var_104, 004193D8h ; ", "
  loc_0047C7A0: C785F4FEFFFF08000000  mov var_10C, 00000008h
  loc_0047C7AA: 8D4DB4                lea ecx, var_4C
  loc_0047C7AD: 51                    push ecx
  loc_0047C7AE: 6A00                  push 00000000h
  loc_0047C7B0: 6A2E                  push 0000002Eh
  loc_0047C7B2: 8B5508                mov edx, arg_8
  loc_0047C7B5: 8B02                  mov eax, [edx]
  loc_0047C7B7: 8B4D08                mov ecx, arg_8
  loc_0047C7BA: 51                    push ecx
  loc_0047C7BB: FF907C030000          call [eax+0000037Ch]
  loc_0047C7C1: 50                    push eax
  loc_0047C7C2: 8D55CC                lea edx, var_34
  loc_0047C7C5: 52                    push edx
  loc_0047C7C6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C7CC: 50                    push eax
  loc_0047C7CD: 8D45A4                lea eax, var_5C
  loc_0047C7D0: 50                    push eax
  loc_0047C7D1: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C7D7: 83C410                add esp, 00000010h
  loc_0047C7DA: 50                    push eax
  loc_0047C7DB: 8D4D94                lea ecx, var_6C
  loc_0047C7DE: 51                    push ecx
  loc_0047C7DF: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C7E5: 50                    push eax
  loc_0047C7E6: 8D95F4FEFFFF          lea edx, var_10C
  loc_0047C7EC: 52                    push edx
  loc_0047C7ED: 8D4584                lea eax, var_7C
  loc_0047C7F0: 50                    push eax
  loc_0047C7F1: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047C7F7: 50                    push eax
  loc_0047C7F8: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047C7FE: 8BD0                  mov edx, eax
  loc_0047C800: B994C04D00            mov ecx, 004DC094h
  loc_0047C805: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C80B: 8D4DCC                lea ecx, var_34
  loc_0047C80E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C814: 8D4D84                lea ecx, var_7C
  loc_0047C817: 51                    push ecx
  loc_0047C818: 8D5594                lea edx, var_6C
  loc_0047C81B: 52                    push edx
  loc_0047C81C: 8D45A4                lea eax, var_5C
  loc_0047C81F: 50                    push eax
  loc_0047C820: 8D4DB4                lea ecx, var_4C
  loc_0047C823: 51                    push ecx
  loc_0047C824: 6A04                  push 00000004h
  loc_0047C826: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047C82C: 83C414                add esp, 00000014h
  loc_0047C82F: C745FC20000000        mov var_4, 00000020h
  loc_0047C836: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C83C: 52                    push edx
  loc_0047C83D: 6874954100            push 00419574h ; "Fl_HabilitarPreVenda = "
  loc_0047C842: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C848: 8BD0                  mov edx, eax
  loc_0047C84A: 8D4DDC                lea ecx, var_24
  loc_0047C84D: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C853: 50                    push eax
  loc_0047C854: 6A00                  push 00000000h
  loc_0047C856: 6A2F                  push 0000002Fh
  loc_0047C858: 8B4508                mov eax, arg_8
  loc_0047C85B: 8B08                  mov ecx, [eax]
  loc_0047C85D: 8B5508                mov edx, arg_8
  loc_0047C860: 52                    push edx
  loc_0047C861: FF9180030000          call [ecx+00000380h]
  loc_0047C867: 50                    push eax
  loc_0047C868: 8D45CC                lea eax, var_34
  loc_0047C86B: 50                    push eax
  loc_0047C86C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C872: 50                    push eax
  loc_0047C873: 8D4DB4                lea ecx, var_4C
  loc_0047C876: 51                    push ecx
  loc_0047C877: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C87D: 83C410                add esp, 00000010h
  loc_0047C880: 50                    push eax
  loc_0047C881: FF15E8124000          call [004012E8h] ; __vbaI4Var
  loc_0047C887: 50                    push eax
  loc_0047C888: FF1524104000          call [00401024h] ; __vbaStrI4
  loc_0047C88E: 8BD0                  mov edx, eax
  loc_0047C890: 8D4DD8                lea ecx, var_28
  loc_0047C893: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C899: 50                    push eax
  loc_0047C89A: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C8A0: 8BD0                  mov edx, eax
  loc_0047C8A2: 8D4DD4                lea ecx, var_2C
  loc_0047C8A5: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C8AB: 50                    push eax
  loc_0047C8AC: 68D8934100            push 004193D8h ; ", "
  loc_0047C8B1: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C8B7: 8BD0                  mov edx, eax
  loc_0047C8B9: B994C04D00            mov ecx, 004DC094h
  loc_0047C8BE: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C8C4: 8D55D4                lea edx, var_2C
  loc_0047C8C7: 52                    push edx
  loc_0047C8C8: 8D45D8                lea eax, var_28
  loc_0047C8CB: 50                    push eax
  loc_0047C8CC: 8D4DDC                lea ecx, var_24
  loc_0047C8CF: 51                    push ecx
  loc_0047C8D0: 6A03                  push 00000003h
  loc_0047C8D2: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047C8D8: 83C410                add esp, 00000010h
  loc_0047C8DB: 8D4DCC                lea ecx, var_34
  loc_0047C8DE: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C8E4: 8D4DB4                lea ecx, var_4C
  loc_0047C8E7: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C8ED: C745FC22000000        mov var_4, 00000022h
  loc_0047C8F4: 6A00                  push 00000000h
  loc_0047C8F6: 6A00                  push 00000000h
  loc_0047C8F8: 8B5508                mov edx, arg_8
  loc_0047C8FB: 8B02                  mov eax, [edx]
  loc_0047C8FD: 8B4D08                mov ecx, arg_8
  loc_0047C900: 51                    push ecx
  loc_0047C901: FF9088030000          call [eax+00000388h]
  loc_0047C907: 50                    push eax
  loc_0047C908: 8D55CC                lea edx, var_34
  loc_0047C90B: 52                    push edx
  loc_0047C90C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C912: 50                    push eax
  loc_0047C913: 8D45B4                lea eax, var_4C
  loc_0047C916: 50                    push eax
  loc_0047C917: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C91D: 83C410                add esp, 00000010h
  loc_0047C920: 50                    push eax
  loc_0047C921: FF15A0114000          call [004011A0h] ; rtcIsNull
  loc_0047C927: 668985B4FEFFFF        mov var_14C, ax
  loc_0047C92E: 8D4DCC                lea ecx, var_34
  loc_0047C931: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047C937: 8D4DB4                lea ecx, var_4C
  loc_0047C93A: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047C940: 0FBF8DB4FEFFFF        movsx ecx, var_14C
  loc_0047C947: 85C9                  test ecx, ecx
  loc_0047C949: 742B                  jz 0047C976h
  loc_0047C94B: C745FC24000000        mov var_4, 00000024h
  loc_0047C952: 8B1594C04D00          mov edx, [004DC094h]
  loc_0047C958: 52                    push edx
  loc_0047C959: 68A8954100            push 004195A8h ; "Dt_ProxTurno = Null "
  loc_0047C95E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C964: 8BD0                  mov edx, eax
  loc_0047C966: B994C04D00            mov ecx, 004DC094h
  loc_0047C96B: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047C971: E917020000            jmp 0047CB8Dh
  loc_0047C976: C745FC28000000        mov var_4, 00000028h
  loc_0047C97D: 6A00                  push 00000000h
  loc_0047C97F: 6A00                  push 00000000h
  loc_0047C981: 8B4508                mov eax, arg_8
  loc_0047C984: 8B08                  mov ecx, [eax]
  loc_0047C986: 8B5508                mov edx, arg_8
  loc_0047C989: 52                    push edx
  loc_0047C98A: FF9188030000          call [ecx+00000388h]
  loc_0047C990: 50                    push eax
  loc_0047C991: 8D45CC                lea eax, var_34
  loc_0047C994: 50                    push eax
  loc_0047C995: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C99B: 50                    push eax
  loc_0047C99C: 8D4DB4                lea ecx, var_4C
  loc_0047C99F: 51                    push ecx
  loc_0047C9A0: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C9A6: 83C410                add esp, 00000010h
  loc_0047C9A9: 6A00                  push 00000000h
  loc_0047C9AB: 6A00                  push 00000000h
  loc_0047C9AD: 8B5508                mov edx, arg_8
  loc_0047C9B0: 8B02                  mov eax, [edx]
  loc_0047C9B2: 8B4D08                mov ecx, arg_8
  loc_0047C9B5: 51                    push ecx
  loc_0047C9B6: FF9084030000          call [eax+00000384h]
  loc_0047C9BC: 50                    push eax
  loc_0047C9BD: 8D55C8                lea edx, var_38
  loc_0047C9C0: 52                    push edx
  loc_0047C9C1: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047C9C7: 50                    push eax
  loc_0047C9C8: 8D8574FFFFFF          lea eax, var_8C
  loc_0047C9CE: 50                    push eax
  loc_0047C9CF: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C9D5: 83C410                add esp, 00000010h
  loc_0047C9D8: 8B0D94C04D00          mov ecx, [004DC094h]
  loc_0047C9DE: 51                    push ecx
  loc_0047C9DF: 68D8954100            push 004195D8h ; "Dt_ProxTurno = '"
  loc_0047C9E4: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0047C9EA: 89852CFFFFFF          mov var_D4, eax
  loc_0047C9F0: C78524FFFFFF08000000  mov var_DC, 00000008h
  loc_0047C9FA: C785FCFEFFFF00964100  mov var_104, 00419600h ; "dd/mm/yyyy"
  loc_0047CA04: C785F4FEFFFF08000000  mov var_10C, 00000008h
  loc_0047CA0E: 8D95F4FEFFFF          lea edx, var_10C
  loc_0047CA14: 8D4DA4                lea ecx, var_5C
  loc_0047CA17: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047CA1D: 6A01                  push 00000001h
  loc_0047CA1F: 6A01                  push 00000001h
  loc_0047CA21: 8D55A4                lea edx, var_5C
  loc_0047CA24: 52                    push edx
  loc_0047CA25: 8D45B4                lea eax, var_4C
  loc_0047CA28: 50                    push eax
  loc_0047CA29: 8D4D94                lea ecx, var_6C
  loc_0047CA2C: 51                    push ecx
  loc_0047CA2D: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047CA33: C785ECFEFFFF1C964100  mov var_114, 0041961Ch
  loc_0047CA3D: C785E4FEFFFF08000000  mov var_11C, 00000008h
  loc_0047CA47: C785DCFEFFFF24964100  mov var_124, 00419624h ; "hh:mm:ss"
  loc_0047CA51: C785D4FEFFFF08000000  mov var_12C, 00000008h
  loc_0047CA5B: 8D95D4FEFFFF          lea edx, var_12C
  loc_0047CA61: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0047CA67: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047CA6D: 6A01                  push 00000001h
  loc_0047CA6F: 6A01                  push 00000001h
  loc_0047CA71: 8D9564FFFFFF          lea edx, var_9C
  loc_0047CA77: 52                    push edx
  loc_0047CA78: 8D8574FFFFFF          lea eax, var_8C
  loc_0047CA7E: 50                    push eax
  loc_0047CA7F: 8D8D54FFFFFF          lea ecx, var_AC
  loc_0047CA85: 51                    push ecx
  loc_0047CA86: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0047CA8C: 8D5594                lea edx, var_6C
  loc_0047CA8F: 52                    push edx
  loc_0047CA90: 8D85E4FEFFFF          lea eax, var_11C
  loc_0047CA96: 50                    push eax
  loc_0047CA97: 8D4D84                lea ecx, var_7C
  loc_0047CA9A: 51                    push ecx
  loc_0047CA9B: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047CAA1: 50                    push eax
  loc_0047CAA2: 8D9554FFFFFF          lea edx, var_AC
  loc_0047CAA8: 52                    push edx
  loc_0047CAA9: 8D8544FFFFFF          lea eax, var_BC
  loc_0047CAAF: 50                    push eax
  loc_0047CAB0: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047CAB6: 50                    push eax
  loc_0047CAB7: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_0047CABD: 83EC08                sub esp, 00000008h
  loc_0047CAC0: DD1C24                fstp real8 ptr [esp]
  loc_0047CAC3: 8D8D34FFFFFF          lea ecx, var_CC
  loc_0047CAC9: 51                    push ecx
  loc_0047CACA: E821690000            call 004833F0h
  loc_0047CACF: C785CCFEFFFF3C964100  mov var_134, 0041963Ch ; "' "
  loc_0047CAD9: C785C4FEFFFF08000000  mov var_13C, 00000008h
  loc_0047CAE3: 8D9524FFFFFF          lea edx, var_DC
  loc_0047CAE9: 52                    push edx
  loc_0047CAEA: 8D8534FFFFFF          lea eax, var_CC
  loc_0047CAF0: 50                    push eax
  loc_0047CAF1: 8D8D14FFFFFF          lea ecx, var_EC
  loc_0047CAF7: 51                    push ecx
  loc_0047CAF8: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047CAFE: 50                    push eax
  loc_0047CAFF: 8D95C4FEFFFF          lea edx, var_13C
  loc_0047CB05: 52                    push edx
  loc_0047CB06: 8D8504FFFFFF          lea eax, var_FC
  loc_0047CB0C: 50                    push eax
  loc_0047CB0D: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0047CB13: 50                    push eax
  loc_0047CB14: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0047CB1A: 8BD0                  mov edx, eax
  loc_0047CB1C: B994C04D00            mov ecx, 004DC094h
  loc_0047CB21: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0047CB27: 8D4DC8                lea ecx, var_38
  loc_0047CB2A: 51                    push ecx
  loc_0047CB2B: 8D55CC                lea edx, var_34
  loc_0047CB2E: 52                    push edx
  loc_0047CB2F: 6A02                  push 00000002h
  loc_0047CB31: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047CB37: 83C40C                add esp, 0000000Ch
  loc_0047CB3A: 8D8504FFFFFF          lea eax, var_FC
  loc_0047CB40: 50                    push eax
  loc_0047CB41: 8D8D14FFFFFF          lea ecx, var_EC
  loc_0047CB47: 51                    push ecx
  loc_0047CB48: 8D9534FFFFFF          lea edx, var_CC
  loc_0047CB4E: 52                    push edx
  loc_0047CB4F: 8D8524FFFFFF          lea eax, var_DC
  loc_0047CB55: 50                    push eax
  loc_0047CB56: 8D8D44FFFFFF          lea ecx, var_BC
  loc_0047CB5C: 51                    push ecx
  loc_0047CB5D: 8D9554FFFFFF          lea edx, var_AC
  loc_0047CB63: 52                    push edx
  loc_0047CB64: 8D4584                lea eax, var_7C
  loc_0047CB67: 50                    push eax
  loc_0047CB68: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0047CB6E: 51                    push ecx
  loc_0047CB6F: 8D9574FFFFFF          lea edx, var_8C
  loc_0047CB75: 52                    push edx
  loc_0047CB76: 8D4594                lea eax, var_6C
  loc_0047CB79: 50                    push eax
  loc_0047CB7A: 8D4DA4                lea ecx, var_5C
  loc_0047CB7D: 51                    push ecx
  loc_0047CB7E: 8D55B4                lea edx, var_4C
  loc_0047CB81: 52                    push edx
  loc_0047CB82: 6A0C                  push 0000000Ch
  loc_0047CB84: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047CB8A: 83C434                add esp, 00000034h
  loc_0047CB8D: C745FC2C000000        mov var_4, 0000002Ch
  loc_0047CB94: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_0047CB9B: 751C                  jnz 0047CBB9h
  loc_0047CB9D: 68A8C04D00            push 004DC0A8h
  loc_0047CBA2: 6854964100            push 00419654h
  loc_0047CBA7: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047CBAD: C7858CFEFFFFA8C04D00  mov var_174, 004DC0A8h
  loc_0047CBB7: EB0A                  jmp 0047CBC3h
  loc_0047CBB9: C7858CFEFFFFA8C04D00  mov var_174, 004DC0A8h
  loc_0047CBC3: 8B858CFEFFFF          mov eax, var_174
  loc_0047CBC9: 8B08                  mov ecx, [eax]
  loc_0047CBCB: 898DB4FEFFFF          mov var_14C, ecx
  loc_0047CBD1: C745BC04000280        mov var_44, 80020004h
  loc_0047CBD8: C745B40A000000        mov var_4C, 0000000Ah
  loc_0047CBDF: 8D4DB4                lea ecx, var_4C
  loc_0047CBE2: FF1510134000          call [00401310h] ; __vbaFreeVarg
  loc_0047CBE8: 8D55CC                lea edx, var_34
  loc_0047CBEB: 52                    push edx
  loc_0047CBEC: 6AFF                  push FFFFFFFFh
  loc_0047CBEE: 8D45B4                lea eax, var_4C
  loc_0047CBF1: 50                    push eax
  loc_0047CBF2: 8B0D94C04D00          mov ecx, [004DC094h]
  loc_0047CBF8: 51                    push ecx
  loc_0047CBF9: 8B95B4FEFFFF          mov edx, var_14C
  loc_0047CBFF: 8B02                  mov eax, [edx]
  loc_0047CC01: 8B8DB4FEFFFF          mov ecx, var_14C
  loc_0047CC07: 51                    push ecx
  loc_0047CC08: FF5040                call [eax+00000040h]
loc_0047CC0B:   DBE2 fnclex
  loc_0047CC0D: 8985B0FEFFFF          mov var_150, eax
  loc_0047CC13: 83BDB0FEFFFF00        cmp var_150, 00000000h
  loc_0047CC1A: 7D23                  jge 0047CC3Fh
  loc_0047CC1C: 6A40                  push 00000040h
  loc_0047CC1E: 68448F4100            push 00418F44h
  loc_0047CC23: 8B95B4FEFFFF          mov edx, var_14C
  loc_0047CC29: 52                    push edx
  loc_0047CC2A: 8B85B0FEFFFF          mov eax, var_150
  loc_0047CC30: 50                    push eax
  loc_0047CC31: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CC37: 898588FEFFFF          mov var_178, eax
  loc_0047CC3D: EB0A                  jmp 0047CC49h
  loc_0047CC3F: C78588FEFFFF00000000  mov var_178, 00000000h
  loc_0047CC49: 8D4DCC                lea ecx, var_34
  loc_0047CC4C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047CC52: 8D4DB4                lea ecx, var_4C
  loc_0047CC55: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047CC5B: C745FC2E000000        mov var_4, 0000002Eh
  loc_0047CC62: FF1570124000          call [00401270h] ; rtcBeep
  loc_0047CC68: C745FC30000000        mov var_4, 00000030h
  loc_0047CC6F: FF1570124000          call [00401270h] ; rtcBeep
  loc_0047CC75: C745FC32000000        mov var_4, 00000032h
  loc_0047CC7C: C7458C04000280        mov var_74, 80020004h
  loc_0047CC83: C745840A000000        mov var_7C, 0000000Ah
  loc_0047CC8A: C7459C04000280        mov var_64, 80020004h
  loc_0047CC91: C745940A000000        mov var_6C, 0000000Ah
  loc_0047CC98: C785ECFEFFFFAC964100  mov var_114, 004196ACh ; "CONFIGURAÇÃO DA RODADA"
  loc_0047CCA2: C785E4FEFFFF08000000  mov var_11C, 00000008h
  loc_0047CCAC: 8D95E4FEFFFF          lea edx, var_11C
  loc_0047CCB2: 8D4DA4                lea ecx, var_5C
  loc_0047CCB5: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047CCBB: C785FCFEFFFF74964100  mov var_104, 00419674h ; "Configuração atualizada !"
  loc_0047CCC5: C785F4FEFFFF08000000  mov var_10C, 00000008h
  loc_0047CCCF: 8D95F4FEFFFF          lea edx, var_10C
  loc_0047CCD5: 8D4DB4                lea ecx, var_4C
  loc_0047CCD8: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047CCDE: 8D4D84                lea ecx, var_7C
  loc_0047CCE1: 51                    push ecx
  loc_0047CCE2: 8D5594                lea edx, var_6C
  loc_0047CCE5: 52                    push edx
  loc_0047CCE6: 8D45A4                lea eax, var_5C
  loc_0047CCE9: 50                    push eax
  loc_0047CCEA: 6A40                  push 00000040h
  loc_0047CCEC: 8D4DB4                lea ecx, var_4C
  loc_0047CCEF: 51                    push ecx
  loc_0047CCF0: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_0047CCF6: 8D5584                lea edx, var_7C
  loc_0047CCF9: 52                    push edx
  loc_0047CCFA: 8D4594                lea eax, var_6C
  loc_0047CCFD: 50                    push eax
  loc_0047CCFE: 8D4DA4                lea ecx, var_5C
  loc_0047CD01: 51                    push ecx
  loc_0047CD02: 8D55B4                lea edx, var_4C
  loc_0047CD05: 52                    push edx
  loc_0047CD06: 6A04                  push 00000004h
  loc_0047CD08: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047CD0E: 83C414                add esp, 00000014h
  loc_0047CD11: C745FC34000000        mov var_4, 00000034h
  loc_0047CD18: 833DFCC04D0000        cmp [004DC0FCh], 00000000h
  loc_0047CD1F: 751C                  jnz 0047CD3Dh
  loc_0047CD21: 68FCC04D00            push 004DC0FCh
  loc_0047CD26: 68B0514100            push 004151B0h
  loc_0047CD2B: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047CD31: C78584FEFFFFFCC04D00  mov var_17C, 004DC0FCh
  loc_0047CD3B: EB0A                  jmp 0047CD47h
  loc_0047CD3D: C78584FEFFFFFCC04D00  mov var_17C, 004DC0FCh
  loc_0047CD47: 8B8584FEFFFF          mov eax, var_17C
  loc_0047CD4D: 8B08                  mov ecx, [eax]
  loc_0047CD4F: 898DB4FEFFFF          mov var_14C, ecx
  loc_0047CD55: 8D95C0FEFFFF          lea edx, var_140
  loc_0047CD5B: 52                    push edx
  loc_0047CD5C: 8B85B4FEFFFF          mov eax, var_14C
  loc_0047CD62: 8B08                  mov ecx, [eax]
  loc_0047CD64: 8B95B4FEFFFF          mov edx, var_14C
  loc_0047CD6A: 52                    push edx
  loc_0047CD6B: FF9100070000          call [ecx+00000700h]
loc_0047CD71:   DBE2 fnclex
  loc_0047CD73: 8985B0FEFFFF          mov var_150, eax
  loc_0047CD79: 83BDB0FEFFFF00        cmp var_150, 00000000h
  loc_0047CD80: 7D26                  jge 0047CDA8h
  loc_0047CD82: 6800070000            push 00000700h
  loc_0047CD87: 680C974100            push 0041970Ch ; "絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_0047CD8C: 8B85B4FEFFFF          mov eax, var_14C
  loc_0047CD92: 50                    push eax
  loc_0047CD93: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0047CD99: 51                    push ecx
  loc_0047CD9A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CDA0: 898580FEFFFF          mov var_180, eax
  loc_0047CDA6: EB0A                  jmp 0047CDB2h
  loc_0047CDA8: C78580FEFFFF00000000  mov var_180, 00000000h
  loc_0047CDB2: 833DFCC04D0000        cmp [004DC0FCh], 00000000h
  loc_0047CDB9: 751C                  jnz 0047CDD7h
  loc_0047CDBB: 68FCC04D00            push 004DC0FCh
  loc_0047CDC0: 68B0514100            push 004151B0h
  loc_0047CDC5: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047CDCB: C7857CFEFFFFFCC04D00  mov var_184, 004DC0FCh
  loc_0047CDD5: EB0A                  jmp 0047CDE1h
  loc_0047CDD7: C7857CFEFFFFFCC04D00  mov var_184, 004DC0FCh
  loc_0047CDE1: 8B957CFEFFFF          mov edx, var_184
  loc_0047CDE7: 8B02                  mov eax, [edx]
  loc_0047CDE9: 8985ACFEFFFF          mov var_154, eax
  loc_0047CDEF: 8D8DBCFEFFFF          lea ecx, var_144
  loc_0047CDF5: 51                    push ecx
  loc_0047CDF6: 8B95ACFEFFFF          mov edx, var_154
  loc_0047CDFC: 8B02                  mov eax, [edx]
  loc_0047CDFE: 8B8DACFEFFFF          mov ecx, var_154
  loc_0047CE04: 51                    push ecx
  loc_0047CE05: FF9008070000          call [eax+00000708h]
loc_0047CE0B:   DBE2 fnclex
  loc_0047CE0D: 8985A8FEFFFF          mov var_158, eax
  loc_0047CE13: 83BDA8FEFFFF00        cmp var_158, 00000000h
  loc_0047CE1A: 7D26                  jge 0047CE42h
  loc_0047CE1C: 6808070000            push 00000708h
  loc_0047CE21: 680C974100            push 0041970Ch ; "絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_0047CE26: 8B95ACFEFFFF          mov edx, var_154
  loc_0047CE2C: 52                    push edx
  loc_0047CE2D: 8B85A8FEFFFF          mov eax, var_158
  loc_0047CE33: 50                    push eax
  loc_0047CE34: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CE3A: 898578FEFFFF          mov var_188, eax
  loc_0047CE40: EB0A                  jmp 0047CE4Ch
  loc_0047CE42: C78578FEFFFF00000000  mov var_188, 00000000h
  loc_0047CE4C: 0FBF8DC0FEFFFF        movsx ecx, var_140
  loc_0047CE53: F7D9                  neg ecx
  loc_0047CE55: 1BC9                  sbb ecx, ecx
  loc_0047CE57: 41                    inc ecx
  loc_0047CE58: 0FBF95BCFEFFFF        movsx edx, var_144
  loc_0047CE5F: F7DA                  neg edx
  loc_0047CE61: 1BD2                  sbb edx, edx
  loc_0047CE63: F7DA                  neg edx
  loc_0047CE65: 0BCA                  or ecx, edx
  loc_0047CE67: 85C9                  test ecx, ecx
  loc_0047CE69: 0F8559010000          jnz 0047CFC8h
  loc_0047CE6F: C745FC36000000        mov var_4, 00000036h
  loc_0047CE76: C7458C04000280        mov var_74, 80020004h
  loc_0047CE7D: C745840A000000        mov var_7C, 0000000Ah
  loc_0047CE84: C7459C04000280        mov var_64, 80020004h
  loc_0047CE8B: C745940A000000        mov var_6C, 0000000Ah
  loc_0047CE92: C785ECFEFFFF089C4100  mov var_114, 00419C08h ; "Alterar Configuração da Rodada"
  loc_0047CE9C: C785E4FEFFFF08000000  mov var_11C, 00000008h
  loc_0047CEA6: 8D95E4FEFFFF          lea edx, var_11C
  loc_0047CEAC: 8D4DA4                lea ecx, var_5C
  loc_0047CEAF: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047CEB5: C785FCFEFFFF989B4100  mov var_104, 00419B98h ; "Alterar Configuração para a Rodada que está em Venda"
  loc_0047CEBF: C785F4FEFFFF08000000  mov var_10C, 00000008h
  loc_0047CEC9: 8D95F4FEFFFF          lea edx, var_10C
  loc_0047CECF: 8D4DB4                lea ecx, var_4C
  loc_0047CED2: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0047CED8: 8D4584                lea eax, var_7C
  loc_0047CEDB: 50                    push eax
  loc_0047CEDC: 8D4D94                lea ecx, var_6C
  loc_0047CEDF: 51                    push ecx
  loc_0047CEE0: 8D55A4                lea edx, var_5C
  loc_0047CEE3: 52                    push edx
  loc_0047CEE4: 6824010000            push 00000124h
  loc_0047CEE9: 8D45B4                lea eax, var_4C
  loc_0047CEEC: 50                    push eax
  loc_0047CEED: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_0047CEF3: 33C9                  xor ecx, ecx
  loc_0047CEF5: 83F806                cmp eax, 00000006h
  loc_0047CEF8: 0F94C1                setz cl
  loc_0047CEFB: F7D9                  neg ecx
  loc_0047CEFD: 66898DB4FEFFFF        mov var_14C, cx
  loc_0047CF04: 8D5584                lea edx, var_7C
  loc_0047CF07: 52                    push edx
  loc_0047CF08: 8D4594                lea eax, var_6C
  loc_0047CF0B: 50                    push eax
  loc_0047CF0C: 8D4DA4                lea ecx, var_5C
  loc_0047CF0F: 51                    push ecx
  loc_0047CF10: 8D55B4                lea edx, var_4C
  loc_0047CF13: 52                    push edx
  loc_0047CF14: 6A04                  push 00000004h
  loc_0047CF16: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047CF1C: 83C414                add esp, 00000014h
  loc_0047CF1F: 0FBF85B4FEFFFF        movsx eax, var_14C
  loc_0047CF26: 85C0                  test eax, eax
  loc_0047CF28: 0F849A000000          jz 0047CFC8h
  loc_0047CF2E: C745FC38000000        mov var_4, 00000038h
  loc_0047CF35: 833DFCC04D0000        cmp [004DC0FCh], 00000000h
  loc_0047CF3C: 751C                  jnz 0047CF5Ah
  loc_0047CF3E: 68FCC04D00            push 004DC0FCh
  loc_0047CF43: 68B0514100            push 004151B0h
  loc_0047CF48: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047CF4E: C78574FEFFFFFCC04D00  mov var_18C, 004DC0FCh
  loc_0047CF58: EB0A                  jmp 0047CF64h
  loc_0047CF5A: C78574FEFFFFFCC04D00  mov var_18C, 004DC0FCh
  loc_0047CF64: 8B8D74FEFFFF          mov ecx, var_18C
  loc_0047CF6A: 8B11                  mov edx, [ecx]
  loc_0047CF6C: 8995B4FEFFFF          mov var_14C, edx
  loc_0047CF72: 8B85B4FEFFFF          mov eax, var_14C
  loc_0047CF78: 8B08                  mov ecx, [eax]
  loc_0047CF7A: 8B95B4FEFFFF          mov edx, var_14C
  loc_0047CF80: 52                    push edx
  loc_0047CF81: FF9114070000          call [ecx+00000714h]
loc_0047CF87:   DBE2 fnclex
  loc_0047CF89: 8985B0FEFFFF          mov var_150, eax
  loc_0047CF8F: 83BDB0FEFFFF00        cmp var_150, 00000000h
  loc_0047CF96: 7D26                  jge 0047CFBEh
  loc_0047CF98: 6814070000            push 00000714h
  loc_0047CF9D: 680C974100            push 0041970Ch ; "絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_0047CFA2: 8B85B4FEFFFF          mov eax, var_14C
  loc_0047CFA8: 50                    push eax
  loc_0047CFA9: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0047CFAF: 51                    push ecx
  loc_0047CFB0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CFB6: 898570FEFFFF          mov var_190, eax
  loc_0047CFBC: EB0A                  jmp 0047CFC8h
  loc_0047CFBE: C78570FEFFFF00000000  mov var_190, 00000000h
  loc_0047CFC8: C745FC3E000000        mov var_4, 0000003Eh
  loc_0047CFCF: 66C785C0FEFFFFFFFF    mov var_140, FFFFFFh
  loc_0047CFD8: 8D95C0FEFFFF          lea edx, var_140
  loc_0047CFDE: 52                    push edx
  loc_0047CFDF: 8B4508                mov eax, arg_8
  loc_0047CFE2: 8B08                  mov ecx, [eax]
  loc_0047CFE4: 8B5508                mov edx, arg_8
  loc_0047CFE7: 52                    push edx
  loc_0047CFE8: FF9108070000          call [ecx+00000708h]
  loc_0047CFEE: C745FC40000000        mov var_4, 00000040h
  loc_0047CFF5: C785FCFEFFFFFFFFFFFF  mov var_104, FFFFFFFFh
  loc_0047CFFF: C785F4FEFFFF0B000000  mov var_10C, 0000000Bh
  loc_0047D009: B810000000            mov eax, 00000010h
  loc_0047D00E: E87DF6F8FF            call 0040C690h ; __vbaChkstk
  loc_0047D013: 8BC4                  mov eax, esp
  loc_0047D015: 8B8DF4FEFFFF          mov ecx, var_10C
  loc_0047D01B: 8908                  mov [eax], ecx
  loc_0047D01D: 8B95F8FEFFFF          mov edx, var_108
  loc_0047D023: 895004                mov [eax+00000004h], edx
  loc_0047D026: 8B8DFCFEFFFF          mov ecx, var_104
  loc_0047D02C: 894808                mov [eax+00000008h], ecx
  loc_0047D02F: 8B9500FFFFFF          mov edx, var_100
  loc_0047D035: 89500C                mov [eax+0000000Ch], edx
  loc_0047D038: 680D000180            push 8001000Dh
  loc_0047D03D: 8B4508                mov eax, arg_8
  loc_0047D040: 8B08                  mov ecx, [eax]
  loc_0047D042: 8B5508                mov edx, arg_8
  loc_0047D045: 52                    push edx
  loc_0047D046: FF916C030000          call [ecx+0000036Ch]
  loc_0047D04C: 50                    push eax
  loc_0047D04D: 8D45CC                lea eax, var_34
  loc_0047D050: 50                    push eax
  loc_0047D051: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D057: 50                    push eax
  loc_0047D058: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047D05E: 8D4DCC                lea ecx, var_34
  loc_0047D061: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047D067: C745FC42000000        mov var_4, 00000042h
  loc_0047D06E: C785FCFEFFFFFFFFFFFF  mov var_104, FFFFFFFFh
  loc_0047D078: C785F4FEFFFF0B000000  mov var_10C, 0000000Bh
  loc_0047D082: B810000000            mov eax, 00000010h
  loc_0047D087: E804F6F8FF            call 0040C690h ; __vbaChkstk
  loc_0047D08C: 8BCC                  mov ecx, esp
  loc_0047D08E: 8B95F4FEFFFF          mov edx, var_10C
  loc_0047D094: 8911                  mov [ecx], edx
  loc_0047D096: 8B85F8FEFFFF          mov eax, var_108
  loc_0047D09C: 894104                mov [ecx+00000004h], eax
  loc_0047D09F: 8B95FCFEFFFF          mov edx, var_104
  loc_0047D0A5: 895108                mov [ecx+00000008h], edx
  loc_0047D0A8: 8B8500FFFFFF          mov eax, var_100
  loc_0047D0AE: 89410C                mov [ecx+0000000Ch], eax
  loc_0047D0B1: 680D000180            push 8001000Dh
  loc_0047D0B6: 8B4D08                mov ecx, arg_8
  loc_0047D0B9: 8B11                  mov edx, [ecx]
  loc_0047D0BB: 8B4508                mov eax, arg_8
  loc_0047D0BE: 50                    push eax
  loc_0047D0BF: FF9268030000          call [edx+00000368h]
  loc_0047D0C5: 50                    push eax
  loc_0047D0C6: 8D4DCC                lea ecx, var_34
  loc_0047D0C9: 51                    push ecx
  loc_0047D0CA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D0D0: 50                    push eax
  loc_0047D0D1: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047D0D7: 8D4DCC                lea ecx, var_34
  loc_0047D0DA: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047D0E0: C745FC44000000        mov var_4, 00000044h
  loc_0047D0E7: 6A00                  push 00000000h
  loc_0047D0E9: 6800100180            push 80011000h
  loc_0047D0EE: 8B5508                mov edx, arg_8
  loc_0047D0F1: 8B02                  mov eax, [edx]
  loc_0047D0F3: 8B4D08                mov ecx, arg_8
  loc_0047D0F6: 51                    push ecx
  loc_0047D0F7: FF9068030000          call [eax+00000368h]
  loc_0047D0FD: 50                    push eax
  loc_0047D0FE: 8D55CC                lea edx, var_34
  loc_0047D101: 52                    push edx
  loc_0047D102: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D108: 50                    push eax
  loc_0047D109: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_0047D10F: 83C40C                add esp, 0000000Ch
  loc_0047D112: 8D4DCC                lea ecx, var_34
  loc_0047D115: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047D11B: E9FD010000            jmp 0047D31Dh
  loc_0047D120: C745FC47000000        mov var_4, 00000047h
  loc_0047D127: BA48934100            mov edx, 00419348h ; "cmdAtualizar_Click"
  loc_0047D12C: 8D4DD8                lea ecx, var_28
  loc_0047D12F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047D135: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047D13A: 8D4DDC                lea ecx, var_24
  loc_0047D13D: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047D143: 8D45D8                lea eax, var_28
  loc_0047D146: 50                    push eax
  loc_0047D147: 8D4DDC                lea ecx, var_24
  loc_0047D14A: 51                    push ecx
  loc_0047D14B: E880B80500            call 004D89D0h
  loc_0047D150: 8985A4FEFFFF          mov var_15C, eax
  loc_0047D156: 8D55D8                lea edx, var_28
  loc_0047D159: 52                    push edx
  loc_0047D15A: 8D45DC                lea eax, var_24
  loc_0047D15D: 50                    push eax
  loc_0047D15E: 6A02                  push 00000002h
  loc_0047D160: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047D166: 83C40C                add esp, 0000000Ch
  loc_0047D169: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0047D16F: 898D6CFEFFFF          mov var_194, ecx
  loc_0047D175: 83BD6CFEFFFF03        cmp var_194, 00000003h
  loc_0047D17C: 7424                  jz 0047D1A2h
  loc_0047D17E: 83BD6CFEFFFF04        cmp var_194, 00000004h
  loc_0047D185: 0F8472010000          jz 0047D2FDh
  loc_0047D18B: 83BD6CFEFFFF05        cmp var_194, 00000005h
  loc_0047D192: 0F8476010000          jz 0047D30Eh
  loc_0047D198: E980010000            jmp 0047D31Dh
  loc_0047D19D: E97B010000            jmp 0047D31Dh
  loc_0047D1A2: C745FC49000000        mov var_4, 00000049h
  loc_0047D1A9: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047D1AF: 50                    push eax
  loc_0047D1B0: 8D55C8                lea edx, var_38
  loc_0047D1B3: 52                    push edx
  loc_0047D1B4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D1BA: 8985ACFEFFFF          mov var_154, eax
  loc_0047D1C0: C7458C04000280        mov var_74, 80020004h
  loc_0047D1C7: C745840A000000        mov var_7C, 0000000Ah
  loc_0047D1CE: C7459C04000280        mov var_64, 80020004h
  loc_0047D1D5: C745940A000000        mov var_6C, 0000000Ah
  loc_0047D1DC: C745AC04000280        mov var_54, 80020004h
  loc_0047D1E3: C745A40A000000        mov var_5C, 0000000Ah
  loc_0047D1EA: C745BC04000280        mov var_44, 80020004h
  loc_0047D1F1: C745B40A000000        mov var_4C, 0000000Ah
  loc_0047D1F8: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047D1FE: 50                    push eax
  loc_0047D1FF: 8D45CC                lea eax, var_34
  loc_0047D202: 50                    push eax
  loc_0047D203: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D209: 8985B4FEFFFF          mov var_14C, eax
  loc_0047D20F: 8D8DB8FEFFFF          lea ecx, var_148
  loc_0047D215: 51                    push ecx
  loc_0047D216: 8B95B4FEFFFF          mov edx, var_14C
  loc_0047D21C: 8B02                  mov eax, [edx]
  loc_0047D21E: 8B8DB4FEFFFF          mov ecx, var_14C
  loc_0047D224: 51                    push ecx
  loc_0047D225: FF501C                call [eax+0000001Ch]
loc_0047D228:   DBE2 fnclex
  loc_0047D22A: 8985B0FEFFFF          mov var_150, eax
  loc_0047D230: 83BDB0FEFFFF00        cmp var_150, 00000000h
  loc_0047D237: 7D23                  jge 0047D25Ch
  loc_0047D239: 6A1C                  push 0000001Ch
  loc_0047D23B: 68D4884100            push 004188D4h
  loc_0047D240: 8B95B4FEFFFF          mov edx, var_14C
  loc_0047D246: 52                    push edx
  loc_0047D247: 8B85B0FEFFFF          mov eax, var_150
  loc_0047D24D: 50                    push eax
  loc_0047D24E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D254: 898568FEFFFF          mov var_198, eax
  loc_0047D25A: EB0A                  jmp 0047D266h
  loc_0047D25C: C78568FEFFFF00000000  mov var_198, 00000000h
  loc_0047D266: 8D4D84                lea ecx, var_7C
  loc_0047D269: 51                    push ecx
  loc_0047D26A: 8D5594                lea edx, var_6C
  loc_0047D26D: 52                    push edx
  loc_0047D26E: 8D45A4                lea eax, var_5C
  loc_0047D271: 50                    push eax
  loc_0047D272: 8D4DB4                lea ecx, var_4C
  loc_0047D275: 51                    push ecx
  loc_0047D276: 8B95B8FEFFFF          mov edx, var_148
  loc_0047D27C: 52                    push edx
  loc_0047D27D: 8B85ACFEFFFF          mov eax, var_154
  loc_0047D283: 8B08                  mov ecx, [eax]
  loc_0047D285: 8B95ACFEFFFF          mov edx, var_154
  loc_0047D28B: 52                    push edx
  loc_0047D28C: FF5144                call [ecx+00000044h]
loc_0047D28F:   DBE2 fnclex
  loc_0047D291: 8985A8FEFFFF          mov var_158, eax
  loc_0047D297: 83BDA8FEFFFF00        cmp var_158, 00000000h
  loc_0047D29E: 7D23                  jge 0047D2C3h
  loc_0047D2A0: 6A44                  push 00000044h
  loc_0047D2A2: 68D4884100            push 004188D4h
  loc_0047D2A7: 8B85ACFEFFFF          mov eax, var_154
  loc_0047D2AD: 50                    push eax
  loc_0047D2AE: 8B8DA8FEFFFF          mov ecx, var_158
  loc_0047D2B4: 51                    push ecx
  loc_0047D2B5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D2BB: 898564FEFFFF          mov var_19C, eax
  loc_0047D2C1: EB0A                  jmp 0047D2CDh
  loc_0047D2C3: C78564FEFFFF00000000  mov var_19C, 00000000h
  loc_0047D2CD: 8D55C8                lea edx, var_38
  loc_0047D2D0: 52                    push edx
  loc_0047D2D1: 8D45CC                lea eax, var_34
  loc_0047D2D4: 50                    push eax
  loc_0047D2D5: 6A02                  push 00000002h
  loc_0047D2D7: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047D2DD: 83C40C                add esp, 0000000Ch
  loc_0047D2E0: 8D4D84                lea ecx, var_7C
  loc_0047D2E3: 51                    push ecx
  loc_0047D2E4: 8D5594                lea edx, var_6C
  loc_0047D2E7: 52                    push edx
  loc_0047D2E8: 8D45A4                lea eax, var_5C
  loc_0047D2EB: 50                    push eax
  loc_0047D2EC: 8D4DB4                lea ecx, var_4C
  loc_0047D2EF: 51                    push ecx
  loc_0047D2F0: 6A04                  push 00000004h
  loc_0047D2F2: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047D2F8: 83C414                add esp, 00000014h
  loc_0047D2FB: EB20                  jmp 0047D31Dh
  loc_0047D2FD: C745FC4B000000        mov var_4, 0000004Bh
  loc_0047D304: 6AFE                  push FFFFFFFEh
  loc_0047D306: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047D30C: EB0F                  jmp 0047D31Dh
  loc_0047D30E: C745FC4D000000        mov var_4, 0000004Dh
  loc_0047D315: 6AFF                  push FFFFFFFFh
  loc_0047D317: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047D31D: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047D323: 9B                    fwait
  loc_0047D324: 68B5D34700            push 0047D3B5h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0047D329: E986000000            jmp 0047D3B4h
  loc_0047D32E: 8D55D0                lea edx, var_30
  loc_0047D331: 52                    push edx
  loc_0047D332: 8D45D4                lea eax, var_2C
  loc_0047D335: 50                    push eax
  loc_0047D336: 8D4DD8                lea ecx, var_28
  loc_0047D339: 51                    push ecx
  loc_0047D33A: 8D55DC                lea edx, var_24
  loc_0047D33D: 52                    push edx
  loc_0047D33E: 6A04                  push 00000004h
  loc_0047D340: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047D346: 83C414                add esp, 00000014h
  loc_0047D349: 8D45C4                lea eax, var_3C
  loc_0047D34C: 50                    push eax
  loc_0047D34D: 8D4DC8                lea ecx, var_38
  loc_0047D350: 51                    push ecx
  loc_0047D351: 8D55CC                lea edx, var_34
  loc_0047D354: 52                    push edx
  loc_0047D355: 6A03                  push 00000003h
  loc_0047D357: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047D35D: 83C410                add esp, 00000010h
  loc_0047D360: 8D8504FFFFFF          lea eax, var_FC
  loc_0047D366: 50                    push eax
  loc_0047D367: 8D8D14FFFFFF          lea ecx, var_EC
  loc_0047D36D: 51                    push ecx
  loc_0047D36E: 8D9524FFFFFF          lea edx, var_DC
  loc_0047D374: 52                    push edx
  loc_0047D375: 8D8534FFFFFF          lea eax, var_CC
  loc_0047D37B: 50                    push eax
  loc_0047D37C: 8D8D44FFFFFF          lea ecx, var_BC
  loc_0047D382: 51                    push ecx
  loc_0047D383: 8D9554FFFFFF          lea edx, var_AC
  loc_0047D389: 52                    push edx
  loc_0047D38A: 8D8564FFFFFF          lea eax, var_9C
  loc_0047D390: 50                    push eax
  loc_0047D391: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0047D397: 51                    push ecx
  loc_0047D398: 8D5584                lea edx, var_7C
  loc_0047D39B: 52                    push edx
  loc_0047D39C: 8D4594                lea eax, var_6C
  loc_0047D39F: 50                    push eax
  loc_0047D3A0: 8D4DA4                lea ecx, var_5C
  loc_0047D3A3: 51                    push ecx
  loc_0047D3A4: 8D55B4                lea edx, var_4C
  loc_0047D3A7: 52                    push edx
  loc_0047D3A8: 6A0C                  push 0000000Ch
  loc_0047D3AA: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047D3B0: 83C434                add esp, 00000034h
loc_0047D3B3:   C3 ret
loc_0047D3B4:   C3 ret
  loc_0047D3B5: 8B4508                mov eax, arg_8
  loc_0047D3B8: 8B08                  mov ecx, [eax]
  loc_0047D3BA: 8B5508                mov edx, arg_8
  loc_0047D3BD: 52                    push edx
  loc_0047D3BE: FF5108                call [ecx+00000008h]
  loc_0047D3C1: 8B45F0                mov eax, var_10
  loc_0047D3C4: 8B4DE0                mov ecx, var_20
  loc_0047D3C7: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047D3CE: 5F                    pop edi
  loc_0047D3CF: 5E                    pop esi
  loc_0047D3D0: 5B                    pop ebx
  loc_0047D3D1: 8BE5                  mov esp, ebp
  loc_0047D3D3: 5D                    pop ebp
  loc_0047D3D4: C20400                retn 0004h
End Sub

Private Sub cmdFechar_UnknownEvent_9() '47D3E0
  loc_0047D3E0: 55                    push ebp
  loc_0047D3E1: 8BEC                  mov ebp, esp
  loc_0047D3E3: 83EC18                sub esp, 00000018h
  loc_0047D3E6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047D3EB: 64A100000000          mov eax, fs:[00000000h]
  loc_0047D3F1: 50                    push eax
  loc_0047D3F2: 64892500000000        mov fs:[00000000h], esp
  loc_0047D3F9: B8D0000000            mov eax, 000000D0h
  loc_0047D3FE: E88DF2F8FF            call 0040C690h ; __vbaChkstk
  loc_0047D403: 53                    push ebx
  loc_0047D404: 56                    push esi
  loc_0047D405: 57                    push edi
  loc_0047D406: 8965E8                mov var_18, esp
  loc_0047D409: C745EC88194000        mov var_14, 00401988h
  loc_0047D410: 8B4508                mov eax, arg_8
  loc_0047D413: 83E001                and eax, 00000001h
  loc_0047D416: 8945F0                mov var_10, eax
  loc_0047D419: 8B4D08                mov ecx, arg_8
  loc_0047D41C: 83E1FE                and ecx, FFFFFFFEh
  loc_0047D41F: 894D08                mov arg_8, ecx
  loc_0047D422: C745F400000000        mov var_C, 00000000h
  loc_0047D429: 8B5508                mov edx, arg_8
  loc_0047D42C: 8B02                  mov eax, [edx]
  loc_0047D42E: 8B4D08                mov ecx, arg_8
  loc_0047D431: 51                    push ecx
  loc_0047D432: FF5004                call [eax+00000004h]
  loc_0047D435: C745FC01000000        mov var_4, 00000001h
  loc_0047D43C: C745FC02000000        mov var_4, 00000002h
  loc_0047D443: 6A01                  push 00000001h
  loc_0047D445: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047D44B: C745FC04000000        mov var_4, 00000004h
  loc_0047D452: 833D20CB4D0000        cmp [004DCB20h], 00000000h
  loc_0047D459: 751C                  jnz 0047D477h
  loc_0047D45B: 6820CB4D00            push 004DCB20h
  loc_0047D460: 688C9C4100            push 00419C8Ch
  loc_0047D465: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0047D46B: C78520FFFFFF20CB4D00  mov var_E0, 004DCB20h
  loc_0047D475: EB0A                  jmp 0047D481h
  loc_0047D477: C78520FFFFFF20CB4D00  mov var_E0, 004DCB20h
  loc_0047D481: 8B9520FFFFFF          mov edx, var_E0
  loc_0047D487: 8B02                  mov eax, [edx]
  loc_0047D489: 898548FFFFFF          mov var_B8, eax
  loc_0047D48F: 8B4D08                mov ecx, arg_8
  loc_0047D492: 51                    push ecx
  loc_0047D493: 8D55D4                lea edx, var_2C
  loc_0047D496: 52                    push edx
  loc_0047D497: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0047D49D: 50                    push eax
  loc_0047D49E: 8B8548FFFFFF          mov eax, var_B8
  loc_0047D4A4: 8B08                  mov ecx, [eax]
  loc_0047D4A6: 8B9548FFFFFF          mov edx, var_B8
  loc_0047D4AC: 52                    push edx
  loc_0047D4AD: FF5110                call [ecx+00000010h]
loc_0047D4B0:   DBE2 fnclex
  loc_0047D4B2: 898544FFFFFF          mov var_BC, eax
  loc_0047D4B8: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047D4BF: 7D23                  jge 0047D4E4h
  loc_0047D4C1: 6A10                  push 00000010h
  loc_0047D4C3: 687C9C4100            push 00419C7Ch
  loc_0047D4C8: 8B8548FFFFFF          mov eax, var_B8
  loc_0047D4CE: 50                    push eax
  loc_0047D4CF: 8B8D44FFFFFF          mov ecx, var_BC
  loc_0047D4D5: 51                    push ecx
  loc_0047D4D6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D4DC: 89851CFFFFFF          mov var_E4, eax
  loc_0047D4E2: EB0A                  jmp 0047D4EEh
  loc_0047D4E4: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0047D4EE: 8D4DD4                lea ecx, var_2C
  loc_0047D4F1: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047D4F7: E9FD010000            jmp 0047D6F9h
  loc_0047D4FC: C745FC07000000        mov var_4, 00000007h
  loc_0047D503: BA4C9C4100            mov edx, 00419C4Ch ; "cmdFechar_Click"
  loc_0047D508: 8D4DD8                lea ecx, var_28
  loc_0047D50B: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047D511: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047D516: 8D4DDC                lea ecx, var_24
  loc_0047D519: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047D51F: 8D55D8                lea edx, var_28
  loc_0047D522: 52                    push edx
  loc_0047D523: 8D45DC                lea eax, var_24
  loc_0047D526: 50                    push eax
  loc_0047D527: E8A4B40500            call 004D89D0h
  loc_0047D52C: 898538FFFFFF          mov var_C8, eax
  loc_0047D532: 8D4DD8                lea ecx, var_28
  loc_0047D535: 51                    push ecx
  loc_0047D536: 8D55DC                lea edx, var_24
  loc_0047D539: 52                    push edx
  loc_0047D53A: 6A02                  push 00000002h
  loc_0047D53C: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047D542: 83C40C                add esp, 0000000Ch
  loc_0047D545: 8B8538FFFFFF          mov eax, var_C8
  loc_0047D54B: 898518FFFFFF          mov var_E8, eax
  loc_0047D551: 83BD18FFFFFF03        cmp var_E8, 00000003h
  loc_0047D558: 7424                  jz 0047D57Eh
  loc_0047D55A: 83BD18FFFFFF04        cmp var_E8, 00000004h
  loc_0047D561: 0F8472010000          jz 0047D6D9h
  loc_0047D567: 83BD18FFFFFF05        cmp var_E8, 00000005h
  loc_0047D56E: 0F8476010000          jz 0047D6EAh
  loc_0047D574: E980010000            jmp 0047D6F9h
  loc_0047D579: E97B010000            jmp 0047D6F9h
  loc_0047D57E: C745FC09000000        mov var_4, 00000009h
  loc_0047D585: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047D58B: 50                    push eax
  loc_0047D58C: 8D4DD0                lea ecx, var_30
  loc_0047D58F: 51                    push ecx
  loc_0047D590: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D596: 898540FFFFFF          mov var_C0, eax
  loc_0047D59C: C7459804000280        mov var_68, 80020004h
  loc_0047D5A3: C745900A000000        mov var_70, 0000000Ah
  loc_0047D5AA: C745A804000280        mov var_58, 80020004h
  loc_0047D5B1: C745A00A000000        mov var_60, 0000000Ah
  loc_0047D5B8: C745B804000280        mov var_48, 80020004h
  loc_0047D5BF: C745B00A000000        mov var_50, 0000000Ah
  loc_0047D5C6: C745C804000280        mov var_38, 80020004h
  loc_0047D5CD: C745C00A000000        mov var_40, 0000000Ah
  loc_0047D5D4: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047D5DA: 50                    push eax
  loc_0047D5DB: 8D55D4                lea edx, var_2C
  loc_0047D5DE: 52                    push edx
  loc_0047D5DF: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047D5E5: 898548FFFFFF          mov var_B8, eax
  loc_0047D5EB: 8D854CFFFFFF          lea eax, var_B4
  loc_0047D5F1: 50                    push eax
  loc_0047D5F2: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047D5F8: 8B11                  mov edx, [ecx]
  loc_0047D5FA: 8B8548FFFFFF          mov eax, var_B8
  loc_0047D600: 50                    push eax
  loc_0047D601: FF521C                call [edx+0000001Ch]
loc_0047D604:   DBE2 fnclex
  loc_0047D606: 898544FFFFFF          mov var_BC, eax
  loc_0047D60C: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047D613: 7D23                  jge 0047D638h
  loc_0047D615: 6A1C                  push 0000001Ch
  loc_0047D617: 68D4884100            push 004188D4h
  loc_0047D61C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047D622: 51                    push ecx
  loc_0047D623: 8B9544FFFFFF          mov edx, var_BC
  loc_0047D629: 52                    push edx
  loc_0047D62A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D630: 898514FFFFFF          mov var_EC, eax
  loc_0047D636: EB0A                  jmp 0047D642h
  loc_0047D638: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0047D642: 8D4590                lea eax, var_70
  loc_0047D645: 50                    push eax
  loc_0047D646: 8D4DA0                lea ecx, var_60
  loc_0047D649: 51                    push ecx
  loc_0047D64A: 8D55B0                lea edx, var_50
  loc_0047D64D: 52                    push edx
  loc_0047D64E: 8D45C0                lea eax, var_40
  loc_0047D651: 50                    push eax
  loc_0047D652: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0047D658: 51                    push ecx
  loc_0047D659: 8B9540FFFFFF          mov edx, var_C0
  loc_0047D65F: 8B02                  mov eax, [edx]
  loc_0047D661: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0047D667: 51                    push ecx
  loc_0047D668: FF5044                call [eax+00000044h]
loc_0047D66B:   DBE2 fnclex
  loc_0047D66D: 89853CFFFFFF          mov var_C4, eax
  loc_0047D673: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047D67A: 7D23                  jge 0047D69Fh
  loc_0047D67C: 6A44                  push 00000044h
  loc_0047D67E: 68D4884100            push 004188D4h
  loc_0047D683: 8B9540FFFFFF          mov edx, var_C0
  loc_0047D689: 52                    push edx
  loc_0047D68A: 8B853CFFFFFF          mov eax, var_C4
  loc_0047D690: 50                    push eax
  loc_0047D691: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D697: 898510FFFFFF          mov var_F0, eax
  loc_0047D69D: EB0A                  jmp 0047D6A9h
  loc_0047D69F: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_0047D6A9: 8D4DD0                lea ecx, var_30
  loc_0047D6AC: 51                    push ecx
  loc_0047D6AD: 8D55D4                lea edx, var_2C
  loc_0047D6B0: 52                    push edx
  loc_0047D6B1: 6A02                  push 00000002h
  loc_0047D6B3: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047D6B9: 83C40C                add esp, 0000000Ch
  loc_0047D6BC: 8D4590                lea eax, var_70
  loc_0047D6BF: 50                    push eax
  loc_0047D6C0: 8D4DA0                lea ecx, var_60
  loc_0047D6C3: 51                    push ecx
  loc_0047D6C4: 8D55B0                lea edx, var_50
  loc_0047D6C7: 52                    push edx
  loc_0047D6C8: 8D45C0                lea eax, var_40
  loc_0047D6CB: 50                    push eax
  loc_0047D6CC: 6A04                  push 00000004h
  loc_0047D6CE: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047D6D4: 83C414                add esp, 00000014h
  loc_0047D6D7: EB20                  jmp 0047D6F9h
  loc_0047D6D9: C745FC0B000000        mov var_4, 0000000Bh
  loc_0047D6E0: 6AFE                  push FFFFFFFEh
  loc_0047D6E2: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047D6E8: EB0F                  jmp 0047D6F9h
  loc_0047D6EA: C745FC0D000000        mov var_4, 0000000Dh
  loc_0047D6F1: 6AFF                  push FFFFFFFFh
  loc_0047D6F3: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047D6F9: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047D6FF: 6849D74700            push 0047D749h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0047D704: EB42                  jmp 0047D748h
  loc_0047D706: 8D4DD8                lea ecx, var_28
  loc_0047D709: 51                    push ecx
  loc_0047D70A: 8D55DC                lea edx, var_24
  loc_0047D70D: 52                    push edx
  loc_0047D70E: 6A02                  push 00000002h
  loc_0047D710: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047D716: 83C40C                add esp, 0000000Ch
  loc_0047D719: 8D45D0                lea eax, var_30
  loc_0047D71C: 50                    push eax
  loc_0047D71D: 8D4DD4                lea ecx, var_2C
  loc_0047D720: 51                    push ecx
  loc_0047D721: 6A02                  push 00000002h
  loc_0047D723: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047D729: 83C40C                add esp, 0000000Ch
  loc_0047D72C: 8D5590                lea edx, var_70
  loc_0047D72F: 52                    push edx
  loc_0047D730: 8D45A0                lea eax, var_60
  loc_0047D733: 50                    push eax
  loc_0047D734: 8D4DB0                lea ecx, var_50
  loc_0047D737: 51                    push ecx
  loc_0047D738: 8D55C0                lea edx, var_40
  loc_0047D73B: 52                    push edx
  loc_0047D73C: 6A04                  push 00000004h
  loc_0047D73E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047D744: 83C414                add esp, 00000014h
loc_0047D747:   C3 ret
loc_0047D748:   C3 ret
  loc_0047D749: 8B4508                mov eax, arg_8
  loc_0047D74C: 8B08                  mov ecx, [eax]
  loc_0047D74E: 8B5508                mov edx, arg_8
  loc_0047D751: 52                    push edx
  loc_0047D752: FF5108                call [ecx+00000008h]
  loc_0047D755: 8B45F0                mov eax, var_10
  loc_0047D758: 8B4DE0                mov ecx, var_20
  loc_0047D75B: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047D762: 5F                    pop edi
  loc_0047D763: 5E                    pop esi
  loc_0047D764: 5B                    pop ebx
  loc_0047D765: 8BE5                  mov esp, ebp
  loc_0047D767: 5D                    pop ebp
  loc_0047D768: C20400                retn 0004h
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11() '480CE0
  loc_00480CE0: 55                    push ebp
  loc_00480CE1: 8BEC                  mov ebp, esp
  loc_00480CE3: 83EC18                sub esp, 00000018h
  loc_00480CE6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00480CEB: 64A100000000          mov eax, fs:[00000000h]
  loc_00480CF1: 50                    push eax
  loc_00480CF2: 64892500000000        mov fs:[00000000h], esp
  loc_00480CF9: B8C8000000            mov eax, 000000C8h
  loc_00480CFE: E88DB9F8FF            call 0040C690h ; __vbaChkstk
  loc_00480D03: 53                    push ebx
  loc_00480D04: 56                    push esi
  loc_00480D05: 57                    push edi
  loc_00480D06: 8965E8                mov var_18, esp
  loc_00480D09: C745EC701F4000        mov var_14, 00401F70h
  loc_00480D10: 8B4508                mov eax, arg_8
  loc_00480D13: 83E001                and eax, 00000001h
  loc_00480D16: 8945F0                mov var_10, eax
  loc_00480D19: 8B4D08                mov ecx, arg_8
  loc_00480D1C: 83E1FE                and ecx, FFFFFFFEh
  loc_00480D1F: 894D08                mov arg_8, ecx
  loc_00480D22: C745F400000000        mov var_C, 00000000h
  loc_00480D29: 8B5508                mov edx, arg_8
  loc_00480D2C: 8B02                  mov eax, [edx]
  loc_00480D2E: 8B4D08                mov ecx, arg_8
  loc_00480D31: 51                    push ecx
  loc_00480D32: FF5004                call [eax+00000004h]
  loc_00480D35: C745FC01000000        mov var_4, 00000001h
  loc_00480D3C: C745FC02000000        mov var_4, 00000002h
  loc_00480D43: 6A01                  push 00000001h
  loc_00480D45: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00480D4B: C745FC04000000        mov var_4, 00000004h
  loc_00480D52: 68D0934100            push 004193D0h ; "."
  loc_00480D57: FF155C104000          call [0040105Ch] ; rtcAnsiValueBstr
  loc_00480D5D: 8B550C                mov edx, arg_C
  loc_00480D60: 663902                cmp [edx], ax
  loc_00480D63: 7518                  jnz 00480D7Dh
  loc_00480D65: C745FC06000000        mov var_4, 00000006h
  loc_00480D6C: 68C8934100            push 004193C8h
  loc_00480D71: FF155C104000          call [0040105Ch] ; rtcAnsiValueBstr
  loc_00480D77: 8B4D0C                mov ecx, arg_C
  loc_00480D7A: 668901                mov [ecx], ax
  loc_00480D7D: E9FD010000            jmp 00480F7Fh
  loc_00480D82: C745FC0B000000        mov var_4, 0000000Bh
  loc_00480D89: BAE89F4100            mov edx, 00419FE8h ; "txtVl_Cartela_KeyPress"
  loc_00480D8E: 8D4DD8                lea ecx, var_28
  loc_00480D91: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480D97: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00480D9C: 8D4DDC                lea ecx, var_24
  loc_00480D9F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480DA5: 8D55D8                lea edx, var_28
  loc_00480DA8: 52                    push edx
  loc_00480DA9: 8D45DC                lea eax, var_24
  loc_00480DAC: 50                    push eax
  loc_00480DAD: E81E7C0500            call 004D89D0h
  loc_00480DB2: 898538FFFFFF          mov var_C8, eax
  loc_00480DB8: 8D4DD8                lea ecx, var_28
  loc_00480DBB: 51                    push ecx
  loc_00480DBC: 8D55DC                lea edx, var_24
  loc_00480DBF: 52                    push edx
  loc_00480DC0: 6A02                  push 00000002h
  loc_00480DC2: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00480DC8: 83C40C                add esp, 0000000Ch
  loc_00480DCB: 8B8538FFFFFF          mov eax, var_C8
  loc_00480DD1: 898520FFFFFF          mov var_E0, eax
  loc_00480DD7: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_00480DDE: 7424                  jz 00480E04h
  loc_00480DE0: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_00480DE7: 0F8472010000          jz 00480F5Fh
  loc_00480DED: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_00480DF4: 0F8476010000          jz 00480F70h
  loc_00480DFA: E980010000            jmp 00480F7Fh
  loc_00480DFF: E97B010000            jmp 00480F7Fh
  loc_00480E04: C745FC0D000000        mov var_4, 0000000Dh
  loc_00480E0B: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00480E11: 50                    push eax
  loc_00480E12: 8D4DD0                lea ecx, var_30
  loc_00480E15: 51                    push ecx
  loc_00480E16: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480E1C: 898540FFFFFF          mov var_C0, eax
  loc_00480E22: C7459804000280        mov var_68, 80020004h
  loc_00480E29: C745900A000000        mov var_70, 0000000Ah
  loc_00480E30: C745A804000280        mov var_58, 80020004h
  loc_00480E37: C745A00A000000        mov var_60, 0000000Ah
  loc_00480E3E: C745B804000280        mov var_48, 80020004h
  loc_00480E45: C745B00A000000        mov var_50, 0000000Ah
  loc_00480E4C: C745C804000280        mov var_38, 80020004h
  loc_00480E53: C745C00A000000        mov var_40, 0000000Ah
  loc_00480E5A: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00480E60: 50                    push eax
  loc_00480E61: 8D55D4                lea edx, var_2C
  loc_00480E64: 52                    push edx
  loc_00480E65: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480E6B: 898548FFFFFF          mov var_B8, eax
  loc_00480E71: 8D854CFFFFFF          lea eax, var_B4
  loc_00480E77: 50                    push eax
  loc_00480E78: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480E7E: 8B11                  mov edx, [ecx]
  loc_00480E80: 8B8548FFFFFF          mov eax, var_B8
  loc_00480E86: 50                    push eax
  loc_00480E87: FF521C                call [edx+0000001Ch]
loc_00480E8A:   DBE2 fnclex
  loc_00480E8C: 898544FFFFFF          mov var_BC, eax
  loc_00480E92: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00480E99: 7D23                  jge 00480EBEh
  loc_00480E9B: 6A1C                  push 0000001Ch
  loc_00480E9D: 68D4884100            push 004188D4h
  loc_00480EA2: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480EA8: 51                    push ecx
  loc_00480EA9: 8B9544FFFFFF          mov edx, var_BC
  loc_00480EAF: 52                    push edx
  loc_00480EB0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480EB6: 89851CFFFFFF          mov var_E4, eax
  loc_00480EBC: EB0A                  jmp 00480EC8h
  loc_00480EBE: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_00480EC8: 8D4590                lea eax, var_70
  loc_00480ECB: 50                    push eax
  loc_00480ECC: 8D4DA0                lea ecx, var_60
  loc_00480ECF: 51                    push ecx
  loc_00480ED0: 8D55B0                lea edx, var_50
  loc_00480ED3: 52                    push edx
  loc_00480ED4: 8D45C0                lea eax, var_40
  loc_00480ED7: 50                    push eax
  loc_00480ED8: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00480EDE: 51                    push ecx
  loc_00480EDF: 8B9540FFFFFF          mov edx, var_C0
  loc_00480EE5: 8B02                  mov eax, [edx]
  loc_00480EE7: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00480EED: 51                    push ecx
  loc_00480EEE: FF5044                call [eax+00000044h]
loc_00480EF1:   DBE2 fnclex
  loc_00480EF3: 89853CFFFFFF          mov var_C4, eax
  loc_00480EF9: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00480F00: 7D23                  jge 00480F25h
  loc_00480F02: 6A44                  push 00000044h
  loc_00480F04: 68D4884100            push 004188D4h
  loc_00480F09: 8B9540FFFFFF          mov edx, var_C0
  loc_00480F0F: 52                    push edx
  loc_00480F10: 8B853CFFFFFF          mov eax, var_C4
  loc_00480F16: 50                    push eax
  loc_00480F17: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480F1D: 898518FFFFFF          mov var_E8, eax
  loc_00480F23: EB0A                  jmp 00480F2Fh
  loc_00480F25: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_00480F2F: 8D4DD0                lea ecx, var_30
  loc_00480F32: 51                    push ecx
  loc_00480F33: 8D55D4                lea edx, var_2C
  loc_00480F36: 52                    push edx
  loc_00480F37: 6A02                  push 00000002h
  loc_00480F39: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00480F3F: 83C40C                add esp, 0000000Ch
  loc_00480F42: 8D4590                lea eax, var_70
  loc_00480F45: 50                    push eax
  loc_00480F46: 8D4DA0                lea ecx, var_60
  loc_00480F49: 51                    push ecx
  loc_00480F4A: 8D55B0                lea edx, var_50
  loc_00480F4D: 52                    push edx
  loc_00480F4E: 8D45C0                lea eax, var_40
  loc_00480F51: 50                    push eax
  loc_00480F52: 6A04                  push 00000004h
  loc_00480F54: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00480F5A: 83C414                add esp, 00000014h
  loc_00480F5D: EB20                  jmp 00480F7Fh
  loc_00480F5F: C745FC0F000000        mov var_4, 0000000Fh
  loc_00480F66: 6AFE                  push FFFFFFFEh
  loc_00480F68: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00480F6E: EB0F                  jmp 00480F7Fh
  loc_00480F70: C745FC11000000        mov var_4, 00000011h
  loc_00480F77: 6AFF                  push FFFFFFFFh
  loc_00480F79: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00480F7F: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00480F85: 68CF0F4800            push 00480FCFh ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_00480F8A: EB42                  jmp 00480FCEh
  loc_00480F8C: 8D4DD8                lea ecx, var_28
  loc_00480F8F: 51                    push ecx
  loc_00480F90: 8D55DC                lea edx, var_24
  loc_00480F93: 52                    push edx
  loc_00480F94: 6A02                  push 00000002h
  loc_00480F96: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00480F9C: 83C40C                add esp, 0000000Ch
  loc_00480F9F: 8D45D0                lea eax, var_30
  loc_00480FA2: 50                    push eax
  loc_00480FA3: 8D4DD4                lea ecx, var_2C
  loc_00480FA6: 51                    push ecx
  loc_00480FA7: 6A02                  push 00000002h
  loc_00480FA9: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00480FAF: 83C40C                add esp, 0000000Ch
  loc_00480FB2: 8D5590                lea edx, var_70
  loc_00480FB5: 52                    push edx
  loc_00480FB6: 8D45A0                lea eax, var_60
  loc_00480FB9: 50                    push eax
  loc_00480FBA: 8D4DB0                lea ecx, var_50
  loc_00480FBD: 51                    push ecx
  loc_00480FBE: 8D55C0                lea edx, var_40
  loc_00480FC1: 52                    push edx
  loc_00480FC2: 6A04                  push 00000004h
  loc_00480FC4: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00480FCA: 83C414                add esp, 00000014h
loc_00480FCD:   C3 ret
loc_00480FCE:   C3 ret
  loc_00480FCF: 8B4508                mov eax, arg_8
  loc_00480FD2: 8B08                  mov ecx, [eax]
  loc_00480FD4: 8B5508                mov edx, arg_8
  loc_00480FD7: 52                    push edx
  loc_00480FD8: FF5108                call [ecx+00000008h]
  loc_00480FDB: 8B45F0                mov eax, var_10
  loc_00480FDE: 8B4DE0                mov ecx, var_20
  loc_00480FE1: 64890D00000000        mov fs:[00000000h], ecx
  loc_00480FE8: 5F                    pop edi
  loc_00480FE9: 5E                    pop esi
  loc_00480FEA: 5B                    pop ebx
  loc_00480FEB: 8BE5                  mov esp, ebp
  loc_00480FED: 5D                    pop ebp
  loc_00480FEE: C20800                retn 0008h
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11() '4809A0
  loc_004809A0: 55                    push ebp
  loc_004809A1: 8BEC                  mov ebp, esp
  loc_004809A3: 83EC18                sub esp, 00000018h
  loc_004809A6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004809AB: 64A100000000          mov eax, fs:[00000000h]
  loc_004809B1: 50                    push eax
  loc_004809B2: 64892500000000        mov fs:[00000000h], esp
  loc_004809B9: B8CC000000            mov eax, 000000CCh
  loc_004809BE: E8CDBCF8FF            call 0040C690h ; __vbaChkstk
  loc_004809C3: 53                    push ebx
  loc_004809C4: 56                    push esi
  loc_004809C5: 57                    push edi
  loc_004809C6: 8965E8                mov var_18, esp
  loc_004809C9: C745ECD01E4000        mov var_14, 00401ED0h
  loc_004809D0: 8B4508                mov eax, arg_8
  loc_004809D3: 83E001                and eax, 00000001h
  loc_004809D6: 8945F0                mov var_10, eax
  loc_004809D9: 8B4D08                mov ecx, arg_8
  loc_004809DC: 83E1FE                and ecx, FFFFFFFEh
  loc_004809DF: 894D08                mov arg_8, ecx
  loc_004809E2: C745F400000000        mov var_C, 00000000h
  loc_004809E9: 8B5508                mov edx, arg_8
  loc_004809EC: 8B02                  mov eax, [edx]
  loc_004809EE: 8B4D08                mov ecx, arg_8
  loc_004809F1: 51                    push ecx
  loc_004809F2: FF5004                call [eax+00000004h]
  loc_004809F5: C745FC01000000        mov var_4, 00000001h
  loc_004809FC: C745FC02000000        mov var_4, 00000002h
  loc_00480A03: 6A01                  push 00000001h
  loc_00480A05: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00480A0B: C745FC04000000        mov var_4, 00000004h
  loc_00480A12: 8B550C                mov edx, arg_C
  loc_00480A15: 52                    push edx
  loc_00480A16: 8B4508                mov eax, arg_8
  loc_00480A19: 8B08                  mov ecx, [eax]
  loc_00480A1B: 8B5508                mov edx, arg_8
  loc_00480A1E: 52                    push edx
  loc_00480A1F: FF9114070000          call [ecx+00000714h]
  loc_00480A25: 898548FFFFFF          mov var_B8, eax
  loc_00480A2B: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_00480A32: 7D23                  jge 00480A57h
  loc_00480A34: 6814070000            push 00000714h
  loc_00480A39: 68048A4100            push 00418A04h ; "秢㕭覵乀䆦夸汼�"
  loc_00480A3E: 8B4508                mov eax, arg_8
  loc_00480A41: 50                    push eax
  loc_00480A42: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480A48: 51                    push ecx
  loc_00480A49: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480A4F: 898520FFFFFF          mov var_E0, eax
  loc_00480A55: EB0A                  jmp 00480A61h
  loc_00480A57: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_00480A61: E9FD010000            jmp 00480C63h
  loc_00480A66: C745FC07000000        mov var_4, 00000007h
  loc_00480A6D: BAB89F4100            mov edx, 00419FB8h ; "txtVl_Bingo_KeyPress"
  loc_00480A72: 8D4DD8                lea ecx, var_28
  loc_00480A75: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480A7B: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00480A80: 8D4DDC                lea ecx, var_24
  loc_00480A83: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480A89: 8D55D8                lea edx, var_28
  loc_00480A8C: 52                    push edx
  loc_00480A8D: 8D45DC                lea eax, var_24
  loc_00480A90: 50                    push eax
  loc_00480A91: E83A7F0500            call 004D89D0h
  loc_00480A96: 898538FFFFFF          mov var_C8, eax
  loc_00480A9C: 8D4DD8                lea ecx, var_28
  loc_00480A9F: 51                    push ecx
  loc_00480AA0: 8D55DC                lea edx, var_24
  loc_00480AA3: 52                    push edx
  loc_00480AA4: 6A02                  push 00000002h
  loc_00480AA6: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00480AAC: 83C40C                add esp, 0000000Ch
  loc_00480AAF: 8B8538FFFFFF          mov eax, var_C8
  loc_00480AB5: 89851CFFFFFF          mov var_E4, eax
  loc_00480ABB: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_00480AC2: 7424                  jz 00480AE8h
  loc_00480AC4: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_00480ACB: 0F8472010000          jz 00480C43h
  loc_00480AD1: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_00480AD8: 0F8476010000          jz 00480C54h
  loc_00480ADE: E980010000            jmp 00480C63h
  loc_00480AE3: E97B010000            jmp 00480C63h
  loc_00480AE8: C745FC09000000        mov var_4, 00000009h
  loc_00480AEF: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00480AF5: 50                    push eax
  loc_00480AF6: 8D4DD0                lea ecx, var_30
  loc_00480AF9: 51                    push ecx
  loc_00480AFA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480B00: 898540FFFFFF          mov var_C0, eax
  loc_00480B06: C7459804000280        mov var_68, 80020004h
  loc_00480B0D: C745900A000000        mov var_70, 0000000Ah
  loc_00480B14: C745A804000280        mov var_58, 80020004h
  loc_00480B1B: C745A00A000000        mov var_60, 0000000Ah
  loc_00480B22: C745B804000280        mov var_48, 80020004h
  loc_00480B29: C745B00A000000        mov var_50, 0000000Ah
  loc_00480B30: C745C804000280        mov var_38, 80020004h
  loc_00480B37: C745C00A000000        mov var_40, 0000000Ah
  loc_00480B3E: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00480B44: 50                    push eax
  loc_00480B45: 8D55D4                lea edx, var_2C
  loc_00480B48: 52                    push edx
  loc_00480B49: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480B4F: 898548FFFFFF          mov var_B8, eax
  loc_00480B55: 8D854CFFFFFF          lea eax, var_B4
  loc_00480B5B: 50                    push eax
  loc_00480B5C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480B62: 8B11                  mov edx, [ecx]
  loc_00480B64: 8B8548FFFFFF          mov eax, var_B8
  loc_00480B6A: 50                    push eax
  loc_00480B6B: FF521C                call [edx+0000001Ch]
loc_00480B6E:   DBE2 fnclex
  loc_00480B70: 898544FFFFFF          mov var_BC, eax
  loc_00480B76: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00480B7D: 7D23                  jge 00480BA2h
  loc_00480B7F: 6A1C                  push 0000001Ch
  loc_00480B81: 68D4884100            push 004188D4h
  loc_00480B86: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480B8C: 51                    push ecx
  loc_00480B8D: 8B9544FFFFFF          mov edx, var_BC
  loc_00480B93: 52                    push edx
  loc_00480B94: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480B9A: 898518FFFFFF          mov var_E8, eax
  loc_00480BA0: EB0A                  jmp 00480BACh
  loc_00480BA2: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_00480BAC: 8D4590                lea eax, var_70
  loc_00480BAF: 50                    push eax
  loc_00480BB0: 8D4DA0                lea ecx, var_60
  loc_00480BB3: 51                    push ecx
  loc_00480BB4: 8D55B0                lea edx, var_50
  loc_00480BB7: 52                    push edx
  loc_00480BB8: 8D45C0                lea eax, var_40
  loc_00480BBB: 50                    push eax
  loc_00480BBC: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00480BC2: 51                    push ecx
  loc_00480BC3: 8B9540FFFFFF          mov edx, var_C0
  loc_00480BC9: 8B02                  mov eax, [edx]
  loc_00480BCB: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00480BD1: 51                    push ecx
  loc_00480BD2: FF5044                call [eax+00000044h]
loc_00480BD5:   DBE2 fnclex
  loc_00480BD7: 89853CFFFFFF          mov var_C4, eax
  loc_00480BDD: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00480BE4: 7D23                  jge 00480C09h
  loc_00480BE6: 6A44                  push 00000044h
  loc_00480BE8: 68D4884100            push 004188D4h
  loc_00480BED: 8B9540FFFFFF          mov edx, var_C0
  loc_00480BF3: 52                    push edx
  loc_00480BF4: 8B853CFFFFFF          mov eax, var_C4
  loc_00480BFA: 50                    push eax
  loc_00480BFB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480C01: 898514FFFFFF          mov var_EC, eax
  loc_00480C07: EB0A                  jmp 00480C13h
  loc_00480C09: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_00480C13: 8D4DD0                lea ecx, var_30
  loc_00480C16: 51                    push ecx
  loc_00480C17: 8D55D4                lea edx, var_2C
  loc_00480C1A: 52                    push edx
  loc_00480C1B: 6A02                  push 00000002h
  loc_00480C1D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00480C23: 83C40C                add esp, 0000000Ch
  loc_00480C26: 8D4590                lea eax, var_70
  loc_00480C29: 50                    push eax
  loc_00480C2A: 8D4DA0                lea ecx, var_60
  loc_00480C2D: 51                    push ecx
  loc_00480C2E: 8D55B0                lea edx, var_50
  loc_00480C31: 52                    push edx
  loc_00480C32: 8D45C0                lea eax, var_40
  loc_00480C35: 50                    push eax
  loc_00480C36: 6A04                  push 00000004h
  loc_00480C38: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00480C3E: 83C414                add esp, 00000014h
  loc_00480C41: EB20                  jmp 00480C63h
  loc_00480C43: C745FC0B000000        mov var_4, 0000000Bh
  loc_00480C4A: 6AFE                  push FFFFFFFEh
  loc_00480C4C: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00480C52: EB0F                  jmp 00480C63h
  loc_00480C54: C745FC0D000000        mov var_4, 0000000Dh
  loc_00480C5B: 6AFF                  push FFFFFFFFh
  loc_00480C5D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00480C63: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00480C69: 68B30C4800            push 00480CB3h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_00480C6E: EB42                  jmp 00480CB2h
  loc_00480C70: 8D4DD8                lea ecx, var_28
  loc_00480C73: 51                    push ecx
  loc_00480C74: 8D55DC                lea edx, var_24
  loc_00480C77: 52                    push edx
  loc_00480C78: 6A02                  push 00000002h
  loc_00480C7A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00480C80: 83C40C                add esp, 0000000Ch
  loc_00480C83: 8D45D0                lea eax, var_30
  loc_00480C86: 50                    push eax
  loc_00480C87: 8D4DD4                lea ecx, var_2C
  loc_00480C8A: 51                    push ecx
  loc_00480C8B: 6A02                  push 00000002h
  loc_00480C8D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00480C93: 83C40C                add esp, 0000000Ch
  loc_00480C96: 8D5590                lea edx, var_70
  loc_00480C99: 52                    push edx
  loc_00480C9A: 8D45A0                lea eax, var_60
  loc_00480C9D: 50                    push eax
  loc_00480C9E: 8D4DB0                lea ecx, var_50
  loc_00480CA1: 51                    push ecx
  loc_00480CA2: 8D55C0                lea edx, var_40
  loc_00480CA5: 52                    push edx
  loc_00480CA6: 6A04                  push 00000004h
  loc_00480CA8: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00480CAE: 83C414                add esp, 00000014h
loc_00480CB1:   C3 ret
loc_00480CB2:   C3 ret
  loc_00480CB3: 8B4508                mov eax, arg_8
  loc_00480CB6: 8B08                  mov ecx, [eax]
  loc_00480CB8: 8B5508                mov edx, arg_8
  loc_00480CBB: 52                    push edx
  loc_00480CBC: FF5108                call [ecx+00000008h]
  loc_00480CBF: 8B45F0                mov eax, var_10
  loc_00480CC2: 8B4DE0                mov ecx, var_20
  loc_00480CC5: 64890D00000000        mov fs:[00000000h], ecx
  loc_00480CCC: 5F                    pop edi
  loc_00480CCD: 5E                    pop esi
  loc_00480CCE: 5B                    pop ebx
  loc_00480CCF: 8BE5                  mov esp, ebp
  loc_00480CD1: 5D                    pop ebp
  loc_00480CD2: C20800                retn 0008h
End Sub

Private Sub txtVl_Acumulado_UnknownEvent_11() '480660
  loc_00480660: 55                    push ebp
  loc_00480661: 8BEC                  mov ebp, esp
  loc_00480663: 83EC18                sub esp, 00000018h
  loc_00480666: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0048066B: 64A100000000          mov eax, fs:[00000000h]
  loc_00480671: 50                    push eax
  loc_00480672: 64892500000000        mov fs:[00000000h], esp
  loc_00480679: B8CC000000            mov eax, 000000CCh
  loc_0048067E: E80DC0F8FF            call 0040C690h ; __vbaChkstk
  loc_00480683: 53                    push ebx
  loc_00480684: 56                    push esi
  loc_00480685: 57                    push edi
  loc_00480686: 8965E8                mov var_18, esp
  loc_00480689: C745EC301E4000        mov var_14, 00401E30h
  loc_00480690: 8B4508                mov eax, arg_8
  loc_00480693: 83E001                and eax, 00000001h
  loc_00480696: 8945F0                mov var_10, eax
  loc_00480699: 8B4D08                mov ecx, arg_8
  loc_0048069C: 83E1FE                and ecx, FFFFFFFEh
  loc_0048069F: 894D08                mov arg_8, ecx
  loc_004806A2: C745F400000000        mov var_C, 00000000h
  loc_004806A9: 8B5508                mov edx, arg_8
  loc_004806AC: 8B02                  mov eax, [edx]
  loc_004806AE: 8B4D08                mov ecx, arg_8
  loc_004806B1: 51                    push ecx
  loc_004806B2: FF5004                call [eax+00000004h]
  loc_004806B5: C745FC01000000        mov var_4, 00000001h
  loc_004806BC: C745FC02000000        mov var_4, 00000002h
  loc_004806C3: 6A01                  push 00000001h
  loc_004806C5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004806CB: C745FC04000000        mov var_4, 00000004h
  loc_004806D2: 8B550C                mov edx, arg_C
  loc_004806D5: 52                    push edx
  loc_004806D6: 8B4508                mov eax, arg_8
  loc_004806D9: 8B08                  mov ecx, [eax]
  loc_004806DB: 8B5508                mov edx, arg_8
  loc_004806DE: 52                    push edx
  loc_004806DF: FF9114070000          call [ecx+00000714h]
  loc_004806E5: 898548FFFFFF          mov var_B8, eax
  loc_004806EB: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_004806F2: 7D23                  jge 00480717h
  loc_004806F4: 6814070000            push 00000714h
  loc_004806F9: 68048A4100            push 00418A04h ; "秢㕭覵乀䆦夸汼�"
  loc_004806FE: 8B4508                mov eax, arg_8
  loc_00480701: 50                    push eax
  loc_00480702: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480708: 51                    push ecx
  loc_00480709: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048070F: 898520FFFFFF          mov var_E0, eax
  loc_00480715: EB0A                  jmp 00480721h
  loc_00480717: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_00480721: E9FD010000            jmp 00480923h
  loc_00480726: C745FC07000000        mov var_4, 00000007h
  loc_0048072D: BA809F4100            mov edx, 00419F80h ; "txtVl_Acumulado_KeyPress"
  loc_00480732: 8D4DD8                lea ecx, var_28
  loc_00480735: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0048073B: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00480740: 8D4DDC                lea ecx, var_24
  loc_00480743: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480749: 8D55D8                lea edx, var_28
  loc_0048074C: 52                    push edx
  loc_0048074D: 8D45DC                lea eax, var_24
  loc_00480750: 50                    push eax
  loc_00480751: E87A820500            call 004D89D0h
  loc_00480756: 898538FFFFFF          mov var_C8, eax
  loc_0048075C: 8D4DD8                lea ecx, var_28
  loc_0048075F: 51                    push ecx
  loc_00480760: 8D55DC                lea edx, var_24
  loc_00480763: 52                    push edx
  loc_00480764: 6A02                  push 00000002h
  loc_00480766: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048076C: 83C40C                add esp, 0000000Ch
  loc_0048076F: 8B8538FFFFFF          mov eax, var_C8
  loc_00480775: 89851CFFFFFF          mov var_E4, eax
  loc_0048077B: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_00480782: 7424                  jz 004807A8h
  loc_00480784: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0048078B: 0F8472010000          jz 00480903h
  loc_00480791: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_00480798: 0F8476010000          jz 00480914h
  loc_0048079E: E980010000            jmp 00480923h
  loc_004807A3: E97B010000            jmp 00480923h
  loc_004807A8: C745FC09000000        mov var_4, 00000009h
  loc_004807AF: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004807B5: 50                    push eax
  loc_004807B6: 8D4DD0                lea ecx, var_30
  loc_004807B9: 51                    push ecx
  loc_004807BA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004807C0: 898540FFFFFF          mov var_C0, eax
  loc_004807C6: C7459804000280        mov var_68, 80020004h
  loc_004807CD: C745900A000000        mov var_70, 0000000Ah
  loc_004807D4: C745A804000280        mov var_58, 80020004h
  loc_004807DB: C745A00A000000        mov var_60, 0000000Ah
  loc_004807E2: C745B804000280        mov var_48, 80020004h
  loc_004807E9: C745B00A000000        mov var_50, 0000000Ah
  loc_004807F0: C745C804000280        mov var_38, 80020004h
  loc_004807F7: C745C00A000000        mov var_40, 0000000Ah
  loc_004807FE: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00480804: 50                    push eax
  loc_00480805: 8D55D4                lea edx, var_2C
  loc_00480808: 52                    push edx
  loc_00480809: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0048080F: 898548FFFFFF          mov var_B8, eax
  loc_00480815: 8D854CFFFFFF          lea eax, var_B4
  loc_0048081B: 50                    push eax
  loc_0048081C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480822: 8B11                  mov edx, [ecx]
  loc_00480824: 8B8548FFFFFF          mov eax, var_B8
  loc_0048082A: 50                    push eax
  loc_0048082B: FF521C                call [edx+0000001Ch]
loc_0048082E:   DBE2 fnclex
  loc_00480830: 898544FFFFFF          mov var_BC, eax
  loc_00480836: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0048083D: 7D23                  jge 00480862h
  loc_0048083F: 6A1C                  push 0000001Ch
  loc_00480841: 68D4884100            push 004188D4h
  loc_00480846: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0048084C: 51                    push ecx
  loc_0048084D: 8B9544FFFFFF          mov edx, var_BC
  loc_00480853: 52                    push edx
  loc_00480854: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048085A: 898518FFFFFF          mov var_E8, eax
  loc_00480860: EB0A                  jmp 0048086Ch
  loc_00480862: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0048086C: 8D4590                lea eax, var_70
  loc_0048086F: 50                    push eax
  loc_00480870: 8D4DA0                lea ecx, var_60
  loc_00480873: 51                    push ecx
  loc_00480874: 8D55B0                lea edx, var_50
  loc_00480877: 52                    push edx
  loc_00480878: 8D45C0                lea eax, var_40
  loc_0048087B: 50                    push eax
  loc_0048087C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00480882: 51                    push ecx
  loc_00480883: 8B9540FFFFFF          mov edx, var_C0
  loc_00480889: 8B02                  mov eax, [edx]
  loc_0048088B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00480891: 51                    push ecx
  loc_00480892: FF5044                call [eax+00000044h]
loc_00480895:   DBE2 fnclex
  loc_00480897: 89853CFFFFFF          mov var_C4, eax
  loc_0048089D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004808A4: 7D23                  jge 004808C9h
  loc_004808A6: 6A44                  push 00000044h
  loc_004808A8: 68D4884100            push 004188D4h
  loc_004808AD: 8B9540FFFFFF          mov edx, var_C0
  loc_004808B3: 52                    push edx
  loc_004808B4: 8B853CFFFFFF          mov eax, var_C4
  loc_004808BA: 50                    push eax
  loc_004808BB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004808C1: 898514FFFFFF          mov var_EC, eax
  loc_004808C7: EB0A                  jmp 004808D3h
  loc_004808C9: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004808D3: 8D4DD0                lea ecx, var_30
  loc_004808D6: 51                    push ecx
  loc_004808D7: 8D55D4                lea edx, var_2C
  loc_004808DA: 52                    push edx
  loc_004808DB: 6A02                  push 00000002h
  loc_004808DD: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004808E3: 83C40C                add esp, 0000000Ch
  loc_004808E6: 8D4590                lea eax, var_70
  loc_004808E9: 50                    push eax
  loc_004808EA: 8D4DA0                lea ecx, var_60
  loc_004808ED: 51                    push ecx
  loc_004808EE: 8D55B0                lea edx, var_50
  loc_004808F1: 52                    push edx
  loc_004808F2: 8D45C0                lea eax, var_40
  loc_004808F5: 50                    push eax
  loc_004808F6: 6A04                  push 00000004h
  loc_004808F8: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004808FE: 83C414                add esp, 00000014h
  loc_00480901: EB20                  jmp 00480923h
  loc_00480903: C745FC0B000000        mov var_4, 0000000Bh
  loc_0048090A: 6AFE                  push FFFFFFFEh
  loc_0048090C: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00480912: EB0F                  jmp 00480923h
  loc_00480914: C745FC0D000000        mov var_4, 0000000Dh
  loc_0048091B: 6AFF                  push FFFFFFFFh
  loc_0048091D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00480923: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00480929: 6873094800            push 00480973h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0048092E: EB42                  jmp 00480972h
  loc_00480930: 8D4DD8                lea ecx, var_28
  loc_00480933: 51                    push ecx
  loc_00480934: 8D55DC                lea edx, var_24
  loc_00480937: 52                    push edx
  loc_00480938: 6A02                  push 00000002h
  loc_0048093A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00480940: 83C40C                add esp, 0000000Ch
  loc_00480943: 8D45D0                lea eax, var_30
  loc_00480946: 50                    push eax
  loc_00480947: 8D4DD4                lea ecx, var_2C
  loc_0048094A: 51                    push ecx
  loc_0048094B: 6A02                  push 00000002h
  loc_0048094D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00480953: 83C40C                add esp, 0000000Ch
  loc_00480956: 8D5590                lea edx, var_70
  loc_00480959: 52                    push edx
  loc_0048095A: 8D45A0                lea eax, var_60
  loc_0048095D: 50                    push eax
  loc_0048095E: 8D4DB0                lea ecx, var_50
  loc_00480961: 51                    push ecx
  loc_00480962: 8D55C0                lea edx, var_40
  loc_00480965: 52                    push edx
  loc_00480966: 6A04                  push 00000004h
  loc_00480968: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048096E: 83C414                add esp, 00000014h
loc_00480971:   C3 ret
loc_00480972:   C3 ret
  loc_00480973: 8B4508                mov eax, arg_8
  loc_00480976: 8B08                  mov ecx, [eax]
  loc_00480978: 8B5508                mov edx, arg_8
  loc_0048097B: 52                    push edx
  loc_0048097C: FF5108                call [ecx+00000008h]
  loc_0048097F: 8B45F0                mov eax, var_10
  loc_00480982: 8B4DE0                mov ecx, var_20
  loc_00480985: 64890D00000000        mov fs:[00000000h], ecx
  loc_0048098C: 5F                    pop edi
  loc_0048098D: 5E                    pop esi
  loc_0048098E: 5B                    pop ebx
  loc_0048098F: 8BE5                  mov esp, ebp
  loc_00480991: 5D                    pop ebp
  loc_00480992: C20800                retn 0008h
End Sub

Private Sub txtVl_SuperBingo_UnknownEvent_11() '481680
  loc_00481680: 55                    push ebp
  loc_00481681: 8BEC                  mov ebp, esp
  loc_00481683: 83EC18                sub esp, 00000018h
  loc_00481686: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0048168B: 64A100000000          mov eax, fs:[00000000h]
  loc_00481691: 50                    push eax
  loc_00481692: 64892500000000        mov fs:[00000000h], esp
  loc_00481699: B8CC000000            mov eax, 000000CCh
  loc_0048169E: E8EDAFF8FF            call 0040C690h ; __vbaChkstk
  loc_004816A3: 53                    push ebx
  loc_004816A4: 56                    push esi
  loc_004816A5: 57                    push edi
  loc_004816A6: 8965E8                mov var_18, esp
  loc_004816A9: C745EC68214000        mov var_14, 00402168h
  loc_004816B0: 8B4508                mov eax, arg_8
  loc_004816B3: 83E001                and eax, 00000001h
  loc_004816B6: 8945F0                mov var_10, eax
  loc_004816B9: 8B4D08                mov ecx, arg_8
  loc_004816BC: 83E1FE                and ecx, FFFFFFFEh
  loc_004816BF: 894D08                mov arg_8, ecx
  loc_004816C2: C745F400000000        mov var_C, 00000000h
  loc_004816C9: 8B5508                mov edx, arg_8
  loc_004816CC: 8B02                  mov eax, [edx]
  loc_004816CE: 8B4D08                mov ecx, arg_8
  loc_004816D1: 51                    push ecx
  loc_004816D2: FF5004                call [eax+00000004h]
  loc_004816D5: C745FC01000000        mov var_4, 00000001h
  loc_004816DC: C745FC02000000        mov var_4, 00000002h
  loc_004816E3: 6A01                  push 00000001h
  loc_004816E5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004816EB: C745FC04000000        mov var_4, 00000004h
  loc_004816F2: 8B550C                mov edx, arg_C
  loc_004816F5: 52                    push edx
  loc_004816F6: 8B4508                mov eax, arg_8
  loc_004816F9: 8B08                  mov ecx, [eax]
  loc_004816FB: 8B5508                mov edx, arg_8
  loc_004816FE: 52                    push edx
  loc_004816FF: FF9114070000          call [ecx+00000714h]
  loc_00481705: 898548FFFFFF          mov var_B8, eax
  loc_0048170B: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_00481712: 7D23                  jge 00481737h
  loc_00481714: 6814070000            push 00000714h
  loc_00481719: 68048A4100            push 00418A04h ; "秢㕭覵乀䆦夸汼�"
  loc_0048171E: 8B4508                mov eax, arg_8
  loc_00481721: 50                    push eax
  loc_00481722: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00481728: 51                    push ecx
  loc_00481729: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048172F: 898520FFFFFF          mov var_E0, eax
  loc_00481735: EB0A                  jmp 00481741h
  loc_00481737: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_00481741: E9FD010000            jmp 00481943h
  loc_00481746: C745FC07000000        mov var_4, 00000007h
  loc_0048174D: BA98A04100            mov edx, 0041A098h ; "txtVl_SuperBingo_KeyPress"
  loc_00481752: 8D4DD8                lea ecx, var_28
  loc_00481755: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0048175B: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00481760: 8D4DDC                lea ecx, var_24
  loc_00481763: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00481769: 8D55D8                lea edx, var_28
  loc_0048176C: 52                    push edx
  loc_0048176D: 8D45DC                lea eax, var_24
  loc_00481770: 50                    push eax
  loc_00481771: E85A720500            call 004D89D0h
  loc_00481776: 898538FFFFFF          mov var_C8, eax
  loc_0048177C: 8D4DD8                lea ecx, var_28
  loc_0048177F: 51                    push ecx
  loc_00481780: 8D55DC                lea edx, var_24
  loc_00481783: 52                    push edx
  loc_00481784: 6A02                  push 00000002h
  loc_00481786: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048178C: 83C40C                add esp, 0000000Ch
  loc_0048178F: 8B8538FFFFFF          mov eax, var_C8
  loc_00481795: 89851CFFFFFF          mov var_E4, eax
  loc_0048179B: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_004817A2: 7424                  jz 004817C8h
  loc_004817A4: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_004817AB: 0F8472010000          jz 00481923h
  loc_004817B1: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_004817B8: 0F8476010000          jz 00481934h
  loc_004817BE: E980010000            jmp 00481943h
  loc_004817C3: E97B010000            jmp 00481943h
  loc_004817C8: C745FC09000000        mov var_4, 00000009h
  loc_004817CF: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004817D5: 50                    push eax
  loc_004817D6: 8D4DD0                lea ecx, var_30
  loc_004817D9: 51                    push ecx
  loc_004817DA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004817E0: 898540FFFFFF          mov var_C0, eax
  loc_004817E6: C7459804000280        mov var_68, 80020004h
  loc_004817ED: C745900A000000        mov var_70, 0000000Ah
  loc_004817F4: C745A804000280        mov var_58, 80020004h
  loc_004817FB: C745A00A000000        mov var_60, 0000000Ah
  loc_00481802: C745B804000280        mov var_48, 80020004h
  loc_00481809: C745B00A000000        mov var_50, 0000000Ah
  loc_00481810: C745C804000280        mov var_38, 80020004h
  loc_00481817: C745C00A000000        mov var_40, 0000000Ah
  loc_0048181E: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00481824: 50                    push eax
  loc_00481825: 8D55D4                lea edx, var_2C
  loc_00481828: 52                    push edx
  loc_00481829: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0048182F: 898548FFFFFF          mov var_B8, eax
  loc_00481835: 8D854CFFFFFF          lea eax, var_B4
  loc_0048183B: 50                    push eax
  loc_0048183C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00481842: 8B11                  mov edx, [ecx]
  loc_00481844: 8B8548FFFFFF          mov eax, var_B8
  loc_0048184A: 50                    push eax
  loc_0048184B: FF521C                call [edx+0000001Ch]
loc_0048184E:   DBE2 fnclex
  loc_00481850: 898544FFFFFF          mov var_BC, eax
  loc_00481856: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0048185D: 7D23                  jge 00481882h
  loc_0048185F: 6A1C                  push 0000001Ch
  loc_00481861: 68D4884100            push 004188D4h
  loc_00481866: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0048186C: 51                    push ecx
  loc_0048186D: 8B9544FFFFFF          mov edx, var_BC
  loc_00481873: 52                    push edx
  loc_00481874: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048187A: 898518FFFFFF          mov var_E8, eax
  loc_00481880: EB0A                  jmp 0048188Ch
  loc_00481882: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0048188C: 8D4590                lea eax, var_70
  loc_0048188F: 50                    push eax
  loc_00481890: 8D4DA0                lea ecx, var_60
  loc_00481893: 51                    push ecx
  loc_00481894: 8D55B0                lea edx, var_50
  loc_00481897: 52                    push edx
  loc_00481898: 8D45C0                lea eax, var_40
  loc_0048189B: 50                    push eax
  loc_0048189C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_004818A2: 51                    push ecx
  loc_004818A3: 8B9540FFFFFF          mov edx, var_C0
  loc_004818A9: 8B02                  mov eax, [edx]
  loc_004818AB: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004818B1: 51                    push ecx
  loc_004818B2: FF5044                call [eax+00000044h]
loc_004818B5:   DBE2 fnclex
  loc_004818B7: 89853CFFFFFF          mov var_C4, eax
  loc_004818BD: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004818C4: 7D23                  jge 004818E9h
  loc_004818C6: 6A44                  push 00000044h
  loc_004818C8: 68D4884100            push 004188D4h
  loc_004818CD: 8B9540FFFFFF          mov edx, var_C0
  loc_004818D3: 52                    push edx
  loc_004818D4: 8B853CFFFFFF          mov eax, var_C4
  loc_004818DA: 50                    push eax
  loc_004818DB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004818E1: 898514FFFFFF          mov var_EC, eax
  loc_004818E7: EB0A                  jmp 004818F3h
  loc_004818E9: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004818F3: 8D4DD0                lea ecx, var_30
  loc_004818F6: 51                    push ecx
  loc_004818F7: 8D55D4                lea edx, var_2C
  loc_004818FA: 52                    push edx
  loc_004818FB: 6A02                  push 00000002h
  loc_004818FD: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00481903: 83C40C                add esp, 0000000Ch
  loc_00481906: 8D4590                lea eax, var_70
  loc_00481909: 50                    push eax
  loc_0048190A: 8D4DA0                lea ecx, var_60
  loc_0048190D: 51                    push ecx
  loc_0048190E: 8D55B0                lea edx, var_50
  loc_00481911: 52                    push edx
  loc_00481912: 8D45C0                lea eax, var_40
  loc_00481915: 50                    push eax
  loc_00481916: 6A04                  push 00000004h
  loc_00481918: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048191E: 83C414                add esp, 00000014h
  loc_00481921: EB20                  jmp 00481943h
  loc_00481923: C745FC0B000000        mov var_4, 0000000Bh
  loc_0048192A: 6AFE                  push FFFFFFFEh
  loc_0048192C: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00481932: EB0F                  jmp 00481943h
  loc_00481934: C745FC0D000000        mov var_4, 0000000Dh
  loc_0048193B: 6AFF                  push FFFFFFFFh
  loc_0048193D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00481943: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00481949: 6893194800            push 00481993h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0048194E: EB42                  jmp 00481992h
  loc_00481950: 8D4DD8                lea ecx, var_28
  loc_00481953: 51                    push ecx
  loc_00481954: 8D55DC                lea edx, var_24
  loc_00481957: 52                    push edx
  loc_00481958: 6A02                  push 00000002h
  loc_0048195A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00481960: 83C40C                add esp, 0000000Ch
  loc_00481963: 8D45D0                lea eax, var_30
  loc_00481966: 50                    push eax
  loc_00481967: 8D4DD4                lea ecx, var_2C
  loc_0048196A: 51                    push ecx
  loc_0048196B: 6A02                  push 00000002h
  loc_0048196D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00481973: 83C40C                add esp, 0000000Ch
  loc_00481976: 8D5590                lea edx, var_70
  loc_00481979: 52                    push edx
  loc_0048197A: 8D45A0                lea eax, var_60
  loc_0048197D: 50                    push eax
  loc_0048197E: 8D4DB0                lea ecx, var_50
  loc_00481981: 51                    push ecx
  loc_00481982: 8D55C0                lea edx, var_40
  loc_00481985: 52                    push edx
  loc_00481986: 6A04                  push 00000004h
  loc_00481988: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048198E: 83C414                add esp, 00000014h
loc_00481991:   C3 ret
loc_00481992:   C3 ret
  loc_00481993: 8B4508                mov eax, arg_8
  loc_00481996: 8B08                  mov ecx, [eax]
  loc_00481998: 8B5508                mov edx, arg_8
  loc_0048199B: 52                    push edx
  loc_0048199C: FF5108                call [ecx+00000008h]
  loc_0048199F: 8B45F0                mov eax, var_10
  loc_004819A2: 8B4DE0                mov ecx, var_20
  loc_004819A5: 64890D00000000        mov fs:[00000000h], ecx
  loc_004819AC: 5F                    pop edi
  loc_004819AD: 5E                    pop esi
  loc_004819AE: 5B                    pop ebx
  loc_004819AF: 8BE5                  mov esp, ebp
  loc_004819B1: 5D                    pop ebp
  loc_004819B2: C20800                retn 0008h
End Sub

Private Sub Proc_2_10_47FC00() '47FC00
  loc_0047FC00: 55                    push ebp
  loc_0047FC01: 8BEC                  mov ebp, esp
  loc_0047FC03: 83EC18                sub esp, 00000018h
  loc_0047FC06: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047FC0B: 64A100000000          mov eax, fs:[00000000h]
  loc_0047FC11: 50                    push eax
  loc_0047FC12: 64892500000000        mov fs:[00000000h], esp
  loc_0047FC19: B8E8000000            mov eax, 000000E8h
  loc_0047FC1E: E86DCAF8FF            call 0040C690h ; __vbaChkstk
  loc_0047FC23: 53                    push ebx
  loc_0047FC24: 56                    push esi
  loc_0047FC25: 57                    push edi
  loc_0047FC26: 8965E8                mov var_18, esp
  loc_0047FC29: C745ECE01C4000        mov var_14, 00401CE0h
  loc_0047FC30: C745F000000000        mov var_10, 00000000h
  loc_0047FC37: C745F400000000        mov var_C, 00000000h
  loc_0047FC3E: C745FC01000000        mov var_4, 00000001h
  loc_0047FC45: C745FC02000000        mov var_4, 00000002h
  loc_0047FC4C: 6A01                  push 00000001h
  loc_0047FC4E: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047FC54: C745FC04000000        mov var_4, 00000004h
  loc_0047FC5B: 8B4508                mov eax, arg_8
  loc_0047FC5E: 8B08                  mov ecx, [eax]
  loc_0047FC60: 8B5508                mov edx, arg_8
  loc_0047FC63: 52                    push edx
  loc_0047FC64: FF91FC020000          call [ecx+000002FCh]
  loc_0047FC6A: 50                    push eax
  loc_0047FC6B: 8D45D4                lea eax, var_2C
  loc_0047FC6E: 50                    push eax
  loc_0047FC6F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FC75: 898548FFFFFF          mov var_B8, eax
  loc_0047FC7B: 8B4D0C                mov ecx, arg_C
  loc_0047FC7E: 668B11                mov dx, [ecx]
  loc_0047FC81: 52                    push edx
  loc_0047FC82: 8B8548FFFFFF          mov eax, var_B8
  loc_0047FC88: 8B08                  mov ecx, [eax]
  loc_0047FC8A: 8B9548FFFFFF          mov edx, var_B8
  loc_0047FC90: 52                    push edx
  loc_0047FC91: FF9194000000          call [ecx+00000094h]
loc_0047FC97:   DBE2 fnclex
  loc_0047FC99: 898544FFFFFF          mov var_BC, eax
  loc_0047FC9F: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047FCA6: 7D26                  jge 0047FCCEh
  loc_0047FCA8: 6894000000            push 00000094h
  loc_0047FCAD: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0047FCB2: 8B8548FFFFFF          mov eax, var_B8
  loc_0047FCB8: 50                    push eax
  loc_0047FCB9: 8B8D44FFFFFF          mov ecx, var_BC
  loc_0047FCBF: 51                    push ecx
  loc_0047FCC0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FCC6: 898520FFFFFF          mov var_E0, eax
  loc_0047FCCC: EB0A                  jmp 0047FCD8h
  loc_0047FCCE: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_0047FCD8: 8D4DD4                lea ecx, var_2C
  loc_0047FCDB: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FCE1: C745FC06000000        mov var_4, 00000006h
  loc_0047FCE8: 8B550C                mov edx, arg_C
  loc_0047FCEB: 895588                mov var_78, edx
  loc_0047FCEE: C745800B400000        mov var_80, 0000400Bh
  loc_0047FCF5: B810000000            mov eax, 00000010h
  loc_0047FCFA: E891C9F8FF            call 0040C690h ; __vbaChkstk
  loc_0047FCFF: 8BC4                  mov eax, esp
  loc_0047FD01: 8B4D80                mov ecx, var_80
  loc_0047FD04: 8908                  mov [eax], ecx
  loc_0047FD06: 8B5584                mov edx, var_7C
  loc_0047FD09: 895004                mov [eax+00000004h], edx
  loc_0047FD0C: 8B4D88                mov ecx, var_78
  loc_0047FD0F: 894808                mov [eax+00000008h], ecx
  loc_0047FD12: 8B558C                mov edx, var_74
  loc_0047FD15: 89500C                mov [eax+0000000Ch], edx
  loc_0047FD18: 680D000180            push 8001000Dh
  loc_0047FD1D: 8B4508                mov eax, arg_8
  loc_0047FD20: 8B08                  mov ecx, [eax]
  loc_0047FD22: 8B5508                mov edx, arg_8
  loc_0047FD25: 52                    push edx
  loc_0047FD26: FF912C030000          call [ecx+0000032Ch]
  loc_0047FD2C: 50                    push eax
  loc_0047FD2D: 8D45D4                lea eax, var_2C
  loc_0047FD30: 50                    push eax
  loc_0047FD31: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FD37: 50                    push eax
  loc_0047FD38: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047FD3E: 8D4DD4                lea ecx, var_2C
  loc_0047FD41: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FD47: C745FC08000000        mov var_4, 00000008h
  loc_0047FD4E: 8B4D08                mov ecx, arg_8
  loc_0047FD51: 8B11                  mov edx, [ecx]
  loc_0047FD53: 8B4508                mov eax, arg_8
  loc_0047FD56: 50                    push eax
  loc_0047FD57: FF9200030000          call [edx+00000300h]
  loc_0047FD5D: 50                    push eax
  loc_0047FD5E: 8D4DD4                lea ecx, var_2C
  loc_0047FD61: 51                    push ecx
  loc_0047FD62: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FD68: 898548FFFFFF          mov var_B8, eax
  loc_0047FD6E: 8B550C                mov edx, arg_C
  loc_0047FD71: 668B02                mov ax, [edx]
  loc_0047FD74: 50                    push eax
  loc_0047FD75: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047FD7B: 8B11                  mov edx, [ecx]
  loc_0047FD7D: 8B8548FFFFFF          mov eax, var_B8
  loc_0047FD83: 50                    push eax
  loc_0047FD84: FF9294000000          call [edx+00000094h]
loc_0047FD8A:   DBE2 fnclex
  loc_0047FD8C: 898544FFFFFF          mov var_BC, eax
  loc_0047FD92: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047FD99: 7D26                  jge 0047FDC1h
  loc_0047FD9B: 6894000000            push 00000094h
  loc_0047FDA0: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0047FDA5: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047FDAB: 51                    push ecx
  loc_0047FDAC: 8B9544FFFFFF          mov edx, var_BC
  loc_0047FDB2: 52                    push edx
  loc_0047FDB3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FDB9: 89851CFFFFFF          mov var_E4, eax
  loc_0047FDBF: EB0A                  jmp 0047FDCBh
  loc_0047FDC1: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0047FDCB: 8D4DD4                lea ecx, var_2C
  loc_0047FDCE: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FDD4: C745FC0A000000        mov var_4, 0000000Ah
  loc_0047FDDB: 8B450C                mov eax, arg_C
  loc_0047FDDE: 894588                mov var_78, eax
  loc_0047FDE1: C745800B400000        mov var_80, 0000400Bh
  loc_0047FDE8: B810000000            mov eax, 00000010h
  loc_0047FDED: E89EC8F8FF            call 0040C690h ; __vbaChkstk
  loc_0047FDF2: 8BCC                  mov ecx, esp
  loc_0047FDF4: 8B5580                mov edx, var_80
  loc_0047FDF7: 8911                  mov [ecx], edx
  loc_0047FDF9: 8B4584                mov eax, var_7C
  loc_0047FDFC: 894104                mov [ecx+00000004h], eax
  loc_0047FDFF: 8B5588                mov edx, var_78
  loc_0047FE02: 895108                mov [ecx+00000008h], edx
  loc_0047FE05: 8B458C                mov eax, var_74
  loc_0047FE08: 89410C                mov [ecx+0000000Ch], eax
  loc_0047FE0B: 680D000180            push 8001000Dh
  loc_0047FE10: 8B4D08                mov ecx, arg_8
  loc_0047FE13: 8B11                  mov edx, [ecx]
  loc_0047FE15: 8B4508                mov eax, arg_8
  loc_0047FE18: 50                    push eax
  loc_0047FE19: FF9234030000          call [edx+00000334h]
  loc_0047FE1F: 50                    push eax
  loc_0047FE20: 8D4DD4                lea ecx, var_2C
  loc_0047FE23: 51                    push ecx
  loc_0047FE24: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FE2A: 50                    push eax
  loc_0047FE2B: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047FE31: 8D4DD4                lea ecx, var_2C
  loc_0047FE34: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FE3A: C745FC0C000000        mov var_4, 0000000Ch
  loc_0047FE41: 8B5508                mov edx, arg_8
  loc_0047FE44: 8B02                  mov eax, [edx]
  loc_0047FE46: 8B4D08                mov ecx, arg_8
  loc_0047FE49: 51                    push ecx
  loc_0047FE4A: FF9004030000          call [eax+00000304h]
  loc_0047FE50: 50                    push eax
  loc_0047FE51: 8D55D4                lea edx, var_2C
  loc_0047FE54: 52                    push edx
  loc_0047FE55: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FE5B: 898548FFFFFF          mov var_B8, eax
  loc_0047FE61: 8B450C                mov eax, arg_C
  loc_0047FE64: 668B08                mov cx, [eax]
  loc_0047FE67: 51                    push ecx
  loc_0047FE68: 8B9548FFFFFF          mov edx, var_B8
  loc_0047FE6E: 8B02                  mov eax, [edx]
  loc_0047FE70: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047FE76: 51                    push ecx
  loc_0047FE77: FF9094000000          call [eax+00000094h]
loc_0047FE7D:   DBE2 fnclex
  loc_0047FE7F: 898544FFFFFF          mov var_BC, eax
  loc_0047FE85: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047FE8C: 7D26                  jge 0047FEB4h
  loc_0047FE8E: 6894000000            push 00000094h
  loc_0047FE93: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0047FE98: 8B9548FFFFFF          mov edx, var_B8
  loc_0047FE9E: 52                    push edx
  loc_0047FE9F: 8B8544FFFFFF          mov eax, var_BC
  loc_0047FEA5: 50                    push eax
  loc_0047FEA6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FEAC: 898518FFFFFF          mov var_E8, eax
  loc_0047FEB2: EB0A                  jmp 0047FEBEh
  loc_0047FEB4: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0047FEBE: 8D4DD4                lea ecx, var_2C
  loc_0047FEC1: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FEC7: C745FC0E000000        mov var_4, 0000000Eh
  loc_0047FECE: 8B4D0C                mov ecx, arg_C
  loc_0047FED1: 894D88                mov var_78, ecx
  loc_0047FED4: C745800B400000        mov var_80, 0000400Bh
  loc_0047FEDB: B810000000            mov eax, 00000010h
  loc_0047FEE0: E8ABC7F8FF            call 0040C690h ; __vbaChkstk
  loc_0047FEE5: 8BD4                  mov edx, esp
  loc_0047FEE7: 8B4580                mov eax, var_80
  loc_0047FEEA: 8902                  mov [edx], eax
  loc_0047FEEC: 8B4D84                mov ecx, var_7C
  loc_0047FEEF: 894A04                mov [edx+00000004h], ecx
  loc_0047FEF2: 8B4588                mov eax, var_78
  loc_0047FEF5: 894208                mov [edx+00000008h], eax
  loc_0047FEF8: 8B4D8C                mov ecx, var_74
  loc_0047FEFB: 894A0C                mov [edx+0000000Ch], ecx
  loc_0047FEFE: 680D000180            push 8001000Dh
  loc_0047FF03: 8B5508                mov edx, arg_8
  loc_0047FF06: 8B02                  mov eax, [edx]
  loc_0047FF08: 8B4D08                mov ecx, arg_8
  loc_0047FF0B: 51                    push ecx
  loc_0047FF0C: FF903C030000          call [eax+0000033Ch]
  loc_0047FF12: 50                    push eax
  loc_0047FF13: 8D55D4                lea edx, var_2C
  loc_0047FF16: 52                    push edx
  loc_0047FF17: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FF1D: 50                    push eax
  loc_0047FF1E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047FF24: 8D4DD4                lea ecx, var_2C
  loc_0047FF27: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FF2D: C745FC10000000        mov var_4, 00000010h
  loc_0047FF34: 8B4508                mov eax, arg_8
  loc_0047FF37: 8B08                  mov ecx, [eax]
  loc_0047FF39: 8B5508                mov edx, arg_8
  loc_0047FF3C: 52                    push edx
  loc_0047FF3D: FF9108030000          call [ecx+00000308h]
  loc_0047FF43: 50                    push eax
  loc_0047FF44: 8D45D4                lea eax, var_2C
  loc_0047FF47: 50                    push eax
  loc_0047FF48: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047FF4E: 898548FFFFFF          mov var_B8, eax
  loc_0047FF54: 8B4D0C                mov ecx, arg_C
  loc_0047FF57: 668B11                mov dx, [ecx]
  loc_0047FF5A: 52                    push edx
  loc_0047FF5B: 8B8548FFFFFF          mov eax, var_B8
  loc_0047FF61: 8B08                  mov ecx, [eax]
  loc_0047FF63: 8B9548FFFFFF          mov edx, var_B8
  loc_0047FF69: 52                    push edx
  loc_0047FF6A: FF9194000000          call [ecx+00000094h]
loc_0047FF70:   DBE2 fnclex
  loc_0047FF72: 898544FFFFFF          mov var_BC, eax
  loc_0047FF78: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047FF7F: 7D26                  jge 0047FFA7h
  loc_0047FF81: 6894000000            push 00000094h
  loc_0047FF86: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0047FF8B: 8B8548FFFFFF          mov eax, var_B8
  loc_0047FF91: 50                    push eax
  loc_0047FF92: 8B8D44FFFFFF          mov ecx, var_BC
  loc_0047FF98: 51                    push ecx
  loc_0047FF99: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FF9F: 898514FFFFFF          mov var_EC, eax
  loc_0047FFA5: EB0A                  jmp 0047FFB1h
  loc_0047FFA7: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0047FFB1: 8D4DD4                lea ecx, var_2C
  loc_0047FFB4: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047FFBA: C745FC12000000        mov var_4, 00000012h
  loc_0047FFC1: 8B550C                mov edx, arg_C
  loc_0047FFC4: 895588                mov var_78, edx
  loc_0047FFC7: C745800B400000        mov var_80, 0000400Bh
  loc_0047FFCE: B810000000            mov eax, 00000010h
  loc_0047FFD3: E8B8C6F8FF            call 0040C690h ; __vbaChkstk
  loc_0047FFD8: 8BC4                  mov eax, esp
  loc_0047FFDA: 8B4D80                mov ecx, var_80
  loc_0047FFDD: 8908                  mov [eax], ecx
  loc_0047FFDF: 8B5584                mov edx, var_7C
  loc_0047FFE2: 895004                mov [eax+00000004h], edx
  loc_0047FFE5: 8B4D88                mov ecx, var_78
  loc_0047FFE8: 894808                mov [eax+00000008h], ecx
  loc_0047FFEB: 8B558C                mov edx, var_74
  loc_0047FFEE: 89500C                mov [eax+0000000Ch], edx
  loc_0047FFF1: 680D000180            push 8001000Dh
  loc_0047FFF6: 8B4508                mov eax, arg_8
  loc_0047FFF9: 8B08                  mov ecx, [eax]
  loc_0047FFFB: 8B5508                mov edx, arg_8
  loc_0047FFFE: 52                    push edx
  loc_0047FFFF: FF9144030000          call [ecx+00000344h]
  loc_00480005: 50                    push eax
  loc_00480006: 8D45D4                lea eax, var_2C
  loc_00480009: 50                    push eax
  loc_0048000A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480010: 50                    push eax
  loc_00480011: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00480017: 8D4DD4                lea ecx, var_2C
  loc_0048001A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00480020: C745FC14000000        mov var_4, 00000014h
  loc_00480027: 8B4D08                mov ecx, arg_8
  loc_0048002A: 8B11                  mov edx, [ecx]
  loc_0048002C: 8B4508                mov eax, arg_8
  loc_0048002F: 50                    push eax
  loc_00480030: FF920C030000          call [edx+0000030Ch]
  loc_00480036: 50                    push eax
  loc_00480037: 8D4DD4                lea ecx, var_2C
  loc_0048003A: 51                    push ecx
  loc_0048003B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480041: 898548FFFFFF          mov var_B8, eax
  loc_00480047: 8B550C                mov edx, arg_C
  loc_0048004A: 668B02                mov ax, [edx]
  loc_0048004D: 50                    push eax
  loc_0048004E: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480054: 8B11                  mov edx, [ecx]
  loc_00480056: 8B8548FFFFFF          mov eax, var_B8
  loc_0048005C: 50                    push eax
  loc_0048005D: FF9294000000          call [edx+00000094h]
loc_00480063:   DBE2 fnclex
  loc_00480065: 898544FFFFFF          mov var_BC, eax
  loc_0048006B: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00480072: 7D26                  jge 0048009Ah
  loc_00480074: 6894000000            push 00000094h
  loc_00480079: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0048007E: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480084: 51                    push ecx
  loc_00480085: 8B9544FFFFFF          mov edx, var_BC
  loc_0048008B: 52                    push edx
  loc_0048008C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480092: 898510FFFFFF          mov var_F0, eax
  loc_00480098: EB0A                  jmp 004800A4h
  loc_0048009A: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_004800A4: 8D4DD4                lea ecx, var_2C
  loc_004800A7: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004800AD: C745FC16000000        mov var_4, 00000016h
  loc_004800B4: 8B450C                mov eax, arg_C
  loc_004800B7: 894588                mov var_78, eax
  loc_004800BA: C745800B400000        mov var_80, 0000400Bh
  loc_004800C1: B810000000            mov eax, 00000010h
  loc_004800C6: E8C5C5F8FF            call 0040C690h ; __vbaChkstk
  loc_004800CB: 8BCC                  mov ecx, esp
  loc_004800CD: 8B5580                mov edx, var_80
  loc_004800D0: 8911                  mov [ecx], edx
  loc_004800D2: 8B4584                mov eax, var_7C
  loc_004800D5: 894104                mov [ecx+00000004h], eax
  loc_004800D8: 8B5588                mov edx, var_78
  loc_004800DB: 895108                mov [ecx+00000008h], edx
  loc_004800DE: 8B458C                mov eax, var_74
  loc_004800E1: 89410C                mov [ecx+0000000Ch], eax
  loc_004800E4: 680D000180            push 8001000Dh
  loc_004800E9: 8B4D08                mov ecx, arg_8
  loc_004800EC: 8B11                  mov edx, [ecx]
  loc_004800EE: 8B4508                mov eax, arg_8
  loc_004800F1: 50                    push eax
  loc_004800F2: FF924C030000          call [edx+0000034Ch]
  loc_004800F8: 50                    push eax
  loc_004800F9: 8D4DD4                lea ecx, var_2C
  loc_004800FC: 51                    push ecx
  loc_004800FD: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480103: 50                    push eax
  loc_00480104: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0048010A: 8D4DD4                lea ecx, var_2C
  loc_0048010D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00480113: C745FC18000000        mov var_4, 00000018h
  loc_0048011A: 8B5508                mov edx, arg_8
  loc_0048011D: 8B02                  mov eax, [edx]
  loc_0048011F: 8B4D08                mov ecx, arg_8
  loc_00480122: 51                    push ecx
  loc_00480123: FF9010030000          call [eax+00000310h]
  loc_00480129: 50                    push eax
  loc_0048012A: 8D55D4                lea edx, var_2C
  loc_0048012D: 52                    push edx
  loc_0048012E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480134: 898548FFFFFF          mov var_B8, eax
  loc_0048013A: 8B450C                mov eax, arg_C
  loc_0048013D: 668B08                mov cx, [eax]
  loc_00480140: 51                    push ecx
  loc_00480141: 8B9548FFFFFF          mov edx, var_B8
  loc_00480147: 8B02                  mov eax, [edx]
  loc_00480149: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0048014F: 51                    push ecx
  loc_00480150: FF9094000000          call [eax+00000094h]
loc_00480156:   DBE2 fnclex
  loc_00480158: 898544FFFFFF          mov var_BC, eax
  loc_0048015E: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00480165: 7D26                  jge 0048018Dh
  loc_00480167: 6894000000            push 00000094h
  loc_0048016C: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_00480171: 8B9548FFFFFF          mov edx, var_B8
  loc_00480177: 52                    push edx
  loc_00480178: 8B8544FFFFFF          mov eax, var_BC
  loc_0048017E: 50                    push eax
  loc_0048017F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480185: 89850CFFFFFF          mov var_F4, eax
  loc_0048018B: EB0A                  jmp 00480197h
  loc_0048018D: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_00480197: 8D4DD4                lea ecx, var_2C
  loc_0048019A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004801A0: C745FC1A000000        mov var_4, 0000001Ah
  loc_004801A7: 8B4D0C                mov ecx, arg_C
  loc_004801AA: 894D88                mov var_78, ecx
  loc_004801AD: C745800B400000        mov var_80, 0000400Bh
  loc_004801B4: B810000000            mov eax, 00000010h
  loc_004801B9: E8D2C4F8FF            call 0040C690h ; __vbaChkstk
  loc_004801BE: 8BD4                  mov edx, esp
  loc_004801C0: 8B4580                mov eax, var_80
  loc_004801C3: 8902                  mov [edx], eax
  loc_004801C5: 8B4D84                mov ecx, var_7C
  loc_004801C8: 894A04                mov [edx+00000004h], ecx
  loc_004801CB: 8B4588                mov eax, var_78
  loc_004801CE: 894208                mov [edx+00000008h], eax
  loc_004801D1: 8B4D8C                mov ecx, var_74
  loc_004801D4: 894A0C                mov [edx+0000000Ch], ecx
  loc_004801D7: 680D000180            push 8001000Dh
  loc_004801DC: 8B5508                mov edx, arg_8
  loc_004801DF: 8B02                  mov eax, [edx]
  loc_004801E1: 8B4D08                mov ecx, arg_8
  loc_004801E4: 51                    push ecx
  loc_004801E5: FF9054030000          call [eax+00000354h]
  loc_004801EB: 50                    push eax
  loc_004801EC: 8D55D4                lea edx, var_2C
  loc_004801EF: 52                    push edx
  loc_004801F0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004801F6: 50                    push eax
  loc_004801F7: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004801FD: 8D4DD4                lea ecx, var_2C
  loc_00480200: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00480206: C745FC1C000000        mov var_4, 0000001Ch
  loc_0048020D: 8B4508                mov eax, arg_8
  loc_00480210: 8B08                  mov ecx, [eax]
  loc_00480212: 8B5508                mov edx, arg_8
  loc_00480215: 52                    push edx
  loc_00480216: FF9114030000          call [ecx+00000314h]
  loc_0048021C: 50                    push eax
  loc_0048021D: 8D45D4                lea eax, var_2C
  loc_00480220: 50                    push eax
  loc_00480221: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00480227: 898548FFFFFF          mov var_B8, eax
  loc_0048022D: 8B4D0C                mov ecx, arg_C
  loc_00480230: 668B11                mov dx, [ecx]
  loc_00480233: 52                    push edx
  loc_00480234: 8B8548FFFFFF          mov eax, var_B8
  loc_0048023A: 8B08                  mov ecx, [eax]
  loc_0048023C: 8B9548FFFFFF          mov edx, var_B8
  loc_00480242: 52                    push edx
  loc_00480243: FF9194000000          call [ecx+00000094h]
loc_00480249:   DBE2 fnclex
  loc_0048024B: 898544FFFFFF          mov var_BC, eax
  loc_00480251: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00480258: 7D26                  jge 00480280h
  loc_0048025A: 6894000000            push 00000094h
  loc_0048025F: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_00480264: 8B8548FFFFFF          mov eax, var_B8
  loc_0048026A: 50                    push eax
  loc_0048026B: 8B8D44FFFFFF          mov ecx, var_BC
  loc_00480271: 51                    push ecx
  loc_00480272: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480278: 898508FFFFFF          mov var_F8, eax
  loc_0048027E: EB0A                  jmp 0048028Ah
  loc_00480280: C78508FFFFFF00000000  mov var_F8, 00000000h
  loc_0048028A: 8D4DD4                lea ecx, var_2C
  loc_0048028D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00480293: C745FC1E000000        mov var_4, 0000001Eh
  loc_0048029A: 8B550C                mov edx, arg_C
  loc_0048029D: 895588                mov var_78, edx
  loc_004802A0: C745800B400000        mov var_80, 0000400Bh
  loc_004802A7: B810000000            mov eax, 00000010h
  loc_004802AC: E8DFC3F8FF            call 0040C690h ; __vbaChkstk
  loc_004802B1: 8BC4                  mov eax, esp
  loc_004802B3: 8B4D80                mov ecx, var_80
  loc_004802B6: 8908                  mov [eax], ecx
  loc_004802B8: 8B5584                mov edx, var_7C
  loc_004802BB: 895004                mov [eax+00000004h], edx
  loc_004802BE: 8B4D88                mov ecx, var_78
  loc_004802C1: 894808                mov [eax+00000008h], ecx
  loc_004802C4: 8B558C                mov edx, var_74
  loc_004802C7: 89500C                mov [eax+0000000Ch], edx
  loc_004802CA: 680D000180            push 8001000Dh
  loc_004802CF: 8B4508                mov eax, arg_8
  loc_004802D2: 8B08                  mov ecx, [eax]
  loc_004802D4: 8B5508                mov edx, arg_8
  loc_004802D7: 52                    push edx
  loc_004802D8: FF915C030000          call [ecx+0000035Ch]
  loc_004802DE: 50                    push eax
  loc_004802DF: 8D45D4                lea eax, var_2C
  loc_004802E2: 50                    push eax
  loc_004802E3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004802E9: 50                    push eax
  loc_004802EA: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004802F0: 8D4DD4                lea ecx, var_2C
  loc_004802F3: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004802F9: C745FC20000000        mov var_4, 00000020h
  loc_00480300: 8B4D08                mov ecx, arg_8
  loc_00480303: 8B11                  mov edx, [ecx]
  loc_00480305: 8B4508                mov eax, arg_8
  loc_00480308: 50                    push eax
  loc_00480309: FF9218030000          call [edx+00000318h]
  loc_0048030F: 50                    push eax
  loc_00480310: 8D4DD4                lea ecx, var_2C
  loc_00480313: 51                    push ecx
  loc_00480314: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0048031A: 898548FFFFFF          mov var_B8, eax
  loc_00480320: 8B550C                mov edx, arg_C
  loc_00480323: 668B02                mov ax, [edx]
  loc_00480326: 50                    push eax
  loc_00480327: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0048032D: 8B11                  mov edx, [ecx]
  loc_0048032F: 8B8548FFFFFF          mov eax, var_B8
  loc_00480335: 50                    push eax
  loc_00480336: FF9294000000          call [edx+00000094h]
loc_0048033C:   DBE2 fnclex
  loc_0048033E: 898544FFFFFF          mov var_BC, eax
  loc_00480344: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0048034B: 7D26                  jge 00480373h
  loc_0048034D: 6894000000            push 00000094h
  loc_00480352: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_00480357: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0048035D: 51                    push ecx
  loc_0048035E: 8B9544FFFFFF          mov edx, var_BC
  loc_00480364: 52                    push edx
  loc_00480365: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048036B: 898504FFFFFF          mov var_FC, eax
  loc_00480371: EB0A                  jmp 0048037Dh
  loc_00480373: C78504FFFFFF00000000  mov var_FC, 00000000h
  loc_0048037D: 8D4DD4                lea ecx, var_2C
  loc_00480380: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00480386: C745FC22000000        mov var_4, 00000022h
  loc_0048038D: 8B450C                mov eax, arg_C
  loc_00480390: 894588                mov var_78, eax
  loc_00480393: C745800B400000        mov var_80, 0000400Bh
  loc_0048039A: B810000000            mov eax, 00000010h
  loc_0048039F: E8ECC2F8FF            call 0040C690h ; __vbaChkstk
  loc_004803A4: 8BCC                  mov ecx, esp
  loc_004803A6: 8B5580                mov edx, var_80
  loc_004803A9: 8911                  mov [ecx], edx
  loc_004803AB: 8B4584                mov eax, var_7C
  loc_004803AE: 894104                mov [ecx+00000004h], eax
  loc_004803B1: 8B5588                mov edx, var_78
  loc_004803B4: 895108                mov [ecx+00000008h], edx
  loc_004803B7: 8B458C                mov eax, var_74
  loc_004803BA: 89410C                mov [ecx+0000000Ch], eax
  loc_004803BD: 680D000180            push 8001000Dh
  loc_004803C2: 8B4D08                mov ecx, arg_8
  loc_004803C5: 8B11                  mov edx, [ecx]
  loc_004803C7: 8B4508                mov eax, arg_8
  loc_004803CA: 50                    push eax
  loc_004803CB: FF9264030000          call [edx+00000364h]
  loc_004803D1: 50                    push eax
  loc_004803D2: 8D4DD4                lea ecx, var_2C
  loc_004803D5: 51                    push ecx
  loc_004803D6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004803DC: 50                    push eax
  loc_004803DD: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004803E3: 8D4DD4                lea ecx, var_2C
  loc_004803E6: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004803EC: E9FD010000            jmp 004805EEh
  loc_004803F1: C745FC25000000        mov var_4, 00000025h
  loc_004803F8: BA489F4100            mov edx, 00419F48h ; "HabilitaControles"
  loc_004803FD: 8D4DD8                lea ecx, var_28
  loc_00480400: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480406: BAF8834100            mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0048040B: 8D4DDC                lea ecx, var_24
  loc_0048040E: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00480414: 8D55D8                lea edx, var_28
  loc_00480417: 52                    push edx
  loc_00480418: 8D45DC                lea eax, var_24
  loc_0048041B: 50                    push eax
  loc_0048041C: E8AF850500            call 004D89D0h
  loc_00480421: 898538FFFFFF          mov var_C8, eax
  loc_00480427: 8D4DD8                lea ecx, var_28
  loc_0048042A: 51                    push ecx
  loc_0048042B: 8D55DC                lea edx, var_24
  loc_0048042E: 52                    push edx
  loc_0048042F: 6A02                  push 00000002h
  loc_00480431: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00480437: 83C40C                add esp, 0000000Ch
  loc_0048043A: 8B8538FFFFFF          mov eax, var_C8
  loc_00480440: 898500FFFFFF          mov var_100, eax
  loc_00480446: 83BD00FFFFFF03        cmp var_100, 00000003h
  loc_0048044D: 7424                  jz 00480473h
  loc_0048044F: 83BD00FFFFFF04        cmp var_100, 00000004h
  loc_00480456: 0F8472010000          jz 004805CEh
  loc_0048045C: 83BD00FFFFFF05        cmp var_100, 00000005h
  loc_00480463: 0F8476010000          jz 004805DFh
  loc_00480469: E980010000            jmp 004805EEh
  loc_0048046E: E97B010000            jmp 004805EEh
  loc_00480473: C745FC27000000        mov var_4, 00000027h
  loc_0048047A: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00480480: 50                    push eax
  loc_00480481: 8D4DD0                lea ecx, var_30
  loc_00480484: 51                    push ecx
  loc_00480485: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0048048B: 898540FFFFFF          mov var_C0, eax
  loc_00480491: C7459804000280        mov var_68, 80020004h
  loc_00480498: C745900A000000        mov var_70, 0000000Ah
  loc_0048049F: C745A804000280        mov var_58, 80020004h
  loc_004804A6: C745A00A000000        mov var_60, 0000000Ah
  loc_004804AD: C745B804000280        mov var_48, 80020004h
  loc_004804B4: C745B00A000000        mov var_50, 0000000Ah
  loc_004804BB: C745C804000280        mov var_38, 80020004h
  loc_004804C2: C745C00A000000        mov var_40, 0000000Ah
  loc_004804C9: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004804CF: 50                    push eax
  loc_004804D0: 8D55D4                lea edx, var_2C
  loc_004804D3: 52                    push edx
  loc_004804D4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004804DA: 898548FFFFFF          mov var_B8, eax
  loc_004804E0: 8D854CFFFFFF          lea eax, var_B4
  loc_004804E6: 50                    push eax
  loc_004804E7: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004804ED: 8B11                  mov edx, [ecx]
  loc_004804EF: 8B8548FFFFFF          mov eax, var_B8
  loc_004804F5: 50                    push eax
  loc_004804F6: FF521C                call [edx+0000001Ch]
loc_004804F9:   DBE2 fnclex
  loc_004804FB: 898544FFFFFF          mov var_BC, eax
  loc_00480501: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00480508: 7D23                  jge 0048052Dh
  loc_0048050A: 6A1C                  push 0000001Ch
  loc_0048050C: 68D4884100            push 004188D4h
  loc_00480511: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00480517: 51                    push ecx
  loc_00480518: 8B9544FFFFFF          mov edx, var_BC
  loc_0048051E: 52                    push edx
  loc_0048051F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00480525: 8985FCFEFFFF          mov var_104, eax
  loc_0048052B: EB0A                  jmp 00480537h
  loc_0048052D: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_00480537: 8D4590                lea eax, var_70
  loc_0048053A: 50                    push eax
  loc_0048053B: 8D4DA0                lea ecx, var_60
  loc_0048053E: 51                    push ecx
  loc_0048053F: 8D55B0                lea edx, var_50
  loc_00480542: 52                    push edx
  loc_00480543: 8D45C0                lea eax, var_40
  loc_00480546: 50                    push eax
  loc_00480547: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0048054D: 51                    push ecx
  loc_0048054E: 8B9540FFFFFF          mov edx, var_C0
  loc_00480554: 8B02                  mov eax, [edx]
  loc_00480556: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0048055C: 51                    push ecx
  loc_0048055D: FF5044                call [eax+00000044h]
loc_00480560:   DBE2 fnclex
  loc_00480562: 89853CFFFFFF          mov var_C4, eax
  loc_00480568: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0048056F: 7D23                  jge 00480594h
  loc_00480571: 6A44                  push 00000044h
  loc_00480573: 68D4884100            push 004188D4h
  loc_00480578: 8B9540FFFFFF          mov edx, var_C0
  loc_0048057E: 52                    push edx
  loc_0048057F: 8B853CFFFFFF          mov eax, var_C4
  loc_00480585: 50                    push eax
  loc_00480586: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048058C: 8985F8FEFFFF          mov var_108, eax
  loc_00480592: EB0A                  jmp 0048059Eh
  loc_00480594: C785F8FEFFFF00000000  mov var_108, 00000000h
  loc_0048059E: 8D4DD0                lea ecx, var_30
  loc_004805A1: 51                    push ecx
  loc_004805A2: 8D55D4                lea edx, var_2C
  loc_004805A5: 52                    push edx
  loc_004805A6: 6A02                  push 00000002h
  loc_004805A8: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004805AE: 83C40C                add esp, 0000000Ch
  loc_004805B1: 8D4590                lea eax, var_70
  loc_004805B4: 50                    push eax
  loc_004805B5: 8D4DA0                lea ecx, var_60
  loc_004805B8: 51                    push ecx
  loc_004805B9: 8D55B0                lea edx, var_50
  loc_004805BC: 52                    push edx
  loc_004805BD: 8D45C0                lea eax, var_40
  loc_004805C0: 50                    push eax
  loc_004805C1: 6A04                  push 00000004h
  loc_004805C3: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004805C9: 83C414                add esp, 00000014h
  loc_004805CC: EB20                  jmp 004805EEh
  loc_004805CE: C745FC29000000        mov var_4, 00000029h
  loc_004805D5: 6AFE                  push FFFFFFFEh
  loc_004805D7: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004805DD: EB0F                  jmp 004805EEh
  loc_004805DF: C745FC2B000000        mov var_4, 0000002Bh
  loc_004805E6: 6AFF                  push FFFFFFFFh
  loc_004805E8: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004805EE: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004805F4: 683E064800            push 0048063Eh ; "쀳䶋擠ඉ"
  loc_004805F9: EB42                  jmp 0048063Dh
  loc_004805FB: 8D4DD8                lea ecx, var_28
  loc_004805FE: 51                    push ecx
  loc_004805FF: 8D55DC                lea edx, var_24
  loc_00480602: 52                    push edx
  loc_00480603: 6A02                  push 00000002h
  loc_00480605: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048060B: 83C40C                add esp, 0000000Ch
  loc_0048060E: 8D45D0                lea eax, var_30
  loc_00480611: 50                    push eax
  loc_00480612: 8D4DD4                lea ecx, var_2C
  loc_00480615: 51                    push ecx
  loc_00480616: 6A02                  push 00000002h
  loc_00480618: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0048061E: 83C40C                add esp, 0000000Ch
  loc_00480621: 8D5590                lea edx, var_70
  loc_00480624: 52                    push edx
  loc_00480625: 8D45A0                lea eax, var_60
  loc_00480628: 50                    push eax
  loc_00480629: 8D4DB0                lea ecx, var_50
  loc_0048062C: 51                    push ecx
  loc_0048062D: 8D55C0                lea edx, var_40
  loc_00480630: 52                    push edx
  loc_00480631: 6A04                  push 00000004h
  loc_00480633: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00480639: 83C414                add esp, 00000014h
loc_0048063C:   C3 ret
loc_0048063D:   C3 ret
  loc_0048063E: 33C0                  xor eax, eax
  loc_00480640: 8B4DE0                mov ecx, var_20
  loc_00480643: 64890D00000000        mov fs:[00000000h], ecx
  loc_0048064A: 5F                    pop edi
  loc_0048064B: 5E                    pop esi
  loc_0048064C: 5B                    pop ebx
  loc_0048064D: 8BE5                  mov esp, ebp
  loc_0048064F: 5D                    pop ebp
  loc_00480650: C20800                retn 0008h
End Sub

Private Sub Proc_2_11_4819C0() '4819C0
  loc_004819C0: 55                    push ebp
  loc_004819C1: 8BEC                  mov ebp, esp
  loc_004819C3: 83EC08                sub esp, 00000008h
  loc_004819C6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004819CB: 64A100000000          mov eax, fs:[00000000h]
  loc_004819D1: 50                    push eax
  loc_004819D2: 64892500000000        mov fs:[00000000h], esp
  loc_004819D9: 83EC28                sub esp, 00000028h
  loc_004819DC: 53                    push ebx
  loc_004819DD: 56                    push esi
  loc_004819DE: 57                    push edi
  loc_004819DF: 8965F8                mov var_8, esp
  loc_004819E2: C745FC08224000        mov var_4, 00402208h
  loc_004819E9: 33F6                  xor esi, esi
  loc_004819EB: 8D45DC                lea eax, var_24
  loc_004819EE: 56                    push esi
  loc_004819EF: 56                    push esi
  loc_004819F0: 6A01                  push 00000001h
  loc_004819F2: 56                    push esi
  loc_004819F3: 50                    push eax
  loc_004819F4: 6A10                  push 00000010h
  loc_004819F6: 6880080000            push 00000880h
  loc_004819FB: 8975E0                mov var_20, esi
  loc_004819FE: 8975DC                mov var_24, esi
  loc_00481A01: 8975CC                mov var_34, esi
  loc_00481A04: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_00481A0A: 8B45DC                mov eax, var_24
  loc_00481A0D: C745D4608F4100        mov var_2C, 00418F60h ; "Empty"
  loc_00481A14: C745CC08000000        mov var_34, 00000008h
  loc_00481A1B: 83C41C                add esp, 0000001Ch
  loc_00481A1E: 8B4814                mov ecx, [eax+00000014h]
  loc_00481A21: 8D55CC                lea edx, var_34
  loc_00481A24: C1E104                shl ecx, 04h
  loc_00481A27: 8BF9                  mov edi, ecx
  loc_00481A29: 8B480C                mov ecx, [eax+0000000Ch]
  loc_00481A2C: 2BCF                  sub ecx, edi
  loc_00481A2E: FF1530134000          call [00401330h] ; __vbaVarCopy
  loc_00481A34: 8D55DC                lea edx, var_24
  loc_00481A37: 8D45E0                lea eax, var_20
  loc_00481A3A: 52                    push edx
  loc_00481A3B: 50                    push eax
  loc_00481A3C: FF15F8114000          call [004011F8h] ; rtcArray
  loc_00481A42: 8D4DDC                lea ecx, var_24
  loc_00481A45: 51                    push ecx
  loc_00481A46: 56                    push esi
  loc_00481A47: FF1554114000          call [00401154h] ; __vbaErase
  loc_00481A4D: 8D55E0                lea edx, var_20
  loc_00481A50: B938C04D00            mov ecx, 004DC038h
  loc_00481A55: FF1528104000          call [00401028h] ; __vbaVarMove
  loc_00481A5B: 68791A4800            push 00481A79h ; "䶋忰㍞擀ඉ"
  loc_00481A60: EB16                  jmp 00481A78h
  loc_00481A62: 8D4DE0                lea ecx, var_20
  loc_00481A65: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00481A6B: 8D55DC                lea edx, var_24
  loc_00481A6E: 52                    push edx
  loc_00481A6F: 6A00                  push 00000000h
  loc_00481A71: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_00481A77:   C3 ret
loc_00481A78:   C3 ret
  loc_00481A79: 8B4DF0                mov ecx, var_10
  loc_00481A7C: 5F                    pop edi
  loc_00481A7D: 5E                    pop esi
  loc_00481A7E: 33C0                  xor eax, eax
  loc_00481A80: 64890D00000000        mov fs:[00000000h], ecx
  loc_00481A87: 5B                    pop ebx
  loc_00481A88: 8BE5                  mov esp, ebp
  loc_00481A8A: 5D                    pop ebp
  loc_00481A8B: C20400                retn 0004h
End Sub
