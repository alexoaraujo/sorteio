VERSION 5.00
Object = "{49CBFCC0-1337-11D2-9BBF-00A024695830}#1.0#0"; "tinumb6.ocx"
Object = "{66A5AC41-25A9-11D2-9BBF-00A024695830}#1.0#0"; "titime6.ocx"
Object = "{A49CE0E0-C0F9-11D2-B0EA-00A024695830}#1.0#0"; "tidate6.ocx"
Begin VB.Form frmProgramacao 
   Caption         =   "Programa��o Di�ria das Rodadas"
   ClientHeight    =   5745
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6615
   ClipControls    =   0   'False
   ControlBox      =   0   'False
   LinkTopic       =   "Form1"
   ScaleHeight     =   5745
   ScaleWidth      =   6615
   StartUpPosition =   2  'CenterScreen
   Begin TDBDate6Ctl.TDBDate txtDataInicio 
      Height          =   300
      Left            =   120
      TabIndex        =   0
      Top             =   240
      Width           =   1305
      _Version        =   65536
      _ExtentX        =   2302
      _ExtentY        =   529
      Calendar        =   "frmProgramacao.frx":0000
      Caption         =   "frmProgramacao.frx":0118
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":0184
      Keys            =   "frmProgramacao.frx":01A2
      Spin            =   "frmProgramacao.frx":0200
      AlignHorizontal =   0
      AlignVertical   =   2
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      CursorPosition  =   0
      DataProperty    =   0
      DisplayFormat   =   "dd/mm/yyyy"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      FirstMonth      =   4
      ForeColor       =   -2147483640
      Format          =   "dd/mm/yyyy"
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
      PromptChar      =   " "
      ReadOnly        =   0
      ShowContextMenu =   1
      ShowLiterals    =   0
      TabAction       =   0
      Text            =   "11/01/2002"
      ValidateMode    =   0
      ValueVT         =   1414397959
      Value           =   37267
      CenturyMode     =   0
   End
   Begin TDBTime6Ctl.TDBTime txtHoraInicio 
      Height          =   300
      Left            =   1440
      TabIndex        =   1
      Top             =   240
      Width           =   1095
      _Version        =   65536
      _ExtentX        =   1931
      _ExtentY        =   529
      Caption         =   "frmProgramacao.frx":0228
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Keys            =   "frmProgramacao.frx":0294
      Spin            =   "frmProgramacao.frx":02E4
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
      Text            =   "15:00:00"
      ValidateMode    =   0
      ValueVT         =   1549008903
      Value           =   0.625
   End
   Begin TDBTime6Ctl.TDBTime txtHoraFim 
      Height          =   300
      Left            =   4200
      TabIndex        =   3
      Top             =   240
      Width           =   1095
      _Version        =   65536
      _ExtentX        =   1931
      _ExtentY        =   529
      Caption         =   "frmProgramacao.frx":030C
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Keys            =   "frmProgramacao.frx":0378
      Spin            =   "frmProgramacao.frx":03C8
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
      Text            =   "23:59:59"
      ValidateMode    =   0
      ValueVT         =   1549008903
      Value           =   0.999988425925926
   End
   Begin TDBNumber6Ctl.TDBNumber txtVl_Cartela 
      Height          =   315
      Left            =   1440
      TabIndex        =   9
      Top             =   720
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":03F0
      Caption         =   "frmProgramacao.frx":0410
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":047C
      Keys            =   "frmProgramacao.frx":049A
      Spin            =   "frmProgramacao.frx":04E4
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
   Begin TDBNumber6Ctl.TDBNumber txtQt_BolaMaxima 
      Height          =   315
      Left            =   4800
      TabIndex        =   13
      Top             =   720
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":050C
      Caption         =   "frmProgramacao.frx":052C
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":0598
      Keys            =   "frmProgramacao.frx":05B6
      Spin            =   "frmProgramacao.frx":0600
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
   Begin TDBNumber6Ctl.TDBNumber txtVl_Serie 
      Height          =   315
      Left            =   1440
      TabIndex        =   10
      Top             =   1080
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":0628
      Caption         =   "frmProgramacao.frx":0648
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":06B4
      Keys            =   "frmProgramacao.frx":06D2
      Spin            =   "frmProgramacao.frx":071C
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
   Begin TDBNumber6Ctl.TDBNumber txtVl_Linha 
      Height          =   315
      Left            =   1440
      TabIndex        =   11
      Top             =   1440
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":0744
      Caption         =   "frmProgramacao.frx":0764
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":07D0
      Keys            =   "frmProgramacao.frx":07EE
      Spin            =   "frmProgramacao.frx":0838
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
   Begin TDBNumber6Ctl.TDBNumber txtVl_Bingo 
      Height          =   315
      Left            =   1440
      TabIndex        =   12
      Top             =   1800
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":0860
      Caption         =   "frmProgramacao.frx":0880
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":08EC
      Keys            =   "frmProgramacao.frx":090A
      Spin            =   "frmProgramacao.frx":0954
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
      Height          =   315
      Left            =   4800
      TabIndex        =   16
      Top             =   1800
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":097C
      Caption         =   "frmProgramacao.frx":099C
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":0A08
      Keys            =   "frmProgramacao.frx":0A26
      Spin            =   "frmProgramacao.frx":0A70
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
   Begin TDBNumber6Ctl.TDBNumber txtIntervalo 
      Height          =   300
      Left            =   4800
      TabIndex        =   18
      Top             =   2250
      Width           =   735
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calculator      =   "frmProgramacao.frx":0A98
      Caption         =   "frmProgramacao.frx":0AB8
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":0B24
      Keys            =   "frmProgramacao.frx":0B42
      Spin            =   "frmProgramacao.frx":0B8C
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
   Begin TDBTime6Ctl.TDBTime txtHr_Inicio 
      Height          =   300
      Left            =   2280
      TabIndex        =   19
      Top             =   2280
      Width           =   1095
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Caption         =   "frmProgramacao.frx":0BB4
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Keys            =   "frmProgramacao.frx":0C20
      Spin            =   "frmProgramacao.frx":0C70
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
      Text            =   ""
      ValidateMode    =   0
      ValueVT         =   7
      Value           =   0.915428240740741
   End
   Begin TDBTime6Ctl.TDBTime txtHr_Fim 
      Height          =   300
      Left            =   2280
      TabIndex        =   20
      Top             =   2640
      Width           =   1095
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Caption         =   "frmProgramacao.frx":0C98
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Keys            =   "frmProgramacao.frx":0D04
      Spin            =   "frmProgramacao.frx":0D54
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
      Text            =   ""
      ValidateMode    =   0
      ValueVT         =   6815751
      Value           =   0.915428240740741
   End
   Begin TDBDate6Ctl.TDBDate txtDataFim 
      Height          =   300
      Left            =   2880
      TabIndex        =   2
      Top             =   240
      Width           =   1305
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calendar        =   "frmProgramacao.frx":0D7C
      Caption         =   "frmProgramacao.frx":0E94
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":0F00
      Keys            =   "frmProgramacao.frx":0F1E
      Spin            =   "frmProgramacao.frx":0F7C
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
      Text            =   ""
      ValidateMode    =   0
      ValueVT         =   1398079495
      Value           =   46387
      CenturyMode     =   0
   End
   Begin TDBDate6Ctl.TDBDate txtDt_Inicio 
      Height          =   300
      Left            =   960
      TabIndex        =   37
      Top             =   2280
      Width           =   1305
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calendar        =   "frmProgramacao.frx":0FA4
      Caption         =   "frmProgramacao.frx":10BC
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":1128
      Keys            =   "frmProgramacao.frx":1146
      Spin            =   "frmProgramacao.frx":11A4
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
      Text            =   ""
      ValidateMode    =   0
      ValueVT         =   7
      Value           =   46387
      CenturyMode     =   0
   End
   Begin TDBDate6Ctl.TDBDate txtDt_Fim 
      Height          =   300
      Left            =   960
      TabIndex        =   38
      Top             =   2640
      Width           =   1305
      _Version        =   65536
      _ExtentX        =   2117
      _ExtentY        =   873
      Calendar        =   "frmProgramacao.frx":11CC
      Caption         =   "frmProgramacao.frx":12E4
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmProgramacao.frx":1350
      Keys            =   "frmProgramacao.frx":136E
      Spin            =   "frmProgramacao.frx":13CC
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
      Text            =   ""
      ValidateMode    =   0
      ValueVT         =   6815751
      Value           =   46387
      CenturyMode     =   0
   End
   Begin VB.Label lblQtInconsistencias 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "H� XXX Inconsist�ncias"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000080&
      Height          =   375
      Left            =   600
      TabIndex        =   41
      Top             =   5280
      Width           =   1455
   End
   Begin VB.Line Line1 
      BorderWidth     =   2
      X1              =   0
      X2              =   6600
      Y1              =   600
      Y2              =   600
   End
   Begin VB.Label Label15 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "a"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   2520
      TabIndex        =   36
      Top             =   270
      Visible         =   0   'False
      Width           =   375
   End
   Begin VB.Label lblQt_Rodada 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "X Rodadas"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00C00000&
      Height          =   255
      Left            =   2160
      TabIndex        =   35
      Top             =   5205
      Width           =   2415
   End
   Begin VB.Line Line2 
      X1              =   120
      X2              =   6420
      Y1              =   2160
      Y2              =   2160
   End
   Begin VB.Label Label5 
      BackStyle       =   0  'Transparent
      Caption         =   "Valor da Cartela"
      Height          =   255
      Left            =   120
      TabIndex        =   31
      Top             =   720
      Width           =   1215
   End
   Begin VB.Label Label11 
      BackStyle       =   0  'Transparent
      Caption         =   "Qt. Bola M�xima"
      Height          =   255
      Left            =   3480
      TabIndex        =   30
      Top             =   720
      Width           =   1215
   End
   Begin VB.Label Label6 
      BackStyle       =   0  'Transparent
      Caption         =   "Valor da S�rie"
      Height          =   255
      Left            =   120
      TabIndex        =   29
      Top             =   1080
      Width           =   1095
   End
   Begin VB.Label Label7 
      BackStyle       =   0  'Transparent
      Caption         =   "Valor da Linha"
      Height          =   255
      Left            =   120
      TabIndex        =   28
      Top             =   1440
      Width           =   1095
   End
   Begin VB.Label Label4 
      BackStyle       =   0  'Transparent
      Caption         =   "Tipo da Rodada"
      Height          =   255
      Left            =   3480
      TabIndex        =   27
      Top             =   1080
      Width           =   1215
   End
   Begin VB.Label Label12 
      BackStyle       =   0  'Transparent
      Caption         =   "Tipo da S�rie"
      Height          =   255
      Left            =   3480
      TabIndex        =   26
      Top             =   1440
      Width           =   1215
   End
   Begin VB.Label Label8 
      BackStyle       =   0  'Transparent
      Caption         =   "Valor do Bingo"
      Height          =   255
      Left            =   120
      TabIndex        =   25
      Top             =   1800
      Width           =   1095
   End
   Begin VB.Label Label13 
      BackStyle       =   0  'Transparent
      Caption         =   "Qt. Cart. Jogador"
      Height          =   255
      Left            =   3480
      TabIndex        =   24
      Top             =   1800
      Width           =   1215
   End
   Begin VB.Label Label2 
      BackStyle       =   0  'Transparent
      Caption         =   "Hora Inicial"
      Height          =   255
      Left            =   120
      TabIndex        =   23
      Top             =   2320
      Width           =   855
   End
   Begin VB.Label Label3 
      BackStyle       =   0  'Transparent
      Caption         =   "Intervalo  a  cada                    minutos"
      Height          =   255
      Left            =   3480
      TabIndex        =   22
      Top             =   2280
      Width           =   3015
   End
   Begin VB.Label Label9 
      BackStyle       =   0  'Transparent
      Caption         =   "Hora Final"
      Height          =   255
      Left            =   120
      TabIndex        =   21
      Top             =   2700
      Width           =   855
   End
   Begin VB.Label Label14 
      BackStyle       =   0  'Transparent
      Caption         =   "Hora Inicial"
      Height          =   255
      Left            =   2040
      TabIndex        =   8
      Top             =   0
      Visible         =   0   'False
      Width           =   855
   End
   Begin VB.Label Label10 
      BackStyle       =   0  'Transparent
      Caption         =   "Hora Final"
      Height          =   255
      Left            =   3000
      TabIndex        =   7
      Top             =   30
      Visible         =   0   'False
      Width           =   855
   End
   Begin VB.Label Label1 
      BackStyle       =   0  'Transparent
      Caption         =   "Programa��o de"
      Height          =   255
      Left            =   120
      TabIndex        =   6
      Top             =   30
      Width           =   1215
   End
End
Attribute VB_Name = "frmProgramacao"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False



Private Sub txtVl_Serie_KeyPress(KeyAscii As Integer) '49B7D0
  loc_0049B7D0: 55                    push ebp
  loc_0049B7D1: 8BEC                  mov ebp, esp
  loc_0049B7D3: 83EC18                sub esp, 00000018h
  loc_0049B7D6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049B7DB: 64A100000000          mov eax, fs:[00000000h]
  loc_0049B7E1: 50                    push eax
  loc_0049B7E2: 64892500000000        mov fs:[00000000h], esp
  loc_0049B7E9: B8CC000000            mov eax, 000000CCh
  loc_0049B7EE: E89D0EF7FF            call 0040C690h ; __vbaChkstk
  loc_0049B7F3: 53                    push ebx
  loc_0049B7F4: 56                    push esi
  loc_0049B7F5: 57                    push edi
  loc_0049B7F6: 8965E8                mov var_18, esp
  loc_0049B7F9: C745EC08504000        mov var_14, 00405008h
  loc_0049B800: 8B4508                mov eax, arg_8
  loc_0049B803: 83E001                and eax, 00000001h
  loc_0049B806: 8945F0                mov var_10, eax
  loc_0049B809: 8B4D08                mov ecx, arg_8
  loc_0049B80C: 83E1FE                and ecx, FFFFFFFEh
  loc_0049B80F: 894D08                mov arg_8, ecx
  loc_0049B812: C745F400000000        mov var_C, 00000000h
  loc_0049B819: 8B5508                mov edx, arg_8
  loc_0049B81C: 8B02                  mov eax, [edx]
  loc_0049B81E: 8B4D08                mov ecx, arg_8
  loc_0049B821: 51                    push ecx
  loc_0049B822: FF5004                call [eax+00000004h]
  loc_0049B825: C745FC01000000        mov var_4, 00000001h
  loc_0049B82C: C745FC02000000        mov var_4, 00000002h
  loc_0049B833: 6A01                  push 00000001h
  loc_0049B835: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049B83B: C745FC04000000        mov var_4, 00000004h
  loc_0049B842: 8B550C                mov edx, arg_C
  loc_0049B845: 52                    push edx
  loc_0049B846: 8B4508                mov eax, arg_8
  loc_0049B849: 8B08                  mov ecx, [eax]
  loc_0049B84B: 8B5508                mov edx, arg_8
  loc_0049B84E: 52                    push edx
  loc_0049B84F: FF912C070000          call [ecx+0000072Ch]
  loc_0049B855: 898548FFFFFF          mov var_B8, eax
  loc_0049B85B: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_0049B862: 7D23                  jge 0049B887h
  loc_0049B864: 682C070000            push 0000072Ch
  loc_0049B869: 684CCE4100            push 0041CE4Ch ; "蓇駳锧䃂貱ᤞ䒦婤浣䅤慰慧r"
  loc_0049B86E: 8B4508                mov eax, arg_8
  loc_0049B871: 50                    push eax
  loc_0049B872: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B878: 51                    push ecx
  loc_0049B879: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B87F: 898520FFFFFF          mov var_E0, eax
  loc_0049B885: EB0A                  jmp 0049B891h
  loc_0049B887: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_0049B891: E9FD010000            jmp 0049BA93h
  loc_0049B896: C745FC07000000        mov var_4, 00000007h
  loc_0049B89D: BA4CA04100            mov edx, 0041A04Ch ; "txtVl_Serie_KeyPress"
  loc_0049B8A2: 8D4DD8                lea ecx, var_28
  loc_0049B8A5: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049B8AB: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049B8B0: 8D4DDC                lea ecx, var_24
  loc_0049B8B3: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049B8B9: 8D55D8                lea edx, var_28
  loc_0049B8BC: 52                    push edx
  loc_0049B8BD: 8D45DC                lea eax, var_24
  loc_0049B8C0: 50                    push eax
  loc_0049B8C1: E80AD10300            call 004D89D0h
  loc_0049B8C6: 898538FFFFFF          mov var_C8, eax
  loc_0049B8CC: 8D4DD8                lea ecx, var_28
  loc_0049B8CF: 51                    push ecx
  loc_0049B8D0: 8D55DC                lea edx, var_24
  loc_0049B8D3: 52                    push edx
  loc_0049B8D4: 6A02                  push 00000002h
  loc_0049B8D6: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049B8DC: 83C40C                add esp, 0000000Ch
  loc_0049B8DF: 8B8538FFFFFF          mov eax, var_C8
  loc_0049B8E5: 89851CFFFFFF          mov var_E4, eax
  loc_0049B8EB: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_0049B8F2: 7424                  jz 0049B918h
  loc_0049B8F4: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0049B8FB: 0F8472010000          jz 0049BA73h
  loc_0049B901: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_0049B908: 0F8476010000          jz 0049BA84h
  loc_0049B90E: E980010000            jmp 0049BA93h
  loc_0049B913: E97B010000            jmp 0049BA93h
  loc_0049B918: C745FC09000000        mov var_4, 00000009h
  loc_0049B91F: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049B925: 50                    push eax
  loc_0049B926: 8D4DD0                lea ecx, var_30
  loc_0049B929: 51                    push ecx
  loc_0049B92A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049B930: 898540FFFFFF          mov var_C0, eax
  loc_0049B936: C7459804000280        mov var_68, 80020004h
  loc_0049B93D: C745900A000000        mov var_70, 0000000Ah
  loc_0049B944: C745A804000280        mov var_58, 80020004h
  loc_0049B94B: C745A00A000000        mov var_60, 0000000Ah
  loc_0049B952: C745B804000280        mov var_48, 80020004h
  loc_0049B959: C745B00A000000        mov var_50, 0000000Ah
  loc_0049B960: C745C804000280        mov var_38, 80020004h
  loc_0049B967: C745C00A000000        mov var_40, 0000000Ah
  loc_0049B96E: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049B974: 50                    push eax
  loc_0049B975: 8D55D4                lea edx, var_2C
  loc_0049B978: 52                    push edx
  loc_0049B979: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049B97F: 898548FFFFFF          mov var_B8, eax
  loc_0049B985: 8D854CFFFFFF          lea eax, var_B4
  loc_0049B98B: 50                    push eax
  loc_0049B98C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B992: 8B11                  mov edx, [ecx]
  loc_0049B994: 8B8548FFFFFF          mov eax, var_B8
  loc_0049B99A: 50                    push eax
  loc_0049B99B: FF521C                call [edx+0000001Ch]
loc_0049B99E:   DBE2 fnclex
  loc_0049B9A0: 898544FFFFFF          mov var_BC, eax
  loc_0049B9A6: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0049B9AD: 7D23                  jge 0049B9D2h
  loc_0049B9AF: 6A1C                  push 0000001Ch
  loc_0049B9B1: 68D4884100            push 004188D4h
  loc_0049B9B6: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B9BC: 51                    push ecx
  loc_0049B9BD: 8B9544FFFFFF          mov edx, var_BC
  loc_0049B9C3: 52                    push edx
  loc_0049B9C4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B9CA: 898518FFFFFF          mov var_E8, eax
  loc_0049B9D0: EB0A                  jmp 0049B9DCh
  loc_0049B9D2: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0049B9DC: 8D4590                lea eax, var_70
  loc_0049B9DF: 50                    push eax
  loc_0049B9E0: 8D4DA0                lea ecx, var_60
  loc_0049B9E3: 51                    push ecx
  loc_0049B9E4: 8D55B0                lea edx, var_50
  loc_0049B9E7: 52                    push edx
  loc_0049B9E8: 8D45C0                lea eax, var_40
  loc_0049B9EB: 50                    push eax
  loc_0049B9EC: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0049B9F2: 51                    push ecx
  loc_0049B9F3: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B9F9: 8B02                  mov eax, [edx]
  loc_0049B9FB: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0049BA01: 51                    push ecx
  loc_0049BA02: FF5044                call [eax+00000044h]
loc_0049BA05:   DBE2 fnclex
  loc_0049BA07: 89853CFFFFFF          mov var_C4, eax
  loc_0049BA0D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0049BA14: 7D23                  jge 0049BA39h
  loc_0049BA16: 6A44                  push 00000044h
  loc_0049BA18: 68D4884100            push 004188D4h
  loc_0049BA1D: 8B9540FFFFFF          mov edx, var_C0
  loc_0049BA23: 52                    push edx
  loc_0049BA24: 8B853CFFFFFF          mov eax, var_C4
  loc_0049BA2A: 50                    push eax
  loc_0049BA2B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BA31: 898514FFFFFF          mov var_EC, eax
  loc_0049BA37: EB0A                  jmp 0049BA43h
  loc_0049BA39: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0049BA43: 8D4DD0                lea ecx, var_30
  loc_0049BA46: 51                    push ecx
  loc_0049BA47: 8D55D4                lea edx, var_2C
  loc_0049BA4A: 52                    push edx
  loc_0049BA4B: 6A02                  push 00000002h
  loc_0049BA4D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049BA53: 83C40C                add esp, 0000000Ch
  loc_0049BA56: 8D4590                lea eax, var_70
  loc_0049BA59: 50                    push eax
  loc_0049BA5A: 8D4DA0                lea ecx, var_60
  loc_0049BA5D: 51                    push ecx
  loc_0049BA5E: 8D55B0                lea edx, var_50
  loc_0049BA61: 52                    push edx
  loc_0049BA62: 8D45C0                lea eax, var_40
  loc_0049BA65: 50                    push eax
  loc_0049BA66: 6A04                  push 00000004h
  loc_0049BA68: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049BA6E: 83C414                add esp, 00000014h
  loc_0049BA71: EB20                  jmp 0049BA93h
  loc_0049BA73: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049BA7A: 6AFE                  push FFFFFFFEh
  loc_0049BA7C: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049BA82: EB0F                  jmp 0049BA93h
  loc_0049BA84: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049BA8B: 6AFF                  push FFFFFFFFh
  loc_0049BA8D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049BA93: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049BA99: 68E3BA4900            push 0049BAE3h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0049BA9E: EB42                  jmp 0049BAE2h
  loc_0049BAA0: 8D4DD8                lea ecx, var_28
  loc_0049BAA3: 51                    push ecx
  loc_0049BAA4: 8D55DC                lea edx, var_24
  loc_0049BAA7: 52                    push edx
  loc_0049BAA8: 6A02                  push 00000002h
  loc_0049BAAA: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049BAB0: 83C40C                add esp, 0000000Ch
  loc_0049BAB3: 8D45D0                lea eax, var_30
  loc_0049BAB6: 50                    push eax
  loc_0049BAB7: 8D4DD4                lea ecx, var_2C
  loc_0049BABA: 51                    push ecx
  loc_0049BABB: 6A02                  push 00000002h
  loc_0049BABD: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049BAC3: 83C40C                add esp, 0000000Ch
  loc_0049BAC6: 8D5590                lea edx, var_70
  loc_0049BAC9: 52                    push edx
  loc_0049BACA: 8D45A0                lea eax, var_60
  loc_0049BACD: 50                    push eax
  loc_0049BACE: 8D4DB0                lea ecx, var_50
  loc_0049BAD1: 51                    push ecx
  loc_0049BAD2: 8D55C0                lea edx, var_40
  loc_0049BAD5: 52                    push edx
  loc_0049BAD6: 6A04                  push 00000004h
  loc_0049BAD8: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049BADE: 83C414                add esp, 00000014h
loc_0049BAE1:   C3 ret
loc_0049BAE2:   C3 ret
  loc_0049BAE3: 8B4508                mov eax, arg_8
  loc_0049BAE6: 8B08                  mov ecx, [eax]
  loc_0049BAE8: 8B5508                mov edx, arg_8
  loc_0049BAEB: 52                    push edx
  loc_0049BAEC: FF5108                call [ecx+00000008h]
  loc_0049BAEF: 8B45F0                mov eax, var_10
  loc_0049BAF2: 8B4DE0                mov ecx, var_20
  loc_0049BAF5: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049BAFC: 5F                    pop edi
  loc_0049BAFD: 5E                    pop esi
  loc_0049BAFE: 5B                    pop ebx
  loc_0049BAFF: 8BE5                  mov esp, ebp
  loc_0049BB01: 5D                    pop ebp
  loc_0049BB02: C20800                retn 0008h
End Sub

Private Sub txtVl_Linha_KeyPress(KeyAscii As Integer) '49B490
  loc_0049B490: 55                    push ebp
  loc_0049B491: 8BEC                  mov ebp, esp
  loc_0049B493: 83EC18                sub esp, 00000018h
  loc_0049B496: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049B49B: 64A100000000          mov eax, fs:[00000000h]
  loc_0049B4A1: 50                    push eax
  loc_0049B4A2: 64892500000000        mov fs:[00000000h], esp
  loc_0049B4A9: B8CC000000            mov eax, 000000CCh
  loc_0049B4AE: E8DD11F7FF            call 0040C690h ; __vbaChkstk
  loc_0049B4B3: 53                    push ebx
  loc_0049B4B4: 56                    push esi
  loc_0049B4B5: 57                    push edi
  loc_0049B4B6: 8965E8                mov var_18, esp
  loc_0049B4B9: C745EC684F4000        mov var_14, 00404F68h
  loc_0049B4C0: 8B4508                mov eax, arg_8
  loc_0049B4C3: 83E001                and eax, 00000001h
  loc_0049B4C6: 8945F0                mov var_10, eax
  loc_0049B4C9: 8B4D08                mov ecx, arg_8
  loc_0049B4CC: 83E1FE                and ecx, FFFFFFFEh
  loc_0049B4CF: 894D08                mov arg_8, ecx
  loc_0049B4D2: C745F400000000        mov var_C, 00000000h
  loc_0049B4D9: 8B5508                mov edx, arg_8
  loc_0049B4DC: 8B02                  mov eax, [edx]
  loc_0049B4DE: 8B4D08                mov ecx, arg_8
  loc_0049B4E1: 51                    push ecx
  loc_0049B4E2: FF5004                call [eax+00000004h]
  loc_0049B4E5: C745FC01000000        mov var_4, 00000001h
  loc_0049B4EC: C745FC02000000        mov var_4, 00000002h
  loc_0049B4F3: 6A01                  push 00000001h
  loc_0049B4F5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049B4FB: C745FC04000000        mov var_4, 00000004h
  loc_0049B502: 8B550C                mov edx, arg_C
  loc_0049B505: 52                    push edx
  loc_0049B506: 8B4508                mov eax, arg_8
  loc_0049B509: 8B08                  mov ecx, [eax]
  loc_0049B50B: 8B5508                mov edx, arg_8
  loc_0049B50E: 52                    push edx
  loc_0049B50F: FF912C070000          call [ecx+0000072Ch]
  loc_0049B515: 898548FFFFFF          mov var_B8, eax
  loc_0049B51B: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_0049B522: 7D23                  jge 0049B547h
  loc_0049B524: 682C070000            push 0000072Ch
  loc_0049B529: 684CCE4100            push 0041CE4Ch ; "蓇駳锧䃂貱ᤞ䒦婤浣䅤慰慧r"
  loc_0049B52E: 8B4508                mov eax, arg_8
  loc_0049B531: 50                    push eax
  loc_0049B532: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B538: 51                    push ecx
  loc_0049B539: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B53F: 898520FFFFFF          mov var_E0, eax
  loc_0049B545: EB0A                  jmp 0049B551h
  loc_0049B547: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_0049B551: E9FD010000            jmp 0049B753h
  loc_0049B556: C745FC07000000        mov var_4, 00000007h
  loc_0049B55D: BA1CA04100            mov edx, 0041A01Ch ; "txtVl_Linha_KeyPress"
  loc_0049B562: 8D4DD8                lea ecx, var_28
  loc_0049B565: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049B56B: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049B570: 8D4DDC                lea ecx, var_24
  loc_0049B573: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049B579: 8D55D8                lea edx, var_28
  loc_0049B57C: 52                    push edx
  loc_0049B57D: 8D45DC                lea eax, var_24
  loc_0049B580: 50                    push eax
  loc_0049B581: E84AD40300            call 004D89D0h
  loc_0049B586: 898538FFFFFF          mov var_C8, eax
  loc_0049B58C: 8D4DD8                lea ecx, var_28
  loc_0049B58F: 51                    push ecx
  loc_0049B590: 8D55DC                lea edx, var_24
  loc_0049B593: 52                    push edx
  loc_0049B594: 6A02                  push 00000002h
  loc_0049B596: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049B59C: 83C40C                add esp, 0000000Ch
  loc_0049B59F: 8B8538FFFFFF          mov eax, var_C8
  loc_0049B5A5: 89851CFFFFFF          mov var_E4, eax
  loc_0049B5AB: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_0049B5B2: 7424                  jz 0049B5D8h
  loc_0049B5B4: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0049B5BB: 0F8472010000          jz 0049B733h
  loc_0049B5C1: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_0049B5C8: 0F8476010000          jz 0049B744h
  loc_0049B5CE: E980010000            jmp 0049B753h
  loc_0049B5D3: E97B010000            jmp 0049B753h
  loc_0049B5D8: C745FC09000000        mov var_4, 00000009h
  loc_0049B5DF: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049B5E5: 50                    push eax
  loc_0049B5E6: 8D4DD0                lea ecx, var_30
  loc_0049B5E9: 51                    push ecx
  loc_0049B5EA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049B5F0: 898540FFFFFF          mov var_C0, eax
  loc_0049B5F6: C7459804000280        mov var_68, 80020004h
  loc_0049B5FD: C745900A000000        mov var_70, 0000000Ah
  loc_0049B604: C745A804000280        mov var_58, 80020004h
  loc_0049B60B: C745A00A000000        mov var_60, 0000000Ah
  loc_0049B612: C745B804000280        mov var_48, 80020004h
  loc_0049B619: C745B00A000000        mov var_50, 0000000Ah
  loc_0049B620: C745C804000280        mov var_38, 80020004h
  loc_0049B627: C745C00A000000        mov var_40, 0000000Ah
  loc_0049B62E: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049B634: 50                    push eax
  loc_0049B635: 8D55D4                lea edx, var_2C
  loc_0049B638: 52                    push edx
  loc_0049B639: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049B63F: 898548FFFFFF          mov var_B8, eax
  loc_0049B645: 8D854CFFFFFF          lea eax, var_B4
  loc_0049B64B: 50                    push eax
  loc_0049B64C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B652: 8B11                  mov edx, [ecx]
  loc_0049B654: 8B8548FFFFFF          mov eax, var_B8
  loc_0049B65A: 50                    push eax
  loc_0049B65B: FF521C                call [edx+0000001Ch]
loc_0049B65E:   DBE2 fnclex
  loc_0049B660: 898544FFFFFF          mov var_BC, eax
  loc_0049B666: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0049B66D: 7D23                  jge 0049B692h
  loc_0049B66F: 6A1C                  push 0000001Ch
  loc_0049B671: 68D4884100            push 004188D4h
  loc_0049B676: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B67C: 51                    push ecx
  loc_0049B67D: 8B9544FFFFFF          mov edx, var_BC
  loc_0049B683: 52                    push edx
  loc_0049B684: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B68A: 898518FFFFFF          mov var_E8, eax
  loc_0049B690: EB0A                  jmp 0049B69Ch
  loc_0049B692: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0049B69C: 8D4590                lea eax, var_70
  loc_0049B69F: 50                    push eax
  loc_0049B6A0: 8D4DA0                lea ecx, var_60
  loc_0049B6A3: 51                    push ecx
  loc_0049B6A4: 8D55B0                lea edx, var_50
  loc_0049B6A7: 52                    push edx
  loc_0049B6A8: 8D45C0                lea eax, var_40
  loc_0049B6AB: 50                    push eax
  loc_0049B6AC: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0049B6B2: 51                    push ecx
  loc_0049B6B3: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B6B9: 8B02                  mov eax, [edx]
  loc_0049B6BB: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0049B6C1: 51                    push ecx
  loc_0049B6C2: FF5044                call [eax+00000044h]
loc_0049B6C5:   DBE2 fnclex
  loc_0049B6C7: 89853CFFFFFF          mov var_C4, eax
  loc_0049B6CD: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0049B6D4: 7D23                  jge 0049B6F9h
  loc_0049B6D6: 6A44                  push 00000044h
  loc_0049B6D8: 68D4884100            push 004188D4h
  loc_0049B6DD: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B6E3: 52                    push edx
  loc_0049B6E4: 8B853CFFFFFF          mov eax, var_C4
  loc_0049B6EA: 50                    push eax
  loc_0049B6EB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B6F1: 898514FFFFFF          mov var_EC, eax
  loc_0049B6F7: EB0A                  jmp 0049B703h
  loc_0049B6F9: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0049B703: 8D4DD0                lea ecx, var_30
  loc_0049B706: 51                    push ecx
  loc_0049B707: 8D55D4                lea edx, var_2C
  loc_0049B70A: 52                    push edx
  loc_0049B70B: 6A02                  push 00000002h
  loc_0049B70D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049B713: 83C40C                add esp, 0000000Ch
  loc_0049B716: 8D4590                lea eax, var_70
  loc_0049B719: 50                    push eax
  loc_0049B71A: 8D4DA0                lea ecx, var_60
  loc_0049B71D: 51                    push ecx
  loc_0049B71E: 8D55B0                lea edx, var_50
  loc_0049B721: 52                    push edx
  loc_0049B722: 8D45C0                lea eax, var_40
  loc_0049B725: 50                    push eax
  loc_0049B726: 6A04                  push 00000004h
  loc_0049B728: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049B72E: 83C414                add esp, 00000014h
  loc_0049B731: EB20                  jmp 0049B753h
  loc_0049B733: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049B73A: 6AFE                  push FFFFFFFEh
  loc_0049B73C: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049B742: EB0F                  jmp 0049B753h
  loc_0049B744: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049B74B: 6AFF                  push FFFFFFFFh
  loc_0049B74D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049B753: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049B759: 68A3B74900            push 0049B7A3h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0049B75E: EB42                  jmp 0049B7A2h
  loc_0049B760: 8D4DD8                lea ecx, var_28
  loc_0049B763: 51                    push ecx
  loc_0049B764: 8D55DC                lea edx, var_24
  loc_0049B767: 52                    push edx
  loc_0049B768: 6A02                  push 00000002h
  loc_0049B76A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049B770: 83C40C                add esp, 0000000Ch
  loc_0049B773: 8D45D0                lea eax, var_30
  loc_0049B776: 50                    push eax
  loc_0049B777: 8D4DD4                lea ecx, var_2C
  loc_0049B77A: 51                    push ecx
  loc_0049B77B: 6A02                  push 00000002h
  loc_0049B77D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049B783: 83C40C                add esp, 0000000Ch
  loc_0049B786: 8D5590                lea edx, var_70
  loc_0049B789: 52                    push edx
  loc_0049B78A: 8D45A0                lea eax, var_60
  loc_0049B78D: 50                    push eax
  loc_0049B78E: 8D4DB0                lea ecx, var_50
  loc_0049B791: 51                    push ecx
  loc_0049B792: 8D55C0                lea edx, var_40
  loc_0049B795: 52                    push edx
  loc_0049B796: 6A04                  push 00000004h
  loc_0049B798: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049B79E: 83C414                add esp, 00000014h
loc_0049B7A1:   C3 ret
loc_0049B7A2:   C3 ret
  loc_0049B7A3: 8B4508                mov eax, arg_8
  loc_0049B7A6: 8B08                  mov ecx, [eax]
  loc_0049B7A8: 8B5508                mov edx, arg_8
  loc_0049B7AB: 52                    push edx
  loc_0049B7AC: FF5108                call [ecx+00000008h]
  loc_0049B7AF: 8B45F0                mov eax, var_10
  loc_0049B7B2: 8B4DE0                mov ecx, var_20
  loc_0049B7B5: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049B7BC: 5F                    pop edi
  loc_0049B7BD: 5E                    pop esi
  loc_0049B7BE: 5B                    pop ebx
  loc_0049B7BF: 8BE5                  mov esp, ebp
  loc_0049B7C1: 5D                    pop ebp
  loc_0049B7C2: C20800                retn 0008h
End Sub

Private Sub cmdApagar_Click() '490F00
  loc_00490F00: 55                    push ebp
  loc_00490F01: 8BEC                  mov ebp, esp
  loc_00490F03: 83EC18                sub esp, 00000018h
  loc_00490F06: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00490F0B: 64A100000000          mov eax, fs:[00000000h]
  loc_00490F11: 50                    push eax
  loc_00490F12: 64892500000000        mov fs:[00000000h], esp
  loc_00490F19: B8DC000000            mov eax, 000000DCh
  loc_00490F1E: E86DB7F7FF            call 0040C690h ; __vbaChkstk
  loc_00490F23: 53                    push ebx
  loc_00490F24: 56                    push esi
  loc_00490F25: 57                    push edi
  loc_00490F26: 8965E8                mov var_18, esp
  loc_00490F29: C745ECB83E4000        mov var_14, 00403EB8h
  loc_00490F30: 8B4508                mov eax, arg_8
  loc_00490F33: 83E001                and eax, 00000001h
  loc_00490F36: 8945F0                mov var_10, eax
  loc_00490F39: 8B4D08                mov ecx, arg_8
  loc_00490F3C: 83E1FE                and ecx, FFFFFFFEh
  loc_00490F3F: 894D08                mov arg_8, ecx
  loc_00490F42: C745F400000000        mov var_C, 00000000h
  loc_00490F49: 8B5508                mov edx, arg_8
  loc_00490F4C: 8B02                  mov eax, [edx]
  loc_00490F4E: 8B4D08                mov ecx, arg_8
  loc_00490F51: 51                    push ecx
  loc_00490F52: FF5004                call [eax+00000004h]
  loc_00490F55: C745FC01000000        mov var_4, 00000001h
  loc_00490F5C: C745FC02000000        mov var_4, 00000002h
  loc_00490F63: 6A01                  push 00000001h
  loc_00490F65: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00490F6B: C745FC04000000        mov var_4, 00000004h
  loc_00490F72: FF1570124000          call [00401270h] ; rtcBeep
  loc_00490F78: C745FC06000000        mov var_4, 00000006h
  loc_00490F7F: C7459804000280        mov var_68, 80020004h
  loc_00490F86: C745900A000000        mov var_70, 0000000Ah
  loc_00490F8D: C745A804000280        mov var_58, 80020004h
  loc_00490F94: C745A00A000000        mov var_60, 0000000Ah
  loc_00490F9B: C78578FFFFFFE8CF4100  mov var_88, 0041CFE8h ; "Programação Diária"
  loc_00490FA5: C78570FFFFFF08000000  mov var_90, 00000008h
  loc_00490FAF: 8D9570FFFFFF          lea edx, var_90
  loc_00490FB5: 8D4DB0                lea ecx, var_50
  loc_00490FB8: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00490FBE: C745889CCF4100        mov var_78, 0041CF9Ch ; "Confirma exclusão da programação ?"
  loc_00490FC5: C7458008000000        mov var_80, 00000008h
  loc_00490FCC: 8D5580                lea edx, var_80
  loc_00490FCF: 8D4DC0                lea ecx, var_40
  loc_00490FD2: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00490FD8: 8D5590                lea edx, var_70
  loc_00490FDB: 52                    push edx
  loc_00490FDC: 8D45A0                lea eax, var_60
  loc_00490FDF: 50                    push eax
  loc_00490FE0: 8D4DB0                lea ecx, var_50
  loc_00490FE3: 51                    push ecx
  loc_00490FE4: 6824010000            push 00000124h
  loc_00490FE9: 8D55C0                lea edx, var_40
  loc_00490FEC: 52                    push edx
  loc_00490FED: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_00490FF3: 33C9                  xor ecx, ecx
  loc_00490FF5: 83F806                cmp eax, 00000006h
  loc_00490FF8: 0F94C1                setz cl
  loc_00490FFB: F7D9                  neg ecx
  loc_00490FFD: 66898D38FFFFFF        mov var_C8, cx
  loc_00491004: 8D5590                lea edx, var_70
  loc_00491007: 52                    push edx
  loc_00491008: 8D45A0                lea eax, var_60
  loc_0049100B: 50                    push eax
  loc_0049100C: 8D4DB0                lea ecx, var_50
  loc_0049100F: 51                    push ecx
  loc_00491010: 8D55C0                lea edx, var_40
  loc_00491013: 52                    push edx
  loc_00491014: 6A04                  push 00000004h
  loc_00491016: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049101C: 83C414                add esp, 00000014h
  loc_0049101F: 0FBF8538FFFFFF        movsx eax, var_C8
  loc_00491026: 85C0                  test eax, eax
  loc_00491028: 0F8444010000          jz 00491172h
  loc_0049102E: C745FC08000000        mov var_4, 00000008h
  loc_00491035: C78570FFFFFF00000000  mov var_90, 00000000h
  loc_0049103F: 8D8D70FFFFFF          lea ecx, var_90
  loc_00491045: 51                    push ecx
  loc_00491046: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_0049104C: DD9D3CFFFFFF          fstp real8 ptr var_C4
  loc_00491052: C7458000000000        mov var_80, 00000000h
  loc_00491059: 8D5580                lea edx, var_80
  loc_0049105C: 52                    push edx
  loc_0049105D: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00491063: DD9D44FFFFFF          fstp real8 ptr var_BC
  loc_00491069: 8D853CFFFFFF          lea eax, var_C4
  loc_0049106F: 50                    push eax
  loc_00491070: 8D8D44FFFFFF          lea ecx, var_BC
  loc_00491076: 51                    push ecx
  loc_00491077: 8B5508                mov edx, arg_8
  loc_0049107A: 8B02                  mov eax, [edx]
  loc_0049107C: 8B4D08                mov ecx, arg_8
  loc_0049107F: 51                    push ecx
  loc_00491080: FF9038070000          call [eax+00000738h]
  loc_00491086: C745FC0A000000        mov var_4, 0000000Ah
  loc_0049108D: 8B5508                mov edx, arg_8
  loc_00491090: 8B02                  mov eax, [edx]
  loc_00491092: 8B4D08                mov ecx, arg_8
  loc_00491095: 51                    push ecx
  loc_00491096: FF90FC020000          call [eax+000002FCh]
  loc_0049109C: 50                    push eax
  loc_0049109D: 8D55D4                lea edx, var_2C
  loc_004910A0: 52                    push edx
  loc_004910A1: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004910A7: 898538FFFFFF          mov var_C8, eax
  loc_004910AD: 68588F4100            push 00418F58h
  loc_004910B2: 8B8538FFFFFF          mov eax, var_C8
  loc_004910B8: 8B08                  mov ecx, [eax]
  loc_004910BA: 8B9538FFFFFF          mov edx, var_C8
  loc_004910C0: 52                    push edx
  loc_004910C1: FF5154                call [ecx+00000054h]
loc_004910C4:   DBE2 fnclex
  loc_004910C6: 898534FFFFFF          mov var_CC, eax
  loc_004910CC: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_004910D3: 7D23                  jge 004910F8h
  loc_004910D5: 6A54                  push 00000054h
  loc_004910D7: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004910DC: 8B8538FFFFFF          mov eax, var_C8
  loc_004910E2: 50                    push eax
  loc_004910E3: 8B8D34FFFFFF          mov ecx, var_CC
  loc_004910E9: 51                    push ecx
  loc_004910EA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004910F0: 898510FFFFFF          mov var_F0, eax
  loc_004910F6: EB0A                  jmp 00491102h
  loc_004910F8: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_00491102: 8D4DD4                lea ecx, var_2C
  loc_00491105: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049110B: C745FC0C000000        mov var_4, 0000000Ch
  loc_00491112: C74588FFFFFFFF        mov var_78, FFFFFFFFh
  loc_00491119: C745800B000000        mov var_80, 0000000Bh
  loc_00491120: B810000000            mov eax, 00000010h
  loc_00491125: E866B5F7FF            call 0040C690h ; __vbaChkstk
  loc_0049112A: 8BD4                  mov edx, esp
  loc_0049112C: 8B4580                mov eax, var_80
  loc_0049112F: 8902                  mov [edx], eax
  loc_00491131: 8B4D84                mov ecx, var_7C
  loc_00491134: 894A04                mov [edx+00000004h], ecx
  loc_00491137: 8B4588                mov eax, var_78
  loc_0049113A: 894208                mov [edx+00000008h], eax
  loc_0049113D: 8B4D8C                mov ecx, var_74
  loc_00491140: 894A0C                mov [edx+0000000Ch], ecx
  loc_00491143: 680D000180            push 8001000Dh
  loc_00491148: 8B5508                mov edx, arg_8
  loc_0049114B: 8B02                  mov eax, [edx]
  loc_0049114D: 8B4D08                mov ecx, arg_8
  loc_00491150: 51                    push ecx
  loc_00491151: FF9094030000          call [eax+00000394h]
  loc_00491157: 50                    push eax
  loc_00491158: 8D55D4                lea edx, var_2C
  loc_0049115B: 52                    push edx
  loc_0049115C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00491162: 50                    push eax
  loc_00491163: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00491169: 8D4DD4                lea ecx, var_2C
  loc_0049116C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00491172: E9FD010000            jmp 00491374h
  loc_00491177: C745FC11000000        mov var_4, 00000011h
  loc_0049117E: BA78CF4100            mov edx, 0041CF78h ; "cmdApagar_Click"
  loc_00491183: 8D4DD8                lea ecx, var_28
  loc_00491186: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049118C: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_00491191: 8D4DDC                lea ecx, var_24
  loc_00491194: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049119A: 8D45D8                lea eax, var_28
  loc_0049119D: 50                    push eax
  loc_0049119E: 8D4DDC                lea ecx, var_24
  loc_004911A1: 51                    push ecx
  loc_004911A2: E829780400            call 004D89D0h
  loc_004911A7: 898528FFFFFF          mov var_D8, eax
  loc_004911AD: 8D55D8                lea edx, var_28
  loc_004911B0: 52                    push edx
  loc_004911B1: 8D45DC                lea eax, var_24
  loc_004911B4: 50                    push eax
  loc_004911B5: 6A02                  push 00000002h
  loc_004911B7: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004911BD: 83C40C                add esp, 0000000Ch
  loc_004911C0: 8B8D28FFFFFF          mov ecx, var_D8
  loc_004911C6: 898D0CFFFFFF          mov var_F4, ecx
  loc_004911CC: 83BD0CFFFFFF03        cmp var_F4, 00000003h
  loc_004911D3: 7424                  jz 004911F9h
  loc_004911D5: 83BD0CFFFFFF04        cmp var_F4, 00000004h
  loc_004911DC: 0F8472010000          jz 00491354h
  loc_004911E2: 83BD0CFFFFFF05        cmp var_F4, 00000005h
  loc_004911E9: 0F8476010000          jz 00491365h
  loc_004911EF: E980010000            jmp 00491374h
  loc_004911F4: E97B010000            jmp 00491374h
  loc_004911F9: C745FC13000000        mov var_4, 00000013h
  loc_00491200: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00491206: 50                    push eax
  loc_00491207: 8D55D0                lea edx, var_30
  loc_0049120A: 52                    push edx
  loc_0049120B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00491211: 898530FFFFFF          mov var_D0, eax
  loc_00491217: C7459804000280        mov var_68, 80020004h
  loc_0049121E: C745900A000000        mov var_70, 0000000Ah
  loc_00491225: C745A804000280        mov var_58, 80020004h
  loc_0049122C: C745A00A000000        mov var_60, 0000000Ah
  loc_00491233: C745B804000280        mov var_48, 80020004h
  loc_0049123A: C745B00A000000        mov var_50, 0000000Ah
  loc_00491241: C745C804000280        mov var_38, 80020004h
  loc_00491248: C745C00A000000        mov var_40, 0000000Ah
  loc_0049124F: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00491255: 50                    push eax
  loc_00491256: 8D45D4                lea eax, var_2C
  loc_00491259: 50                    push eax
  loc_0049125A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00491260: 898538FFFFFF          mov var_C8, eax
  loc_00491266: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_0049126C: 51                    push ecx
  loc_0049126D: 8B9538FFFFFF          mov edx, var_C8
  loc_00491273: 8B02                  mov eax, [edx]
  loc_00491275: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0049127B: 51                    push ecx
  loc_0049127C: FF501C                call [eax+0000001Ch]
loc_0049127F:   DBE2 fnclex
  loc_00491281: 898534FFFFFF          mov var_CC, eax
  loc_00491287: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0049128E: 7D23                  jge 004912B3h
  loc_00491290: 6A1C                  push 0000001Ch
  loc_00491292: 68D4884100            push 004188D4h
  loc_00491297: 8B9538FFFFFF          mov edx, var_C8
  loc_0049129D: 52                    push edx
  loc_0049129E: 8B8534FFFFFF          mov eax, var_CC
  loc_004912A4: 50                    push eax
  loc_004912A5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004912AB: 898508FFFFFF          mov var_F8, eax
  loc_004912B1: EB0A                  jmp 004912BDh
  loc_004912B3: C78508FFFFFF00000000  mov var_F8, 00000000h
  loc_004912BD: 8D4D90                lea ecx, var_70
  loc_004912C0: 51                    push ecx
  loc_004912C1: 8D55A0                lea edx, var_60
  loc_004912C4: 52                    push edx
  loc_004912C5: 8D45B0                lea eax, var_50
  loc_004912C8: 50                    push eax
  loc_004912C9: 8D4DC0                lea ecx, var_40
  loc_004912CC: 51                    push ecx
  loc_004912CD: 8B954CFFFFFF          mov edx, var_B4
  loc_004912D3: 52                    push edx
  loc_004912D4: 8B8530FFFFFF          mov eax, var_D0
  loc_004912DA: 8B08                  mov ecx, [eax]
  loc_004912DC: 8B9530FFFFFF          mov edx, var_D0
  loc_004912E2: 52                    push edx
  loc_004912E3: FF5144                call [ecx+00000044h]
loc_004912E6:   DBE2 fnclex
  loc_004912E8: 89852CFFFFFF          mov var_D4, eax
  loc_004912EE: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004912F5: 7D23                  jge 0049131Ah
  loc_004912F7: 6A44                  push 00000044h
  loc_004912F9: 68D4884100            push 004188D4h
  loc_004912FE: 8B8530FFFFFF          mov eax, var_D0
  loc_00491304: 50                    push eax
  loc_00491305: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_0049130B: 51                    push ecx
  loc_0049130C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491312: 898504FFFFFF          mov var_FC, eax
  loc_00491318: EB0A                  jmp 00491324h
  loc_0049131A: C78504FFFFFF00000000  mov var_FC, 00000000h
  loc_00491324: 8D55D0                lea edx, var_30
  loc_00491327: 52                    push edx
  loc_00491328: 8D45D4                lea eax, var_2C
  loc_0049132B: 50                    push eax
  loc_0049132C: 6A02                  push 00000002h
  loc_0049132E: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00491334: 83C40C                add esp, 0000000Ch
  loc_00491337: 8D4D90                lea ecx, var_70
  loc_0049133A: 51                    push ecx
  loc_0049133B: 8D55A0                lea edx, var_60
  loc_0049133E: 52                    push edx
  loc_0049133F: 8D45B0                lea eax, var_50
  loc_00491342: 50                    push eax
  loc_00491343: 8D4DC0                lea ecx, var_40
  loc_00491346: 51                    push ecx
  loc_00491347: 6A04                  push 00000004h
  loc_00491349: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049134F: 83C414                add esp, 00000014h
  loc_00491352: EB20                  jmp 00491374h
  loc_00491354: C745FC15000000        mov var_4, 00000015h
  loc_0049135B: 6AFE                  push FFFFFFFEh
  loc_0049135D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00491363: EB0F                  jmp 00491374h
  loc_00491365: C745FC17000000        mov var_4, 00000017h
  loc_0049136C: 6AFF                  push FFFFFFFFh
  loc_0049136E: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00491374: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049137A: 9B                    fwait
  loc_0049137B: 68C5134900            push 004913C5h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_00491380: EB42                  jmp 004913C4h
  loc_00491382: 8D55D8                lea edx, var_28
  loc_00491385: 52                    push edx
  loc_00491386: 8D45DC                lea eax, var_24
  loc_00491389: 50                    push eax
  loc_0049138A: 6A02                  push 00000002h
  loc_0049138C: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00491392: 83C40C                add esp, 0000000Ch
  loc_00491395: 8D4DD0                lea ecx, var_30
  loc_00491398: 51                    push ecx
  loc_00491399: 8D55D4                lea edx, var_2C
  loc_0049139C: 52                    push edx
  loc_0049139D: 6A02                  push 00000002h
  loc_0049139F: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004913A5: 83C40C                add esp, 0000000Ch
  loc_004913A8: 8D4590                lea eax, var_70
  loc_004913AB: 50                    push eax
  loc_004913AC: 8D4DA0                lea ecx, var_60
  loc_004913AF: 51                    push ecx
  loc_004913B0: 8D55B0                lea edx, var_50
  loc_004913B3: 52                    push edx
  loc_004913B4: 8D45C0                lea eax, var_40
  loc_004913B7: 50                    push eax
  loc_004913B8: 6A04                  push 00000004h
  loc_004913BA: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004913C0: 83C414                add esp, 00000014h
loc_004913C3:   C3 ret
loc_004913C4:   C3 ret
  loc_004913C5: 8B4D08                mov ecx, arg_8
  loc_004913C8: 8B11                  mov edx, [ecx]
  loc_004913CA: 8B4508                mov eax, arg_8
  loc_004913CD: 50                    push eax
  loc_004913CE: FF5208                call [edx+00000008h]
  loc_004913D1: 8B45F0                mov eax, var_10
  loc_004913D4: 8B4DE0                mov ecx, var_20
  loc_004913D7: 64890D00000000        mov fs:[00000000h], ecx
  loc_004913DE: 5F                    pop edi
  loc_004913DF: 5E                    pop esi
  loc_004913E0: 5B                    pop ebx
  loc_004913E1: 8BE5                  mov esp, ebp
  loc_004913E3: 5D                    pop ebp
  loc_004913E4: C20400                retn 0004h
End Sub

Private Sub cmdProcessar_Click() '494DD0
  loc_00494DD0: 55                    push ebp
  loc_00494DD1: 8BEC                  mov ebp, esp
  loc_00494DD3: 83EC18                sub esp, 00000018h
  loc_00494DD6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00494DDB: 64A100000000          mov eax, fs:[00000000h]
  loc_00494DE1: 50                    push eax
  loc_00494DE2: 64892500000000        mov fs:[00000000h], esp
  loc_00494DE9: B870010000            mov eax, 00000170h
  loc_00494DEE: E89D78F7FF            call 0040C690h ; __vbaChkstk
  loc_00494DF3: 53                    push ebx
  loc_00494DF4: 56                    push esi
  loc_00494DF5: 57                    push edi
  loc_00494DF6: 8965E8                mov var_18, esp
  loc_00494DF9: C745EC08444000        mov var_14, 00404408h
  loc_00494E00: 8B4508                mov eax, arg_8
  loc_00494E03: 83E001                and eax, 00000001h
  loc_00494E06: 8945F0                mov var_10, eax
  loc_00494E09: 8B4D08                mov ecx, arg_8
  loc_00494E0C: 83E1FE                and ecx, FFFFFFFEh
  loc_00494E0F: 894D08                mov arg_8, ecx
  loc_00494E12: C745F400000000        mov var_C, 00000000h
  loc_00494E19: 8B5508                mov edx, arg_8
  loc_00494E1C: 8B02                  mov eax, [edx]
  loc_00494E1E: 8B4D08                mov ecx, arg_8
  loc_00494E21: 51                    push ecx
  loc_00494E22: FF5004                call [eax+00000004h]
  loc_00494E25: C745FC01000000        mov var_4, 00000001h
  loc_00494E2C: C745FC02000000        mov var_4, 00000002h
  loc_00494E33: 6A01                  push 00000001h
  loc_00494E35: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00494E3B: C745FC05000000        mov var_4, 00000005h
  loc_00494E42: C7853CFFFFFF1C964100  mov var_C4, 0041961Ch
  loc_00494E4C: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00494E56: 6A00                  push 00000000h
  loc_00494E58: 6A00                  push 00000000h
  loc_00494E5A: 8B5508                mov edx, arg_8
  loc_00494E5D: 8B02                  mov eax, [edx]
  loc_00494E5F: 8B4D08                mov ecx, arg_8
  loc_00494E62: 51                    push ecx
  loc_00494E63: FF909C030000          call [eax+0000039Ch]
  loc_00494E69: 50                    push eax
  loc_00494E6A: 8D55BC                lea edx, var_44
  loc_00494E6D: 52                    push edx
  loc_00494E6E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494E74: 50                    push eax
  loc_00494E75: 8D45A8                lea eax, var_58
  loc_00494E78: 50                    push eax
  loc_00494E79: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494E7F: 83C410                add esp, 00000010h
  loc_00494E82: 50                    push eax
  loc_00494E83: 8D8D34FFFFFF          lea ecx, var_CC
  loc_00494E89: 51                    push ecx
  loc_00494E8A: 8D5598                lea edx, var_68
  loc_00494E8D: 52                    push edx
  loc_00494E8E: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00494E94: 50                    push eax
  loc_00494E95: 6A00                  push 00000000h
  loc_00494E97: 6A00                  push 00000000h
  loc_00494E99: 8B4508                mov eax, arg_8
  loc_00494E9C: 8B08                  mov ecx, [eax]
  loc_00494E9E: 8B5508                mov edx, arg_8
  loc_00494EA1: 52                    push edx
  loc_00494EA2: FF9184030000          call [ecx+00000384h]
  loc_00494EA8: 50                    push eax
  loc_00494EA9: 8D45B8                lea eax, var_48
  loc_00494EAC: 50                    push eax
  loc_00494EAD: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494EB3: 50                    push eax
  loc_00494EB4: 8D4D88                lea ecx, var_78
  loc_00494EB7: 51                    push ecx
  loc_00494EB8: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494EBE: 83C410                add esp, 00000010h
  loc_00494EC1: 50                    push eax
  loc_00494EC2: 8D9578FFFFFF          lea edx, var_88
  loc_00494EC8: 52                    push edx
  loc_00494EC9: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00494ECF: 50                    push eax
  loc_00494ED0: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00494ED6: DD5DD0                fstp real8 ptr var_30
  loc_00494ED9: 8D45B8                lea eax, var_48
  loc_00494EDC: 50                    push eax
  loc_00494EDD: 8D4DBC                lea ecx, var_44
  loc_00494EE0: 51                    push ecx
  loc_00494EE1: 6A02                  push 00000002h
  loc_00494EE3: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494EE9: 83C40C                add esp, 0000000Ch
  loc_00494EEC: 8D9578FFFFFF          lea edx, var_88
  loc_00494EF2: 52                    push edx
  loc_00494EF3: 8D4588                lea eax, var_78
  loc_00494EF6: 50                    push eax
  loc_00494EF7: 8D4D98                lea ecx, var_68
  loc_00494EFA: 51                    push ecx
  loc_00494EFB: 8D55A8                lea edx, var_58
  loc_00494EFE: 52                    push edx
  loc_00494EFF: 6A04                  push 00000004h
  loc_00494F01: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00494F07: 83C414                add esp, 00000014h
  loc_00494F0A: C745FC07000000        mov var_4, 00000007h
  loc_00494F11: C7853CFFFFFF1C964100  mov var_C4, 0041961Ch
  loc_00494F1B: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00494F25: 6A00                  push 00000000h
  loc_00494F27: 6A00                  push 00000000h
  loc_00494F29: 8B4508                mov eax, arg_8
  loc_00494F2C: 8B08                  mov ecx, [eax]
  loc_00494F2E: 8B5508                mov edx, arg_8
  loc_00494F31: 52                    push edx
  loc_00494F32: FF91A0030000          call [ecx+000003A0h]
  loc_00494F38: 50                    push eax
  loc_00494F39: 8D45BC                lea eax, var_44
  loc_00494F3C: 50                    push eax
  loc_00494F3D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494F43: 50                    push eax
  loc_00494F44: 8D4DA8                lea ecx, var_58
  loc_00494F47: 51                    push ecx
  loc_00494F48: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494F4E: 83C410                add esp, 00000010h
  loc_00494F51: 50                    push eax
  loc_00494F52: 8D9534FFFFFF          lea edx, var_CC
  loc_00494F58: 52                    push edx
  loc_00494F59: 8D4598                lea eax, var_68
  loc_00494F5C: 50                    push eax
  loc_00494F5D: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00494F63: 50                    push eax
  loc_00494F64: 6A00                  push 00000000h
  loc_00494F66: 6A00                  push 00000000h
  loc_00494F68: 8B4D08                mov ecx, arg_8
  loc_00494F6B: 8B11                  mov edx, [ecx]
  loc_00494F6D: 8B4508                mov eax, arg_8
  loc_00494F70: 50                    push eax
  loc_00494F71: FF9288030000          call [edx+00000388h]
  loc_00494F77: 50                    push eax
  loc_00494F78: 8D4DB8                lea ecx, var_48
  loc_00494F7B: 51                    push ecx
  loc_00494F7C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494F82: 50                    push eax
  loc_00494F83: 8D5588                lea edx, var_78
  loc_00494F86: 52                    push edx
  loc_00494F87: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494F8D: 83C410                add esp, 00000010h
  loc_00494F90: 50                    push eax
  loc_00494F91: 8D8578FFFFFF          lea eax, var_88
  loc_00494F97: 50                    push eax
  loc_00494F98: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00494F9E: 50                    push eax
  loc_00494F9F: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00494FA5: DD5DD8                fstp real8 ptr var_28
  loc_00494FA8: 8D4DB8                lea ecx, var_48
  loc_00494FAB: 51                    push ecx
  loc_00494FAC: 8D55BC                lea edx, var_44
  loc_00494FAF: 52                    push edx
  loc_00494FB0: 6A02                  push 00000002h
  loc_00494FB2: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494FB8: 83C40C                add esp, 0000000Ch
  loc_00494FBB: 8D8578FFFFFF          lea eax, var_88
  loc_00494FC1: 50                    push eax
  loc_00494FC2: 8D4D88                lea ecx, var_78
  loc_00494FC5: 51                    push ecx
  loc_00494FC6: 8D5598                lea edx, var_68
  loc_00494FC9: 52                    push edx
  loc_00494FCA: 8D45A8                lea eax, var_58
  loc_00494FCD: 50                    push eax
  loc_00494FCE: 6A04                  push 00000004h
  loc_00494FD0: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00494FD6: 83C414                add esp, 00000014h
  loc_00494FD9: C745FC09000000        mov var_4, 00000009h
  loc_00494FE0: C745B000000000        mov var_50, 00000000h
  loc_00494FE7: C745A809000000        mov var_58, 00000009h
  loc_00494FEE: B810000000            mov eax, 00000010h
  loc_00494FF3: E89876F7FF            call 0040C690h ; __vbaChkstk
  loc_00494FF8: 8BCC                  mov ecx, esp
  loc_00494FFA: 8B55A8                mov edx, var_58
  loc_00494FFD: 8911                  mov [ecx], edx
  loc_00494FFF: 8B45AC                mov eax, var_54
  loc_00495002: 894104                mov [ecx+00000004h], eax
  loc_00495005: 8B55B0                mov edx, var_50
  loc_00495008: 895108                mov [ecx+00000008h], edx
  loc_0049500B: 8B45B4                mov eax, var_4C
  loc_0049500E: 89410C                mov [ecx+0000000Ch], eax
  loc_00495011: 6A00                  push 00000000h
  loc_00495013: 6A09                  push 00000009h
  loc_00495015: 8B4D08                mov ecx, arg_8
  loc_00495018: 8B11                  mov edx, [ecx]
  loc_0049501A: 8B4508                mov eax, arg_8
  loc_0049501D: 50                    push eax
  loc_0049501E: FF928C030000          call [edx+0000038Ch]
  loc_00495024: 50                    push eax
  loc_00495025: 8D4DBC                lea ecx, var_44
  loc_00495028: 51                    push ecx
  loc_00495029: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049502F: 50                    push eax
  loc_00495030: FF154C124000          call [0040124Ch] ; __vbaLateIdStAd
  loc_00495036: 83C41C                add esp, 0000001Ch
  loc_00495039: 8D4DBC                lea ecx, var_44
  loc_0049503C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495042: 8D4DA8                lea ecx, var_58
  loc_00495045: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049504B: C745FC0C000000        mov var_4, 0000000Ch
  loc_00495052: 8B55D0                mov edx, var_30
  loc_00495055: 8955C8                mov var_38, edx
  loc_00495058: 8B45D4                mov eax, var_2C
  loc_0049505B: 8945CC                mov var_34, eax
  loc_0049505E: C745FC0E000000        mov var_4, 0000000Eh
  loc_00495065: C7853CFFFFFF00000000  mov var_C4, 00000000h
  loc_0049506F: C78534FFFFFF03800000  mov var_CC, 00008003h
  loc_00495079: C7852CFFFFFF00000000  mov var_D4, 00000000h
  loc_00495083: C78524FFFFFF02800000  mov var_DC, 00008002h
  loc_0049508D: 6A00                  push 00000000h
  loc_0049508F: 6A2E                  push 0000002Eh
  loc_00495091: 8B4D08                mov ecx, arg_8
  loc_00495094: 8B11                  mov edx, [ecx]
  loc_00495096: 8B4508                mov eax, arg_8
  loc_00495099: 50                    push eax
  loc_0049509A: FF926C030000          call [edx+0000036Ch]
  loc_004950A0: 50                    push eax
  loc_004950A1: 8D4DBC                lea ecx, var_44
  loc_004950A4: 51                    push ecx
  loc_004950A5: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004950AB: 50                    push eax
  loc_004950AC: 8D55A8                lea edx, var_58
  loc_004950AF: 52                    push edx
  loc_004950B0: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004950B6: 83C410                add esp, 00000010h
  loc_004950B9: 50                    push eax
  loc_004950BA: 8D8534FFFFFF          lea eax, var_CC
  loc_004950C0: 50                    push eax
  loc_004950C1: 8D4D98                lea ecx, var_68
  loc_004950C4: 51                    push ecx
  loc_004950C5: FF1580104000          call [00401080h] ; __vbaVarCmpNe
  loc_004950CB: 50                    push eax
  loc_004950CC: 6A00                  push 00000000h
  loc_004950CE: 6A00                  push 00000000h
  loc_004950D0: 8B5508                mov edx, arg_8
  loc_004950D3: 8B02                  mov eax, [edx]
  loc_004950D5: 8B4D08                mov ecx, arg_8
  loc_004950D8: 51                    push ecx
  loc_004950D9: FF905C030000          call [eax+0000035Ch]
  loc_004950DF: 50                    push eax
  loc_004950E0: 8D55B8                lea edx, var_48
  loc_004950E3: 52                    push edx
  loc_004950E4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004950EA: 50                    push eax
  loc_004950EB: 8D4588                lea eax, var_78
  loc_004950EE: 50                    push eax
  loc_004950EF: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004950F5: 83C410                add esp, 00000010h
  loc_004950F8: 50                    push eax
  loc_004950F9: 8D8D24FFFFFF          lea ecx, var_DC
  loc_004950FF: 51                    push ecx
  loc_00495100: 8D9578FFFFFF          lea edx, var_88
  loc_00495106: 52                    push edx
  loc_00495107: FF15F0124000          call [004012F0h] ; __vbaVarCmpEq
  loc_0049510D: 50                    push eax
  loc_0049510E: 8D8568FFFFFF          lea eax, var_98
  loc_00495114: 50                    push eax
  loc_00495115: FF1504124000          call [00401204h] ; __vbaVarAnd
  loc_0049511B: 50                    push eax
  loc_0049511C: FF153C114000          call [0040113Ch] ; __vbaBoolVarNull
  loc_00495122: 668985E8FEFFFF        mov var_118, ax
  loc_00495129: 8D4DB8                lea ecx, var_48
  loc_0049512C: 51                    push ecx
  loc_0049512D: 8D55BC                lea edx, var_44
  loc_00495130: 52                    push edx
  loc_00495131: 6A02                  push 00000002h
  loc_00495133: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00495139: 83C40C                add esp, 0000000Ch
  loc_0049513C: 8D4588                lea eax, var_78
  loc_0049513F: 50                    push eax
  loc_00495140: 8D4DA8                lea ecx, var_58
  loc_00495143: 51                    push ecx
  loc_00495144: 6A02                  push 00000002h
  loc_00495146: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049514C: 83C40C                add esp, 0000000Ch
  loc_0049514F: 0FBF95E8FEFFFF        movsx edx, var_118
  loc_00495156: 85D2                  test edx, edx
  loc_00495158: 0F8411010000          jz 0049526Fh
  loc_0049515E: C745FC10000000        mov var_4, 00000010h
  loc_00495165: FF1570124000          call [00401270h] ; rtcBeep
  loc_0049516B: C745FC12000000        mov var_4, 00000012h
  loc_00495172: C7458004000280        mov var_80, 80020004h
  loc_00495179: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00495183: C7459004000280        mov var_70, 80020004h
  loc_0049518A: C745880A000000        mov var_78, 0000000Ah
  loc_00495191: C7852CFFFFFFE8CF4100  mov var_D4, 0041CFE8h ; "Programação Diária"
  loc_0049519B: C78524FFFFFF08000000  mov var_DC, 00000008h
  loc_004951A5: 8D9524FFFFFF          lea edx, var_DC
  loc_004951AB: 8D4D98                lea ecx, var_68
  loc_004951AE: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004951B4: C7853CFFFFFF2CD24100  mov var_C4, 0041D22Ch ; "Gerar programação com o Valor da Cartela ZERADO ?"
  loc_004951BE: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_004951C8: 8D9534FFFFFF          lea edx, var_CC
  loc_004951CE: 8D4DA8                lea ecx, var_58
  loc_004951D1: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004951D7: 8D8578FFFFFF          lea eax, var_88
  loc_004951DD: 50                    push eax
  loc_004951DE: 8D4D88                lea ecx, var_78
  loc_004951E1: 51                    push ecx
  loc_004951E2: 8D5598                lea edx, var_68
  loc_004951E5: 52                    push edx
  loc_004951E6: 6834010000            push 00000134h
  loc_004951EB: 8D45A8                lea eax, var_58
  loc_004951EE: 50                    push eax
  loc_004951EF: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_004951F5: 33C9                  xor ecx, ecx
  loc_004951F7: 83F807                cmp eax, 00000007h
  loc_004951FA: 0F94C1                setz cl
  loc_004951FD: F7D9                  neg ecx
  loc_004951FF: 66898DE8FEFFFF        mov var_118, cx
  loc_00495206: 8D9578FFFFFF          lea edx, var_88
  loc_0049520C: 52                    push edx
  loc_0049520D: 8D4588                lea eax, var_78
  loc_00495210: 50                    push eax
  loc_00495211: 8D4D98                lea ecx, var_68
  loc_00495214: 51                    push ecx
  loc_00495215: 8D55A8                lea edx, var_58
  loc_00495218: 52                    push edx
  loc_00495219: 6A04                  push 00000004h
  loc_0049521B: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00495221: 83C414                add esp, 00000014h
  loc_00495224: 0FBF85E8FEFFFF        movsx eax, var_118
  loc_0049522B: 85C0                  test eax, eax
  loc_0049522D: 7440                  jz 0049526Fh
  loc_0049522F: C745FC14000000        mov var_4, 00000014h
  loc_00495236: 6A00                  push 00000000h
  loc_00495238: 6800100180            push 80011000h
  loc_0049523D: 8B4D08                mov ecx, arg_8
  loc_00495240: 8B11                  mov edx, [ecx]
  loc_00495242: 8B4508                mov eax, arg_8
  loc_00495245: 50                    push eax
  loc_00495246: FF925C030000          call [edx+0000035Ch]
  loc_0049524C: 50                    push eax
  loc_0049524D: 8D4DBC                lea ecx, var_44
  loc_00495250: 51                    push ecx
  loc_00495251: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495257: 50                    push eax
  loc_00495258: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_0049525E: 83C40C                add esp, 0000000Ch
  loc_00495261: 8D4DBC                lea ecx, var_44
  loc_00495264: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049526A: E936130000            jmp 004965A5h
  loc_0049526F: C745FC1C000000        mov var_4, 0000001Ch
  loc_00495276: DD45C8                fld real8 ptr var_38
  loc_00495279: DC5DD8                fcomp real8 ptr var_28
  loc_0049527C: DFE0                  fnstsw ax
  loc_0049527E: F6C441                test ah, 41h
  loc_00495281: 0F84ED100000          jz 00496374h
  loc_00495287: C745FC1E000000        mov var_4, 0000001Eh
  loc_0049528E: 6A00                  push 00000000h
  loc_00495290: 6A00                  push 00000000h
  loc_00495292: 6A01                  push 00000001h
  loc_00495294: 6A00                  push 00000000h
  loc_00495296: 8D9544FFFFFF          lea edx, var_BC
  loc_0049529C: 52                    push edx
  loc_0049529D: 6A10                  push 00000010h
  loc_0049529F: 6880080000            push 00000880h
  loc_004952A4: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_004952AA: 83C41C                add esp, 0000001Ch
  loc_004952AD: 8D45C8                lea eax, var_38
  loc_004952B0: 89853CFFFFFF          mov var_C4, eax
  loc_004952B6: C78534FFFFFF07400000  mov var_CC, 00004007h
  loc_004952C0: 8D9534FFFFFF          lea edx, var_CC
  loc_004952C6: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004952CC: 33C0                  xor eax, eax
  loc_004952CE: 2B4114                sub eax, [ecx+00000014h]
  loc_004952D1: C1E004                shl eax, 04h
  loc_004952D4: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004952DA: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_004952DD: 03C8                  add ecx, eax
  loc_004952DF: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_004952E5: 8D9544FFFFFF          lea edx, var_BC
  loc_004952EB: 52                    push edx
  loc_004952EC: E89F960100            call 004AE990h
  loc_004952F1: 8BD0                  mov edx, eax
  loc_004952F3: 8D4DC4                lea ecx, var_3C
  loc_004952F6: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004952FC: 8D8544FFFFFF          lea eax, var_BC
  loc_00495302: 50                    push eax
  loc_00495303: 6A00                  push 00000000h
  loc_00495305: FF1554114000          call [00401154h] ; __vbaErase
  loc_0049530B: 6894D24100            push 0041D294h ; "Data = "
  loc_00495310: 8B4DC4                mov ecx, var_3C
  loc_00495313: 51                    push ecx
  loc_00495314: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049531A: 8945B0                mov var_50, eax
  loc_0049531D: C745A808000000        mov var_58, 00000008h
  loc_00495324: B810000000            mov eax, 00000010h
  loc_00495329: E86273F7FF            call 0040C690h ; __vbaChkstk
  loc_0049532E: 8BD4                  mov edx, esp
  loc_00495330: 8B45A8                mov eax, var_58
  loc_00495333: 8902                  mov [edx], eax
  loc_00495335: 8B4DAC                mov ecx, var_54
  loc_00495338: 894A04                mov [edx+00000004h], ecx
  loc_0049533B: 8B45B0                mov eax, var_50
  loc_0049533E: 894208                mov [edx+00000008h], eax
  loc_00495341: 8B4DB4                mov ecx, var_4C
  loc_00495344: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495347: 8B5508                mov edx, arg_8
  loc_0049534A: 8B4234                mov eax, [edx+00000034h]
  loc_0049534D: 8B4D08                mov ecx, arg_8
  loc_00495350: 8B5134                mov edx, [ecx+00000034h]
  loc_00495353: 8B0A                  mov ecx, [edx]
  loc_00495355: 50                    push eax
  loc_00495356: FF91C0000000          call [ecx+000000C0h]
loc_0049535C:   DBE2 fnclex
  loc_0049535E: 8985E8FEFFFF          mov var_118, eax
  loc_00495364: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_0049536B: 7D26                  jge 00495393h
  loc_0049536D: 68C0000000            push 000000C0h
  loc_00495372: 68CC9C4100            push 00419CCCh
  loc_00495377: 8B5508                mov edx, arg_8
  loc_0049537A: 8B4234                mov eax, [edx+00000034h]
  loc_0049537D: 50                    push eax
  loc_0049537E: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495384: 51                    push ecx
  loc_00495385: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049538B: 8985C0FEFFFF          mov var_140, eax
  loc_00495391: EB0A                  jmp 0049539Dh
  loc_00495393: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_0049539D: 8D4DC4                lea ecx, var_3C
  loc_004953A0: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004953A6: 8D4DA8                lea ecx, var_58
  loc_004953A9: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004953AF: C745FC20000000        mov var_4, 00000020h
  loc_004953B6: 8D95F0FEFFFF          lea edx, var_110
  loc_004953BC: 52                    push edx
  loc_004953BD: 8B4508                mov eax, arg_8
  loc_004953C0: 8B4834                mov ecx, [eax+00000034h]
  loc_004953C3: 8B5508                mov edx, arg_8
  loc_004953C6: 8B4234                mov eax, [edx+00000034h]
  loc_004953C9: 8B10                  mov edx, [eax]
  loc_004953CB: 51                    push ecx
  loc_004953CC: FF5250                call [edx+00000050h]
loc_004953CF:   DBE2 fnclex
  loc_004953D1: 8985E8FEFFFF          mov var_118, eax
  loc_004953D7: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004953DE: 7D23                  jge 00495403h
  loc_004953E0: 6A50                  push 00000050h
  loc_004953E2: 68CC9C4100            push 00419CCCh
  loc_004953E7: 8B4508                mov eax, arg_8
  loc_004953EA: 8B4834                mov ecx, [eax+00000034h]
  loc_004953ED: 51                    push ecx
  loc_004953EE: 8B95E8FEFFFF          mov edx, var_118
  loc_004953F4: 52                    push edx
  loc_004953F5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004953FB: 8985BCFEFFFF          mov var_144, eax
  loc_00495401: EB0A                  jmp 0049540Dh
  loc_00495403: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_0049540D: 0FBF85F0FEFFFF        movsx eax, var_110
  loc_00495414: 85C0                  test eax, eax
  loc_00495416: 0F840D030000          jz 00495729h
  loc_0049541C: C745FC22000000        mov var_4, 00000022h
  loc_00495423: C7852CFFFFFF04000280  mov var_D4, 80020004h
  loc_0049542D: C78524FFFFFF0A000000  mov var_DC, 0000000Ah
  loc_00495437: C7853CFFFFFF04000280  mov var_C4, 80020004h
  loc_00495441: C78534FFFFFF0A000000  mov var_CC, 0000000Ah
  loc_0049544B: B810000000            mov eax, 00000010h
  loc_00495450: E83B72F7FF            call 0040C690h ; __vbaChkstk
  loc_00495455: 8BCC                  mov ecx, esp
  loc_00495457: 8B9524FFFFFF          mov edx, var_DC
  loc_0049545D: 8911                  mov [ecx], edx
  loc_0049545F: 8B8528FFFFFF          mov eax, var_D8
  loc_00495465: 894104                mov [ecx+00000004h], eax
  loc_00495468: 8B952CFFFFFF          mov edx, var_D4
  loc_0049546E: 895108                mov [ecx+00000008h], edx
  loc_00495471: 8B8530FFFFFF          mov eax, var_D0
  loc_00495477: 89410C                mov [ecx+0000000Ch], eax
  loc_0049547A: B810000000            mov eax, 00000010h
  loc_0049547F: E80C72F7FF            call 0040C690h ; __vbaChkstk
  loc_00495484: 8BCC                  mov ecx, esp
  loc_00495486: 8B9534FFFFFF          mov edx, var_CC
  loc_0049548C: 8911                  mov [ecx], edx
  loc_0049548E: 8B8538FFFFFF          mov eax, var_C8
  loc_00495494: 894104                mov [ecx+00000004h], eax
  loc_00495497: 8B953CFFFFFF          mov edx, var_C4
  loc_0049549D: 895108                mov [ecx+00000008h], edx
  loc_004954A0: 8B8540FFFFFF          mov eax, var_C0
  loc_004954A6: 89410C                mov [ecx+0000000Ch], eax
  loc_004954A9: 8B4D08                mov ecx, arg_8
  loc_004954AC: 8B5134                mov edx, [ecx+00000034h]
  loc_004954AF: 8B4508                mov eax, arg_8
  loc_004954B2: 8B4834                mov ecx, [eax+00000034h]
  loc_004954B5: 8B01                  mov eax, [ecx]
  loc_004954B7: 52                    push edx
  loc_004954B8: FF5078                call [eax+00000078h]
loc_004954BB:   DBE2 fnclex
  loc_004954BD: 8985E8FEFFFF          mov var_118, eax
  loc_004954C3: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004954CA: 7D23                  jge 004954EFh
  loc_004954CC: 6A78                  push 00000078h
  loc_004954CE: 68CC9C4100            push 00419CCCh
  loc_004954D3: 8B4D08                mov ecx, arg_8
  loc_004954D6: 8B5134                mov edx, [ecx+00000034h]
  loc_004954D9: 52                    push edx
  loc_004954DA: 8B85E8FEFFFF          mov eax, var_118
  loc_004954E0: 50                    push eax
  loc_004954E1: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004954E7: 8985B8FEFFFF          mov var_148, eax
  loc_004954ED: EB0A                  jmp 004954F9h
  loc_004954EF: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_004954F9: C745FC24000000        mov var_4, 00000024h
  loc_00495500: 8B4D08                mov ecx, arg_8
  loc_00495503: 668B513A              mov dx, [ecx+0000003Ah]
  loc_00495507: 6683C201              add dx, 0001h
  loc_0049550B: 0F8039130000          jo 0049684Ah
  loc_00495511: 8B4508                mov eax, arg_8
  loc_00495514: 6689503A              mov [eax+0000003Ah], dx
  loc_00495518: C745FC26000000        mov var_4, 00000026h
  loc_0049551F: 8B4D08                mov ecx, arg_8
  loc_00495522: 8B11                  mov edx, [ecx]
  loc_00495524: 8B4508                mov eax, arg_8
  loc_00495527: 50                    push eax
  loc_00495528: FF9208030000          call [edx+00000308h]
  loc_0049552E: 50                    push eax
  loc_0049552F: 8D4DBC                lea ecx, var_44
  loc_00495532: 51                    push ecx
  loc_00495533: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495539: 8985E8FEFFFF          mov var_118, eax
  loc_0049553F: 8B5508                mov edx, arg_8
  loc_00495542: 668B423A              mov ax, [edx+0000003Ah]
  loc_00495546: 50                    push eax
  loc_00495547: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_0049554D: 8BD0                  mov edx, eax
  loc_0049554F: 8D4DC4                lea ecx, var_3C
  loc_00495552: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_00495558: 50                    push eax
  loc_00495559: 68A8D24100            push 0041D2A8h ; " Rodada"
  loc_0049555E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00495564: 894580                mov var_80, eax
  loc_00495567: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_00495571: C7851CFFFFFF588F4100  mov var_E4, 00418F58h
  loc_0049557B: C78514FFFFFF08000000  mov var_EC, 00000008h
  loc_00495585: 8D9514FFFFFF          lea edx, var_EC
  loc_0049558B: 8D4D98                lea ecx, var_68
  loc_0049558E: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00495594: C7852CFFFFFF3C894100  mov var_D4, 0041893Ch ; "s"
  loc_0049559E: C78524FFFFFF08000000  mov var_DC, 00000008h
  loc_004955A8: 8D9524FFFFFF          lea edx, var_DC
  loc_004955AE: 8D4DA8                lea ecx, var_58
  loc_004955B1: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004955B7: 8B4D08                mov ecx, arg_8
  loc_004955BA: 33D2                  xor edx, edx
  loc_004955BC: 6683793A01            cmp [ecx+0000003Ah], 0001h
  loc_004955C1: 0F9FC2                setg dl
  loc_004955C4: F7DA                  neg edx
  loc_004955C6: 6689953CFFFFFF        mov var_C4, dx
  loc_004955CD: C78534FFFFFF0B000000  mov var_CC, 0000000Bh
  loc_004955D7: 8D4598                lea eax, var_68
  loc_004955DA: 50                    push eax
  loc_004955DB: 8D4DA8                lea ecx, var_58
  loc_004955DE: 51                    push ecx
  loc_004955DF: 8D9534FFFFFF          lea edx, var_CC
  loc_004955E5: 52                    push edx
  loc_004955E6: 8D4588                lea eax, var_78
  loc_004955E9: 50                    push eax
  loc_004955EA: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_004955F0: C785FCFEFFFF588F4100  mov var_104, 00418F58h
  loc_004955FA: C785F4FEFFFF08000000  mov var_10C, 00000008h
  loc_00495604: 8D95F4FEFFFF          lea edx, var_10C
  loc_0049560A: 8D8D58FFFFFF          lea ecx, var_A8
  loc_00495610: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00495616: 8B4D08                mov ecx, arg_8
  loc_00495619: 33D2                  xor edx, edx
  loc_0049561B: 6683793A00            cmp [ecx+0000003Ah], 0000h
  loc_00495620: 0F94C2                setz dl
  loc_00495623: F7DA                  neg edx
  loc_00495625: 6689950CFFFFFF        mov var_F4, dx
  loc_0049562C: C78504FFFFFF0B000000  mov var_FC, 0000000Bh
  loc_00495636: 8D8578FFFFFF          lea eax, var_88
  loc_0049563C: 50                    push eax
  loc_0049563D: 8D4D88                lea ecx, var_78
  loc_00495640: 51                    push ecx
  loc_00495641: 8D9568FFFFFF          lea edx, var_98
  loc_00495647: 52                    push edx
  loc_00495648: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0049564E: 50                    push eax
  loc_0049564F: 8D8558FFFFFF          lea eax, var_A8
  loc_00495655: 50                    push eax
  loc_00495656: 8D8D04FFFFFF          lea ecx, var_FC
  loc_0049565C: 51                    push ecx
  loc_0049565D: 8D9548FFFFFF          lea edx, var_B8
  loc_00495663: 52                    push edx
  loc_00495664: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_0049566A: 8D8548FFFFFF          lea eax, var_B8
  loc_00495670: 50                    push eax
  loc_00495671: 8D4DC0                lea ecx, var_40
  loc_00495674: 51                    push ecx
  loc_00495675: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0049567B: 50                    push eax
  loc_0049567C: 8B95E8FEFFFF          mov edx, var_118
  loc_00495682: 8B02                  mov eax, [edx]
  loc_00495684: 8B8DE8FEFFFF          mov ecx, var_118
  loc_0049568A: 51                    push ecx
  loc_0049568B: FF5054                call [eax+00000054h]
loc_0049568E:   DBE2 fnclex
  loc_00495690: 8985E4FEFFFF          mov var_11C, eax
  loc_00495696: 83BDE4FEFFFF00        cmp var_11C, 00000000h
  loc_0049569D: 7D23                  jge 004956C2h
  loc_0049569F: 6A54                  push 00000054h
  loc_004956A1: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004956A6: 8B95E8FEFFFF          mov edx, var_118
  loc_004956AC: 52                    push edx
  loc_004956AD: 8B85E4FEFFFF          mov eax, var_11C
  loc_004956B3: 50                    push eax
  loc_004956B4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004956BA: 8985B4FEFFFF          mov var_14C, eax
  loc_004956C0: EB0A                  jmp 004956CCh
  loc_004956C2: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_004956CC: 8D4DC0                lea ecx, var_40
  loc_004956CF: 51                    push ecx
  loc_004956D0: 8D55C4                lea edx, var_3C
  loc_004956D3: 52                    push edx
  loc_004956D4: 6A02                  push 00000002h
  loc_004956D6: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004956DC: 83C40C                add esp, 0000000Ch
  loc_004956DF: 8D4DBC                lea ecx, var_44
  loc_004956E2: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004956E8: 8D8548FFFFFF          lea eax, var_B8
  loc_004956EE: 50                    push eax
  loc_004956EF: 8D8D68FFFFFF          lea ecx, var_98
  loc_004956F5: 51                    push ecx
  loc_004956F6: 8D9558FFFFFF          lea edx, var_A8
  loc_004956FC: 52                    push edx
  loc_004956FD: 8D8504FFFFFF          lea eax, var_FC
  loc_00495703: 50                    push eax
  loc_00495704: 8D4D88                lea ecx, var_78
  loc_00495707: 51                    push ecx
  loc_00495708: 8D9578FFFFFF          lea edx, var_88
  loc_0049570E: 52                    push edx
  loc_0049570F: 8D4598                lea eax, var_68
  loc_00495712: 50                    push eax
  loc_00495713: 8D4DA8                lea ecx, var_58
  loc_00495716: 51                    push ecx
  loc_00495717: 8D9534FFFFFF          lea edx, var_CC
  loc_0049571D: 52                    push edx
  loc_0049571E: 6A09                  push 00000009h
  loc_00495720: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00495726: 83C428                add esp, 00000028h
  loc_00495729: C745FC2A000000        mov var_4, 0000002Ah
  loc_00495730: 8B45C8                mov eax, var_38
  loc_00495733: 89852CFFFFFF          mov var_D4, eax
  loc_00495739: 8B4DCC                mov ecx, var_34
  loc_0049573C: 898D30FFFFFF          mov var_D0, ecx
  loc_00495742: C78524FFFFFF07000000  mov var_DC, 00000007h
  loc_0049574C: C7853CFFFFFFECD04100  mov var_C4, 0041D0ECh ; "data"
  loc_00495756: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495760: B810000000            mov eax, 00000010h
  loc_00495765: E8266FF7FF            call 0040C690h ; __vbaChkstk
  loc_0049576A: 8BD4                  mov edx, esp
  loc_0049576C: 8B8524FFFFFF          mov eax, var_DC
  loc_00495772: 8902                  mov [edx], eax
  loc_00495774: 8B8D28FFFFFF          mov ecx, var_D8
  loc_0049577A: 894A04                mov [edx+00000004h], ecx
  loc_0049577D: 8B852CFFFFFF          mov eax, var_D4
  loc_00495783: 894208                mov [edx+00000008h], eax
  loc_00495786: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0049578C: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049578F: B810000000            mov eax, 00000010h
  loc_00495794: E8F76EF7FF            call 0040C690h ; __vbaChkstk
  loc_00495799: 8BD4                  mov edx, esp
  loc_0049579B: 8B8534FFFFFF          mov eax, var_CC
  loc_004957A1: 8902                  mov [edx], eax
  loc_004957A3: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004957A9: 894A04                mov [edx+00000004h], ecx
  loc_004957AC: 8B853CFFFFFF          mov eax, var_C4
  loc_004957B2: 894208                mov [edx+00000008h], eax
  loc_004957B5: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004957BB: 894A0C                mov [edx+0000000Ch], ecx
  loc_004957BE: 8B5508                mov edx, arg_8
  loc_004957C1: 8B4234                mov eax, [edx+00000034h]
  loc_004957C4: 8B4D08                mov ecx, arg_8
  loc_004957C7: 8B5134                mov edx, [ecx+00000034h]
  loc_004957CA: 8B0A                  mov ecx, [edx]
  loc_004957CC: 50                    push eax
  loc_004957CD: FF9100010000          call [ecx+00000100h]
loc_004957D3:   DBE2 fnclex
  loc_004957D5: 8985E8FEFFFF          mov var_118, eax
  loc_004957DB: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004957E2: 7D26                  jge 0049580Ah
  loc_004957E4: 6800010000            push 00000100h
  loc_004957E9: 68CC9C4100            push 00419CCCh
  loc_004957EE: 8B5508                mov edx, arg_8
  loc_004957F1: 8B4234                mov eax, [edx+00000034h]
  loc_004957F4: 50                    push eax
  loc_004957F5: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004957FB: 51                    push ecx
  loc_004957FC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00495802: 8985B0FEFFFF          mov var_150, eax
  loc_00495808: EB0A                  jmp 00495814h
  loc_0049580A: C785B0FEFFFF00000000  mov var_150, 00000000h
  loc_00495814: C745FC2C000000        mov var_4, 0000002Ch
  loc_0049581B: C7853CFFFFFF849D4100  mov var_C4, 00419D84h ; "Vl_Cartela"
  loc_00495825: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_0049582F: 6A00                  push 00000000h
  loc_00495831: 6A00                  push 00000000h
  loc_00495833: 8B5508                mov edx, arg_8
  loc_00495836: 8B02                  mov eax, [edx]
  loc_00495838: 8B4D08                mov ecx, arg_8
  loc_0049583B: 51                    push ecx
  loc_0049583C: FF905C030000          call [eax+0000035Ch]
  loc_00495842: 50                    push eax
  loc_00495843: 8D55BC                lea edx, var_44
  loc_00495846: 52                    push edx
  loc_00495847: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049584D: 50                    push eax
  loc_0049584E: 8D45A8                lea eax, var_58
  loc_00495851: 50                    push eax
  loc_00495852: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495858: 83C410                add esp, 00000010h
  loc_0049585B: 8BC8                  mov ecx, eax
  loc_0049585D: B810000000            mov eax, 00000010h
  loc_00495862: E8296EF7FF            call 0040C690h ; __vbaChkstk
  loc_00495867: 8BD4                  mov edx, esp
  loc_00495869: 8B01                  mov eax, [ecx]
  loc_0049586B: 8902                  mov [edx], eax
  loc_0049586D: 8B4104                mov eax, [ecx+00000004h]
  loc_00495870: 894204                mov [edx+00000004h], eax
  loc_00495873: 8B4108                mov eax, [ecx+00000008h]
  loc_00495876: 894208                mov [edx+00000008h], eax
  loc_00495879: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_0049587C: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049587F: B810000000            mov eax, 00000010h
  loc_00495884: E8076EF7FF            call 0040C690h ; __vbaChkstk
  loc_00495889: 8BD4                  mov edx, esp
  loc_0049588B: 8B8534FFFFFF          mov eax, var_CC
  loc_00495891: 8902                  mov [edx], eax
  loc_00495893: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495899: 894A04                mov [edx+00000004h], ecx
  loc_0049589C: 8B853CFFFFFF          mov eax, var_C4
  loc_004958A2: 894208                mov [edx+00000008h], eax
  loc_004958A5: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004958AB: 894A0C                mov [edx+0000000Ch], ecx
  loc_004958AE: 8B5508                mov edx, arg_8
  loc_004958B1: 8B4234                mov eax, [edx+00000034h]
  loc_004958B4: 8B4D08                mov ecx, arg_8
  loc_004958B7: 8B5134                mov edx, [ecx+00000034h]
  loc_004958BA: 8B0A                  mov ecx, [edx]
  loc_004958BC: 50                    push eax
  loc_004958BD: FF9100010000          call [ecx+00000100h]
loc_004958C3:   DBE2 fnclex
  loc_004958C5: 8985E8FEFFFF          mov var_118, eax
  loc_004958CB: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004958D2: 7D26                  jge 004958FAh
  loc_004958D4: 6800010000            push 00000100h
  loc_004958D9: 68CC9C4100            push 00419CCCh
  loc_004958DE: 8B5508                mov edx, arg_8
  loc_004958E1: 8B4234                mov eax, [edx+00000034h]
  loc_004958E4: 50                    push eax
  loc_004958E5: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004958EB: 51                    push ecx
  loc_004958EC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004958F2: 8985ACFEFFFF          mov var_154, eax
  loc_004958F8: EB0A                  jmp 00495904h
  loc_004958FA: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_00495904: 8D4DBC                lea ecx, var_44
  loc_00495907: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049590D: 8D4DA8                lea ecx, var_58
  loc_00495910: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495916: C745FC2E000000        mov var_4, 0000002Eh
  loc_0049591D: C7853CFFFFFFC09D4100  mov var_C4, 00419DC0h ; "Vl_Serie"
  loc_00495927: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495931: 6A00                  push 00000000h
  loc_00495933: 6A00                  push 00000000h
  loc_00495935: 8B5508                mov edx, arg_8
  loc_00495938: 8B02                  mov eax, [edx]
  loc_0049593A: 8B4D08                mov ecx, arg_8
  loc_0049593D: 51                    push ecx
  loc_0049593E: FF9064030000          call [eax+00000364h]
  loc_00495944: 50                    push eax
  loc_00495945: 8D55BC                lea edx, var_44
  loc_00495948: 52                    push edx
  loc_00495949: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049594F: 50                    push eax
  loc_00495950: 8D45A8                lea eax, var_58
  loc_00495953: 50                    push eax
  loc_00495954: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049595A: 83C410                add esp, 00000010h
  loc_0049595D: 8BC8                  mov ecx, eax
  loc_0049595F: B810000000            mov eax, 00000010h
  loc_00495964: E8276DF7FF            call 0040C690h ; __vbaChkstk
  loc_00495969: 8BD4                  mov edx, esp
  loc_0049596B: 8B01                  mov eax, [ecx]
  loc_0049596D: 8902                  mov [edx], eax
  loc_0049596F: 8B4104                mov eax, [ecx+00000004h]
  loc_00495972: 894204                mov [edx+00000004h], eax
  loc_00495975: 8B4108                mov eax, [ecx+00000008h]
  loc_00495978: 894208                mov [edx+00000008h], eax
  loc_0049597B: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_0049597E: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495981: B810000000            mov eax, 00000010h
  loc_00495986: E8056DF7FF            call 0040C690h ; __vbaChkstk
  loc_0049598B: 8BD4                  mov edx, esp
  loc_0049598D: 8B8534FFFFFF          mov eax, var_CC
  loc_00495993: 8902                  mov [edx], eax
  loc_00495995: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0049599B: 894A04                mov [edx+00000004h], ecx
  loc_0049599E: 8B853CFFFFFF          mov eax, var_C4
  loc_004959A4: 894208                mov [edx+00000008h], eax
  loc_004959A7: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004959AD: 894A0C                mov [edx+0000000Ch], ecx
  loc_004959B0: 8B5508                mov edx, arg_8
  loc_004959B3: 8B4234                mov eax, [edx+00000034h]
  loc_004959B6: 8B4D08                mov ecx, arg_8
  loc_004959B9: 8B5134                mov edx, [ecx+00000034h]
  loc_004959BC: 8B0A                  mov ecx, [edx]
  loc_004959BE: 50                    push eax
  loc_004959BF: FF9100010000          call [ecx+00000100h]
loc_004959C5:   DBE2 fnclex
  loc_004959C7: 8985E8FEFFFF          mov var_118, eax
  loc_004959CD: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004959D4: 7D26                  jge 004959FCh
  loc_004959D6: 6800010000            push 00000100h
  loc_004959DB: 68CC9C4100            push 00419CCCh
  loc_004959E0: 8B5508                mov edx, arg_8
  loc_004959E3: 8B4234                mov eax, [edx+00000034h]
  loc_004959E6: 50                    push eax
  loc_004959E7: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004959ED: 51                    push ecx
  loc_004959EE: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004959F4: 8985A8FEFFFF          mov var_158, eax
  loc_004959FA: EB0A                  jmp 00495A06h
  loc_004959FC: C785A8FEFFFF00000000  mov var_158, 00000000h
  loc_00495A06: 8D4DBC                lea ecx, var_44
  loc_00495A09: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495A0F: 8D4DA8                lea ecx, var_58
  loc_00495A12: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495A18: C745FC30000000        mov var_4, 00000030h
  loc_00495A1F: C7853CFFFFFFF49D4100  mov var_C4, 00419DF4h ; "Vl_Linha"
  loc_00495A29: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495A33: 6A00                  push 00000000h
  loc_00495A35: 6A00                  push 00000000h
  loc_00495A37: 8B5508                mov edx, arg_8
  loc_00495A3A: 8B02                  mov eax, [edx]
  loc_00495A3C: 8B4D08                mov ecx, arg_8
  loc_00495A3F: 51                    push ecx
  loc_00495A40: FF9068030000          call [eax+00000368h]
  loc_00495A46: 50                    push eax
  loc_00495A47: 8D55BC                lea edx, var_44
  loc_00495A4A: 52                    push edx
  loc_00495A4B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495A51: 50                    push eax
  loc_00495A52: 8D45A8                lea eax, var_58
  loc_00495A55: 50                    push eax
  loc_00495A56: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495A5C: 83C410                add esp, 00000010h
  loc_00495A5F: 8BC8                  mov ecx, eax
  loc_00495A61: B810000000            mov eax, 00000010h
  loc_00495A66: E8256CF7FF            call 0040C690h ; __vbaChkstk
  loc_00495A6B: 8BD4                  mov edx, esp
  loc_00495A6D: 8B01                  mov eax, [ecx]
  loc_00495A6F: 8902                  mov [edx], eax
  loc_00495A71: 8B4104                mov eax, [ecx+00000004h]
  loc_00495A74: 894204                mov [edx+00000004h], eax
  loc_00495A77: 8B4108                mov eax, [ecx+00000008h]
  loc_00495A7A: 894208                mov [edx+00000008h], eax
  loc_00495A7D: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00495A80: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495A83: B810000000            mov eax, 00000010h
  loc_00495A88: E8036CF7FF            call 0040C690h ; __vbaChkstk
  loc_00495A8D: 8BD4                  mov edx, esp
  loc_00495A8F: 8B8534FFFFFF          mov eax, var_CC
  loc_00495A95: 8902                  mov [edx], eax
  loc_00495A97: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495A9D: 894A04                mov [edx+00000004h], ecx
  loc_00495AA0: 8B853CFFFFFF          mov eax, var_C4
  loc_00495AA6: 894208                mov [edx+00000008h], eax
  loc_00495AA9: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00495AAF: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495AB2: 8B5508                mov edx, arg_8
  loc_00495AB5: 8B4234                mov eax, [edx+00000034h]
  loc_00495AB8: 8B4D08                mov ecx, arg_8
  loc_00495ABB: 8B5134                mov edx, [ecx+00000034h]
  loc_00495ABE: 8B0A                  mov ecx, [edx]
  loc_00495AC0: 50                    push eax
  loc_00495AC1: FF9100010000          call [ecx+00000100h]
loc_00495AC7:   DBE2 fnclex
  loc_00495AC9: 8985E8FEFFFF          mov var_118, eax
  loc_00495ACF: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00495AD6: 7D26                  jge 00495AFEh
  loc_00495AD8: 6800010000            push 00000100h
  loc_00495ADD: 68CC9C4100            push 00419CCCh
  loc_00495AE2: 8B5508                mov edx, arg_8
  loc_00495AE5: 8B4234                mov eax, [edx+00000034h]
  loc_00495AE8: 50                    push eax
  loc_00495AE9: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495AEF: 51                    push ecx
  loc_00495AF0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00495AF6: 8985A4FEFFFF          mov var_15C, eax
  loc_00495AFC: EB0A                  jmp 00495B08h
  loc_00495AFE: C785A4FEFFFF00000000  mov var_15C, 00000000h
  loc_00495B08: 8D4DBC                lea ecx, var_44
  loc_00495B0B: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495B11: 8D4DA8                lea ecx, var_58
  loc_00495B14: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495B1A: C745FC32000000        mov var_4, 00000032h
  loc_00495B21: C7853CFFFFFF0C9E4100  mov var_C4, 00419E0Ch ; "Vl_Bingo"
  loc_00495B2B: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495B35: 6A00                  push 00000000h
  loc_00495B37: 6A00                  push 00000000h
  loc_00495B39: 8B5508                mov edx, arg_8
  loc_00495B3C: 8B02                  mov eax, [edx]
  loc_00495B3E: 8B4D08                mov ecx, arg_8
  loc_00495B41: 51                    push ecx
  loc_00495B42: FF9074030000          call [eax+00000374h]
  loc_00495B48: 50                    push eax
  loc_00495B49: 8D55BC                lea edx, var_44
  loc_00495B4C: 52                    push edx
  loc_00495B4D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495B53: 50                    push eax
  loc_00495B54: 8D45A8                lea eax, var_58
  loc_00495B57: 50                    push eax
  loc_00495B58: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495B5E: 83C410                add esp, 00000010h
  loc_00495B61: 8BC8                  mov ecx, eax
  loc_00495B63: B810000000            mov eax, 00000010h
  loc_00495B68: E8236BF7FF            call 0040C690h ; __vbaChkstk
  loc_00495B6D: 8BD4                  mov edx, esp
  loc_00495B6F: 8B01                  mov eax, [ecx]
  loc_00495B71: 8902                  mov [edx], eax
  loc_00495B73: 8B4104                mov eax, [ecx+00000004h]
  loc_00495B76: 894204                mov [edx+00000004h], eax
  loc_00495B79: 8B4108                mov eax, [ecx+00000008h]
  loc_00495B7C: 894208                mov [edx+00000008h], eax
  loc_00495B7F: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00495B82: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495B85: B810000000            mov eax, 00000010h
  loc_00495B8A: E8016BF7FF            call 0040C690h ; __vbaChkstk
  loc_00495B8F: 8BD4                  mov edx, esp
  loc_00495B91: 8B8534FFFFFF          mov eax, var_CC
  loc_00495B97: 8902                  mov [edx], eax
  loc_00495B99: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495B9F: 894A04                mov [edx+00000004h], ecx
  loc_00495BA2: 8B853CFFFFFF          mov eax, var_C4
  loc_00495BA8: 894208                mov [edx+00000008h], eax
  loc_00495BAB: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00495BB1: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495BB4: 8B5508                mov edx, arg_8
  loc_00495BB7: 8B4234                mov eax, [edx+00000034h]
  loc_00495BBA: 8B4D08                mov ecx, arg_8
  loc_00495BBD: 8B5134                mov edx, [ecx+00000034h]
  loc_00495BC0: 8B0A                  mov ecx, [edx]
  loc_00495BC2: 50                    push eax
  loc_00495BC3: FF9100010000          call [ecx+00000100h]
loc_00495BC9:   DBE2 fnclex
  loc_00495BCB: 8985E8FEFFFF          mov var_118, eax
  loc_00495BD1: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00495BD8: 7D26                  jge 00495C00h
  loc_00495BDA: 6800010000            push 00000100h
  loc_00495BDF: 68CC9C4100            push 00419CCCh
  loc_00495BE4: 8B5508                mov edx, arg_8
  loc_00495BE7: 8B4234                mov eax, [edx+00000034h]
  loc_00495BEA: 50                    push eax
  loc_00495BEB: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495BF1: 51                    push ecx
  loc_00495BF2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00495BF8: 8985A0FEFFFF          mov var_160, eax
  loc_00495BFE: EB0A                  jmp 00495C0Ah
  loc_00495C00: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_00495C0A: 8D4DBC                lea ecx, var_44
  loc_00495C0D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495C13: 8D4DA8                lea ecx, var_58
  loc_00495C16: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495C1C: C745FC34000000        mov var_4, 00000034h
  loc_00495C23: C7853CFFFFFF649E4100  mov var_C4, 00419E64h ; "Qt_BolaMaxima"
  loc_00495C2D: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495C37: 6A00                  push 00000000h
  loc_00495C39: 6A00                  push 00000000h
  loc_00495C3B: 8B5508                mov edx, arg_8
  loc_00495C3E: 8B02                  mov eax, [edx]
  loc_00495C40: 8B4D08                mov ecx, arg_8
  loc_00495C43: 51                    push ecx
  loc_00495C44: FF9060030000          call [eax+00000360h]
  loc_00495C4A: 50                    push eax
  loc_00495C4B: 8D55BC                lea edx, var_44
  loc_00495C4E: 52                    push edx
  loc_00495C4F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495C55: 50                    push eax
  loc_00495C56: 8D45A8                lea eax, var_58
  loc_00495C59: 50                    push eax
  loc_00495C5A: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495C60: 83C410                add esp, 00000010h
  loc_00495C63: 8BC8                  mov ecx, eax
  loc_00495C65: B810000000            mov eax, 00000010h
  loc_00495C6A: E8216AF7FF            call 0040C690h ; __vbaChkstk
  loc_00495C6F: 8BD4                  mov edx, esp
  loc_00495C71: 8B01                  mov eax, [ecx]
  loc_00495C73: 8902                  mov [edx], eax
  loc_00495C75: 8B4104                mov eax, [ecx+00000004h]
  loc_00495C78: 894204                mov [edx+00000004h], eax
  loc_00495C7B: 8B4108                mov eax, [ecx+00000008h]
  loc_00495C7E: 894208                mov [edx+00000008h], eax
  loc_00495C81: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00495C84: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495C87: B810000000            mov eax, 00000010h
  loc_00495C8C: E8FF69F7FF            call 0040C690h ; __vbaChkstk
  loc_00495C91: 8BD4                  mov edx, esp
  loc_00495C93: 8B8534FFFFFF          mov eax, var_CC
  loc_00495C99: 8902                  mov [edx], eax
  loc_00495C9B: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495CA1: 894A04                mov [edx+00000004h], ecx
  loc_00495CA4: 8B853CFFFFFF          mov eax, var_C4
  loc_00495CAA: 894208                mov [edx+00000008h], eax
  loc_00495CAD: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00495CB3: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495CB6: 8B5508                mov edx, arg_8
  loc_00495CB9: 8B4234                mov eax, [edx+00000034h]
  loc_00495CBC: 8B4D08                mov ecx, arg_8
  loc_00495CBF: 8B5134                mov edx, [ecx+00000034h]
  loc_00495CC2: 8B0A                  mov ecx, [edx]
  loc_00495CC4: 50                    push eax
  loc_00495CC5: FF9100010000          call [ecx+00000100h]
loc_00495CCB:   DBE2 fnclex
  loc_00495CCD: 8985E8FEFFFF          mov var_118, eax
  loc_00495CD3: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00495CDA: 7D26                  jge 00495D02h
  loc_00495CDC: 6800010000            push 00000100h
  loc_00495CE1: 68CC9C4100            push 00419CCCh
  loc_00495CE6: 8B5508                mov edx, arg_8
  loc_00495CE9: 8B4234                mov eax, [edx+00000034h]
  loc_00495CEC: 50                    push eax
  loc_00495CED: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495CF3: 51                    push ecx
  loc_00495CF4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00495CFA: 89859CFEFFFF          mov var_164, eax
  loc_00495D00: EB0A                  jmp 00495D0Ch
  loc_00495D02: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_00495D0C: 8D4DBC                lea ecx, var_44
  loc_00495D0F: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495D15: 8D4DA8                lea ecx, var_58
  loc_00495D18: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495D1E: C745FC36000000        mov var_4, 00000036h
  loc_00495D25: C7853CFFFFFFB49E4100  mov var_C4, 00419EB4h ; "TipoSerie"
  loc_00495D2F: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495D39: 6A00                  push 00000000h
  loc_00495D3B: 6A2E                  push 0000002Eh
  loc_00495D3D: 8B5508                mov edx, arg_8
  loc_00495D40: 8B02                  mov eax, [edx]
  loc_00495D42: 8B4D08                mov ecx, arg_8
  loc_00495D45: 51                    push ecx
  loc_00495D46: FF9070030000          call [eax+00000370h]
  loc_00495D4C: 50                    push eax
  loc_00495D4D: 8D55BC                lea edx, var_44
  loc_00495D50: 52                    push edx
  loc_00495D51: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495D57: 50                    push eax
  loc_00495D58: 8D45A8                lea eax, var_58
  loc_00495D5B: 50                    push eax
  loc_00495D5C: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495D62: 83C410                add esp, 00000010h
  loc_00495D65: 8BC8                  mov ecx, eax
  loc_00495D67: B810000000            mov eax, 00000010h
  loc_00495D6C: E81F69F7FF            call 0040C690h ; __vbaChkstk
  loc_00495D71: 8BD4                  mov edx, esp
  loc_00495D73: 8B01                  mov eax, [ecx]
  loc_00495D75: 8902                  mov [edx], eax
  loc_00495D77: 8B4104                mov eax, [ecx+00000004h]
  loc_00495D7A: 894204                mov [edx+00000004h], eax
  loc_00495D7D: 8B4108                mov eax, [ecx+00000008h]
  loc_00495D80: 894208                mov [edx+00000008h], eax
  loc_00495D83: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00495D86: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495D89: B810000000            mov eax, 00000010h
  loc_00495D8E: E8FD68F7FF            call 0040C690h ; __vbaChkstk
  loc_00495D93: 8BD4                  mov edx, esp
  loc_00495D95: 8B8534FFFFFF          mov eax, var_CC
  loc_00495D9B: 8902                  mov [edx], eax
  loc_00495D9D: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495DA3: 894A04                mov [edx+00000004h], ecx
  loc_00495DA6: 8B853CFFFFFF          mov eax, var_C4
  loc_00495DAC: 894208                mov [edx+00000008h], eax
  loc_00495DAF: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00495DB5: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495DB8: 8B5508                mov edx, arg_8
  loc_00495DBB: 8B4234                mov eax, [edx+00000034h]
  loc_00495DBE: 8B4D08                mov ecx, arg_8
  loc_00495DC1: 8B5134                mov edx, [ecx+00000034h]
  loc_00495DC4: 8B0A                  mov ecx, [edx]
  loc_00495DC6: 50                    push eax
  loc_00495DC7: FF9100010000          call [ecx+00000100h]
loc_00495DCD:   DBE2 fnclex
  loc_00495DCF: 8985E8FEFFFF          mov var_118, eax
  loc_00495DD5: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00495DDC: 7D26                  jge 00495E04h
  loc_00495DDE: 6800010000            push 00000100h
  loc_00495DE3: 68CC9C4100            push 00419CCCh
  loc_00495DE8: 8B5508                mov edx, arg_8
  loc_00495DEB: 8B4234                mov eax, [edx+00000034h]
  loc_00495DEE: 50                    push eax
  loc_00495DEF: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495DF5: 51                    push ecx
  loc_00495DF6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00495DFC: 898598FEFFFF          mov var_168, eax
  loc_00495E02: EB0A                  jmp 00495E0Eh
  loc_00495E04: C78598FEFFFF00000000  mov var_168, 00000000h
  loc_00495E0E: 8D4DBC                lea ecx, var_44
  loc_00495E11: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495E17: 8D4DA8                lea ecx, var_58
  loc_00495E1A: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495E20: C745FC38000000        mov var_4, 00000038h
  loc_00495E27: C7853CFFFFFF909E4100  mov var_C4, 00419E90h ; "Qt_CartJogador"
  loc_00495E31: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495E3B: 6A00                  push 00000000h
  loc_00495E3D: 6A00                  push 00000000h
  loc_00495E3F: 8B5508                mov edx, arg_8
  loc_00495E42: 8B02                  mov eax, [edx]
  loc_00495E44: 8B4D08                mov ecx, arg_8
  loc_00495E47: 51                    push ecx
  loc_00495E48: FF9078030000          call [eax+00000378h]
  loc_00495E4E: 50                    push eax
  loc_00495E4F: 8D55BC                lea edx, var_44
  loc_00495E52: 52                    push edx
  loc_00495E53: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495E59: 50                    push eax
  loc_00495E5A: 8D45A8                lea eax, var_58
  loc_00495E5D: 50                    push eax
  loc_00495E5E: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495E64: 83C410                add esp, 00000010h
  loc_00495E67: 8BC8                  mov ecx, eax
  loc_00495E69: B810000000            mov eax, 00000010h
  loc_00495E6E: E81D68F7FF            call 0040C690h ; __vbaChkstk
  loc_00495E73: 8BD4                  mov edx, esp
  loc_00495E75: 8B01                  mov eax, [ecx]
  loc_00495E77: 8902                  mov [edx], eax
  loc_00495E79: 8B4104                mov eax, [ecx+00000004h]
  loc_00495E7C: 894204                mov [edx+00000004h], eax
  loc_00495E7F: 8B4108                mov eax, [ecx+00000008h]
  loc_00495E82: 894208                mov [edx+00000008h], eax
  loc_00495E85: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00495E88: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495E8B: B810000000            mov eax, 00000010h
  loc_00495E90: E8FB67F7FF            call 0040C690h ; __vbaChkstk
  loc_00495E95: 8BD4                  mov edx, esp
  loc_00495E97: 8B8534FFFFFF          mov eax, var_CC
  loc_00495E9D: 8902                  mov [edx], eax
  loc_00495E9F: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495EA5: 894A04                mov [edx+00000004h], ecx
  loc_00495EA8: 8B853CFFFFFF          mov eax, var_C4
  loc_00495EAE: 894208                mov [edx+00000008h], eax
  loc_00495EB1: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00495EB7: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495EBA: 8B5508                mov edx, arg_8
  loc_00495EBD: 8B4234                mov eax, [edx+00000034h]
  loc_00495EC0: 8B4D08                mov ecx, arg_8
  loc_00495EC3: 8B5134                mov edx, [ecx+00000034h]
  loc_00495EC6: 8B0A                  mov ecx, [edx]
  loc_00495EC8: 50                    push eax
  loc_00495EC9: FF9100010000          call [ecx+00000100h]
loc_00495ECF:   DBE2 fnclex
  loc_00495ED1: 8985E8FEFFFF          mov var_118, eax
  loc_00495ED7: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00495EDE: 7D26                  jge 00495F06h
  loc_00495EE0: 6800010000            push 00000100h
  loc_00495EE5: 68CC9C4100            push 00419CCCh
  loc_00495EEA: 8B5508                mov edx, arg_8
  loc_00495EED: 8B4234                mov eax, [edx+00000034h]
  loc_00495EF0: 50                    push eax
  loc_00495EF1: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495EF7: 51                    push ecx
  loc_00495EF8: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00495EFE: 898594FEFFFF          mov var_16C, eax
  loc_00495F04: EB0A                  jmp 00495F10h
  loc_00495F06: C78594FEFFFF00000000  mov var_16C, 00000000h
  loc_00495F10: 8D4DBC                lea ecx, var_44
  loc_00495F13: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00495F19: 8D4DA8                lea ecx, var_58
  loc_00495F1C: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00495F22: C745FC3A000000        mov var_4, 0000003Ah
  loc_00495F29: C7853CFFFFFFD89D4100  mov var_C4, 00419DD8h ; "TipoRodada"
  loc_00495F33: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00495F3D: 6A00                  push 00000000h
  loc_00495F3F: 6A2E                  push 0000002Eh
  loc_00495F41: 8B5508                mov edx, arg_8
  loc_00495F44: 8B02                  mov eax, [edx]
  loc_00495F46: 8B4D08                mov ecx, arg_8
  loc_00495F49: 51                    push ecx
  loc_00495F4A: FF906C030000          call [eax+0000036Ch]
  loc_00495F50: 50                    push eax
  loc_00495F51: 8D55BC                lea edx, var_44
  loc_00495F54: 52                    push edx
  loc_00495F55: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00495F5B: 50                    push eax
  loc_00495F5C: 8D45A8                lea eax, var_58
  loc_00495F5F: 50                    push eax
  loc_00495F60: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00495F66: 83C410                add esp, 00000010h
  loc_00495F69: 8BC8                  mov ecx, eax
  loc_00495F6B: B810000000            mov eax, 00000010h
  loc_00495F70: E81B67F7FF            call 0040C690h ; __vbaChkstk
  loc_00495F75: 8BD4                  mov edx, esp
  loc_00495F77: 8B01                  mov eax, [ecx]
  loc_00495F79: 8902                  mov [edx], eax
  loc_00495F7B: 8B4104                mov eax, [ecx+00000004h]
  loc_00495F7E: 894204                mov [edx+00000004h], eax
  loc_00495F81: 8B4108                mov eax, [ecx+00000008h]
  loc_00495F84: 894208                mov [edx+00000008h], eax
  loc_00495F87: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00495F8A: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495F8D: B810000000            mov eax, 00000010h
  loc_00495F92: E8F966F7FF            call 0040C690h ; __vbaChkstk
  loc_00495F97: 8BD4                  mov edx, esp
  loc_00495F99: 8B8534FFFFFF          mov eax, var_CC
  loc_00495F9F: 8902                  mov [edx], eax
  loc_00495FA1: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00495FA7: 894A04                mov [edx+00000004h], ecx
  loc_00495FAA: 8B853CFFFFFF          mov eax, var_C4
  loc_00495FB0: 894208                mov [edx+00000008h], eax
  loc_00495FB3: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00495FB9: 894A0C                mov [edx+0000000Ch], ecx
  loc_00495FBC: 8B5508                mov edx, arg_8
  loc_00495FBF: 8B4234                mov eax, [edx+00000034h]
  loc_00495FC2: 8B4D08                mov ecx, arg_8
  loc_00495FC5: 8B5134                mov edx, [ecx+00000034h]
  loc_00495FC8: 8B0A                  mov ecx, [edx]
  loc_00495FCA: 50                    push eax
  loc_00495FCB: FF9100010000          call [ecx+00000100h]
loc_00495FD1:   DBE2 fnclex
  loc_00495FD3: 8985E8FEFFFF          mov var_118, eax
  loc_00495FD9: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00495FE0: 7D26                  jge 00496008h
  loc_00495FE2: 6800010000            push 00000100h
  loc_00495FE7: 68CC9C4100            push 00419CCCh
  loc_00495FEC: 8B5508                mov edx, arg_8
  loc_00495FEF: 8B4234                mov eax, [edx+00000034h]
  loc_00495FF2: 50                    push eax
  loc_00495FF3: 8B8DE8FEFFFF          mov ecx, var_118
  loc_00495FF9: 51                    push ecx
  loc_00495FFA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00496000: 898590FEFFFF          mov var_170, eax
  loc_00496006: EB0A                  jmp 00496012h
  loc_00496008: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_00496012: 8D4DBC                lea ecx, var_44
  loc_00496015: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049601B: 8D4DA8                lea ecx, var_58
  loc_0049601E: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00496024: C745FC3C000000        mov var_4, 0000003Ch
  loc_0049602B: C7852CFFFFFFFFFFFFFF  mov var_D4, FFFFFFFFh
  loc_00496035: C78524FFFFFF0B000000  mov var_DC, 0000000Bh
  loc_0049603F: C7853CFFFFFFF89E4100  mov var_C4, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_00496049: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00496053: B810000000            mov eax, 00000010h
  loc_00496058: E83366F7FF            call 0040C690h ; __vbaChkstk
  loc_0049605D: 8BD4                  mov edx, esp
  loc_0049605F: 8B8524FFFFFF          mov eax, var_DC
  loc_00496065: 8902                  mov [edx], eax
  loc_00496067: 8B8D28FFFFFF          mov ecx, var_D8
  loc_0049606D: 894A04                mov [edx+00000004h], ecx
  loc_00496070: 8B852CFFFFFF          mov eax, var_D4
  loc_00496076: 894208                mov [edx+00000008h], eax
  loc_00496079: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0049607F: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496082: B810000000            mov eax, 00000010h
  loc_00496087: E80466F7FF            call 0040C690h ; __vbaChkstk
  loc_0049608C: 8BD4                  mov edx, esp
  loc_0049608E: 8B8534FFFFFF          mov eax, var_CC
  loc_00496094: 8902                  mov [edx], eax
  loc_00496096: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0049609C: 894A04                mov [edx+00000004h], ecx
  loc_0049609F: 8B853CFFFFFF          mov eax, var_C4
  loc_004960A5: 894208                mov [edx+00000008h], eax
  loc_004960A8: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004960AE: 894A0C                mov [edx+0000000Ch], ecx
  loc_004960B1: 8B5508                mov edx, arg_8
  loc_004960B4: 8B4234                mov eax, [edx+00000034h]
  loc_004960B7: 8B4D08                mov ecx, arg_8
  loc_004960BA: 8B5134                mov edx, [ecx+00000034h]
  loc_004960BD: 8B0A                  mov ecx, [edx]
  loc_004960BF: 50                    push eax
  loc_004960C0: FF9100010000          call [ecx+00000100h]
loc_004960C6:   DBE2 fnclex
  loc_004960C8: 8985E8FEFFFF          mov var_118, eax
  loc_004960CE: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004960D5: 7D26                  jge 004960FDh
  loc_004960D7: 6800010000            push 00000100h
  loc_004960DC: 68CC9C4100            push 00419CCCh
  loc_004960E1: 8B5508                mov edx, arg_8
  loc_004960E4: 8B4234                mov eax, [edx+00000034h]
  loc_004960E7: 50                    push eax
  loc_004960E8: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004960EE: 51                    push ecx
  loc_004960EF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004960F5: 89858CFEFFFF          mov var_174, eax
  loc_004960FB: EB0A                  jmp 00496107h
  loc_004960FD: C7858CFEFFFF00000000  mov var_174, 00000000h
  loc_00496107: C745FC3E000000        mov var_4, 0000003Eh
  loc_0049610E: C7852CFFFFFF00000000  mov var_D4, 00000000h
  loc_00496118: C78524FFFFFF02000000  mov var_DC, 00000002h
  loc_00496122: C7853CFFFFFFFCD04100  mov var_C4, 0041D0FCh ; "Situacao"
  loc_0049612C: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_00496136: B810000000            mov eax, 00000010h
  loc_0049613B: E85065F7FF            call 0040C690h ; __vbaChkstk
  loc_00496140: 8BD4                  mov edx, esp
  loc_00496142: 8B8524FFFFFF          mov eax, var_DC
  loc_00496148: 8902                  mov [edx], eax
  loc_0049614A: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00496150: 894A04                mov [edx+00000004h], ecx
  loc_00496153: 8B852CFFFFFF          mov eax, var_D4
  loc_00496159: 894208                mov [edx+00000008h], eax
  loc_0049615C: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00496162: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496165: B810000000            mov eax, 00000010h
  loc_0049616A: E82165F7FF            call 0040C690h ; __vbaChkstk
  loc_0049616F: 8BD4                  mov edx, esp
  loc_00496171: 8B8534FFFFFF          mov eax, var_CC
  loc_00496177: 8902                  mov [edx], eax
  loc_00496179: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0049617F: 894A04                mov [edx+00000004h], ecx
  loc_00496182: 8B853CFFFFFF          mov eax, var_C4
  loc_00496188: 894208                mov [edx+00000008h], eax
  loc_0049618B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00496191: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496194: 8B5508                mov edx, arg_8
  loc_00496197: 8B4234                mov eax, [edx+00000034h]
  loc_0049619A: 8B4D08                mov ecx, arg_8
  loc_0049619D: 8B5134                mov edx, [ecx+00000034h]
  loc_004961A0: 8B0A                  mov ecx, [edx]
  loc_004961A2: 50                    push eax
  loc_004961A3: FF9100010000          call [ecx+00000100h]
loc_004961A9:   DBE2 fnclex
  loc_004961AB: 8985E8FEFFFF          mov var_118, eax
  loc_004961B1: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004961B8: 7D26                  jge 004961E0h
  loc_004961BA: 6800010000            push 00000100h
  loc_004961BF: 68CC9C4100            push 00419CCCh
  loc_004961C4: 8B5508                mov edx, arg_8
  loc_004961C7: 8B4234                mov eax, [edx+00000034h]
  loc_004961CA: 50                    push eax
  loc_004961CB: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004961D1: 51                    push ecx
  loc_004961D2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004961D8: 898588FEFFFF          mov var_178, eax
  loc_004961DE: EB0A                  jmp 004961EAh
  loc_004961E0: C78588FEFFFF00000000  mov var_178, 00000000h
  loc_004961EA: C745FC40000000        mov var_4, 00000040h
  loc_004961F1: C7852CFFFFFF04000280  mov var_D4, 80020004h
  loc_004961FB: C78524FFFFFF0A000000  mov var_DC, 0000000Ah
  loc_00496205: C7853CFFFFFF04000280  mov var_C4, 80020004h
  loc_0049620F: C78534FFFFFF0A000000  mov var_CC, 0000000Ah
  loc_00496219: B810000000            mov eax, 00000010h
  loc_0049621E: E86D64F7FF            call 0040C690h ; __vbaChkstk
  loc_00496223: 8BD4                  mov edx, esp
  loc_00496225: 8B8524FFFFFF          mov eax, var_DC
  loc_0049622B: 8902                  mov [edx], eax
  loc_0049622D: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00496233: 894A04                mov [edx+00000004h], ecx
  loc_00496236: 8B852CFFFFFF          mov eax, var_D4
  loc_0049623C: 894208                mov [edx+00000008h], eax
  loc_0049623F: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00496245: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496248: B810000000            mov eax, 00000010h
  loc_0049624D: E83E64F7FF            call 0040C690h ; __vbaChkstk
  loc_00496252: 8BD4                  mov edx, esp
  loc_00496254: 8B8534FFFFFF          mov eax, var_CC
  loc_0049625A: 8902                  mov [edx], eax
  loc_0049625C: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00496262: 894A04                mov [edx+00000004h], ecx
  loc_00496265: 8B853CFFFFFF          mov eax, var_C4
  loc_0049626B: 894208                mov [edx+00000008h], eax
  loc_0049626E: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00496274: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496277: 8B5508                mov edx, arg_8
  loc_0049627A: 8B4234                mov eax, [edx+00000034h]
  loc_0049627D: 8B4D08                mov ecx, arg_8
  loc_00496280: 8B5134                mov edx, [ecx+00000034h]
  loc_00496283: 8B0A                  mov ecx, [edx]
  loc_00496285: 50                    push eax
  loc_00496286: FF91AC000000          call [ecx+000000ACh]
loc_0049628C:   DBE2 fnclex
  loc_0049628E: 8985E8FEFFFF          mov var_118, eax
  loc_00496294: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_0049629B: 7D26                  jge 004962C3h
  loc_0049629D: 68AC000000            push 000000ACh
  loc_004962A2: 68CC9C4100            push 00419CCCh
  loc_004962A7: 8B5508                mov edx, arg_8
  loc_004962AA: 8B4234                mov eax, [edx+00000034h]
  loc_004962AD: 50                    push eax
  loc_004962AE: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004962B4: 51                    push ecx
  loc_004962B5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004962BB: 898584FEFFFF          mov var_17C, eax
  loc_004962C1: EB0A                  jmp 004962CDh
  loc_004962C3: C78584FEFFFF00000000  mov var_17C, 00000000h
  loc_004962CD: C745FC42000000        mov var_4, 00000042h
  loc_004962D4: FF1510114000          call [00401110h] ; rtcDoEvents
  loc_004962DA: C745FC44000000        mov var_4, 00000044h
  loc_004962E1: 6A00                  push 00000000h
  loc_004962E3: 6A00                  push 00000000h
  loc_004962E5: 8B5508                mov edx, arg_8
  loc_004962E8: 8B02                  mov eax, [edx]
  loc_004962EA: 8B4D08                mov ecx, arg_8
  loc_004962ED: 51                    push ecx
  loc_004962EE: FF9080030000          call [eax+00000380h]
  loc_004962F4: 50                    push eax
  loc_004962F5: 8D55BC                lea edx, var_44
  loc_004962F8: 52                    push edx
  loc_004962F9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004962FF: 50                    push eax
  loc_00496300: 8D45A8                lea eax, var_58
  loc_00496303: 50                    push eax
  loc_00496304: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049630A: 83C410                add esp, 00000010h
  loc_0049630D: 8D4DC8                lea ecx, var_38
  loc_00496310: 898D3CFFFFFF          mov var_C4, ecx
  loc_00496316: C78534FFFFFF07400000  mov var_CC, 00004007h
  loc_00496320: 8D9534FFFFFF          lea edx, var_CC
  loc_00496326: 52                    push edx
  loc_00496327: 8D45A8                lea eax, var_58
  loc_0049632A: 50                    push eax
  loc_0049632B: FF15D4124000          call [004012D4h] ; __vbaR8Var
  loc_00496331: 83EC08                sub esp, 00000008h
  loc_00496334: DD1C24                fstp real8 ptr [esp]
  loc_00496337: 68BCD24100            push 0041D2BCh ; "n"
  loc_0049633C: 8D4D98                lea ecx, var_68
  loc_0049633F: 51                    push ecx
  loc_00496340: FF15A0104000          call [004010A0h] ; rtcDateAdd
  loc_00496346: 8D5598                lea edx, var_68
  loc_00496349: 52                    push edx
  loc_0049634A: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00496350: DD5DC8                fstp real8 ptr var_38
  loc_00496353: 8D4DBC                lea ecx, var_44
  loc_00496356: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049635C: 8D4598                lea eax, var_68
  loc_0049635F: 50                    push eax
  loc_00496360: 8D4DA8                lea ecx, var_58
  loc_00496363: 51                    push ecx
  loc_00496364: 6A02                  push 00000002h
  loc_00496366: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049636C: 83C40C                add esp, 0000000Ch
  loc_0049636F: E9FBEEFFFF            jmp 0049526Fh
  loc_00496374: C745FC48000000        mov var_4, 00000048h
  loc_0049637B: C7853CFFFFFF00000000  mov var_C4, 00000000h
  loc_00496385: C78534FFFFFF03000000  mov var_CC, 00000003h
  loc_0049638F: B810000000            mov eax, 00000010h
  loc_00496394: E8F762F7FF            call 0040C690h ; __vbaChkstk
  loc_00496399: 8BD4                  mov edx, esp
  loc_0049639B: 8B8534FFFFFF          mov eax, var_CC
  loc_004963A1: 8902                  mov [edx], eax
  loc_004963A3: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004963A9: 894A04                mov [edx+00000004h], ecx
  loc_004963AC: 8B853CFFFFFF          mov eax, var_C4
  loc_004963B2: 894208                mov [edx+00000008h], eax
  loc_004963B5: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004963BB: 894A0C                mov [edx+0000000Ch], ecx
  loc_004963BE: 8B5508                mov edx, arg_8
  loc_004963C1: 8B4234                mov eax, [edx+00000034h]
  loc_004963C4: 8B4D08                mov ecx, arg_8
  loc_004963C7: 8B5134                mov edx, [ecx+00000034h]
  loc_004963CA: 8B0A                  mov ecx, [edx]
  loc_004963CC: 50                    push eax
  loc_004963CD: FF91C0000000          call [ecx+000000C0h]
loc_004963D3:   DBE2 fnclex
  loc_004963D5: 8985E8FEFFFF          mov var_118, eax
  loc_004963DB: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_004963E2: 7D26                  jge 0049640Ah
  loc_004963E4: 68C0000000            push 000000C0h
  loc_004963E9: 68CC9C4100            push 00419CCCh
  loc_004963EE: 8B5508                mov edx, arg_8
  loc_004963F1: 8B4234                mov eax, [edx+00000034h]
  loc_004963F4: 50                    push eax
  loc_004963F5: 8B8DE8FEFFFF          mov ecx, var_118
  loc_004963FB: 51                    push ecx
  loc_004963FC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00496402: 898580FEFFFF          mov var_180, eax
  loc_00496408: EB0A                  jmp 00496414h
  loc_0049640A: C78580FEFFFF00000000  mov var_180, 00000000h
  loc_00496414: C745FC4A000000        mov var_4, 0000004Ah
  loc_0049641B: 6864C84100            push 0041C864h ; "Data"
  loc_00496420: 8B5508                mov edx, arg_8
  loc_00496423: 8B4234                mov eax, [edx+00000034h]
  loc_00496426: 8B4D08                mov ecx, arg_8
  loc_00496429: 8B5134                mov edx, [ecx+00000034h]
  loc_0049642C: 8B0A                  mov ecx, [edx]
  loc_0049642E: 50                    push eax
  loc_0049642F: FF91D4000000          call [ecx+000000D4h]
loc_00496435:   DBE2 fnclex
  loc_00496437: 8985E8FEFFFF          mov var_118, eax
  loc_0049643D: 83BDE8FEFFFF00        cmp var_118, 00000000h
  loc_00496444: 7D26                  jge 0049646Ch
  loc_00496446: 68D4000000            push 000000D4h
  loc_0049644B: 68CC9C4100            push 00419CCCh
  loc_00496450: 8B5508                mov edx, arg_8
  loc_00496453: 8B4234                mov eax, [edx+00000034h]
  loc_00496456: 50                    push eax
  loc_00496457: 8B8DE8FEFFFF          mov ecx, var_118
  loc_0049645D: 51                    push ecx
  loc_0049645E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00496464: 89857CFEFFFF          mov var_184, eax
  loc_0049646A: EB0A                  jmp 00496476h
  loc_0049646C: C7857CFEFFFF00000000  mov var_184, 00000000h
  loc_00496476: C745FC4C000000        mov var_4, 0000004Ch
  loc_0049647D: 8B5508                mov edx, arg_8
  loc_00496480: 8B4234                mov eax, [edx+00000034h]
  loc_00496483: 89853CFFFFFF          mov var_C4, eax
  loc_00496489: C78534FFFFFF09000000  mov var_CC, 00000009h
  loc_00496493: B810000000            mov eax, 00000010h
  loc_00496498: E8F361F7FF            call 0040C690h ; __vbaChkstk
  loc_0049649D: 8BCC                  mov ecx, esp
  loc_0049649F: 8B9534FFFFFF          mov edx, var_CC
  loc_004964A5: 8911                  mov [ecx], edx
  loc_004964A7: 8B8538FFFFFF          mov eax, var_C8
  loc_004964AD: 894104                mov [ecx+00000004h], eax
  loc_004964B0: 8B953CFFFFFF          mov edx, var_C4
  loc_004964B6: 895108                mov [ecx+00000008h], edx
  loc_004964B9: 8B8540FFFFFF          mov eax, var_C0
  loc_004964BF: 89410C                mov [ecx+0000000Ch], eax
  loc_004964C2: 6A00                  push 00000000h
  loc_004964C4: 6A09                  push 00000009h
  loc_004964C6: 8B4D08                mov ecx, arg_8
  loc_004964C9: 8B11                  mov edx, [ecx]
  loc_004964CB: 8B4508                mov eax, arg_8
  loc_004964CE: 50                    push eax
  loc_004964CF: FF928C030000          call [edx+0000038Ch]
  loc_004964D5: 50                    push eax
  loc_004964D6: 8D4DBC                lea ecx, var_44
  loc_004964D9: 51                    push ecx
  loc_004964DA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004964E0: 50                    push eax
  loc_004964E1: FF154C124000          call [0040124Ch] ; __vbaLateIdStAd
  loc_004964E7: 83C41C                add esp, 0000001Ch
  loc_004964EA: 8D4DBC                lea ecx, var_44
  loc_004964ED: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004964F3: C745FC4E000000        mov var_4, 0000004Eh
  loc_004964FA: FF1570124000          call [00401270h] ; rtcBeep
  loc_00496500: C745FC50000000        mov var_4, 00000050h
  loc_00496507: C7458004000280        mov var_80, 80020004h
  loc_0049650E: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00496518: C7459004000280        mov var_70, 80020004h
  loc_0049651F: C745880A000000        mov var_78, 0000000Ah
  loc_00496526: C7852CFFFFFFE8CF4100  mov var_D4, 0041CFE8h ; "Programação Diária"
  loc_00496530: C78524FFFFFF08000000  mov var_DC, 00000008h
  loc_0049653A: 8D9524FFFFFF          lea edx, var_DC
  loc_00496540: 8D4D98                lea ecx, var_68
  loc_00496543: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00496549: C7853CFFFFFFDCD24100  mov var_C4, 0041D2DCh ; "Processo Concluído !!!"
  loc_00496553: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_0049655D: 8D9534FFFFFF          lea edx, var_CC
  loc_00496563: 8D4DA8                lea ecx, var_58
  loc_00496566: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049656C: 8D9578FFFFFF          lea edx, var_88
  loc_00496572: 52                    push edx
  loc_00496573: 8D4588                lea eax, var_78
  loc_00496576: 50                    push eax
  loc_00496577: 8D4D98                lea ecx, var_68
  loc_0049657A: 51                    push ecx
  loc_0049657B: 6A40                  push 00000040h
  loc_0049657D: 8D55A8                lea edx, var_58
  loc_00496580: 52                    push edx
  loc_00496581: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_00496587: 8D8578FFFFFF          lea eax, var_88
  loc_0049658D: 50                    push eax
  loc_0049658E: 8D4D88                lea ecx, var_78
  loc_00496591: 51                    push ecx
  loc_00496592: 8D5598                lea edx, var_68
  loc_00496595: 52                    push edx
  loc_00496596: 8D45A8                lea eax, var_58
  loc_00496599: 50                    push eax
  loc_0049659A: 6A04                  push 00000004h
  loc_0049659C: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004965A2: 83C414                add esp, 00000014h
  loc_004965A5: E906020000            jmp 004967B0h
  loc_004965AA: C745FC55000000        mov var_4, 00000055h
  loc_004965B1: BA00D24100            mov edx, 0041D200h ; "cmdProcessar_Click"
  loc_004965B6: 8D4DC0                lea ecx, var_40
  loc_004965B9: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004965BF: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_004965C4: 8D4DC4                lea ecx, var_3C
  loc_004965C7: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004965CD: 8D4DC0                lea ecx, var_40
  loc_004965D0: 51                    push ecx
  loc_004965D1: 8D55C4                lea edx, var_3C
  loc_004965D4: 52                    push edx
  loc_004965D5: E8F6230400            call 004D89D0h
  loc_004965DA: 8985D8FEFFFF          mov var_128, eax
  loc_004965E0: 8D45C0                lea eax, var_40
  loc_004965E3: 50                    push eax
  loc_004965E4: 8D4DC4                lea ecx, var_3C
  loc_004965E7: 51                    push ecx
  loc_004965E8: 6A02                  push 00000002h
  loc_004965EA: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004965F0: 83C40C                add esp, 0000000Ch
  loc_004965F3: 8B95D8FEFFFF          mov edx, var_128
  loc_004965F9: 899578FEFFFF          mov var_188, edx
  loc_004965FF: 83BD78FEFFFF03        cmp var_188, 00000003h
  loc_00496606: 7424                  jz 0049662Ch
  loc_00496608: 83BD78FEFFFF04        cmp var_188, 00000004h
  loc_0049660F: 0F847B010000          jz 00496790h
  loc_00496615: 83BD78FEFFFF05        cmp var_188, 00000005h
  loc_0049661C: 0F847F010000          jz 004967A1h
  loc_00496622: E989010000            jmp 004967B0h
  loc_00496627: E984010000            jmp 004967B0h
  loc_0049662C: C745FC57000000        mov var_4, 00000057h
  loc_00496633: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00496639: 50                    push eax
  loc_0049663A: 8D45B8                lea eax, var_48
  loc_0049663D: 50                    push eax
  loc_0049663E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496644: 8985E0FEFFFF          mov var_120, eax
  loc_0049664A: C7458004000280        mov var_80, 80020004h
  loc_00496651: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_0049665B: C7459004000280        mov var_70, 80020004h
  loc_00496662: C745880A000000        mov var_78, 0000000Ah
  loc_00496669: C745A004000280        mov var_60, 80020004h
  loc_00496670: C745980A000000        mov var_68, 0000000Ah
  loc_00496677: C745B004000280        mov var_50, 80020004h
  loc_0049667E: C745A80A000000        mov var_58, 0000000Ah
  loc_00496685: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049668B: 50                    push eax
  loc_0049668C: 8D4DBC                lea ecx, var_44
  loc_0049668F: 51                    push ecx
  loc_00496690: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496696: 8985E8FEFFFF          mov var_118, eax
  loc_0049669C: 8D95ECFEFFFF          lea edx, var_114
  loc_004966A2: 52                    push edx
  loc_004966A3: 8B85E8FEFFFF          mov eax, var_118
  loc_004966A9: 8B08                  mov ecx, [eax]
  loc_004966AB: 8B95E8FEFFFF          mov edx, var_118
  loc_004966B1: 52                    push edx
  loc_004966B2: FF511C                call [ecx+0000001Ch]
loc_004966B5:   DBE2 fnclex
  loc_004966B7: 8985E4FEFFFF          mov var_11C, eax
  loc_004966BD: 83BDE4FEFFFF00        cmp var_11C, 00000000h
  loc_004966C4: 7D23                  jge 004966E9h
  loc_004966C6: 6A1C                  push 0000001Ch
  loc_004966C8: 68D4884100            push 004188D4h
  loc_004966CD: 8B85E8FEFFFF          mov eax, var_118
  loc_004966D3: 50                    push eax
  loc_004966D4: 8B8DE4FEFFFF          mov ecx, var_11C
  loc_004966DA: 51                    push ecx
  loc_004966DB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004966E1: 898574FEFFFF          mov var_18C, eax
  loc_004966E7: EB0A                  jmp 004966F3h
  loc_004966E9: C78574FEFFFF00000000  mov var_18C, 00000000h
  loc_004966F3: 8D9578FFFFFF          lea edx, var_88
  loc_004966F9: 52                    push edx
  loc_004966FA: 8D4588                lea eax, var_78
  loc_004966FD: 50                    push eax
  loc_004966FE: 8D4D98                lea ecx, var_68
  loc_00496701: 51                    push ecx
  loc_00496702: 8D55A8                lea edx, var_58
  loc_00496705: 52                    push edx
  loc_00496706: 8B85ECFEFFFF          mov eax, var_114
  loc_0049670C: 50                    push eax
  loc_0049670D: 8B8DE0FEFFFF          mov ecx, var_120
  loc_00496713: 8B11                  mov edx, [ecx]
  loc_00496715: 8B85E0FEFFFF          mov eax, var_120
  loc_0049671B: 50                    push eax
  loc_0049671C: FF5244                call [edx+00000044h]
loc_0049671F:   DBE2 fnclex
  loc_00496721: 8985DCFEFFFF          mov var_124, eax
  loc_00496727: 83BDDCFEFFFF00        cmp var_124, 00000000h
  loc_0049672E: 7D23                  jge 00496753h
  loc_00496730: 6A44                  push 00000044h
  loc_00496732: 68D4884100            push 004188D4h
  loc_00496737: 8B8DE0FEFFFF          mov ecx, var_120
  loc_0049673D: 51                    push ecx
  loc_0049673E: 8B95DCFEFFFF          mov edx, var_124
  loc_00496744: 52                    push edx
  loc_00496745: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049674B: 898570FEFFFF          mov var_190, eax
  loc_00496751: EB0A                  jmp 0049675Dh
  loc_00496753: C78570FEFFFF00000000  mov var_190, 00000000h
  loc_0049675D: 8D45B8                lea eax, var_48
  loc_00496760: 50                    push eax
  loc_00496761: 8D4DBC                lea ecx, var_44
  loc_00496764: 51                    push ecx
  loc_00496765: 6A02                  push 00000002h
  loc_00496767: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049676D: 83C40C                add esp, 0000000Ch
  loc_00496770: 8D9578FFFFFF          lea edx, var_88
  loc_00496776: 52                    push edx
  loc_00496777: 8D4588                lea eax, var_78
  loc_0049677A: 50                    push eax
  loc_0049677B: 8D4D98                lea ecx, var_68
  loc_0049677E: 51                    push ecx
  loc_0049677F: 8D55A8                lea edx, var_58
  loc_00496782: 52                    push edx
  loc_00496783: 6A04                  push 00000004h
  loc_00496785: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049678B: 83C414                add esp, 00000014h
  loc_0049678E: EB20                  jmp 004967B0h
  loc_00496790: C745FC59000000        mov var_4, 00000059h
  loc_00496797: 6AFE                  push FFFFFFFEh
  loc_00496799: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049679F: EB0F                  jmp 004967B0h
  loc_004967A1: C745FC5B000000        mov var_4, 0000005Bh
  loc_004967A8: 6AFF                  push FFFFFFFFh
  loc_004967AA: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004967B0: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004967B6: 9B                    fwait
  loc_004967B7: 6828684900            push 00496828h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_004967BC: EB69                  jmp 00496827h
  loc_004967BE: 8D45C0                lea eax, var_40
  loc_004967C1: 50                    push eax
  loc_004967C2: 8D4DC4                lea ecx, var_3C
  loc_004967C5: 51                    push ecx
  loc_004967C6: 6A02                  push 00000002h
  loc_004967C8: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004967CE: 83C40C                add esp, 0000000Ch
  loc_004967D1: 8D55B8                lea edx, var_48
  loc_004967D4: 52                    push edx
  loc_004967D5: 8D45BC                lea eax, var_44
  loc_004967D8: 50                    push eax
  loc_004967D9: 6A02                  push 00000002h
  loc_004967DB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004967E1: 83C40C                add esp, 0000000Ch
  loc_004967E4: 8D8D48FFFFFF          lea ecx, var_B8
  loc_004967EA: 51                    push ecx
  loc_004967EB: 8D9558FFFFFF          lea edx, var_A8
  loc_004967F1: 52                    push edx
  loc_004967F2: 8D8568FFFFFF          lea eax, var_98
  loc_004967F8: 50                    push eax
  loc_004967F9: 8D8D78FFFFFF          lea ecx, var_88
  loc_004967FF: 51                    push ecx
  loc_00496800: 8D5588                lea edx, var_78
  loc_00496803: 52                    push edx
  loc_00496804: 8D4598                lea eax, var_68
  loc_00496807: 50                    push eax
  loc_00496808: 8D4DA8                lea ecx, var_58
  loc_0049680B: 51                    push ecx
  loc_0049680C: 6A07                  push 00000007h
  loc_0049680E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00496814: 83C420                add esp, 00000020h
  loc_00496817: 8D9544FFFFFF          lea edx, var_BC
  loc_0049681D: 52                    push edx
  loc_0049681E: 6A00                  push 00000000h
  loc_00496820: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_00496826:   C3 ret
loc_00496827:   C3 ret
  loc_00496828: 8B4508                mov eax, arg_8
  loc_0049682B: 8B08                  mov ecx, [eax]
  loc_0049682D: 8B5508                mov edx, arg_8
  loc_00496830: 52                    push edx
  loc_00496831: FF5108                call [ecx+00000008h]
  loc_00496834: 8B45F0                mov eax, var_10
  loc_00496837: 8B4DE0                mov ecx, var_20
  loc_0049683A: 64890D00000000        mov fs:[00000000h], ecx
  loc_00496841: 5F                    pop edi
  loc_00496842: 5E                    pop esi
  loc_00496843: 5B                    pop ebx
  loc_00496844: 8BE5                  mov esp, ebp
  loc_00496846: 5D                    pop ebp
  loc_00496847: C20400                retn 0004h
End Sub

Private Sub cmdChecaInconsistencia_Click() '493D60
  loc_00493D60: 55                    push ebp
  loc_00493D61: 8BEC                  mov ebp, esp
  loc_00493D63: 83EC18                sub esp, 00000018h
  loc_00493D66: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00493D6B: 64A100000000          mov eax, fs:[00000000h]
  loc_00493D71: 50                    push eax
  loc_00493D72: 64892500000000        mov fs:[00000000h], esp
  loc_00493D79: B8FC000000            mov eax, 000000FCh
  loc_00493D7E: E80D89F7FF            call 0040C690h ; __vbaChkstk
  loc_00493D83: 53                    push ebx
  loc_00493D84: 56                    push esi
  loc_00493D85: 57                    push edi
  loc_00493D86: 8965E8                mov var_18, esp
  loc_00493D89: C745EC70414000        mov var_14, 00404170h
  loc_00493D90: 8B4508                mov eax, arg_8
  loc_00493D93: 83E001                and eax, 00000001h
  loc_00493D96: 8945F0                mov var_10, eax
  loc_00493D99: 8B4D08                mov ecx, arg_8
  loc_00493D9C: 83E1FE                and ecx, FFFFFFFEh
  loc_00493D9F: 894D08                mov arg_8, ecx
  loc_00493DA2: C745F400000000        mov var_C, 00000000h
  loc_00493DA9: 8B5508                mov edx, arg_8
  loc_00493DAC: 8B02                  mov eax, [edx]
  loc_00493DAE: 8B4D08                mov ecx, arg_8
  loc_00493DB1: 51                    push ecx
  loc_00493DB2: FF5004                call [eax+00000004h]
  loc_00493DB5: C745FC01000000        mov var_4, 00000001h
  loc_00493DBC: C745FC02000000        mov var_4, 00000002h
  loc_00493DC3: 6A01                  push 00000001h
  loc_00493DC5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00493DCB: C745FC05000000        mov var_4, 00000005h
  loc_00493DD2: 66C745D80700          mov var_28, 0007h
  loc_00493DD8: C745FC08000000        mov var_4, 00000008h
  loc_00493DDF: C78564FFFFFF00000000  mov var_9C, 00000000h
  loc_00493DE9: 8D9564FFFFFF          lea edx, var_9C
  loc_00493DEF: 52                    push edx
  loc_00493DF0: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00493DF6: DD5DD0                fstp real8 ptr var_30
  loc_00493DF9: C745FC0C000000        mov var_4, 0000000Ch
  loc_00493E00: 66C745CC0000          mov var_34, 0000h
  loc_00493E06: C745FC0E000000        mov var_4, 0000000Eh
  loc_00493E0D: 6A00                  push 00000000h
  loc_00493E0F: 6A6B                  push 0000006Bh
  loc_00493E11: 8B4508                mov eax, arg_8
  loc_00493E14: 8B08                  mov ecx, [eax]
  loc_00493E16: 8B5508                mov edx, arg_8
  loc_00493E19: 52                    push edx
  loc_00493E1A: FF918C030000          call [ecx+0000038Ch]
  loc_00493E20: 50                    push eax
  loc_00493E21: 8D45BC                lea eax, var_44
  loc_00493E24: 50                    push eax
  loc_00493E25: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493E2B: 50                    push eax
  loc_00493E2C: 8D4DA4                lea ecx, var_5C
  loc_00493E2F: 51                    push ecx
  loc_00493E30: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00493E36: 83C410                add esp, 00000010h
  loc_00493E39: 50                    push eax
  loc_00493E3A: FF1520114000          call [00401120h] ; __vbaBoolVar
  loc_00493E40: 668BF0                mov si, ax
  loc_00493E43: 6A00                  push 00000000h
  loc_00493E45: 6A6C                  push 0000006Ch
  loc_00493E47: 8B5508                mov edx, arg_8
  loc_00493E4A: 8B02                  mov eax, [edx]
  loc_00493E4C: 8B4D08                mov ecx, arg_8
  loc_00493E4F: 51                    push ecx
  loc_00493E50: FF908C030000          call [eax+0000038Ch]
  loc_00493E56: 50                    push eax
  loc_00493E57: 8D55B8                lea edx, var_48
  loc_00493E5A: 52                    push edx
  loc_00493E5B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493E61: 50                    push eax
  loc_00493E62: 8D4594                lea eax, var_6C
  loc_00493E65: 50                    push eax
  loc_00493E66: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00493E6C: 83C410                add esp, 00000010h
  loc_00493E6F: 50                    push eax
  loc_00493E70: FF1520114000          call [00401120h] ; __vbaBoolVar
  loc_00493E76: 6623F0                and si, ax
  loc_00493E79: 66F7D6                not si
  loc_00493E7C: 6689B52CFFFFFF        mov var_D4, si
  loc_00493E83: 8D4DB8                lea ecx, var_48
  loc_00493E86: 51                    push ecx
  loc_00493E87: 8D55BC                lea edx, var_44
  loc_00493E8A: 52                    push edx
  loc_00493E8B: 6A02                  push 00000002h
  loc_00493E8D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00493E93: 83C40C                add esp, 0000000Ch
  loc_00493E96: 8D4594                lea eax, var_6C
  loc_00493E99: 50                    push eax
  loc_00493E9A: 8D4DA4                lea ecx, var_5C
  loc_00493E9D: 51                    push ecx
  loc_00493E9E: 6A02                  push 00000002h
  loc_00493EA0: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00493EA6: 83C40C                add esp, 0000000Ch
  loc_00493EA9: 0FBF952CFFFFFF        movsx edx, var_D4
  loc_00493EB0: 85D2                  test edx, edx
  loc_00493EB2: 7438                  jz 00493EECh
  loc_00493EB4: C745FC0F000000        mov var_4, 0000000Fh
  loc_00493EBB: 6A00                  push 00000000h
  loc_00493EBD: 6A67                  push 00000067h
  loc_00493EBF: 8B4508                mov eax, arg_8
  loc_00493EC2: 8B08                  mov ecx, [eax]
  loc_00493EC4: 8B5508                mov edx, arg_8
  loc_00493EC7: 52                    push edx
  loc_00493EC8: FF918C030000          call [ecx+0000038Ch]
  loc_00493ECE: 50                    push eax
  loc_00493ECF: 8D45BC                lea eax, var_44
  loc_00493ED2: 50                    push eax
  loc_00493ED3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493ED9: 50                    push eax
  loc_00493EDA: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_00493EE0: 83C40C                add esp, 0000000Ch
  loc_00493EE3: 8D4DBC                lea ecx, var_44
  loc_00493EE6: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00493EEC: C745FC12000000        mov var_4, 00000012h
  loc_00493EF3: 8B4D08                mov ecx, arg_8
  loc_00493EF6: 8B11                  mov edx, [ecx]
  loc_00493EF8: 8B4508                mov eax, arg_8
  loc_00493EFB: 50                    push eax
  loc_00493EFC: FF928C030000          call [edx+0000038Ch]
  loc_00493F02: 50                    push eax
  loc_00493F03: 8D8D1CFFFFFF          lea ecx, var_E4
  loc_00493F09: 51                    push ecx
  loc_00493F0A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493F10: C745FC14000000        mov var_4, 00000014h
  loc_00493F17: 6A00                  push 00000000h
  loc_00493F19: 6A6C                  push 0000006Ch
  loc_00493F1B: 8B951CFFFFFF          mov edx, var_E4
  loc_00493F21: 52                    push edx
  loc_00493F22: 8D45A4                lea eax, var_5C
  loc_00493F25: 50                    push eax
  loc_00493F26: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00493F2C: 83C410                add esp, 00000010h
  loc_00493F2F: 50                    push eax
  loc_00493F30: FF1520114000          call [00401120h] ; __vbaBoolVar
  loc_00493F36: 66F7D0                not ax
  loc_00493F39: 6689852CFFFFFF        mov var_D4, ax
  loc_00493F40: 8D4DA4                lea ecx, var_5C
  loc_00493F43: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00493F49: 0FBF8D2CFFFFFF        movsx ecx, var_D4
  loc_00493F50: 85C9                  test ecx, ecx
  loc_00493F52: 0F8469050000          jz 004944C1h
  loc_00493F58: C745FC16000000        mov var_4, 00000016h
  loc_00493F5F: 6890D14100            push 0041D190h ; "00:00:00"
  loc_00493F64: FF1538124000          call [00401238h] ; __vbaDateStr
  loc_00493F6A: DC5DD0                fcomp real8 ptr var_30
  loc_00493F6D: DFE0                  fnstsw ax
  loc_00493F6F: F6C440                test ah, 40h
  loc_00493F72: 0F8529040000          jnz 004943A1h
  loc_00493F78: C745FC19000000        mov var_4, 00000019h
  loc_00493F7F: C7856CFFFFFF64C84100  mov var_94, 0041C864h ; "Data"
  loc_00493F89: C78564FFFFFF08000000  mov var_9C, 00000008h
  loc_00493F93: 6A00                  push 00000000h
  loc_00493F95: 6A15                  push 00000015h
  loc_00493F97: 6888C54100            push 0041C588h ; "㓗ൢ�ᇑ�怀悗킉h"
  loc_00493F9C: B810000000            mov eax, 00000010h
  loc_00493FA1: E8EA86F7FF            call 0040C690h ; __vbaChkstk
  loc_00493FA6: 8BD4                  mov edx, esp
  loc_00493FA8: 8B8564FFFFFF          mov eax, var_9C
  loc_00493FAE: 8902                  mov [edx], eax
  loc_00493FB0: 8B8D68FFFFFF          mov ecx, var_98
  loc_00493FB6: 894A04                mov [edx+00000004h], ecx
  loc_00493FB9: 8B856CFFFFFF          mov eax, var_94
  loc_00493FBF: 894208                mov [edx+00000008h], eax
  loc_00493FC2: 8B8D70FFFFFF          mov ecx, var_90
  loc_00493FC8: 894A0C                mov [edx+0000000Ch], ecx
  loc_00493FCB: 6A01                  push 00000001h
  loc_00493FCD: 6A00                  push 00000000h
  loc_00493FCF: 68D8C64100            push 0041C6D8h ; "㓖ൢ�ᇑ�怀悗킉"
  loc_00493FD4: 6A00                  push 00000000h
  loc_00493FD6: 6A08                  push 00000008h
  loc_00493FD8: 8B5508                mov edx, arg_8
  loc_00493FDB: 8B02                  mov eax, [edx]
  loc_00493FDD: 8B4D08                mov ecx, arg_8
  loc_00493FE0: 51                    push ecx
  loc_00493FE1: FF908C030000          call [eax+0000038Ch]
  loc_00493FE7: 50                    push eax
  loc_00493FE8: 8D55BC                lea edx, var_44
  loc_00493FEB: 52                    push edx
  loc_00493FEC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493FF2: 50                    push eax
  loc_00493FF3: 8D45A4                lea eax, var_5C
  loc_00493FF6: 50                    push eax
  loc_00493FF7: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00493FFD: 83C410                add esp, 00000010h
  loc_00494000: 50                    push eax
  loc_00494001: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_00494007: 50                    push eax
  loc_00494008: 8D4DB8                lea ecx, var_48
  loc_0049400B: 51                    push ecx
  loc_0049400C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494012: 50                    push eax
  loc_00494013: 8D5594                lea edx, var_6C
  loc_00494016: 52                    push edx
  loc_00494017: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049401D: 83C420                add esp, 00000020h
  loc_00494020: 50                    push eax
  loc_00494021: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_00494027: 50                    push eax
  loc_00494028: 8D45B4                lea eax, var_4C
  loc_0049402B: 50                    push eax
  loc_0049402C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494032: 50                    push eax
  loc_00494033: 8D4D84                lea ecx, var_7C
  loc_00494036: 51                    push ecx
  loc_00494037: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049403D: 83C410                add esp, 00000010h
  loc_00494040: 8D55D0                lea edx, var_30
  loc_00494043: 89954CFFFFFF          mov var_B4, edx
  loc_00494049: C78544FFFFFF07400000  mov var_BC, 00004007h
  loc_00494053: 6A01                  push 00000001h
  loc_00494055: 6A01                  push 00000001h
  loc_00494057: 8D4584                lea eax, var_7C
  loc_0049405A: 50                    push eax
  loc_0049405B: 8D8D44FFFFFF          lea ecx, var_BC
  loc_00494061: 51                    push ecx
  loc_00494062: 683C894100            push 0041893Ch ; "s"
  loc_00494067: 8D9574FFFFFF          lea edx, var_8C
  loc_0049406D: 52                    push edx
  loc_0049406E: FF15A4104000          call [004010A4h] ; rtcDateDiff
  loc_00494074: 8D8574FFFFFF          lea eax, var_8C
  loc_0049407A: 50                    push eax
  loc_0049407B: FF15E8124000          call [004012E8h] ; __vbaI4Var
  loc_00494081: 8945DC                mov var_24, eax
  loc_00494084: 8D4DB4                lea ecx, var_4C
  loc_00494087: 51                    push ecx
  loc_00494088: 8D55B8                lea edx, var_48
  loc_0049408B: 52                    push edx
  loc_0049408C: 8D45BC                lea eax, var_44
  loc_0049408F: 50                    push eax
  loc_00494090: 6A03                  push 00000003h
  loc_00494092: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494098: 83C410                add esp, 00000010h
  loc_0049409B: 8D8D74FFFFFF          lea ecx, var_8C
  loc_004940A1: 51                    push ecx
  loc_004940A2: 8D5584                lea edx, var_7C
  loc_004940A5: 52                    push edx
  loc_004940A6: 8D4594                lea eax, var_6C
  loc_004940A9: 50                    push eax
  loc_004940AA: 8D4DA4                lea ecx, var_5C
  loc_004940AD: 51                    push ecx
  loc_004940AE: 6A04                  push 00000004h
  loc_004940B0: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004940B6: 83C414                add esp, 00000014h
  loc_004940B9: C745FC1B000000        mov var_4, 0000001Bh
  loc_004940C0: 668B55D8              mov dx, var_28
  loc_004940C4: 666BD23C              imul dx, dx, 003Ch
  loc_004940C8: 0F8065090000          jo 00494A33h
  loc_004940CE: 0FBFC2                movsx eax, dx
  loc_004940D1: 3945DC                cmp var_24, eax
  loc_004940D4: 0F8D01010000          jge 004941DBh
  loc_004940DA: C745FC1D000000        mov var_4, 0000001Dh
  loc_004940E1: C7855CFFFFFFFFFFFFFF  mov var_A4, FFFFFFFFh
  loc_004940EB: C78554FFFFFF02000000  mov var_AC, 00000002h
  loc_004940F5: C7856CFFFFFFA8D14100  mov var_94, 0041D1A8h ; "Fl_Inconsistente"
  loc_004940FF: C78564FFFFFF08000000  mov var_9C, 00000008h
  loc_00494109: B810000000            mov eax, 00000010h
  loc_0049410E: E87D85F7FF            call 0040C690h ; __vbaChkstk
  loc_00494113: 8BCC                  mov ecx, esp
  loc_00494115: 8B9554FFFFFF          mov edx, var_AC
  loc_0049411B: 8911                  mov [ecx], edx
  loc_0049411D: 8B8558FFFFFF          mov eax, var_A8
  loc_00494123: 894104                mov [ecx+00000004h], eax
  loc_00494126: 8B955CFFFFFF          mov edx, var_A4
  loc_0049412C: 895108                mov [ecx+00000008h], edx
  loc_0049412F: 8B8560FFFFFF          mov eax, var_A0
  loc_00494135: 89410C                mov [ecx+0000000Ch], eax
  loc_00494138: B810000000            mov eax, 00000010h
  loc_0049413D: E84E85F7FF            call 0040C690h ; __vbaChkstk
  loc_00494142: 8BCC                  mov ecx, esp
  loc_00494144: 8B9564FFFFFF          mov edx, var_9C
  loc_0049414A: 8911                  mov [ecx], edx
  loc_0049414C: 8B8568FFFFFF          mov eax, var_98
  loc_00494152: 894104                mov [ecx+00000004h], eax
  loc_00494155: 8B956CFFFFFF          mov edx, var_94
  loc_0049415B: 895108                mov [ecx+00000008h], edx
  loc_0049415E: 8B8570FFFFFF          mov eax, var_90
  loc_00494164: 89410C                mov [ecx+0000000Ch], eax
  loc_00494167: 8B4D08                mov ecx, arg_8
  loc_0049416A: 8B5134                mov edx, [ecx+00000034h]
  loc_0049416D: 8B4508                mov eax, arg_8
  loc_00494170: 8B4834                mov ecx, [eax+00000034h]
  loc_00494173: 8B01                  mov eax, [ecx]
  loc_00494175: 52                    push edx
  loc_00494176: FF9000010000          call [eax+00000100h]
loc_0049417C:   DBE2 fnclex
  loc_0049417E: 89852CFFFFFF          mov var_D4, eax
  loc_00494184: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0049418B: 7D26                  jge 004941B3h
  loc_0049418D: 6800010000            push 00000100h
  loc_00494192: 68CC9C4100            push 00419CCCh
  loc_00494197: 8B4D08                mov ecx, arg_8
  loc_0049419A: 8B5134                mov edx, [ecx+00000034h]
  loc_0049419D: 52                    push edx
  loc_0049419E: 8B852CFFFFFF          mov eax, var_D4
  loc_004941A4: 50                    push eax
  loc_004941A5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004941AB: 898500FFFFFF          mov var_100, eax
  loc_004941B1: EB0A                  jmp 004941BDh
  loc_004941B3: C78500FFFFFF00000000  mov var_100, 00000000h
  loc_004941BD: C745FC1F000000        mov var_4, 0000001Fh
  loc_004941C4: 668B4DCC              mov cx, var_34
  loc_004941C8: 6683C101              add cx, 0001h
  loc_004941CC: 0F8061080000          jo 00494A33h
  loc_004941D2: 66894DCC              mov var_34, cx
  loc_004941D6: E9E3000000            jmp 004942BEh
  loc_004941DB: C745FC23000000        mov var_4, 00000023h
  loc_004941E2: C7855CFFFFFF00000000  mov var_A4, 00000000h
  loc_004941EC: C78554FFFFFF02000000  mov var_AC, 00000002h
  loc_004941F6: C7856CFFFFFFA8D14100  mov var_94, 0041D1A8h ; "Fl_Inconsistente"
  loc_00494200: C78564FFFFFF08000000  mov var_9C, 00000008h
  loc_0049420A: B810000000            mov eax, 00000010h
  loc_0049420F: E87C84F7FF            call 0040C690h ; __vbaChkstk
  loc_00494214: 8BD4                  mov edx, esp
  loc_00494216: 8B8554FFFFFF          mov eax, var_AC
  loc_0049421C: 8902                  mov [edx], eax
  loc_0049421E: 8B8D58FFFFFF          mov ecx, var_A8
  loc_00494224: 894A04                mov [edx+00000004h], ecx
  loc_00494227: 8B855CFFFFFF          mov eax, var_A4
  loc_0049422D: 894208                mov [edx+00000008h], eax
  loc_00494230: 8B8D60FFFFFF          mov ecx, var_A0
  loc_00494236: 894A0C                mov [edx+0000000Ch], ecx
  loc_00494239: B810000000            mov eax, 00000010h
  loc_0049423E: E84D84F7FF            call 0040C690h ; __vbaChkstk
  loc_00494243: 8BD4                  mov edx, esp
  loc_00494245: 8B8564FFFFFF          mov eax, var_9C
  loc_0049424B: 8902                  mov [edx], eax
  loc_0049424D: 8B8D68FFFFFF          mov ecx, var_98
  loc_00494253: 894A04                mov [edx+00000004h], ecx
  loc_00494256: 8B856CFFFFFF          mov eax, var_94
  loc_0049425C: 894208                mov [edx+00000008h], eax
  loc_0049425F: 8B8D70FFFFFF          mov ecx, var_90
  loc_00494265: 894A0C                mov [edx+0000000Ch], ecx
  loc_00494268: 8B5508                mov edx, arg_8
  loc_0049426B: 8B4234                mov eax, [edx+00000034h]
  loc_0049426E: 8B4D08                mov ecx, arg_8
  loc_00494271: 8B5134                mov edx, [ecx+00000034h]
  loc_00494274: 8B0A                  mov ecx, [edx]
  loc_00494276: 50                    push eax
  loc_00494277: FF9100010000          call [ecx+00000100h]
loc_0049427D:   DBE2 fnclex
  loc_0049427F: 89852CFFFFFF          mov var_D4, eax
  loc_00494285: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0049428C: 7D26                  jge 004942B4h
  loc_0049428E: 6800010000            push 00000100h
  loc_00494293: 68CC9C4100            push 00419CCCh
  loc_00494298: 8B5508                mov edx, arg_8
  loc_0049429B: 8B4234                mov eax, [edx+00000034h]
  loc_0049429E: 50                    push eax
  loc_0049429F: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_004942A5: 51                    push ecx
  loc_004942A6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004942AC: 8985FCFEFFFF          mov var_104, eax
  loc_004942B2: EB0A                  jmp 004942BEh
  loc_004942B4: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_004942BE: C745FC27000000        mov var_4, 00000027h
  loc_004942C5: C7855CFFFFFF04000280  mov var_A4, 80020004h
  loc_004942CF: C78554FFFFFF0A000000  mov var_AC, 0000000Ah
  loc_004942D9: C7856CFFFFFF04000280  mov var_94, 80020004h
  loc_004942E3: C78564FFFFFF0A000000  mov var_9C, 0000000Ah
  loc_004942ED: B810000000            mov eax, 00000010h
  loc_004942F2: E89983F7FF            call 0040C690h ; __vbaChkstk
  loc_004942F7: 8BD4                  mov edx, esp
  loc_004942F9: 8B8554FFFFFF          mov eax, var_AC
  loc_004942FF: 8902                  mov [edx], eax
  loc_00494301: 8B8D58FFFFFF          mov ecx, var_A8
  loc_00494307: 894A04                mov [edx+00000004h], ecx
  loc_0049430A: 8B855CFFFFFF          mov eax, var_A4
  loc_00494310: 894208                mov [edx+00000008h], eax
  loc_00494313: 8B8D60FFFFFF          mov ecx, var_A0
  loc_00494319: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049431C: B810000000            mov eax, 00000010h
  loc_00494321: E86A83F7FF            call 0040C690h ; __vbaChkstk
  loc_00494326: 8BD4                  mov edx, esp
  loc_00494328: 8B8564FFFFFF          mov eax, var_9C
  loc_0049432E: 8902                  mov [edx], eax
  loc_00494330: 8B8D68FFFFFF          mov ecx, var_98
  loc_00494336: 894A04                mov [edx+00000004h], ecx
  loc_00494339: 8B856CFFFFFF          mov eax, var_94
  loc_0049433F: 894208                mov [edx+00000008h], eax
  loc_00494342: 8B8D70FFFFFF          mov ecx, var_90
  loc_00494348: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049434B: 8B5508                mov edx, arg_8
  loc_0049434E: 8B4234                mov eax, [edx+00000034h]
  loc_00494351: 8B4D08                mov ecx, arg_8
  loc_00494354: 8B5134                mov edx, [ecx+00000034h]
  loc_00494357: 8B0A                  mov ecx, [edx]
  loc_00494359: 50                    push eax
  loc_0049435A: FF91AC000000          call [ecx+000000ACh]
loc_00494360:   DBE2 fnclex
  loc_00494362: 89852CFFFFFF          mov var_D4, eax
  loc_00494368: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0049436F: 7D26                  jge 00494397h
  loc_00494371: 68AC000000            push 000000ACh
  loc_00494376: 68CC9C4100            push 00419CCCh
  loc_0049437B: 8B5508                mov edx, arg_8
  loc_0049437E: 8B4234                mov eax, [edx+00000034h]
  loc_00494381: 50                    push eax
  loc_00494382: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00494388: 51                    push ecx
  loc_00494389: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049438F: 8985F8FEFFFF          mov var_108, eax
  loc_00494395: EB0A                  jmp 004943A1h
  loc_00494397: C785F8FEFFFF00000000  mov var_108, 00000000h
  loc_004943A1: C745FC2B000000        mov var_4, 0000002Bh
  loc_004943A8: C7856CFFFFFF64C84100  mov var_94, 0041C864h ; "Data"
  loc_004943B2: C78564FFFFFF08000000  mov var_9C, 00000008h
  loc_004943BC: 6A00                  push 00000000h
  loc_004943BE: 6A15                  push 00000015h
  loc_004943C0: 6888C54100            push 0041C588h ; "㓗ൢ�ᇑ�怀悗킉h"
  loc_004943C5: B810000000            mov eax, 00000010h
  loc_004943CA: E8C182F7FF            call 0040C690h ; __vbaChkstk
  loc_004943CF: 8BD4                  mov edx, esp
  loc_004943D1: 8B8564FFFFFF          mov eax, var_9C
  loc_004943D7: 8902                  mov [edx], eax
  loc_004943D9: 8B8D68FFFFFF          mov ecx, var_98
  loc_004943DF: 894A04                mov [edx+00000004h], ecx
  loc_004943E2: 8B856CFFFFFF          mov eax, var_94
  loc_004943E8: 894208                mov [edx+00000008h], eax
  loc_004943EB: 8B8D70FFFFFF          mov ecx, var_90
  loc_004943F1: 894A0C                mov [edx+0000000Ch], ecx
  loc_004943F4: 6A01                  push 00000001h
  loc_004943F6: 6A00                  push 00000000h
  loc_004943F8: 68D8C64100            push 0041C6D8h ; "㓖ൢ�ᇑ�怀悗킉"
  loc_004943FD: 6A00                  push 00000000h
  loc_004943FF: 6A08                  push 00000008h
  loc_00494401: 8B5508                mov edx, arg_8
  loc_00494404: 8B02                  mov eax, [edx]
  loc_00494406: 8B4D08                mov ecx, arg_8
  loc_00494409: 51                    push ecx
  loc_0049440A: FF908C030000          call [eax+0000038Ch]
  loc_00494410: 50                    push eax
  loc_00494411: 8D55BC                lea edx, var_44
  loc_00494414: 52                    push edx
  loc_00494415: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049441B: 50                    push eax
  loc_0049441C: 8D45A4                lea eax, var_5C
  loc_0049441F: 50                    push eax
  loc_00494420: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494426: 83C410                add esp, 00000010h
  loc_00494429: 50                    push eax
  loc_0049442A: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_00494430: 50                    push eax
  loc_00494431: 8D4DB8                lea ecx, var_48
  loc_00494434: 51                    push ecx
  loc_00494435: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049443B: 50                    push eax
  loc_0049443C: 8D5594                lea edx, var_6C
  loc_0049443F: 52                    push edx
  loc_00494440: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494446: 83C420                add esp, 00000020h
  loc_00494449: 50                    push eax
  loc_0049444A: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_00494450: 50                    push eax
  loc_00494451: 8D45B4                lea eax, var_4C
  loc_00494454: 50                    push eax
  loc_00494455: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049445B: 50                    push eax
  loc_0049445C: 8D4D84                lea ecx, var_7C
  loc_0049445F: 51                    push ecx
  loc_00494460: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00494466: 83C410                add esp, 00000010h
  loc_00494469: 50                    push eax
  loc_0049446A: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00494470: DD5DD0                fstp real8 ptr var_30
  loc_00494473: 8D55B4                lea edx, var_4C
  loc_00494476: 52                    push edx
  loc_00494477: 8D45B8                lea eax, var_48
  loc_0049447A: 50                    push eax
  loc_0049447B: 8D4DBC                lea ecx, var_44
  loc_0049447E: 51                    push ecx
  loc_0049447F: 6A03                  push 00000003h
  loc_00494481: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494487: 83C410                add esp, 00000010h
  loc_0049448A: 8D5584                lea edx, var_7C
  loc_0049448D: 52                    push edx
  loc_0049448E: 8D4594                lea eax, var_6C
  loc_00494491: 50                    push eax
  loc_00494492: 8D4DA4                lea ecx, var_5C
  loc_00494495: 51                    push ecx
  loc_00494496: 6A03                  push 00000003h
  loc_00494498: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049449E: 83C410                add esp, 00000010h
  loc_004944A1: C745FC2D000000        mov var_4, 0000002Dh
  loc_004944A8: 6A00                  push 00000000h
  loc_004944AA: 6A69                  push 00000069h
  loc_004944AC: 8B951CFFFFFF          mov edx, var_E4
  loc_004944B2: 52                    push edx
  loc_004944B3: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_004944B9: 83C40C                add esp, 0000000Ch
  loc_004944BC: E94FFAFFFF            jmp 00493F10h
  loc_004944C1: C745FC31000000        mov var_4, 00000031h
  loc_004944C8: 6A00                  push 00000000h
  loc_004944CA: 8D851CFFFFFF          lea eax, var_E4
  loc_004944D0: 50                    push eax
  loc_004944D1: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004944D7: C745FC33000000        mov var_4, 00000033h
  loc_004944DE: 0FBF4DCC              movsx ecx, var_34
  loc_004944E2: 85C9                  test ecx, ecx
  loc_004944E4: 0F8503010000          jnz 004945EDh
  loc_004944EA: C745FC35000000        mov var_4, 00000035h
  loc_004944F1: 8B5508                mov edx, arg_8
  loc_004944F4: 8B02                  mov eax, [edx]
  loc_004944F6: 8B4D08                mov ecx, arg_8
  loc_004944F9: 51                    push ecx
  loc_004944FA: FF90FC020000          call [eax+000002FCh]
  loc_00494500: 50                    push eax
  loc_00494501: 8D55BC                lea edx, var_44
  loc_00494504: 52                    push edx
  loc_00494505: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049450B: 89852CFFFFFF          mov var_D4, eax
  loc_00494511: 68588F4100            push 00418F58h
  loc_00494516: 8B852CFFFFFF          mov eax, var_D4
  loc_0049451C: 8B08                  mov ecx, [eax]
  loc_0049451E: 8B952CFFFFFF          mov edx, var_D4
  loc_00494524: 52                    push edx
  loc_00494525: FF5154                call [ecx+00000054h]
loc_00494528:   DBE2 fnclex
  loc_0049452A: 898528FFFFFF          mov var_D8, eax
  loc_00494530: 83BD28FFFFFF00        cmp var_D8, 00000000h
  loc_00494537: 7D23                  jge 0049455Ch
  loc_00494539: 6A54                  push 00000054h
  loc_0049453B: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_00494540: 8B852CFFFFFF          mov eax, var_D4
  loc_00494546: 50                    push eax
  loc_00494547: 8B8D28FFFFFF          mov ecx, var_D8
  loc_0049454D: 51                    push ecx
  loc_0049454E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00494554: 8985F4FEFFFF          mov var_10C, eax
  loc_0049455A: EB0A                  jmp 00494566h
  loc_0049455C: C785F4FEFFFF00000000  mov var_10C, 00000000h
  loc_00494566: 8D4DBC                lea ecx, var_44
  loc_00494569: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049456F: C745FC37000000        mov var_4, 00000037h
  loc_00494576: C7856CFFFFFFFFFFFFFF  mov var_94, FFFFFFFFh
  loc_00494580: C78564FFFFFF0B000000  mov var_9C, 0000000Bh
  loc_0049458A: B810000000            mov eax, 00000010h
  loc_0049458F: E8FC80F7FF            call 0040C690h ; __vbaChkstk
  loc_00494594: 8BD4                  mov edx, esp
  loc_00494596: 8B8564FFFFFF          mov eax, var_9C
  loc_0049459C: 8902                  mov [edx], eax
  loc_0049459E: 8B8D68FFFFFF          mov ecx, var_98
  loc_004945A4: 894A04                mov [edx+00000004h], ecx
  loc_004945A7: 8B856CFFFFFF          mov eax, var_94
  loc_004945AD: 894208                mov [edx+00000008h], eax
  loc_004945B0: 8B8D70FFFFFF          mov ecx, var_90
  loc_004945B6: 894A0C                mov [edx+0000000Ch], ecx
  loc_004945B9: 680D000180            push 8001000Dh
  loc_004945BE: 8B5508                mov edx, arg_8
  loc_004945C1: 8B02                  mov eax, [edx]
  loc_004945C3: 8B4D08                mov ecx, arg_8
  loc_004945C6: 51                    push ecx
  loc_004945C7: FF9094030000          call [eax+00000394h]
  loc_004945CD: 50                    push eax
  loc_004945CE: 8D55BC                lea edx, var_44
  loc_004945D1: 52                    push edx
  loc_004945D2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004945D8: 50                    push eax
  loc_004945D9: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004945DF: 8D4DBC                lea ecx, var_44
  loc_004945E2: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004945E8: E9A9010000            jmp 00494796h
  loc_004945ED: C745FC3B000000        mov var_4, 0000003Bh
  loc_004945F4: 8B4508                mov eax, arg_8
  loc_004945F7: 8B08                  mov ecx, [eax]
  loc_004945F9: 8B5508                mov edx, arg_8
  loc_004945FC: 52                    push edx
  loc_004945FD: FF91FC020000          call [ecx+000002FCh]
  loc_00494603: 50                    push eax
  loc_00494604: 8D45BC                lea eax, var_44
  loc_00494607: 50                    push eax
  loc_00494608: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049460E: 89852CFFFFFF          mov var_D4, eax
  loc_00494614: 68D0D14100            push 0041D1D0h ; "Há "
  loc_00494619: 668B4DCC              mov cx, var_34
  loc_0049461D: 51                    push ecx
  loc_0049461E: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_00494624: 8BD0                  mov edx, eax
  loc_00494626: 8D4DC4                lea ecx, var_3C
  loc_00494629: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049462F: 50                    push eax
  loc_00494630: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00494636: 89459C                mov var_64, eax
  loc_00494639: C7459408000000        mov var_6C, 00000008h
  loc_00494640: 6A0D                  push 0000000Dh
  loc_00494642: 8D55A4                lea edx, var_5C
  loc_00494645: 52                    push edx
  loc_00494646: FF1554124000          call [00401254h] ; rtcVarBstrFromAnsi
  loc_0049464C: C7856CFFFFFFDCD14100  mov var_94, 0041D1DCh ; "Inconsistências"
  loc_00494656: C78564FFFFFF08000000  mov var_9C, 00000008h
  loc_00494660: 8D4594                lea eax, var_6C
  loc_00494663: 50                    push eax
  loc_00494664: 8D4DA4                lea ecx, var_5C
  loc_00494667: 51                    push ecx
  loc_00494668: 8D5584                lea edx, var_7C
  loc_0049466B: 52                    push edx
  loc_0049466C: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00494672: 50                    push eax
  loc_00494673: 8D8564FFFFFF          lea eax, var_9C
  loc_00494679: 50                    push eax
  loc_0049467A: 8D8D74FFFFFF          lea ecx, var_8C
  loc_00494680: 51                    push ecx
  loc_00494681: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00494687: 50                    push eax
  loc_00494688: 8D55C0                lea edx, var_40
  loc_0049468B: 52                    push edx
  loc_0049468C: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00494692: 50                    push eax
  loc_00494693: 8B852CFFFFFF          mov eax, var_D4
  loc_00494699: 8B08                  mov ecx, [eax]
  loc_0049469B: 8B952CFFFFFF          mov edx, var_D4
  loc_004946A1: 52                    push edx
  loc_004946A2: FF5154                call [ecx+00000054h]
loc_004946A5:   DBE2 fnclex
  loc_004946A7: 898528FFFFFF          mov var_D8, eax
  loc_004946AD: 83BD28FFFFFF00        cmp var_D8, 00000000h
  loc_004946B4: 7D23                  jge 004946D9h
  loc_004946B6: 6A54                  push 00000054h
  loc_004946B8: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004946BD: 8B852CFFFFFF          mov eax, var_D4
  loc_004946C3: 50                    push eax
  loc_004946C4: 8B8D28FFFFFF          mov ecx, var_D8
  loc_004946CA: 51                    push ecx
  loc_004946CB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004946D1: 8985F0FEFFFF          mov var_110, eax
  loc_004946D7: EB0A                  jmp 004946E3h
  loc_004946D9: C785F0FEFFFF00000000  mov var_110, 00000000h
  loc_004946E3: 8D55C0                lea edx, var_40
  loc_004946E6: 52                    push edx
  loc_004946E7: 8D45C4                lea eax, var_3C
  loc_004946EA: 50                    push eax
  loc_004946EB: 6A02                  push 00000002h
  loc_004946ED: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004946F3: 83C40C                add esp, 0000000Ch
  loc_004946F6: 8D4DBC                lea ecx, var_44
  loc_004946F9: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004946FF: 8D8D74FFFFFF          lea ecx, var_8C
  loc_00494705: 51                    push ecx
  loc_00494706: 8D5584                lea edx, var_7C
  loc_00494709: 52                    push edx
  loc_0049470A: 8D45A4                lea eax, var_5C
  loc_0049470D: 50                    push eax
  loc_0049470E: 8D4D94                lea ecx, var_6C
  loc_00494711: 51                    push ecx
  loc_00494712: 6A04                  push 00000004h
  loc_00494714: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049471A: 83C414                add esp, 00000014h
  loc_0049471D: C745FC3D000000        mov var_4, 0000003Dh
  loc_00494724: C7856CFFFFFF00000000  mov var_94, 00000000h
  loc_0049472E: C78564FFFFFF0B000000  mov var_9C, 0000000Bh
  loc_00494738: B810000000            mov eax, 00000010h
  loc_0049473D: E84E7FF7FF            call 0040C690h ; __vbaChkstk
  loc_00494742: 8BD4                  mov edx, esp
  loc_00494744: 8B8564FFFFFF          mov eax, var_9C
  loc_0049474A: 8902                  mov [edx], eax
  loc_0049474C: 8B8D68FFFFFF          mov ecx, var_98
  loc_00494752: 894A04                mov [edx+00000004h], ecx
  loc_00494755: 8B856CFFFFFF          mov eax, var_94
  loc_0049475B: 894208                mov [edx+00000008h], eax
  loc_0049475E: 8B8D70FFFFFF          mov ecx, var_90
  loc_00494764: 894A0C                mov [edx+0000000Ch], ecx
  loc_00494767: 680D000180            push 8001000Dh
  loc_0049476C: 8B5508                mov edx, arg_8
  loc_0049476F: 8B02                  mov eax, [edx]
  loc_00494771: 8B4D08                mov ecx, arg_8
  loc_00494774: 51                    push ecx
  loc_00494775: FF9094030000          call [eax+00000394h]
  loc_0049477B: 50                    push eax
  loc_0049477C: 8D55BC                lea edx, var_44
  loc_0049477F: 52                    push edx
  loc_00494780: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494786: 50                    push eax
  loc_00494787: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049478D: 8D4DBC                lea ecx, var_44
  loc_00494790: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00494796: E909020000            jmp 004949A4h
  loc_0049479B: C745FC42000000        mov var_4, 00000042h
  loc_004947A2: BA50D14100            mov edx, 0041D150h ; "cmdChecaInconsistencia_Click"
  loc_004947A7: 8D4DC0                lea ecx, var_40
  loc_004947AA: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004947B0: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_004947B5: 8D4DC4                lea ecx, var_3C
  loc_004947B8: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004947BE: 8D45C0                lea eax, var_40
  loc_004947C1: 50                    push eax
  loc_004947C2: 8D4DC4                lea ecx, var_3C
  loc_004947C5: 51                    push ecx
  loc_004947C6: E805420400            call 004D89D0h
  loc_004947CB: 898518FFFFFF          mov var_E8, eax
  loc_004947D1: 8D55C0                lea edx, var_40
  loc_004947D4: 52                    push edx
  loc_004947D5: 8D45C4                lea eax, var_3C
  loc_004947D8: 50                    push eax
  loc_004947D9: 6A02                  push 00000002h
  loc_004947DB: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004947E1: 83C40C                add esp, 0000000Ch
  loc_004947E4: 8B8D18FFFFFF          mov ecx, var_E8
  loc_004947EA: 898DECFEFFFF          mov var_114, ecx
  loc_004947F0: 83BDECFEFFFF03        cmp var_114, 00000003h
  loc_004947F7: 7424                  jz 0049481Dh
  loc_004947F9: 83BDECFEFFFF04        cmp var_114, 00000004h
  loc_00494800: 0F847E010000          jz 00494984h
  loc_00494806: 83BDECFEFFFF05        cmp var_114, 00000005h
  loc_0049480D: 0F8482010000          jz 00494995h
  loc_00494813: E98C010000            jmp 004949A4h
  loc_00494818: E987010000            jmp 004949A4h
  loc_0049481D: C745FC44000000        mov var_4, 00000044h
  loc_00494824: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049482A: 50                    push eax
  loc_0049482B: 8D55B8                lea edx, var_48
  loc_0049482E: 52                    push edx
  loc_0049482F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494835: 898524FFFFFF          mov var_DC, eax
  loc_0049483B: C7857CFFFFFF04000280  mov var_84, 80020004h
  loc_00494845: C78574FFFFFF0A000000  mov var_8C, 0000000Ah
  loc_0049484F: C7458C04000280        mov var_74, 80020004h
  loc_00494856: C745840A000000        mov var_7C, 0000000Ah
  loc_0049485D: C7459C04000280        mov var_64, 80020004h
  loc_00494864: C745940A000000        mov var_6C, 0000000Ah
  loc_0049486B: C745AC04000280        mov var_54, 80020004h
  loc_00494872: C745A40A000000        mov var_5C, 0000000Ah
  loc_00494879: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049487F: 50                    push eax
  loc_00494880: 8D45BC                lea eax, var_44
  loc_00494883: 50                    push eax
  loc_00494884: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049488A: 89852CFFFFFF          mov var_D4, eax
  loc_00494890: 8D8D30FFFFFF          lea ecx, var_D0
  loc_00494896: 51                    push ecx
  loc_00494897: 8B952CFFFFFF          mov edx, var_D4
  loc_0049489D: 8B02                  mov eax, [edx]
  loc_0049489F: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_004948A5: 51                    push ecx
  loc_004948A6: FF501C                call [eax+0000001Ch]
loc_004948A9:   DBE2 fnclex
  loc_004948AB: 898528FFFFFF          mov var_D8, eax
  loc_004948B1: 83BD28FFFFFF00        cmp var_D8, 00000000h
  loc_004948B8: 7D23                  jge 004948DDh
  loc_004948BA: 6A1C                  push 0000001Ch
  loc_004948BC: 68D4884100            push 004188D4h
  loc_004948C1: 8B952CFFFFFF          mov edx, var_D4
  loc_004948C7: 52                    push edx
  loc_004948C8: 8B8528FFFFFF          mov eax, var_D8
  loc_004948CE: 50                    push eax
  loc_004948CF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004948D5: 8985E8FEFFFF          mov var_118, eax
  loc_004948DB: EB0A                  jmp 004948E7h
  loc_004948DD: C785E8FEFFFF00000000  mov var_118, 00000000h
  loc_004948E7: 8D8D74FFFFFF          lea ecx, var_8C
  loc_004948ED: 51                    push ecx
  loc_004948EE: 8D5584                lea edx, var_7C
  loc_004948F1: 52                    push edx
  loc_004948F2: 8D4594                lea eax, var_6C
  loc_004948F5: 50                    push eax
  loc_004948F6: 8D4DA4                lea ecx, var_5C
  loc_004948F9: 51                    push ecx
  loc_004948FA: 8B9530FFFFFF          mov edx, var_D0
  loc_00494900: 52                    push edx
  loc_00494901: 8B8524FFFFFF          mov eax, var_DC
  loc_00494907: 8B08                  mov ecx, [eax]
  loc_00494909: 8B9524FFFFFF          mov edx, var_DC
  loc_0049490F: 52                    push edx
  loc_00494910: FF5144                call [ecx+00000044h]
loc_00494913:   DBE2 fnclex
  loc_00494915: 898520FFFFFF          mov var_E0, eax
  loc_0049491B: 83BD20FFFFFF00        cmp var_E0, 00000000h
  loc_00494922: 7D23                  jge 00494947h
  loc_00494924: 6A44                  push 00000044h
  loc_00494926: 68D4884100            push 004188D4h
  loc_0049492B: 8B8524FFFFFF          mov eax, var_DC
  loc_00494931: 50                    push eax
  loc_00494932: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00494938: 51                    push ecx
  loc_00494939: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049493F: 8985E4FEFFFF          mov var_11C, eax
  loc_00494945: EB0A                  jmp 00494951h
  loc_00494947: C785E4FEFFFF00000000  mov var_11C, 00000000h
  loc_00494951: 8D55B8                lea edx, var_48
  loc_00494954: 52                    push edx
  loc_00494955: 8D45BC                lea eax, var_44
  loc_00494958: 50                    push eax
  loc_00494959: 6A02                  push 00000002h
  loc_0049495B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494961: 83C40C                add esp, 0000000Ch
  loc_00494964: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049496A: 51                    push ecx
  loc_0049496B: 8D5584                lea edx, var_7C
  loc_0049496E: 52                    push edx
  loc_0049496F: 8D4594                lea eax, var_6C
  loc_00494972: 50                    push eax
  loc_00494973: 8D4DA4                lea ecx, var_5C
  loc_00494976: 51                    push ecx
  loc_00494977: 6A04                  push 00000004h
  loc_00494979: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049497F: 83C414                add esp, 00000014h
  loc_00494982: EB20                  jmp 004949A4h
  loc_00494984: C745FC46000000        mov var_4, 00000046h
  loc_0049498B: 6AFE                  push FFFFFFFEh
  loc_0049498D: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00494993: EB0F                  jmp 004949A4h
  loc_00494995: C745FC48000000        mov var_4, 00000048h
  loc_0049499C: 6AFF                  push FFFFFFFFh
  loc_0049499E: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004949A4: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004949AA: 9B                    fwait
  loc_004949AB: 68114A4900            push 00494A11h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_004949B0: EB49                  jmp 004949FBh
  loc_004949B2: 8D55C0                lea edx, var_40
  loc_004949B5: 52                    push edx
  loc_004949B6: 8D45C4                lea eax, var_3C
  loc_004949B9: 50                    push eax
  loc_004949BA: 6A02                  push 00000002h
  loc_004949BC: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004949C2: 83C40C                add esp, 0000000Ch
  loc_004949C5: 8D4DB4                lea ecx, var_4C
  loc_004949C8: 51                    push ecx
  loc_004949C9: 8D55B8                lea edx, var_48
  loc_004949CC: 52                    push edx
  loc_004949CD: 8D45BC                lea eax, var_44
  loc_004949D0: 50                    push eax
  loc_004949D1: 6A03                  push 00000003h
  loc_004949D3: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004949D9: 83C410                add esp, 00000010h
  loc_004949DC: 8D8D74FFFFFF          lea ecx, var_8C
  loc_004949E2: 51                    push ecx
  loc_004949E3: 8D5584                lea edx, var_7C
  loc_004949E6: 52                    push edx
  loc_004949E7: 8D4594                lea eax, var_6C
  loc_004949EA: 50                    push eax
  loc_004949EB: 8D4DA4                lea ecx, var_5C
  loc_004949EE: 51                    push ecx
  loc_004949EF: 6A04                  push 00000004h
  loc_004949F1: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004949F7: 83C414                add esp, 00000014h
loc_004949FA:   C3 ret
  loc_004949FB: 8D8D1CFFFFFF          lea ecx, var_E4
  loc_00494A01: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00494A07: 8D4DC8                lea ecx, var_38
  loc_00494A0A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
loc_00494A10:   C3 ret
  loc_00494A11: 8B5508                mov edx, arg_8
  loc_00494A14: 8B02                  mov eax, [edx]
  loc_00494A16: 8B4D08                mov ecx, arg_8
  loc_00494A19: 51                    push ecx
  loc_00494A1A: FF5008                call [eax+00000008h]
  loc_00494A1D: 8B45F0                mov eax, var_10
  loc_00494A20: 8B4DE0                mov ecx, var_20
  loc_00494A23: 64890D00000000        mov fs:[00000000h], ecx
  loc_00494A2A: 5F                    pop edi
  loc_00494A2B: 5E                    pop esi
  loc_00494A2C: 5B                    pop ebx
  loc_00494A2D: 8BE5                  mov esp, ebp
  loc_00494A2F: 5D                    pop ebp
  loc_00494A30: C20400                retn 0004h
End Sub

Private Sub txtQt_BolaMaxima_UnknownEvent_1() '49A830
  loc_0049A830: 55                    push ebp
  loc_0049A831: 8BEC                  mov ebp, esp
  loc_0049A833: 83EC18                sub esp, 00000018h
  loc_0049A836: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049A83B: 64A100000000          mov eax, fs:[00000000h]
  loc_0049A841: 50                    push eax
  loc_0049A842: 64892500000000        mov fs:[00000000h], esp
  loc_0049A849: B8D4000000            mov eax, 000000D4h
  loc_0049A84E: E83D1EF7FF            call 0040C690h ; __vbaChkstk
  loc_0049A853: 53                    push ebx
  loc_0049A854: 56                    push esi
  loc_0049A855: 57                    push edi
  loc_0049A856: 8965E8                mov var_18, esp
  loc_0049A859: C745ECD04C4000        mov var_14, 00404CD0h
  loc_0049A860: 8B4508                mov eax, arg_8
  loc_0049A863: 83E001                and eax, 00000001h
  loc_0049A866: 8945F0                mov var_10, eax
  loc_0049A869: 8B4D08                mov ecx, arg_8
  loc_0049A86C: 83E1FE                and ecx, FFFFFFFEh
  loc_0049A86F: 894D08                mov arg_8, ecx
  loc_0049A872: C745F400000000        mov var_C, 00000000h
  loc_0049A879: 8B5508                mov edx, arg_8
  loc_0049A87C: 8B02                  mov eax, [edx]
  loc_0049A87E: 8B4D08                mov ecx, arg_8
  loc_0049A881: 51                    push ecx
  loc_0049A882: FF5004                call [eax+00000004h]
  loc_0049A885: C745FC01000000        mov var_4, 00000001h
  loc_0049A88C: C745FC02000000        mov var_4, 00000002h
  loc_0049A893: 6A01                  push 00000001h
  loc_0049A895: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049A89B: C745FC05000000        mov var_4, 00000005h
  loc_0049A8A2: 66C745DC0000          mov var_24, 0000h
  loc_0049A8A8: C745FC07000000        mov var_4, 00000007h
  loc_0049A8AF: 6A00                  push 00000000h
  loc_0049A8B1: 6A44                  push 00000044h
  loc_0049A8B3: 8B5508                mov edx, arg_8
  loc_0049A8B6: 8B02                  mov eax, [edx]
  loc_0049A8B8: 8B4D08                mov ecx, arg_8
  loc_0049A8BB: 51                    push ecx
  loc_0049A8BC: FF9060030000          call [eax+00000360h]
  loc_0049A8C2: 50                    push eax
  loc_0049A8C3: 8D55D0                lea edx, var_30
  loc_0049A8C6: 52                    push edx
  loc_0049A8C7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A8CD: 50                    push eax
  loc_0049A8CE: 8D45BC                lea eax, var_44
  loc_0049A8D1: 50                    push eax
  loc_0049A8D2: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A8D8: 83C410                add esp, 00000010h
  loc_0049A8DB: 50                    push eax
  loc_0049A8DC: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0049A8E2: 8BD0                  mov edx, eax
  loc_0049A8E4: 8D4DD8                lea ecx, var_28
  loc_0049A8E7: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049A8ED: 50                    push eax
  loc_0049A8EE: FF15B0134000          call [004013B0h] ; rtcR8ValFromBstr
  loc_0049A8F4: FF1540114000          call [00401140h] ; __vbaFpR8
  loc_0049A8FA: DC1D084E4000          fcomp real8 ptr [00404E08h]
  loc_0049A900: DFE0                  fnstsw ax
  loc_0049A902: F6C401                test ah, 01h
  loc_0049A905: 740C                  jz 0049A913h
  loc_0049A907: C7851CFFFFFF01000000  mov var_E4, 00000001h
  loc_0049A911: EB0A                  jmp 0049A91Dh
  loc_0049A913: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0049A91D: 8B8D1CFFFFFF          mov ecx, var_E4
  loc_0049A923: F7D9                  neg ecx
  loc_0049A925: 66898D44FFFFFF        mov var_BC, cx
  loc_0049A92C: 8D4DD8                lea ecx, var_28
  loc_0049A92F: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_0049A935: 8D4DD0                lea ecx, var_30
  loc_0049A938: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049A93E: 8D4DBC                lea ecx, var_44
  loc_0049A941: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049A947: 0FBF9544FFFFFF        movsx edx, var_BC
  loc_0049A94E: 85D2                  test edx, edx
  loc_0049A950: 0F84B3000000          jz 0049AA09h
  loc_0049A956: C745FC09000000        mov var_4, 00000009h
  loc_0049A95D: 66C745DCFFFF          mov var_24, FFFFFFh
  loc_0049A963: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049A96A: FF1570124000          call [00401270h] ; rtcBeep
  loc_0049A970: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049A977: C7459404000280        mov var_6C, 80020004h
  loc_0049A97E: C7458C0A000000        mov var_74, 0000000Ah
  loc_0049A985: C745A404000280        mov var_5C, 80020004h
  loc_0049A98C: C7459C0A000000        mov var_64, 0000000Ah
  loc_0049A993: C78574FFFFFFE8CF4100  mov var_8C, 0041CFE8h ; "Programação Diária"
  loc_0049A99D: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0049A9A7: 8D956CFFFFFF          lea edx, var_94
  loc_0049A9AD: 8D4DAC                lea ecx, var_54
  loc_0049A9B0: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049A9B6: C7458404D74100        mov var_7C, 0041D704h ; "A Qt. de Bola Máxima não pode ser inferior a 15."
  loc_0049A9BD: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0049A9C7: 8D957CFFFFFF          lea edx, var_84
  loc_0049A9CD: 8D4DBC                lea ecx, var_44
  loc_0049A9D0: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049A9D6: 8D458C                lea eax, var_74
  loc_0049A9D9: 50                    push eax
  loc_0049A9DA: 8D4D9C                lea ecx, var_64
  loc_0049A9DD: 51                    push ecx
  loc_0049A9DE: 8D55AC                lea edx, var_54
  loc_0049A9E1: 52                    push edx
  loc_0049A9E2: 6A30                  push 00000030h
  loc_0049A9E4: 8D45BC                lea eax, var_44
  loc_0049A9E7: 50                    push eax
  loc_0049A9E8: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_0049A9EE: 8D4D8C                lea ecx, var_74
  loc_0049A9F1: 51                    push ecx
  loc_0049A9F2: 8D559C                lea edx, var_64
  loc_0049A9F5: 52                    push edx
  loc_0049A9F6: 8D45AC                lea eax, var_54
  loc_0049A9F9: 50                    push eax
  loc_0049A9FA: 8D4DBC                lea ecx, var_44
  loc_0049A9FD: 51                    push ecx
  loc_0049A9FE: 6A04                  push 00000004h
  loc_0049AA00: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049AA06: 83C414                add esp, 00000014h
  loc_0049AA09: C745FC11000000        mov var_4, 00000011h
  loc_0049AA10: 6A00                  push 00000000h
  loc_0049AA12: 6A44                  push 00000044h
  loc_0049AA14: 8B5508                mov edx, arg_8
  loc_0049AA17: 8B02                  mov eax, [edx]
  loc_0049AA19: 8B4D08                mov ecx, arg_8
  loc_0049AA1C: 51                    push ecx
  loc_0049AA1D: FF9060030000          call [eax+00000360h]
  loc_0049AA23: 50                    push eax
  loc_0049AA24: 8D55D0                lea edx, var_30
  loc_0049AA27: 52                    push edx
  loc_0049AA28: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049AA2E: 50                    push eax
  loc_0049AA2F: 8D45BC                lea eax, var_44
  loc_0049AA32: 50                    push eax
  loc_0049AA33: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049AA39: 83C410                add esp, 00000010h
  loc_0049AA3C: 50                    push eax
  loc_0049AA3D: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0049AA43: 8BD0                  mov edx, eax
  loc_0049AA45: 8D4DD8                lea ecx, var_28
  loc_0049AA48: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049AA4E: 50                    push eax
  loc_0049AA4F: FF15B0134000          call [004013B0h] ; rtcR8ValFromBstr
  loc_0049AA55: FF1540114000          call [00401140h] ; __vbaFpR8
  loc_0049AA5B: DC1D004E4000          fcomp real8 ptr [00404E00h]
  loc_0049AA61: DFE0                  fnstsw ax
  loc_0049AA63: F6C441                test ah, 41h
  loc_0049AA66: 750C                  jnz 0049AA74h
  loc_0049AA68: C78518FFFFFF01000000  mov var_E8, 00000001h
  loc_0049AA72: EB0A                  jmp 0049AA7Eh
  loc_0049AA74: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0049AA7E: 8B8D18FFFFFF          mov ecx, var_E8
  loc_0049AA84: F7D9                  neg ecx
  loc_0049AA86: 66898D44FFFFFF        mov var_BC, cx
  loc_0049AA8D: 8D4DD8                lea ecx, var_28
  loc_0049AA90: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_0049AA96: 8D4DD0                lea ecx, var_30
  loc_0049AA99: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049AA9F: 8D4DBC                lea ecx, var_44
  loc_0049AAA2: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049AAA8: 0FBF9544FFFFFF        movsx edx, var_BC
  loc_0049AAAF: 85D2                  test edx, edx
  loc_0049AAB1: 0F84B3000000          jz 0049AB6Ah
  loc_0049AAB7: C745FC13000000        mov var_4, 00000013h
  loc_0049AABE: 66C745DCFFFF          mov var_24, FFFFFFh
  loc_0049AAC4: C745FC15000000        mov var_4, 00000015h
  loc_0049AACB: FF1570124000          call [00401270h] ; rtcBeep
  loc_0049AAD1: C745FC17000000        mov var_4, 00000017h
  loc_0049AAD8: C7459404000280        mov var_6C, 80020004h
  loc_0049AADF: C7458C0A000000        mov var_74, 0000000Ah
  loc_0049AAE6: C745A404000280        mov var_5C, 80020004h
  loc_0049AAED: C7459C0A000000        mov var_64, 0000000Ah
  loc_0049AAF4: C78574FFFFFFE8CF4100  mov var_8C, 0041CFE8h ; "Programação Diária"
  loc_0049AAFE: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0049AB08: 8D956CFFFFFF          lea edx, var_94
  loc_0049AB0E: 8D4DAC                lea ecx, var_54
  loc_0049AB11: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049AB17: C745846CD74100        mov var_7C, 0041D76Ch ; "A Qt. de Bola Máxima não pode ser superior a 90."
  loc_0049AB1E: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0049AB28: 8D957CFFFFFF          lea edx, var_84
  loc_0049AB2E: 8D4DBC                lea ecx, var_44
  loc_0049AB31: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049AB37: 8D458C                lea eax, var_74
  loc_0049AB3A: 50                    push eax
  loc_0049AB3B: 8D4D9C                lea ecx, var_64
  loc_0049AB3E: 51                    push ecx
  loc_0049AB3F: 8D55AC                lea edx, var_54
  loc_0049AB42: 52                    push edx
  loc_0049AB43: 6A30                  push 00000030h
  loc_0049AB45: 8D45BC                lea eax, var_44
  loc_0049AB48: 50                    push eax
  loc_0049AB49: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_0049AB4F: 8D4D8C                lea ecx, var_74
  loc_0049AB52: 51                    push ecx
  loc_0049AB53: 8D559C                lea edx, var_64
  loc_0049AB56: 52                    push edx
  loc_0049AB57: 8D45AC                lea eax, var_54
  loc_0049AB5A: 50                    push eax
  loc_0049AB5B: 8D4DBC                lea ecx, var_44
  loc_0049AB5E: 51                    push ecx
  loc_0049AB5F: 6A04                  push 00000004h
  loc_0049AB61: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049AB67: 83C414                add esp, 00000014h
  loc_0049AB6A: C745FC1B000000        mov var_4, 0000001Bh
  loc_0049AB71: 0FBF55DC              movsx edx, var_24
  loc_0049AB75: 85D2                  test edx, edx
  loc_0049AB77: 743B                  jz 0049ABB4h
  loc_0049AB79: C745FC1C000000        mov var_4, 0000001Ch
  loc_0049AB80: 6A00                  push 00000000h
  loc_0049AB82: 6800100180            push 80011000h
  loc_0049AB87: 8B4508                mov eax, arg_8
  loc_0049AB8A: 8B08                  mov ecx, [eax]
  loc_0049AB8C: 8B5508                mov edx, arg_8
  loc_0049AB8F: 52                    push edx
  loc_0049AB90: FF9160030000          call [ecx+00000360h]
  loc_0049AB96: 50                    push eax
  loc_0049AB97: 8D45D0                lea eax, var_30
  loc_0049AB9A: 50                    push eax
  loc_0049AB9B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049ABA1: 50                    push eax
  loc_0049ABA2: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_0049ABA8: 83C40C                add esp, 0000000Ch
  loc_0049ABAB: 8D4DD0                lea ecx, var_30
  loc_0049ABAE: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049ABB4: E9FD010000            jmp 0049ADB6h
  loc_0049ABB9: C745FC20000000        mov var_4, 00000020h
  loc_0049ABC0: BAC8D64100            mov edx, 0041D6C8h ; "txtQt_BolaMaxima_LostFocus"
  loc_0049ABC5: 8D4DD4                lea ecx, var_2C
  loc_0049ABC8: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049ABCE: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049ABD3: 8D4DD8                lea ecx, var_28
  loc_0049ABD6: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049ABDC: 8D4DD4                lea ecx, var_2C
  loc_0049ABDF: 51                    push ecx
  loc_0049ABE0: 8D55D8                lea edx, var_28
  loc_0049ABE3: 52                    push edx
  loc_0049ABE4: E8E7DD0300            call 004D89D0h
  loc_0049ABE9: 898534FFFFFF          mov var_CC, eax
  loc_0049ABEF: 8D45D4                lea eax, var_2C
  loc_0049ABF2: 50                    push eax
  loc_0049ABF3: 8D4DD8                lea ecx, var_28
  loc_0049ABF6: 51                    push ecx
  loc_0049ABF7: 6A02                  push 00000002h
  loc_0049ABF9: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049ABFF: 83C40C                add esp, 0000000Ch
  loc_0049AC02: 8B9534FFFFFF          mov edx, var_CC
  loc_0049AC08: 899514FFFFFF          mov var_EC, edx
  loc_0049AC0E: 83BD14FFFFFF03        cmp var_EC, 00000003h
  loc_0049AC15: 7424                  jz 0049AC3Bh
  loc_0049AC17: 83BD14FFFFFF04        cmp var_EC, 00000004h
  loc_0049AC1E: 0F8472010000          jz 0049AD96h
  loc_0049AC24: 83BD14FFFFFF05        cmp var_EC, 00000005h
  loc_0049AC2B: 0F8476010000          jz 0049ADA7h
  loc_0049AC31: E980010000            jmp 0049ADB6h
  loc_0049AC36: E97B010000            jmp 0049ADB6h
  loc_0049AC3B: C745FC22000000        mov var_4, 00000022h
  loc_0049AC42: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049AC48: 50                    push eax
  loc_0049AC49: 8D45CC                lea eax, var_34
  loc_0049AC4C: 50                    push eax
  loc_0049AC4D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049AC53: 89853CFFFFFF          mov var_C4, eax
  loc_0049AC59: C7459404000280        mov var_6C, 80020004h
  loc_0049AC60: C7458C0A000000        mov var_74, 0000000Ah
  loc_0049AC67: C745A404000280        mov var_5C, 80020004h
  loc_0049AC6E: C7459C0A000000        mov var_64, 0000000Ah
  loc_0049AC75: C745B404000280        mov var_4C, 80020004h
  loc_0049AC7C: C745AC0A000000        mov var_54, 0000000Ah
  loc_0049AC83: C745C404000280        mov var_3C, 80020004h
  loc_0049AC8A: C745BC0A000000        mov var_44, 0000000Ah
  loc_0049AC91: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049AC97: 50                    push eax
  loc_0049AC98: 8D4DD0                lea ecx, var_30
  loc_0049AC9B: 51                    push ecx
  loc_0049AC9C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049ACA2: 898544FFFFFF          mov var_BC, eax
  loc_0049ACA8: 8D9548FFFFFF          lea edx, var_B8
  loc_0049ACAE: 52                    push edx
  loc_0049ACAF: 8B8544FFFFFF          mov eax, var_BC
  loc_0049ACB5: 8B08                  mov ecx, [eax]
  loc_0049ACB7: 8B9544FFFFFF          mov edx, var_BC
  loc_0049ACBD: 52                    push edx
  loc_0049ACBE: FF511C                call [ecx+0000001Ch]
loc_0049ACC1:   DBE2 fnclex
  loc_0049ACC3: 898540FFFFFF          mov var_C0, eax
  loc_0049ACC9: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_0049ACD0: 7D23                  jge 0049ACF5h
  loc_0049ACD2: 6A1C                  push 0000001Ch
  loc_0049ACD4: 68D4884100            push 004188D4h
  loc_0049ACD9: 8B8544FFFFFF          mov eax, var_BC
  loc_0049ACDF: 50                    push eax
  loc_0049ACE0: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0049ACE6: 51                    push ecx
  loc_0049ACE7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049ACED: 898510FFFFFF          mov var_F0, eax
  loc_0049ACF3: EB0A                  jmp 0049ACFFh
  loc_0049ACF5: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_0049ACFF: 8D558C                lea edx, var_74
  loc_0049AD02: 52                    push edx
  loc_0049AD03: 8D459C                lea eax, var_64
  loc_0049AD06: 50                    push eax
  loc_0049AD07: 8D4DAC                lea ecx, var_54
  loc_0049AD0A: 51                    push ecx
  loc_0049AD0B: 8D55BC                lea edx, var_44
  loc_0049AD0E: 52                    push edx
  loc_0049AD0F: 8B8548FFFFFF          mov eax, var_B8
  loc_0049AD15: 50                    push eax
  loc_0049AD16: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0049AD1C: 8B11                  mov edx, [ecx]
  loc_0049AD1E: 8B853CFFFFFF          mov eax, var_C4
  loc_0049AD24: 50                    push eax
  loc_0049AD25: FF5244                call [edx+00000044h]
loc_0049AD28:   DBE2 fnclex
  loc_0049AD2A: 898538FFFFFF          mov var_C8, eax
  loc_0049AD30: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_0049AD37: 7D23                  jge 0049AD5Ch
  loc_0049AD39: 6A44                  push 00000044h
  loc_0049AD3B: 68D4884100            push 004188D4h
  loc_0049AD40: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0049AD46: 51                    push ecx
  loc_0049AD47: 8B9538FFFFFF          mov edx, var_C8
  loc_0049AD4D: 52                    push edx
  loc_0049AD4E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049AD54: 89850CFFFFFF          mov var_F4, eax
  loc_0049AD5A: EB0A                  jmp 0049AD66h
  loc_0049AD5C: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_0049AD66: 8D45CC                lea eax, var_34
  loc_0049AD69: 50                    push eax
  loc_0049AD6A: 8D4DD0                lea ecx, var_30
  loc_0049AD6D: 51                    push ecx
  loc_0049AD6E: 6A02                  push 00000002h
  loc_0049AD70: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049AD76: 83C40C                add esp, 0000000Ch
  loc_0049AD79: 8D558C                lea edx, var_74
  loc_0049AD7C: 52                    push edx
  loc_0049AD7D: 8D459C                lea eax, var_64
  loc_0049AD80: 50                    push eax
  loc_0049AD81: 8D4DAC                lea ecx, var_54
  loc_0049AD84: 51                    push ecx
  loc_0049AD85: 8D55BC                lea edx, var_44
  loc_0049AD88: 52                    push edx
  loc_0049AD89: 6A04                  push 00000004h
  loc_0049AD8B: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049AD91: 83C414                add esp, 00000014h
  loc_0049AD94: EB20                  jmp 0049ADB6h
  loc_0049AD96: C745FC24000000        mov var_4, 00000024h
  loc_0049AD9D: 6AFE                  push FFFFFFFEh
  loc_0049AD9F: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049ADA5: EB0F                  jmp 0049ADB6h
  loc_0049ADA7: C745FC26000000        mov var_4, 00000026h
  loc_0049ADAE: 6AFF                  push FFFFFFFFh
  loc_0049ADB0: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049ADB6: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049ADBC: 9B                    fwait
  loc_0049ADBD: 6807AE4900            push 0049AE07h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_0049ADC2: EB42                  jmp 0049AE06h
  loc_0049ADC4: 8D45D4                lea eax, var_2C
  loc_0049ADC7: 50                    push eax
  loc_0049ADC8: 8D4DD8                lea ecx, var_28
  loc_0049ADCB: 51                    push ecx
  loc_0049ADCC: 6A02                  push 00000002h
  loc_0049ADCE: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049ADD4: 83C40C                add esp, 0000000Ch
  loc_0049ADD7: 8D55CC                lea edx, var_34
  loc_0049ADDA: 52                    push edx
  loc_0049ADDB: 8D45D0                lea eax, var_30
  loc_0049ADDE: 50                    push eax
  loc_0049ADDF: 6A02                  push 00000002h
  loc_0049ADE1: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049ADE7: 83C40C                add esp, 0000000Ch
  loc_0049ADEA: 8D4D8C                lea ecx, var_74
  loc_0049ADED: 51                    push ecx
  loc_0049ADEE: 8D559C                lea edx, var_64
  loc_0049ADF1: 52                    push edx
  loc_0049ADF2: 8D45AC                lea eax, var_54
  loc_0049ADF5: 50                    push eax
  loc_0049ADF6: 8D4DBC                lea ecx, var_44
  loc_0049ADF9: 51                    push ecx
  loc_0049ADFA: 6A04                  push 00000004h
  loc_0049ADFC: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049AE02: 83C414                add esp, 00000014h
loc_0049AE05:   C3 ret
loc_0049AE06:   C3 ret
  loc_0049AE07: 8B5508                mov edx, arg_8
  loc_0049AE0A: 8B02                  mov eax, [edx]
  loc_0049AE0C: 8B4D08                mov ecx, arg_8
  loc_0049AE0F: 51                    push ecx
  loc_0049AE10: FF5008                call [eax+00000008h]
  loc_0049AE13: 8B45F0                mov eax, var_10
  loc_0049AE16: 8B4DE0                mov ecx, var_20
  loc_0049AE19: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049AE20: 5F                    pop edi
  loc_0049AE21: 5E                    pop esi
  loc_0049AE22: 5B                    pop ebx
  loc_0049AE23: 8BE5                  mov esp, ebp
  loc_0049AE25: 5D                    pop ebp
  loc_0049AE26: C20400                retn 0004h
End Sub

Private Sub Form_Load() '4975C0
  loc_004975C0: 55                    push ebp
  loc_004975C1: 8BEC                  mov ebp, esp
  loc_004975C3: 83EC18                sub esp, 00000018h
  loc_004975C6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004975CB: 64A100000000          mov eax, fs:[00000000h]
  loc_004975D1: 50                    push eax
  loc_004975D2: 64892500000000        mov fs:[00000000h], esp
  loc_004975D9: B8AC010000            mov eax, 000001ACh
  loc_004975DE: E8AD50F7FF            call 0040C690h ; __vbaChkstk
  loc_004975E3: 53                    push ebx
  loc_004975E4: 56                    push esi
  loc_004975E5: 57                    push edi
  loc_004975E6: 8965E8                mov var_18, esp
  loc_004975E9: C745EC10484000        mov var_14, 00404810h
  loc_004975F0: 8B4508                mov eax, arg_8
  loc_004975F3: 83E001                and eax, 00000001h
  loc_004975F6: 8945F0                mov var_10, eax
  loc_004975F9: 8B4D08                mov ecx, arg_8
  loc_004975FC: 83E1FE                and ecx, FFFFFFFEh
  loc_004975FF: 894D08                mov arg_8, ecx
  loc_00497602: C745F400000000        mov var_C, 00000000h
  loc_00497609: 8B5508                mov edx, arg_8
  loc_0049760C: 8B02                  mov eax, [edx]
  loc_0049760E: 8B4D08                mov ecx, arg_8
  loc_00497611: 51                    push ecx
  loc_00497612: FF5004                call [eax+00000004h]
  loc_00497615: C745FC01000000        mov var_4, 00000001h
  loc_0049761C: C745FC02000000        mov var_4, 00000002h
  loc_00497623: 6A01                  push 00000001h
  loc_00497625: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049762B: C745FC04000000        mov var_4, 00000004h
  loc_00497632: 6828894100            push 00418928h
  loc_00497637: 8B5508                mov edx, arg_8
  loc_0049763A: 52                    push edx
  loc_0049763B: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_00497641: 50                    push eax
  loc_00497642: 8D45D0                lea eax, var_30
  loc_00497645: 50                    push eax
  loc_00497646: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049764C: 8D4DD0                lea ecx, var_30
  loc_0049764F: 51                    push ecx
  loc_00497650: E83BA4FEFF            call 00481A90h
  loc_00497655: 8D4DD0                lea ecx, var_30
  loc_00497658: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049765E: C745FC06000000        mov var_4, 00000006h
  loc_00497665: 8B5508                mov edx, arg_8
  loc_00497668: 66C74238FFFF          mov [edx+00000038h], FFFFFFh
  loc_0049766E: C745FC08000000        mov var_4, 00000008h
  loc_00497675: C74580588F4100        mov var_80, 00418F58h
  loc_0049767C: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_00497686: B810000000            mov eax, 00000010h
  loc_0049768B: E80050F7FF            call 0040C690h ; __vbaChkstk
  loc_00497690: 8BC4                  mov eax, esp
  loc_00497692: 8B8D78FFFFFF          mov ecx, var_88
  loc_00497698: 8908                  mov [eax], ecx
  loc_0049769A: 8B957CFFFFFF          mov edx, var_84
  loc_004976A0: 895004                mov [eax+00000004h], edx
  loc_004976A3: 8B4D80                mov ecx, var_80
  loc_004976A6: 894808                mov [eax+00000008h], ecx
  loc_004976A9: 8B5584                mov edx, var_7C
  loc_004976AC: 89500C                mov [eax+0000000Ch], edx
  loc_004976AF: 68BCD34100            push 0041D3BCh ; "Dt_Inicio"
  loc_004976B4: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_004976B9: 6890D34100            push 0041D390h ; "BINGO"
  loc_004976BE: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_004976C4: 8BD0                  mov edx, eax
  loc_004976C6: 8D4DDC                lea ecx, var_24
  loc_004976C9: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004976CF: 50                    push eax
  loc_004976D0: 68588F4100            push 00418F58h
  loc_004976D5: FF158C114000          call [0040118Ch] ; __vbaStrCmp
  loc_004976DB: F7D8                  neg eax
  loc_004976DD: 1BC0                  sbb eax, eax
  loc_004976DF: F7D8                  neg eax
  loc_004976E1: F7D8                  neg eax
  loc_004976E3: 66898530FFFFFF        mov var_D0, ax
  loc_004976EA: 8D4DDC                lea ecx, var_24
  loc_004976ED: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004976F3: 0FBF8530FFFFFF        movsx eax, var_D0
  loc_004976FA: 85C0                  test eax, eax
  loc_004976FC: 0F84FD020000          jz 004979FFh
  loc_00497702: C745FC0A000000        mov var_4, 0000000Ah
  loc_00497709: 8D4DB8                lea ecx, var_48
  loc_0049770C: 51                    push ecx
  loc_0049770D: FF15F8124000          call [004012F8h] ; rtcGetDateVar
  loc_00497713: B810000000            mov eax, 00000010h
  loc_00497718: E8734FF7FF            call 0040C690h ; __vbaChkstk
  loc_0049771D: 8BD4                  mov edx, esp
  loc_0049771F: 8B45B8                mov eax, var_48
  loc_00497722: 8902                  mov [edx], eax
  loc_00497724: 8B4DBC                mov ecx, var_44
  loc_00497727: 894A04                mov [edx+00000004h], ecx
  loc_0049772A: 8B45C0                mov eax, var_40
  loc_0049772D: 894208                mov [edx+00000008h], eax
  loc_00497730: 8B4DC4                mov ecx, var_3C
  loc_00497733: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497736: 68BCD34100            push 0041D3BCh ; "Dt_Inicio"
  loc_0049773B: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497740: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497745: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_0049774B: 8945B0                mov var_50, eax
  loc_0049774E: C745A808000000        mov var_58, 00000008h
  loc_00497755: B810000000            mov eax, 00000010h
  loc_0049775A: E8314FF7FF            call 0040C690h ; __vbaChkstk
  loc_0049775F: 8BD4                  mov edx, esp
  loc_00497761: 8B45A8                mov eax, var_58
  loc_00497764: 8902                  mov [edx], eax
  loc_00497766: 8B4DAC                mov ecx, var_54
  loc_00497769: 894A04                mov [edx+00000004h], ecx
  loc_0049776C: 8B45B0                mov eax, var_50
  loc_0049776F: 894208                mov [edx+00000008h], eax
  loc_00497772: 8B4DB4                mov ecx, var_4C
  loc_00497775: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497778: 6A00                  push 00000000h
  loc_0049777A: 8B5508                mov edx, arg_8
  loc_0049777D: 8B02                  mov eax, [edx]
  loc_0049777F: 8B4D08                mov ecx, arg_8
  loc_00497782: 51                    push ecx
  loc_00497783: FF904C030000          call [eax+0000034Ch]
  loc_00497789: 50                    push eax
  loc_0049778A: 8D55D0                lea edx, var_30
  loc_0049778D: 52                    push edx
  loc_0049778E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497794: 50                    push eax
  loc_00497795: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049779B: 8D4DD0                lea ecx, var_30
  loc_0049779E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004977A4: 8D45A8                lea eax, var_58
  loc_004977A7: 50                    push eax
  loc_004977A8: 8D4DB8                lea ecx, var_48
  loc_004977AB: 51                    push ecx
  loc_004977AC: 6A02                  push 00000002h
  loc_004977AE: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004977B4: 83C40C                add esp, 0000000Ch
  loc_004977B7: C745FC0C000000        mov var_4, 0000000Ch
  loc_004977BE: C7458044D44100        mov var_80, 0041D444h ; "15:00:00"
  loc_004977C5: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_004977CF: B810000000            mov eax, 00000010h
  loc_004977D4: E8B74EF7FF            call 0040C690h ; __vbaChkstk
  loc_004977D9: 8BD4                  mov edx, esp
  loc_004977DB: 8B8578FFFFFF          mov eax, var_88
  loc_004977E1: 8902                  mov [edx], eax
  loc_004977E3: 8B8D7CFFFFFF          mov ecx, var_84
  loc_004977E9: 894A04                mov [edx+00000004h], ecx
  loc_004977EC: 8B4580                mov eax, var_80
  loc_004977EF: 894208                mov [edx+00000008h], eax
  loc_004977F2: 8B4D84                mov ecx, var_7C
  loc_004977F5: 894A0C                mov [edx+0000000Ch], ecx
  loc_004977F8: 68D4D34100            push 0041D3D4h ; "Hr_Inicio"
  loc_004977FD: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497802: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497807: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_0049780D: 8945C0                mov var_40, eax
  loc_00497810: C745B808000000        mov var_48, 00000008h
  loc_00497817: B810000000            mov eax, 00000010h
  loc_0049781C: E86F4EF7FF            call 0040C690h ; __vbaChkstk
  loc_00497821: 8BD4                  mov edx, esp
  loc_00497823: 8B45B8                mov eax, var_48
  loc_00497826: 8902                  mov [edx], eax
  loc_00497828: 8B4DBC                mov ecx, var_44
  loc_0049782B: 894A04                mov [edx+00000004h], ecx
  loc_0049782E: 8B45C0                mov eax, var_40
  loc_00497831: 894208                mov [edx+00000008h], eax
  loc_00497834: 8B4DC4                mov ecx, var_3C
  loc_00497837: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049783A: 6A00                  push 00000000h
  loc_0049783C: 8B5508                mov edx, arg_8
  loc_0049783F: 8B02                  mov eax, [edx]
  loc_00497841: 8B4D08                mov ecx, arg_8
  loc_00497844: 51                    push ecx
  loc_00497845: FF9054030000          call [eax+00000354h]
  loc_0049784B: 50                    push eax
  loc_0049784C: 8D55D0                lea edx, var_30
  loc_0049784F: 52                    push edx
  loc_00497850: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497856: 50                    push eax
  loc_00497857: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049785D: 8D4DD0                lea ecx, var_30
  loc_00497860: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497866: 8D4DB8                lea ecx, var_48
  loc_00497869: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049786F: C745FC0E000000        mov var_4, 0000000Eh
  loc_00497876: 8D45B8                lea eax, var_48
  loc_00497879: 50                    push eax
  loc_0049787A: FF15F8124000          call [004012F8h] ; rtcGetDateVar
  loc_00497880: 8D4DB8                lea ecx, var_48
  loc_00497883: 51                    push ecx
  loc_00497884: 680000F03F            push 3FF00000h
  loc_00497889: 6A00                  push 00000000h
  loc_0049788B: 6814AC4100            push 0041AC14h ; "d"
  loc_00497890: 8D55A8                lea edx, var_58
  loc_00497893: 52                    push edx
  loc_00497894: FF15A0104000          call [004010A0h] ; rtcDateAdd
  loc_0049789A: B810000000            mov eax, 00000010h
  loc_0049789F: E8EC4DF7FF            call 0040C690h ; __vbaChkstk
  loc_004978A4: 8BC4                  mov eax, esp
  loc_004978A6: 8B4DA8                mov ecx, var_58
  loc_004978A9: 8908                  mov [eax], ecx
  loc_004978AB: 8B55AC                mov edx, var_54
  loc_004978AE: 895004                mov [eax+00000004h], edx
  loc_004978B1: 8B4DB0                mov ecx, var_50
  loc_004978B4: 894808                mov [eax+00000008h], ecx
  loc_004978B7: 8B55B4                mov edx, var_4C
  loc_004978BA: 89500C                mov [eax+0000000Ch], edx
  loc_004978BD: 68ECD34100            push 0041D3ECh ; "Dt_Fim"
  loc_004978C2: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_004978C7: 6890D34100            push 0041D390h ; "BINGO"
  loc_004978CC: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_004978D2: 8945A0                mov var_60, eax
  loc_004978D5: C7459808000000        mov var_68, 00000008h
  loc_004978DC: B810000000            mov eax, 00000010h
  loc_004978E1: E8AA4DF7FF            call 0040C690h ; __vbaChkstk
  loc_004978E6: 8BC4                  mov eax, esp
  loc_004978E8: 8B4D98                mov ecx, var_68
  loc_004978EB: 8908                  mov [eax], ecx
  loc_004978ED: 8B559C                mov edx, var_64
  loc_004978F0: 895004                mov [eax+00000004h], edx
  loc_004978F3: 8B4DA0                mov ecx, var_60
  loc_004978F6: 894808                mov [eax+00000008h], ecx
  loc_004978F9: 8B55A4                mov edx, var_5C
  loc_004978FC: 89500C                mov [eax+0000000Ch], edx
  loc_004978FF: 6A00                  push 00000000h
  loc_00497901: 8B4508                mov eax, arg_8
  loc_00497904: 8B08                  mov ecx, [eax]
  loc_00497906: 8B5508                mov edx, arg_8
  loc_00497909: 52                    push edx
  loc_0049790A: FF9198030000          call [ecx+00000398h]
  loc_00497910: 50                    push eax
  loc_00497911: 8D45D0                lea eax, var_30
  loc_00497914: 50                    push eax
  loc_00497915: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049791B: 50                    push eax
  loc_0049791C: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497922: 8D4DD0                lea ecx, var_30
  loc_00497925: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049792B: 8D4D98                lea ecx, var_68
  loc_0049792E: 51                    push ecx
  loc_0049792F: 8D55A8                lea edx, var_58
  loc_00497932: 52                    push edx
  loc_00497933: 8D45B8                lea eax, var_48
  loc_00497936: 50                    push eax
  loc_00497937: 6A03                  push 00000003h
  loc_00497939: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049793F: 83C410                add esp, 00000010h
  loc_00497942: C745FC10000000        mov var_4, 00000010h
  loc_00497949: C745805CD44100        mov var_80, 0041D45Ch ; "01:00:00"
  loc_00497950: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_0049795A: B810000000            mov eax, 00000010h
  loc_0049795F: E82C4DF7FF            call 0040C690h ; __vbaChkstk
  loc_00497964: 8BCC                  mov ecx, esp
  loc_00497966: 8B9578FFFFFF          mov edx, var_88
  loc_0049796C: 8911                  mov [ecx], edx
  loc_0049796E: 8B857CFFFFFF          mov eax, var_84
  loc_00497974: 894104                mov [ecx+00000004h], eax
  loc_00497977: 8B5580                mov edx, var_80
  loc_0049797A: 895108                mov [ecx+00000008h], edx
  loc_0049797D: 8B4584                mov eax, var_7C
  loc_00497980: 89410C                mov [ecx+0000000Ch], eax
  loc_00497983: 6800D44100            push 0041D400h ; "Hr_Fim"
  loc_00497988: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_0049798D: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497992: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497998: 8945C0                mov var_40, eax
  loc_0049799B: C745B808000000        mov var_48, 00000008h
  loc_004979A2: B810000000            mov eax, 00000010h
  loc_004979A7: E8E44CF7FF            call 0040C690h ; __vbaChkstk
  loc_004979AC: 8BCC                  mov ecx, esp
  loc_004979AE: 8B55B8                mov edx, var_48
  loc_004979B1: 8911                  mov [ecx], edx
  loc_004979B3: 8B45BC                mov eax, var_44
  loc_004979B6: 894104                mov [ecx+00000004h], eax
  loc_004979B9: 8B55C0                mov edx, var_40
  loc_004979BC: 895108                mov [ecx+00000008h], edx
  loc_004979BF: 8B45C4                mov eax, var_3C
  loc_004979C2: 89410C                mov [ecx+0000000Ch], eax
  loc_004979C5: 6A00                  push 00000000h
  loc_004979C7: 8B4D08                mov ecx, arg_8
  loc_004979CA: 8B11                  mov edx, [ecx]
  loc_004979CC: 8B4508                mov eax, arg_8
  loc_004979CF: 50                    push eax
  loc_004979D0: FF9258030000          call [edx+00000358h]
  loc_004979D6: 50                    push eax
  loc_004979D7: 8D4DD0                lea ecx, var_30
  loc_004979DA: 51                    push ecx
  loc_004979DB: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004979E1: 50                    push eax
  loc_004979E2: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004979E8: 8D4DD0                lea ecx, var_30
  loc_004979EB: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004979F1: 8D4DB8                lea ecx, var_48
  loc_004979F4: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004979FA: E9D0010000            jmp 00497BCFh
  loc_004979FF: C745FC14000000        mov var_4, 00000014h
  loc_00497A06: 8D55B8                lea edx, var_48
  loc_00497A09: 52                    push edx
  loc_00497A0A: FF15F8124000          call [004012F8h] ; rtcGetDateVar
  loc_00497A10: B810000000            mov eax, 00000010h
  loc_00497A15: E8764CF7FF            call 0040C690h ; __vbaChkstk
  loc_00497A1A: 8BC4                  mov eax, esp
  loc_00497A1C: 8B4DB8                mov ecx, var_48
  loc_00497A1F: 8908                  mov [eax], ecx
  loc_00497A21: 8B55BC                mov edx, var_44
  loc_00497A24: 895004                mov [eax+00000004h], edx
  loc_00497A27: 8B4DC0                mov ecx, var_40
  loc_00497A2A: 894808                mov [eax+00000008h], ecx
  loc_00497A2D: 8B55C4                mov edx, var_3C
  loc_00497A30: 89500C                mov [eax+0000000Ch], edx
  loc_00497A33: 6A00                  push 00000000h
  loc_00497A35: 8B4508                mov eax, arg_8
  loc_00497A38: 8B08                  mov ecx, [eax]
  loc_00497A3A: 8B5508                mov edx, arg_8
  loc_00497A3D: 52                    push edx
  loc_00497A3E: FF914C030000          call [ecx+0000034Ch]
  loc_00497A44: 50                    push eax
  loc_00497A45: 8D45D0                lea eax, var_30
  loc_00497A48: 50                    push eax
  loc_00497A49: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497A4F: 50                    push eax
  loc_00497A50: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497A56: 8D4DD0                lea ecx, var_30
  loc_00497A59: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497A5F: 8D4DB8                lea ecx, var_48
  loc_00497A62: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497A68: C745FC16000000        mov var_4, 00000016h
  loc_00497A6F: C7458044D44100        mov var_80, 0041D444h ; "15:00:00"
  loc_00497A76: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_00497A80: B810000000            mov eax, 00000010h
  loc_00497A85: E8064CF7FF            call 0040C690h ; __vbaChkstk
  loc_00497A8A: 8BCC                  mov ecx, esp
  loc_00497A8C: 8B9578FFFFFF          mov edx, var_88
  loc_00497A92: 8911                  mov [ecx], edx
  loc_00497A94: 8B857CFFFFFF          mov eax, var_84
  loc_00497A9A: 894104                mov [ecx+00000004h], eax
  loc_00497A9D: 8B5580                mov edx, var_80
  loc_00497AA0: 895108                mov [ecx+00000008h], edx
  loc_00497AA3: 8B4584                mov eax, var_7C
  loc_00497AA6: 89410C                mov [ecx+0000000Ch], eax
  loc_00497AA9: 6A00                  push 00000000h
  loc_00497AAB: 8B4D08                mov ecx, arg_8
  loc_00497AAE: 8B11                  mov edx, [ecx]
  loc_00497AB0: 8B4508                mov eax, arg_8
  loc_00497AB3: 50                    push eax
  loc_00497AB4: FF9254030000          call [edx+00000354h]
  loc_00497ABA: 50                    push eax
  loc_00497ABB: 8D4DD0                lea ecx, var_30
  loc_00497ABE: 51                    push ecx
  loc_00497ABF: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497AC5: 50                    push eax
  loc_00497AC6: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497ACC: 8D4DD0                lea ecx, var_30
  loc_00497ACF: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497AD5: C745FC18000000        mov var_4, 00000018h
  loc_00497ADC: 8D55B8                lea edx, var_48
  loc_00497ADF: 52                    push edx
  loc_00497AE0: FF15F8124000          call [004012F8h] ; rtcGetDateVar
  loc_00497AE6: 8D45B8                lea eax, var_48
  loc_00497AE9: 50                    push eax
  loc_00497AEA: 680000F03F            push 3FF00000h
  loc_00497AEF: 6A00                  push 00000000h
  loc_00497AF1: 6814AC4100            push 0041AC14h ; "d"
  loc_00497AF6: 8D4DA8                lea ecx, var_58
  loc_00497AF9: 51                    push ecx
  loc_00497AFA: FF15A0104000          call [004010A0h] ; rtcDateAdd
  loc_00497B00: B810000000            mov eax, 00000010h
  loc_00497B05: E8864BF7FF            call 0040C690h ; __vbaChkstk
  loc_00497B0A: 8BD4                  mov edx, esp
  loc_00497B0C: 8B45A8                mov eax, var_58
  loc_00497B0F: 8902                  mov [edx], eax
  loc_00497B11: 8B4DAC                mov ecx, var_54
  loc_00497B14: 894A04                mov [edx+00000004h], ecx
  loc_00497B17: 8B45B0                mov eax, var_50
  loc_00497B1A: 894208                mov [edx+00000008h], eax
  loc_00497B1D: 8B4DB4                mov ecx, var_4C
  loc_00497B20: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497B23: 6A00                  push 00000000h
  loc_00497B25: 8B5508                mov edx, arg_8
  loc_00497B28: 8B02                  mov eax, [edx]
  loc_00497B2A: 8B4D08                mov ecx, arg_8
  loc_00497B2D: 51                    push ecx
  loc_00497B2E: FF9098030000          call [eax+00000398h]
  loc_00497B34: 50                    push eax
  loc_00497B35: 8D55D0                lea edx, var_30
  loc_00497B38: 52                    push edx
  loc_00497B39: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497B3F: 50                    push eax
  loc_00497B40: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497B46: 8D4DD0                lea ecx, var_30
  loc_00497B49: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497B4F: 8D45A8                lea eax, var_58
  loc_00497B52: 50                    push eax
  loc_00497B53: 8D4DB8                lea ecx, var_48
  loc_00497B56: 51                    push ecx
  loc_00497B57: 6A02                  push 00000002h
  loc_00497B59: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00497B5F: 83C40C                add esp, 0000000Ch
  loc_00497B62: C745FC1A000000        mov var_4, 0000001Ah
  loc_00497B69: C745805CD44100        mov var_80, 0041D45Ch ; "01:00:00"
  loc_00497B70: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_00497B7A: B810000000            mov eax, 00000010h
  loc_00497B7F: E80C4BF7FF            call 0040C690h ; __vbaChkstk
  loc_00497B84: 8BD4                  mov edx, esp
  loc_00497B86: 8B8578FFFFFF          mov eax, var_88
  loc_00497B8C: 8902                  mov [edx], eax
  loc_00497B8E: 8B8D7CFFFFFF          mov ecx, var_84
  loc_00497B94: 894A04                mov [edx+00000004h], ecx
  loc_00497B97: 8B4580                mov eax, var_80
  loc_00497B9A: 894208                mov [edx+00000008h], eax
  loc_00497B9D: 8B4D84                mov ecx, var_7C
  loc_00497BA0: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497BA3: 6A00                  push 00000000h
  loc_00497BA5: 8B5508                mov edx, arg_8
  loc_00497BA8: 8B02                  mov eax, [edx]
  loc_00497BAA: 8B4D08                mov ecx, arg_8
  loc_00497BAD: 51                    push ecx
  loc_00497BAE: FF9058030000          call [eax+00000358h]
  loc_00497BB4: 50                    push eax
  loc_00497BB5: 8D55D0                lea edx, var_30
  loc_00497BB8: 52                    push edx
  loc_00497BB9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497BBF: 50                    push eax
  loc_00497BC0: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497BC6: 8D4DD0                lea ecx, var_30
  loc_00497BC9: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497BCF: C745FC1E000000        mov var_4, 0000001Eh
  loc_00497BD6: C7458000000000        mov var_80, 00000000h
  loc_00497BDD: C745840000E03F        mov var_7C, 3FE00000h
  loc_00497BE4: C78578FFFFFF05000000  mov var_88, 00000005h
  loc_00497BEE: B810000000            mov eax, 00000010h
  loc_00497BF3: E8984AF7FF            call 0040C690h ; __vbaChkstk
  loc_00497BF8: 8BC4                  mov eax, esp
  loc_00497BFA: 8B8D78FFFFFF          mov ecx, var_88
  loc_00497C00: 8908                  mov [eax], ecx
  loc_00497C02: 8B957CFFFFFF          mov edx, var_84
  loc_00497C08: 895004                mov [eax+00000004h], edx
  loc_00497C0B: 8B4D80                mov ecx, var_80
  loc_00497C0E: 894808                mov [eax+00000008h], ecx
  loc_00497C11: 8B5584                mov edx, var_7C
  loc_00497C14: 89500C                mov [eax+0000000Ch], edx
  loc_00497C17: 68849D4100            push 00419D84h ; "Vl_Cartela"
  loc_00497C1C: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497C21: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497C26: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497C2C: 8945C0                mov var_40, eax
  loc_00497C2F: C745B808000000        mov var_48, 00000008h
  loc_00497C36: B810000000            mov eax, 00000010h
  loc_00497C3B: E8504AF7FF            call 0040C690h ; __vbaChkstk
  loc_00497C40: 8BC4                  mov eax, esp
  loc_00497C42: 8B4DB8                mov ecx, var_48
  loc_00497C45: 8908                  mov [eax], ecx
  loc_00497C47: 8B55BC                mov edx, var_44
  loc_00497C4A: 895004                mov [eax+00000004h], edx
  loc_00497C4D: 8B4DC0                mov ecx, var_40
  loc_00497C50: 894808                mov [eax+00000008h], ecx
  loc_00497C53: 8B55C4                mov edx, var_3C
  loc_00497C56: 89500C                mov [eax+0000000Ch], edx
  loc_00497C59: 6A00                  push 00000000h
  loc_00497C5B: 8B4508                mov eax, arg_8
  loc_00497C5E: 8B08                  mov ecx, [eax]
  loc_00497C60: 8B5508                mov edx, arg_8
  loc_00497C63: 52                    push edx
  loc_00497C64: FF915C030000          call [ecx+0000035Ch]
  loc_00497C6A: 50                    push eax
  loc_00497C6B: 8D45D0                lea eax, var_30
  loc_00497C6E: 50                    push eax
  loc_00497C6F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497C75: 50                    push eax
  loc_00497C76: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497C7C: 8D4DD0                lea ecx, var_30
  loc_00497C7F: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497C85: 8D4DB8                lea ecx, var_48
  loc_00497C88: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497C8E: C745FC20000000        mov var_4, 00000020h
  loc_00497C95: C7458003000000        mov var_80, 00000003h
  loc_00497C9C: C78578FFFFFF02000000  mov var_88, 00000002h
  loc_00497CA6: B810000000            mov eax, 00000010h
  loc_00497CAB: E8E049F7FF            call 0040C690h ; __vbaChkstk
  loc_00497CB0: 8BCC                  mov ecx, esp
  loc_00497CB2: 8B9578FFFFFF          mov edx, var_88
  loc_00497CB8: 8911                  mov [ecx], edx
  loc_00497CBA: 8B857CFFFFFF          mov eax, var_84
  loc_00497CC0: 894104                mov [ecx+00000004h], eax
  loc_00497CC3: 8B5580                mov edx, var_80
  loc_00497CC6: 895108                mov [ecx+00000008h], edx
  loc_00497CC9: 8B4584                mov eax, var_7C
  loc_00497CCC: 89410C                mov [ecx+0000000Ch], eax
  loc_00497CCF: 68C09D4100            push 00419DC0h ; "Vl_Serie"
  loc_00497CD4: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497CD9: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497CDE: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497CE4: 8945C0                mov var_40, eax
  loc_00497CE7: C745B808000000        mov var_48, 00000008h
  loc_00497CEE: B810000000            mov eax, 00000010h
  loc_00497CF3: E89849F7FF            call 0040C690h ; __vbaChkstk
  loc_00497CF8: 8BCC                  mov ecx, esp
  loc_00497CFA: 8B55B8                mov edx, var_48
  loc_00497CFD: 8911                  mov [ecx], edx
  loc_00497CFF: 8B45BC                mov eax, var_44
  loc_00497D02: 894104                mov [ecx+00000004h], eax
  loc_00497D05: 8B55C0                mov edx, var_40
  loc_00497D08: 895108                mov [ecx+00000008h], edx
  loc_00497D0B: 8B45C4                mov eax, var_3C
  loc_00497D0E: 89410C                mov [ecx+0000000Ch], eax
  loc_00497D11: 6A00                  push 00000000h
  loc_00497D13: 8B4D08                mov ecx, arg_8
  loc_00497D16: 8B11                  mov edx, [ecx]
  loc_00497D18: 8B4508                mov eax, arg_8
  loc_00497D1B: 50                    push eax
  loc_00497D1C: FF9264030000          call [edx+00000364h]
  loc_00497D22: 50                    push eax
  loc_00497D23: 8D4DD0                lea ecx, var_30
  loc_00497D26: 51                    push ecx
  loc_00497D27: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497D2D: 50                    push eax
  loc_00497D2E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497D34: 8D4DD0                lea ecx, var_30
  loc_00497D37: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497D3D: 8D4DB8                lea ecx, var_48
  loc_00497D40: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497D46: C745FC22000000        mov var_4, 00000022h
  loc_00497D4D: C7458000000000        mov var_80, 00000000h
  loc_00497D54: C78578FFFFFF02000000  mov var_88, 00000002h
  loc_00497D5E: B810000000            mov eax, 00000010h
  loc_00497D63: E82849F7FF            call 0040C690h ; __vbaChkstk
  loc_00497D68: 8BD4                  mov edx, esp
  loc_00497D6A: 8B8578FFFFFF          mov eax, var_88
  loc_00497D70: 8902                  mov [edx], eax
  loc_00497D72: 8B8D7CFFFFFF          mov ecx, var_84
  loc_00497D78: 894A04                mov [edx+00000004h], ecx
  loc_00497D7B: 8B4580                mov eax, var_80
  loc_00497D7E: 894208                mov [edx+00000008h], eax
  loc_00497D81: 8B4D84                mov ecx, var_7C
  loc_00497D84: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497D87: 68F49D4100            push 00419DF4h ; "Vl_Linha"
  loc_00497D8C: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497D91: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497D96: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497D9C: 8945C0                mov var_40, eax
  loc_00497D9F: C745B808000000        mov var_48, 00000008h
  loc_00497DA6: B810000000            mov eax, 00000010h
  loc_00497DAB: E8E048F7FF            call 0040C690h ; __vbaChkstk
  loc_00497DB0: 8BD4                  mov edx, esp
  loc_00497DB2: 8B45B8                mov eax, var_48
  loc_00497DB5: 8902                  mov [edx], eax
  loc_00497DB7: 8B4DBC                mov ecx, var_44
  loc_00497DBA: 894A04                mov [edx+00000004h], ecx
  loc_00497DBD: 8B45C0                mov eax, var_40
  loc_00497DC0: 894208                mov [edx+00000008h], eax
  loc_00497DC3: 8B4DC4                mov ecx, var_3C
  loc_00497DC6: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497DC9: 6A00                  push 00000000h
  loc_00497DCB: 8B5508                mov edx, arg_8
  loc_00497DCE: 8B02                  mov eax, [edx]
  loc_00497DD0: 8B4D08                mov ecx, arg_8
  loc_00497DD3: 51                    push ecx
  loc_00497DD4: FF9068030000          call [eax+00000368h]
  loc_00497DDA: 50                    push eax
  loc_00497DDB: 8D55D0                lea edx, var_30
  loc_00497DDE: 52                    push edx
  loc_00497DDF: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497DE5: 50                    push eax
  loc_00497DE6: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497DEC: 8D4DD0                lea ecx, var_30
  loc_00497DEF: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497DF5: 8D4DB8                lea ecx, var_48
  loc_00497DF8: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497DFE: C745FC24000000        mov var_4, 00000024h
  loc_00497E05: C7458000000000        mov var_80, 00000000h
  loc_00497E0C: C78578FFFFFF02000000  mov var_88, 00000002h
  loc_00497E16: B810000000            mov eax, 00000010h
  loc_00497E1B: E87048F7FF            call 0040C690h ; __vbaChkstk
  loc_00497E20: 8BC4                  mov eax, esp
  loc_00497E22: 8B8D78FFFFFF          mov ecx, var_88
  loc_00497E28: 8908                  mov [eax], ecx
  loc_00497E2A: 8B957CFFFFFF          mov edx, var_84
  loc_00497E30: 895004                mov [eax+00000004h], edx
  loc_00497E33: 8B4D80                mov ecx, var_80
  loc_00497E36: 894808                mov [eax+00000008h], ecx
  loc_00497E39: 8B5584                mov edx, var_7C
  loc_00497E3C: 89500C                mov [eax+0000000Ch], edx
  loc_00497E3F: 680C9E4100            push 00419E0Ch ; "Vl_Bingo"
  loc_00497E44: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497E49: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497E4E: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497E54: 8945C0                mov var_40, eax
  loc_00497E57: C745B808000000        mov var_48, 00000008h
  loc_00497E5E: B810000000            mov eax, 00000010h
  loc_00497E63: E82848F7FF            call 0040C690h ; __vbaChkstk
  loc_00497E68: 8BC4                  mov eax, esp
  loc_00497E6A: 8B4DB8                mov ecx, var_48
  loc_00497E6D: 8908                  mov [eax], ecx
  loc_00497E6F: 8B55BC                mov edx, var_44
  loc_00497E72: 895004                mov [eax+00000004h], edx
  loc_00497E75: 8B4DC0                mov ecx, var_40
  loc_00497E78: 894808                mov [eax+00000008h], ecx
  loc_00497E7B: 8B55C4                mov edx, var_3C
  loc_00497E7E: 89500C                mov [eax+0000000Ch], edx
  loc_00497E81: 6A00                  push 00000000h
  loc_00497E83: 8B4508                mov eax, arg_8
  loc_00497E86: 8B08                  mov ecx, [eax]
  loc_00497E88: 8B5508                mov edx, arg_8
  loc_00497E8B: 52                    push edx
  loc_00497E8C: FF9174030000          call [ecx+00000374h]
  loc_00497E92: 50                    push eax
  loc_00497E93: 8D45D0                lea eax, var_30
  loc_00497E96: 50                    push eax
  loc_00497E97: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497E9D: 50                    push eax
  loc_00497E9E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497EA4: 8D4DD0                lea ecx, var_30
  loc_00497EA7: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497EAD: 8D4DB8                lea ecx, var_48
  loc_00497EB0: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497EB6: C745FC26000000        mov var_4, 00000026h
  loc_00497EBD: C7458028000000        mov var_80, 00000028h
  loc_00497EC4: C78578FFFFFF02000000  mov var_88, 00000002h
  loc_00497ECE: B810000000            mov eax, 00000010h
  loc_00497ED3: E8B847F7FF            call 0040C690h ; __vbaChkstk
  loc_00497ED8: 8BCC                  mov ecx, esp
  loc_00497EDA: 8B9578FFFFFF          mov edx, var_88
  loc_00497EE0: 8911                  mov [ecx], edx
  loc_00497EE2: 8B857CFFFFFF          mov eax, var_84
  loc_00497EE8: 894104                mov [ecx+00000004h], eax
  loc_00497EEB: 8B5580                mov edx, var_80
  loc_00497EEE: 895108                mov [ecx+00000008h], edx
  loc_00497EF1: 8B4584                mov eax, var_7C
  loc_00497EF4: 89410C                mov [ecx+0000000Ch], eax
  loc_00497EF7: 6874D44100            push 0041D474h ; "BolaMaxima"
  loc_00497EFC: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497F01: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497F06: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497F0C: 8945C0                mov var_40, eax
  loc_00497F0F: C745B808000000        mov var_48, 00000008h
  loc_00497F16: B810000000            mov eax, 00000010h
  loc_00497F1B: E87047F7FF            call 0040C690h ; __vbaChkstk
  loc_00497F20: 8BCC                  mov ecx, esp
  loc_00497F22: 8B55B8                mov edx, var_48
  loc_00497F25: 8911                  mov [ecx], edx
  loc_00497F27: 8B45BC                mov eax, var_44
  loc_00497F2A: 894104                mov [ecx+00000004h], eax
  loc_00497F2D: 8B55C0                mov edx, var_40
  loc_00497F30: 895108                mov [ecx+00000008h], edx
  loc_00497F33: 8B45C4                mov eax, var_3C
  loc_00497F36: 89410C                mov [ecx+0000000Ch], eax
  loc_00497F39: 6A00                  push 00000000h
  loc_00497F3B: 8B4D08                mov ecx, arg_8
  loc_00497F3E: 8B11                  mov edx, [ecx]
  loc_00497F40: 8B4508                mov eax, arg_8
  loc_00497F43: 50                    push eax
  loc_00497F44: FF9260030000          call [edx+00000360h]
  loc_00497F4A: 50                    push eax
  loc_00497F4B: 8D4DD0                lea ecx, var_30
  loc_00497F4E: 51                    push ecx
  loc_00497F4F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497F55: 50                    push eax
  loc_00497F56: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00497F5C: 8D4DD0                lea ecx, var_30
  loc_00497F5F: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497F65: 8D4DB8                lea ecx, var_48
  loc_00497F68: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497F6E: C745FC28000000        mov var_4, 00000028h
  loc_00497F75: C7458002000000        mov var_80, 00000002h
  loc_00497F7C: C78578FFFFFF03000000  mov var_88, 00000003h
  loc_00497F86: B810000000            mov eax, 00000010h
  loc_00497F8B: E80047F7FF            call 0040C690h ; __vbaChkstk
  loc_00497F90: 8BD4                  mov edx, esp
  loc_00497F92: 8B8578FFFFFF          mov eax, var_88
  loc_00497F98: 8902                  mov [edx], eax
  loc_00497F9A: 8B8D7CFFFFFF          mov ecx, var_84
  loc_00497FA0: 894A04                mov [edx+00000004h], ecx
  loc_00497FA3: 8B4580                mov eax, var_80
  loc_00497FA6: 894208                mov [edx+00000008h], eax
  loc_00497FA9: 8B4D84                mov ecx, var_7C
  loc_00497FAC: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497FAF: 68D89D4100            push 00419DD8h ; "TipoRodada"
  loc_00497FB4: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00497FB9: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497FBE: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00497FC4: 8945C0                mov var_40, eax
  loc_00497FC7: C745B808000000        mov var_48, 00000008h
  loc_00497FCE: B810000000            mov eax, 00000010h
  loc_00497FD3: E8B846F7FF            call 0040C690h ; __vbaChkstk
  loc_00497FD8: 8BD4                  mov edx, esp
  loc_00497FDA: 8B45B8                mov eax, var_48
  loc_00497FDD: 8902                  mov [edx], eax
  loc_00497FDF: 8B4DBC                mov ecx, var_44
  loc_00497FE2: 894A04                mov [edx+00000004h], ecx
  loc_00497FE5: 8B45C0                mov eax, var_40
  loc_00497FE8: 894208                mov [edx+00000008h], eax
  loc_00497FEB: 8B4DC4                mov ecx, var_3C
  loc_00497FEE: 894A0C                mov [edx+0000000Ch], ecx
  loc_00497FF1: 6A2E                  push 0000002Eh
  loc_00497FF3: 8B5508                mov edx, arg_8
  loc_00497FF6: 8B02                  mov eax, [edx]
  loc_00497FF8: 8B4D08                mov ecx, arg_8
  loc_00497FFB: 51                    push ecx
  loc_00497FFC: FF906C030000          call [eax+0000036Ch]
  loc_00498002: 50                    push eax
  loc_00498003: 8D55D0                lea edx, var_30
  loc_00498006: 52                    push edx
  loc_00498007: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049800D: 50                    push eax
  loc_0049800E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00498014: 8D4DD0                lea ecx, var_30
  loc_00498017: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049801D: 8D4DB8                lea ecx, var_48
  loc_00498020: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00498026: C745FC2A000000        mov var_4, 0000002Ah
  loc_0049802D: C7458002000000        mov var_80, 00000002h
  loc_00498034: C78578FFFFFF02000000  mov var_88, 00000002h
  loc_0049803E: B810000000            mov eax, 00000010h
  loc_00498043: E84846F7FF            call 0040C690h ; __vbaChkstk
  loc_00498048: 8BC4                  mov eax, esp
  loc_0049804A: 8B8D78FFFFFF          mov ecx, var_88
  loc_00498050: 8908                  mov [eax], ecx
  loc_00498052: 8B957CFFFFFF          mov edx, var_84
  loc_00498058: 895004                mov [eax+00000004h], edx
  loc_0049805B: 8B4D80                mov ecx, var_80
  loc_0049805E: 894808                mov [eax+00000008h], ecx
  loc_00498061: 8B5584                mov edx, var_7C
  loc_00498064: 89500C                mov [eax+0000000Ch], edx
  loc_00498067: 68B49E4100            push 00419EB4h ; "TipoSerie"
  loc_0049806C: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00498071: 6890D34100            push 0041D390h ; "BINGO"
  loc_00498076: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_0049807C: 8945C0                mov var_40, eax
  loc_0049807F: C745B808000000        mov var_48, 00000008h
  loc_00498086: B810000000            mov eax, 00000010h
  loc_0049808B: E80046F7FF            call 0040C690h ; __vbaChkstk
  loc_00498090: 8BC4                  mov eax, esp
  loc_00498092: 8B4DB8                mov ecx, var_48
  loc_00498095: 8908                  mov [eax], ecx
  loc_00498097: 8B55BC                mov edx, var_44
  loc_0049809A: 895004                mov [eax+00000004h], edx
  loc_0049809D: 8B4DC0                mov ecx, var_40
  loc_004980A0: 894808                mov [eax+00000008h], ecx
  loc_004980A3: 8B55C4                mov edx, var_3C
  loc_004980A6: 89500C                mov [eax+0000000Ch], edx
  loc_004980A9: 6A2E                  push 0000002Eh
  loc_004980AB: 8B4508                mov eax, arg_8
  loc_004980AE: 8B08                  mov ecx, [eax]
  loc_004980B0: 8B5508                mov edx, arg_8
  loc_004980B3: 52                    push edx
  loc_004980B4: FF9170030000          call [ecx+00000370h]
  loc_004980BA: 50                    push eax
  loc_004980BB: 8D45D0                lea eax, var_30
  loc_004980BE: 50                    push eax
  loc_004980BF: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004980C5: 50                    push eax
  loc_004980C6: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004980CC: 8D4DD0                lea ecx, var_30
  loc_004980CF: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004980D5: 8D4DB8                lea ecx, var_48
  loc_004980D8: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004980DE: C745FC2C000000        mov var_4, 0000002Ch
  loc_004980E5: C745800C000000        mov var_80, 0000000Ch
  loc_004980EC: C78578FFFFFF02000000  mov var_88, 00000002h
  loc_004980F6: B810000000            mov eax, 00000010h
  loc_004980FB: E89045F7FF            call 0040C690h ; __vbaChkstk
  loc_00498100: 8BCC                  mov ecx, esp
  loc_00498102: 8B9578FFFFFF          mov edx, var_88
  loc_00498108: 8911                  mov [ecx], edx
  loc_0049810A: 8B857CFFFFFF          mov eax, var_84
  loc_00498110: 894104                mov [ecx+00000004h], eax
  loc_00498113: 8B5580                mov edx, var_80
  loc_00498116: 895108                mov [ecx+00000008h], edx
  loc_00498119: 8B4584                mov eax, var_7C
  loc_0049811C: 89410C                mov [ecx+0000000Ch], eax
  loc_0049811F: 68909E4100            push 00419E90h ; "Qt_CartJogador"
  loc_00498124: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00498129: 6890D34100            push 0041D390h ; "BINGO"
  loc_0049812E: FF15EC124000          call [004012ECh] ; rtcGetSetting
  loc_00498134: 8945C0                mov var_40, eax
  loc_00498137: C745B808000000        mov var_48, 00000008h
  loc_0049813E: B810000000            mov eax, 00000010h
  loc_00498143: E84845F7FF            call 0040C690h ; __vbaChkstk
  loc_00498148: 8BCC                  mov ecx, esp
  loc_0049814A: 8B55B8                mov edx, var_48
  loc_0049814D: 8911                  mov [ecx], edx
  loc_0049814F: 8B45BC                mov eax, var_44
  loc_00498152: 894104                mov [ecx+00000004h], eax
  loc_00498155: 8B55C0                mov edx, var_40
  loc_00498158: 895108                mov [ecx+00000008h], edx
  loc_0049815B: 8B45C4                mov eax, var_3C
  loc_0049815E: 89410C                mov [ecx+0000000Ch], eax
  loc_00498161: 6A00                  push 00000000h
  loc_00498163: 8B4D08                mov ecx, arg_8
  loc_00498166: 8B11                  mov edx, [ecx]
  loc_00498168: 8B4508                mov eax, arg_8
  loc_0049816B: 50                    push eax
  loc_0049816C: FF9278030000          call [edx+00000378h]
  loc_00498172: 50                    push eax
  loc_00498173: 8D4DD0                lea ecx, var_30
  loc_00498176: 51                    push ecx
  loc_00498177: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049817D: 50                    push eax
  loc_0049817E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00498184: 8D4DD0                lea ecx, var_30
  loc_00498187: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049818D: 8D4DB8                lea ecx, var_48
  loc_00498190: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00498196: C745FC2E000000        mov var_4, 0000002Eh
  loc_0049819D: 8B5508                mov edx, arg_8
  loc_004981A0: 66C7423A0000          mov [edx+0000003Ah], 0000h
  loc_004981A6: C745FC30000000        mov var_4, 00000030h
  loc_004981AD: 8B4508                mov eax, arg_8
  loc_004981B0: 8B08                  mov ecx, [eax]
  loc_004981B2: 8B5508                mov edx, arg_8
  loc_004981B5: 52                    push edx
  loc_004981B6: FF9108030000          call [ecx+00000308h]
  loc_004981BC: 50                    push eax
  loc_004981BD: 8D45D0                lea eax, var_30
  loc_004981C0: 50                    push eax
  loc_004981C1: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004981C7: 898530FFFFFF          mov var_D0, eax
  loc_004981CD: 68588F4100            push 00418F58h
  loc_004981D2: 8B8D30FFFFFF          mov ecx, var_D0
  loc_004981D8: 8B11                  mov edx, [ecx]
  loc_004981DA: 8B8530FFFFFF          mov eax, var_D0
  loc_004981E0: 50                    push eax
  loc_004981E1: FF5254                call [edx+00000054h]
loc_004981E4:   DBE2 fnclex
  loc_004981E6: 89852CFFFFFF          mov var_D4, eax
  loc_004981EC: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004981F3: 7D23                  jge 00498218h
  loc_004981F5: 6A54                  push 00000054h
  loc_004981F7: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004981FC: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00498202: 51                    push ecx
  loc_00498203: 8B952CFFFFFF          mov edx, var_D4
  loc_00498209: 52                    push edx
  loc_0049820A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498210: 8985D8FEFFFF          mov var_128, eax
  loc_00498216: EB0A                  jmp 00498222h
  loc_00498218: C785D8FEFFFF00000000  mov var_128, 00000000h
  loc_00498222: 8D4DD0                lea ecx, var_30
  loc_00498225: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049822B: C745FC32000000        mov var_4, 00000032h
  loc_00498232: C78568FFFFFF00000000  mov var_98, 00000000h
  loc_0049823C: 8D8568FFFFFF          lea eax, var_98
  loc_00498242: 50                    push eax
  loc_00498243: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00498249: DD9D34FFFFFF          fstp real8 ptr var_CC
  loc_0049824F: C78578FFFFFF00000000  mov var_88, 00000000h
  loc_00498259: 8D8D78FFFFFF          lea ecx, var_88
  loc_0049825F: 51                    push ecx
  loc_00498260: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00498266: DD9D3CFFFFFF          fstp real8 ptr var_C4
  loc_0049826C: 8D9534FFFFFF          lea edx, var_CC
  loc_00498272: 52                    push edx
  loc_00498273: 8D853CFFFFFF          lea eax, var_C4
  loc_00498279: 50                    push eax
  loc_0049827A: 8B4D08                mov ecx, arg_8
  loc_0049827D: 8B11                  mov edx, [ecx]
  loc_0049827F: 8B4508                mov eax, arg_8
  loc_00498282: 50                    push eax
  loc_00498283: FF9238070000          call [edx+00000738h]
  loc_00498289: C745FC34000000        mov var_4, 00000034h
  loc_00498290: 8B4D08                mov ecx, arg_8
  loc_00498293: 8B11                  mov edx, [ecx]
  loc_00498295: 8B4508                mov eax, arg_8
  loc_00498298: 50                    push eax
  loc_00498299: FF92FC020000          call [edx+000002FCh]
  loc_0049829F: 50                    push eax
  loc_004982A0: 8D4DD0                lea ecx, var_30
  loc_004982A3: 51                    push ecx
  loc_004982A4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004982AA: 898530FFFFFF          mov var_D0, eax
  loc_004982B0: 68588F4100            push 00418F58h
  loc_004982B5: 8B9530FFFFFF          mov edx, var_D0
  loc_004982BB: 8B02                  mov eax, [edx]
  loc_004982BD: 8B8D30FFFFFF          mov ecx, var_D0
  loc_004982C3: 51                    push ecx
  loc_004982C4: FF5054                call [eax+00000054h]
loc_004982C7:   DBE2 fnclex
  loc_004982C9: 89852CFFFFFF          mov var_D4, eax
  loc_004982CF: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004982D6: 7D23                  jge 004982FBh
  loc_004982D8: 6A54                  push 00000054h
  loc_004982DA: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004982DF: 8B9530FFFFFF          mov edx, var_D0
  loc_004982E5: 52                    push edx
  loc_004982E6: 8B852CFFFFFF          mov eax, var_D4
  loc_004982EC: 50                    push eax
  loc_004982ED: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004982F3: 8985D4FEFFFF          mov var_12C, eax
  loc_004982F9: EB0A                  jmp 00498305h
  loc_004982FB: C785D4FEFFFF00000000  mov var_12C, 00000000h
  loc_00498305: 8D4DD0                lea ecx, var_30
  loc_00498308: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049830E: C745FC36000000        mov var_4, 00000036h
  loc_00498315: 68E0C34100            push 0041C3E0h
  loc_0049831A: FF15EC114000          call [004011ECh] ; __vbaNew
  loc_00498320: 50                    push eax
  loc_00498321: 8D4DD0                lea ecx, var_30
  loc_00498324: 51                    push ecx
  loc_00498325: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049832B: 50                    push eax
  loc_0049832C: 8B5508                mov edx, arg_8
  loc_0049832F: 83C23C                add edx, 0000003Ch
  loc_00498332: 52                    push edx
  loc_00498333: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_00498339: 8D4DD0                lea ecx, var_30
  loc_0049833C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00498342: C745FC38000000        mov var_4, 00000038h
  loc_00498349: 8B4508                mov eax, arg_8
  loc_0049834C: 8B483C                mov ecx, [eax+0000003Ch]
  loc_0049834F: 51                    push ecx
  loc_00498350: 8D9520FFFFFF          lea edx, var_E0
  loc_00498356: 52                    push edx
  loc_00498357: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0049835D: C745FC3A000000        mov var_4, 0000003Ah
  loc_00498364: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_0049836B: 751C                  jnz 00498389h
  loc_0049836D: 68A8C04D00            push 004DC0A8h
  loc_00498372: 6854964100            push 00419654h
  loc_00498377: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0049837D: C785D0FEFFFFA8C04D00  mov var_130, 004DC0A8h
  loc_00498387: EB0A                  jmp 00498393h
  loc_00498389: C785D0FEFFFFA8C04D00  mov var_130, 004DC0A8h
  loc_00498393: 8B85D0FEFFFF          mov eax, var_130
  loc_00498399: 8B08                  mov ecx, [eax]
  loc_0049839B: 894D80                mov var_80, ecx
  loc_0049839E: C78578FFFFFF09000000  mov var_88, 00000009h
  loc_004983A8: B810000000            mov eax, 00000010h
  loc_004983AD: E8DE42F7FF            call 0040C690h ; __vbaChkstk
  loc_004983B2: 8BD4                  mov edx, esp
  loc_004983B4: 8B8578FFFFFF          mov eax, var_88
  loc_004983BA: 8902                  mov [edx], eax
  loc_004983BC: 8B8D7CFFFFFF          mov ecx, var_84
  loc_004983C2: 894A04                mov [edx+00000004h], ecx
  loc_004983C5: 8B4580                mov eax, var_80
  loc_004983C8: 894208                mov [edx+00000008h], eax
  loc_004983CB: 8B4D84                mov ecx, var_7C
  loc_004983CE: 894A0C                mov [edx+0000000Ch], ecx
  loc_004983D1: 8B9520FFFFFF          mov edx, var_E0
  loc_004983D7: 8B02                  mov eax, [edx]
  loc_004983D9: 8B8D20FFFFFF          mov ecx, var_E0
  loc_004983DF: 51                    push ecx
  loc_004983E0: FF5028                call [eax+00000028h]
loc_004983E3:   DBE2 fnclex
  loc_004983E5: 898530FFFFFF          mov var_D0, eax
  loc_004983EB: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004983F2: 7D23                  jge 00498417h
  loc_004983F4: 6A28                  push 00000028h
  loc_004983F6: 68F0C34100            push 0041C3F0h
  loc_004983FB: 8B9520FFFFFF          mov edx, var_E0
  loc_00498401: 52                    push edx
  loc_00498402: 8B8530FFFFFF          mov eax, var_D0
  loc_00498408: 50                    push eax
  loc_00498409: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049840F: 8985CCFEFFFF          mov var_134, eax
  loc_00498415: EB0A                  jmp 00498421h
  loc_00498417: C785CCFEFFFF00000000  mov var_134, 00000000h
  loc_00498421: C745FC3C000000        mov var_4, 0000003Ch
  loc_00498428: 6A01                  push 00000001h
  loc_0049842A: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498430: 8B11                  mov edx, [ecx]
  loc_00498432: 8B8520FFFFFF          mov eax, var_E0
  loc_00498438: 50                    push eax
  loc_00498439: FF5250                call [edx+00000050h]
loc_0049843C:   DBE2 fnclex
  loc_0049843E: 898530FFFFFF          mov var_D0, eax
  loc_00498444: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_0049844B: 7D23                  jge 00498470h
  loc_0049844D: 6A50                  push 00000050h
  loc_0049844F: 68F0C34100            push 0041C3F0h
  loc_00498454: 8B8D20FFFFFF          mov ecx, var_E0
  loc_0049845A: 51                    push ecx
  loc_0049845B: 8B9530FFFFFF          mov edx, var_D0
  loc_00498461: 52                    push edx
  loc_00498462: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498468: 8985C8FEFFFF          mov var_138, eax
  loc_0049846E: EB0A                  jmp 0049847Ah
  loc_00498470: C785C8FEFFFF00000000  mov var_138, 00000000h
  loc_0049847A: C745FC3E000000        mov var_4, 0000003Eh
  loc_00498481: 689CD44100            push 0041D49Ch ; "INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie, "
  loc_00498486: 680CD54100            push 0041D50Ch ; "Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, "
  loc_0049848B: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00498491: 8BD0                  mov edx, eax
  loc_00498493: 8D4DDC                lea ecx, var_24
  loc_00498496: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049849C: 50                    push eax
  loc_0049849D: 6890D54100            push 0041D590h ; "TipoRodada, Fl_habilitarPreVenda, Situacao) "
  loc_004984A2: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004984A8: 8BD0                  mov edx, eax
  loc_004984AA: 8D4DD8                lea ecx, var_28
  loc_004984AD: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004984B3: 50                    push eax
  loc_004984B4: 68F0D54100            push 0041D5F0h
  loc_004984B9: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004984BF: 8BD0                  mov edx, eax
  loc_004984C1: 8D4DD4                lea ecx, var_2C
  loc_004984C4: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004984CA: 50                    push eax
  loc_004984CB: 8B8520FFFFFF          mov eax, var_E0
  loc_004984D1: 8B08                  mov ecx, [eax]
  loc_004984D3: 8B9520FFFFFF          mov edx, var_E0
  loc_004984D9: 52                    push edx
  loc_004984DA: FF5130                call [ecx+00000030h]
loc_004984DD:   DBE2 fnclex
  loc_004984DF: 898530FFFFFF          mov var_D0, eax
  loc_004984E5: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004984EC: 7D23                  jge 00498511h
  loc_004984EE: 6A30                  push 00000030h
  loc_004984F0: 68F0C34100            push 0041C3F0h
  loc_004984F5: 8B8520FFFFFF          mov eax, var_E0
  loc_004984FB: 50                    push eax
  loc_004984FC: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00498502: 51                    push ecx
  loc_00498503: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498509: 8985C4FEFFFF          mov var_13C, eax
  loc_0049850F: EB0A                  jmp 0049851Bh
  loc_00498511: C785C4FEFFFF00000000  mov var_13C, 00000000h
  loc_0049851B: 8D55D4                lea edx, var_2C
  loc_0049851E: 52                    push edx
  loc_0049851F: 8D45D8                lea eax, var_28
  loc_00498522: 50                    push eax
  loc_00498523: 8D4DDC                lea ecx, var_24
  loc_00498526: 51                    push ecx
  loc_00498527: 6A03                  push 00000003h
  loc_00498529: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049852F: 83C410                add esp, 00000010h
  loc_00498532: C745FC40000000        mov var_4, 00000040h
  loc_00498539: 8D55CC                lea edx, var_34
  loc_0049853C: 52                    push edx
  loc_0049853D: 8B8520FFFFFF          mov eax, var_E0
  loc_00498543: 8B08                  mov ecx, [eax]
  loc_00498545: 8B9520FFFFFF          mov edx, var_E0
  loc_0049854B: 52                    push edx
  loc_0049854C: FF514C                call [ecx+0000004Ch]
loc_0049854F:   DBE2 fnclex
  loc_00498551: 89852CFFFFFF          mov var_D4, eax
  loc_00498557: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0049855E: 7D23                  jge 00498583h
  loc_00498560: 6A4C                  push 0000004Ch
  loc_00498562: 68F0C34100            push 0041C3F0h
  loc_00498567: 8B8520FFFFFF          mov eax, var_E0
  loc_0049856D: 50                    push eax
  loc_0049856E: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00498574: 51                    push ecx
  loc_00498575: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049857B: 8985C0FEFFFF          mov var_140, eax
  loc_00498581: EB0A                  jmp 0049858Dh
  loc_00498583: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_0049858D: 8B55CC                mov edx, var_34
  loc_00498590: 899528FFFFFF          mov var_D8, edx
  loc_00498596: C7458004000280        mov var_80, 80020004h
  loc_0049859D: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_004985A7: 8D45D0                lea eax, var_30
  loc_004985AA: 50                    push eax
  loc_004985AB: B810000000            mov eax, 00000010h
  loc_004985B0: E8DB40F7FF            call 0040C690h ; __vbaChkstk
  loc_004985B5: 8BCC                  mov ecx, esp
  loc_004985B7: 8B9578FFFFFF          mov edx, var_88
  loc_004985BD: 8911                  mov [ecx], edx
  loc_004985BF: 8B857CFFFFFF          mov eax, var_84
  loc_004985C5: 894104                mov [ecx+00000004h], eax
  loc_004985C8: 8B5580                mov edx, var_80
  loc_004985CB: 895108                mov [ecx+00000008h], edx
  loc_004985CE: 8B4584                mov eax, var_7C
  loc_004985D1: 89410C                mov [ecx+0000000Ch], eax
  loc_004985D4: 6A00                  push 00000000h
  loc_004985D6: 6A01                  push 00000001h
  loc_004985D8: 6A07                  push 00000007h
  loc_004985DA: 6864C84100            push 0041C864h ; "Data"
  loc_004985DF: 8B8D20FFFFFF          mov ecx, var_E0
  loc_004985E5: 8B11                  mov edx, [ecx]
  loc_004985E7: 8B8520FFFFFF          mov eax, var_E0
  loc_004985ED: 50                    push eax
  loc_004985EE: FF5248                call [edx+00000048h]
loc_004985F1:   DBE2 fnclex
  loc_004985F3: 898530FFFFFF          mov var_D0, eax
  loc_004985F9: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498600: 7D23                  jge 00498625h
  loc_00498602: 6A48                  push 00000048h
  loc_00498604: 68F0C34100            push 0041C3F0h
  loc_00498609: 8B8D20FFFFFF          mov ecx, var_E0
  loc_0049860F: 51                    push ecx
  loc_00498610: 8B9530FFFFFF          mov edx, var_D0
  loc_00498616: 52                    push edx
  loc_00498617: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049861D: 8985BCFEFFFF          mov var_144, eax
  loc_00498623: EB0A                  jmp 0049862Fh
  loc_00498625: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_0049862F: 8B45D0                mov eax, var_30
  loc_00498632: 898504FFFFFF          mov var_FC, eax
  loc_00498638: C745D000000000        mov var_30, 00000000h
  loc_0049863F: 8B8D04FFFFFF          mov ecx, var_FC
  loc_00498645: 51                    push ecx
  loc_00498646: 8D55C8                lea edx, var_38
  loc_00498649: 52                    push edx
  loc_0049864A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00498650: 50                    push eax
  loc_00498651: 8B8528FFFFFF          mov eax, var_D8
  loc_00498657: 8B08                  mov ecx, [eax]
  loc_00498659: 8B9528FFFFFF          mov edx, var_D8
  loc_0049865F: 52                    push edx
  loc_00498660: FF5128                call [ecx+00000028h]
loc_00498663:   DBE2 fnclex
  loc_00498665: 898524FFFFFF          mov var_DC, eax
  loc_0049866B: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00498672: 7D23                  jge 00498697h
  loc_00498674: 6A28                  push 00000028h
  loc_00498676: 6810C54100            push 0041C510h
  loc_0049867B: 8B8528FFFFFF          mov eax, var_D8
  loc_00498681: 50                    push eax
  loc_00498682: 8B8D24FFFFFF          mov ecx, var_DC
  loc_00498688: 51                    push ecx
  loc_00498689: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049868F: 8985B8FEFFFF          mov var_148, eax
  loc_00498695: EB0A                  jmp 004986A1h
  loc_00498697: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_004986A1: 8D55CC                lea edx, var_34
  loc_004986A4: 52                    push edx
  loc_004986A5: 8D45C8                lea eax, var_38
  loc_004986A8: 50                    push eax
  loc_004986A9: 6A02                  push 00000002h
  loc_004986AB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004986B1: 83C40C                add esp, 0000000Ch
  loc_004986B4: C745FC42000000        mov var_4, 00000042h
  loc_004986BB: 8D4DCC                lea ecx, var_34
  loc_004986BE: 51                    push ecx
  loc_004986BF: 8B9520FFFFFF          mov edx, var_E0
  loc_004986C5: 8B02                  mov eax, [edx]
  loc_004986C7: 8B8D20FFFFFF          mov ecx, var_E0
  loc_004986CD: 51                    push ecx
  loc_004986CE: FF504C                call [eax+0000004Ch]
loc_004986D1:   DBE2 fnclex
  loc_004986D3: 89852CFFFFFF          mov var_D4, eax
  loc_004986D9: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004986E0: 7D23                  jge 00498705h
  loc_004986E2: 6A4C                  push 0000004Ch
  loc_004986E4: 68F0C34100            push 0041C3F0h
  loc_004986E9: 8B9520FFFFFF          mov edx, var_E0
  loc_004986EF: 52                    push edx
  loc_004986F0: 8B852CFFFFFF          mov eax, var_D4
  loc_004986F6: 50                    push eax
  loc_004986F7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004986FD: 8985B4FEFFFF          mov var_14C, eax
  loc_00498703: EB0A                  jmp 0049870Fh
  loc_00498705: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_0049870F: 8B4DCC                mov ecx, var_34
  loc_00498712: 898D28FFFFFF          mov var_D8, ecx
  loc_00498718: C7458004000280        mov var_80, 80020004h
  loc_0049871F: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00498729: 8D55D0                lea edx, var_30
  loc_0049872C: 52                    push edx
  loc_0049872D: B810000000            mov eax, 00000010h
  loc_00498732: E8593FF7FF            call 0040C690h ; __vbaChkstk
  loc_00498737: 8BC4                  mov eax, esp
  loc_00498739: 8B8D78FFFFFF          mov ecx, var_88
  loc_0049873F: 8908                  mov [eax], ecx
  loc_00498741: 8B957CFFFFFF          mov edx, var_84
  loc_00498747: 895004                mov [eax+00000004h], edx
  loc_0049874A: 8B4D80                mov ecx, var_80
  loc_0049874D: 894808                mov [eax+00000008h], ecx
  loc_00498750: 8B5584                mov edx, var_7C
  loc_00498753: 89500C                mov [eax+0000000Ch], edx
  loc_00498756: 6A00                  push 00000000h
  loc_00498758: 6A01                  push 00000001h
  loc_0049875A: 6A06                  push 00000006h
  loc_0049875C: 68849D4100            push 00419D84h ; "Vl_Cartela"
  loc_00498761: 8B8520FFFFFF          mov eax, var_E0
  loc_00498767: 8B08                  mov ecx, [eax]
  loc_00498769: 8B9520FFFFFF          mov edx, var_E0
  loc_0049876F: 52                    push edx
  loc_00498770: FF5148                call [ecx+00000048h]
loc_00498773:   DBE2 fnclex
  loc_00498775: 898530FFFFFF          mov var_D0, eax
  loc_0049877B: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498782: 7D23                  jge 004987A7h
  loc_00498784: 6A48                  push 00000048h
  loc_00498786: 68F0C34100            push 0041C3F0h
  loc_0049878B: 8B8520FFFFFF          mov eax, var_E0
  loc_00498791: 50                    push eax
  loc_00498792: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00498798: 51                    push ecx
  loc_00498799: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049879F: 8985B0FEFFFF          mov var_150, eax
  loc_004987A5: EB0A                  jmp 004987B1h
  loc_004987A7: C785B0FEFFFF00000000  mov var_150, 00000000h
  loc_004987B1: 8B55D0                mov edx, var_30
  loc_004987B4: 899500FFFFFF          mov var_100, edx
  loc_004987BA: C745D000000000        mov var_30, 00000000h
  loc_004987C1: 8B8500FFFFFF          mov eax, var_100
  loc_004987C7: 50                    push eax
  loc_004987C8: 8D4DC8                lea ecx, var_38
  loc_004987CB: 51                    push ecx
  loc_004987CC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004987D2: 50                    push eax
  loc_004987D3: 8B9528FFFFFF          mov edx, var_D8
  loc_004987D9: 8B02                  mov eax, [edx]
  loc_004987DB: 8B8D28FFFFFF          mov ecx, var_D8
  loc_004987E1: 51                    push ecx
  loc_004987E2: FF5028                call [eax+00000028h]
loc_004987E5:   DBE2 fnclex
  loc_004987E7: 898524FFFFFF          mov var_DC, eax
  loc_004987ED: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_004987F4: 7D23                  jge 00498819h
  loc_004987F6: 6A28                  push 00000028h
  loc_004987F8: 6810C54100            push 0041C510h
  loc_004987FD: 8B9528FFFFFF          mov edx, var_D8
  loc_00498803: 52                    push edx
  loc_00498804: 8B8524FFFFFF          mov eax, var_DC
  loc_0049880A: 50                    push eax
  loc_0049880B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498811: 8985ACFEFFFF          mov var_154, eax
  loc_00498817: EB0A                  jmp 00498823h
  loc_00498819: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_00498823: 8D4DCC                lea ecx, var_34
  loc_00498826: 51                    push ecx
  loc_00498827: 8D55C8                lea edx, var_38
  loc_0049882A: 52                    push edx
  loc_0049882B: 6A02                  push 00000002h
  loc_0049882D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00498833: 83C40C                add esp, 0000000Ch
  loc_00498836: C745FC44000000        mov var_4, 00000044h
  loc_0049883D: 8D45CC                lea eax, var_34
  loc_00498840: 50                    push eax
  loc_00498841: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498847: 8B11                  mov edx, [ecx]
  loc_00498849: 8B8520FFFFFF          mov eax, var_E0
  loc_0049884F: 50                    push eax
  loc_00498850: FF524C                call [edx+0000004Ch]
loc_00498853:   DBE2 fnclex
  loc_00498855: 89852CFFFFFF          mov var_D4, eax
  loc_0049885B: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_00498862: 7D23                  jge 00498887h
  loc_00498864: 6A4C                  push 0000004Ch
  loc_00498866: 68F0C34100            push 0041C3F0h
  loc_0049886B: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498871: 51                    push ecx
  loc_00498872: 8B952CFFFFFF          mov edx, var_D4
  loc_00498878: 52                    push edx
  loc_00498879: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049887F: 8985A8FEFFFF          mov var_158, eax
  loc_00498885: EB0A                  jmp 00498891h
  loc_00498887: C785A8FEFFFF00000000  mov var_158, 00000000h
  loc_00498891: 8B45CC                mov eax, var_34
  loc_00498894: 898528FFFFFF          mov var_D8, eax
  loc_0049889A: C7458004000280        mov var_80, 80020004h
  loc_004988A1: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_004988AB: 8D4DD0                lea ecx, var_30
  loc_004988AE: 51                    push ecx
  loc_004988AF: B810000000            mov eax, 00000010h
  loc_004988B4: E8D73DF7FF            call 0040C690h ; __vbaChkstk
  loc_004988B9: 8BD4                  mov edx, esp
  loc_004988BB: 8B8578FFFFFF          mov eax, var_88
  loc_004988C1: 8902                  mov [edx], eax
  loc_004988C3: 8B8D7CFFFFFF          mov ecx, var_84
  loc_004988C9: 894A04                mov [edx+00000004h], ecx
  loc_004988CC: 8B4580                mov eax, var_80
  loc_004988CF: 894208                mov [edx+00000008h], eax
  loc_004988D2: 8B4D84                mov ecx, var_7C
  loc_004988D5: 894A0C                mov [edx+0000000Ch], ecx
  loc_004988D8: 6A00                  push 00000000h
  loc_004988DA: 6A01                  push 00000001h
  loc_004988DC: 6A06                  push 00000006h
  loc_004988DE: 68C09D4100            push 00419DC0h ; "Vl_Serie"
  loc_004988E3: 8B9520FFFFFF          mov edx, var_E0
  loc_004988E9: 8B02                  mov eax, [edx]
  loc_004988EB: 8B8D20FFFFFF          mov ecx, var_E0
  loc_004988F1: 51                    push ecx
  loc_004988F2: FF5048                call [eax+00000048h]
loc_004988F5:   DBE2 fnclex
  loc_004988F7: 898530FFFFFF          mov var_D0, eax
  loc_004988FD: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498904: 7D23                  jge 00498929h
  loc_00498906: 6A48                  push 00000048h
  loc_00498908: 68F0C34100            push 0041C3F0h
  loc_0049890D: 8B9520FFFFFF          mov edx, var_E0
  loc_00498913: 52                    push edx
  loc_00498914: 8B8530FFFFFF          mov eax, var_D0
  loc_0049891A: 50                    push eax
  loc_0049891B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498921: 8985A4FEFFFF          mov var_15C, eax
  loc_00498927: EB0A                  jmp 00498933h
  loc_00498929: C785A4FEFFFF00000000  mov var_15C, 00000000h
  loc_00498933: 8B4DD0                mov ecx, var_30
  loc_00498936: 898DFCFEFFFF          mov var_104, ecx
  loc_0049893C: C745D000000000        mov var_30, 00000000h
  loc_00498943: 8B95FCFEFFFF          mov edx, var_104
  loc_00498949: 52                    push edx
  loc_0049894A: 8D45C8                lea eax, var_38
  loc_0049894D: 50                    push eax
  loc_0049894E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00498954: 50                    push eax
  loc_00498955: 8B8D28FFFFFF          mov ecx, var_D8
  loc_0049895B: 8B11                  mov edx, [ecx]
  loc_0049895D: 8B8528FFFFFF          mov eax, var_D8
  loc_00498963: 50                    push eax
  loc_00498964: FF5228                call [edx+00000028h]
loc_00498967:   DBE2 fnclex
  loc_00498969: 898524FFFFFF          mov var_DC, eax
  loc_0049896F: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00498976: 7D23                  jge 0049899Bh
  loc_00498978: 6A28                  push 00000028h
  loc_0049897A: 6810C54100            push 0041C510h
  loc_0049897F: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00498985: 51                    push ecx
  loc_00498986: 8B9524FFFFFF          mov edx, var_DC
  loc_0049898C: 52                    push edx
  loc_0049898D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498993: 8985A0FEFFFF          mov var_160, eax
  loc_00498999: EB0A                  jmp 004989A5h
  loc_0049899B: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_004989A5: 8D45CC                lea eax, var_34
  loc_004989A8: 50                    push eax
  loc_004989A9: 8D4DC8                lea ecx, var_38
  loc_004989AC: 51                    push ecx
  loc_004989AD: 6A02                  push 00000002h
  loc_004989AF: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004989B5: 83C40C                add esp, 0000000Ch
  loc_004989B8: C745FC46000000        mov var_4, 00000046h
  loc_004989BF: 8D55CC                lea edx, var_34
  loc_004989C2: 52                    push edx
  loc_004989C3: 8B8520FFFFFF          mov eax, var_E0
  loc_004989C9: 8B08                  mov ecx, [eax]
  loc_004989CB: 8B9520FFFFFF          mov edx, var_E0
  loc_004989D1: 52                    push edx
  loc_004989D2: FF514C                call [ecx+0000004Ch]
loc_004989D5:   DBE2 fnclex
  loc_004989D7: 89852CFFFFFF          mov var_D4, eax
  loc_004989DD: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004989E4: 7D23                  jge 00498A09h
  loc_004989E6: 6A4C                  push 0000004Ch
  loc_004989E8: 68F0C34100            push 0041C3F0h
  loc_004989ED: 8B8520FFFFFF          mov eax, var_E0
  loc_004989F3: 50                    push eax
  loc_004989F4: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_004989FA: 51                    push ecx
  loc_004989FB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498A01: 89859CFEFFFF          mov var_164, eax
  loc_00498A07: EB0A                  jmp 00498A13h
  loc_00498A09: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_00498A13: 8B55CC                mov edx, var_34
  loc_00498A16: 899528FFFFFF          mov var_D8, edx
  loc_00498A1C: C7458004000280        mov var_80, 80020004h
  loc_00498A23: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00498A2D: 8D45D0                lea eax, var_30
  loc_00498A30: 50                    push eax
  loc_00498A31: B810000000            mov eax, 00000010h
  loc_00498A36: E8553CF7FF            call 0040C690h ; __vbaChkstk
  loc_00498A3B: 8BCC                  mov ecx, esp
  loc_00498A3D: 8B9578FFFFFF          mov edx, var_88
  loc_00498A43: 8911                  mov [ecx], edx
  loc_00498A45: 8B857CFFFFFF          mov eax, var_84
  loc_00498A4B: 894104                mov [ecx+00000004h], eax
  loc_00498A4E: 8B5580                mov edx, var_80
  loc_00498A51: 895108                mov [ecx+00000008h], edx
  loc_00498A54: 8B4584                mov eax, var_7C
  loc_00498A57: 89410C                mov [ecx+0000000Ch], eax
  loc_00498A5A: 6A00                  push 00000000h
  loc_00498A5C: 6A01                  push 00000001h
  loc_00498A5E: 6A06                  push 00000006h
  loc_00498A60: 68F49D4100            push 00419DF4h ; "Vl_Linha"
  loc_00498A65: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498A6B: 8B11                  mov edx, [ecx]
  loc_00498A6D: 8B8520FFFFFF          mov eax, var_E0
  loc_00498A73: 50                    push eax
  loc_00498A74: FF5248                call [edx+00000048h]
loc_00498A77:   DBE2 fnclex
  loc_00498A79: 898530FFFFFF          mov var_D0, eax
  loc_00498A7F: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498A86: 7D23                  jge 00498AABh
  loc_00498A88: 6A48                  push 00000048h
  loc_00498A8A: 68F0C34100            push 0041C3F0h
  loc_00498A8F: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498A95: 51                    push ecx
  loc_00498A96: 8B9530FFFFFF          mov edx, var_D0
  loc_00498A9C: 52                    push edx
  loc_00498A9D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498AA3: 898598FEFFFF          mov var_168, eax
  loc_00498AA9: EB0A                  jmp 00498AB5h
  loc_00498AAB: C78598FEFFFF00000000  mov var_168, 00000000h
  loc_00498AB5: 8B45D0                mov eax, var_30
  loc_00498AB8: 8985F8FEFFFF          mov var_108, eax
  loc_00498ABE: C745D000000000        mov var_30, 00000000h
  loc_00498AC5: 8B8DF8FEFFFF          mov ecx, var_108
  loc_00498ACB: 51                    push ecx
  loc_00498ACC: 8D55C8                lea edx, var_38
  loc_00498ACF: 52                    push edx
  loc_00498AD0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00498AD6: 50                    push eax
  loc_00498AD7: 8B8528FFFFFF          mov eax, var_D8
  loc_00498ADD: 8B08                  mov ecx, [eax]
  loc_00498ADF: 8B9528FFFFFF          mov edx, var_D8
  loc_00498AE5: 52                    push edx
  loc_00498AE6: FF5128                call [ecx+00000028h]
loc_00498AE9:   DBE2 fnclex
  loc_00498AEB: 898524FFFFFF          mov var_DC, eax
  loc_00498AF1: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00498AF8: 7D23                  jge 00498B1Dh
  loc_00498AFA: 6A28                  push 00000028h
  loc_00498AFC: 6810C54100            push 0041C510h
  loc_00498B01: 8B8528FFFFFF          mov eax, var_D8
  loc_00498B07: 50                    push eax
  loc_00498B08: 8B8D24FFFFFF          mov ecx, var_DC
  loc_00498B0E: 51                    push ecx
  loc_00498B0F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498B15: 898594FEFFFF          mov var_16C, eax
  loc_00498B1B: EB0A                  jmp 00498B27h
  loc_00498B1D: C78594FEFFFF00000000  mov var_16C, 00000000h
  loc_00498B27: 8D55CC                lea edx, var_34
  loc_00498B2A: 52                    push edx
  loc_00498B2B: 8D45C8                lea eax, var_38
  loc_00498B2E: 50                    push eax
  loc_00498B2F: 6A02                  push 00000002h
  loc_00498B31: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00498B37: 83C40C                add esp, 0000000Ch
  loc_00498B3A: C745FC48000000        mov var_4, 00000048h
  loc_00498B41: 8D4DCC                lea ecx, var_34
  loc_00498B44: 51                    push ecx
  loc_00498B45: 8B9520FFFFFF          mov edx, var_E0
  loc_00498B4B: 8B02                  mov eax, [edx]
  loc_00498B4D: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498B53: 51                    push ecx
  loc_00498B54: FF504C                call [eax+0000004Ch]
loc_00498B57:   DBE2 fnclex
  loc_00498B59: 89852CFFFFFF          mov var_D4, eax
  loc_00498B5F: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_00498B66: 7D23                  jge 00498B8Bh
  loc_00498B68: 6A4C                  push 0000004Ch
  loc_00498B6A: 68F0C34100            push 0041C3F0h
  loc_00498B6F: 8B9520FFFFFF          mov edx, var_E0
  loc_00498B75: 52                    push edx
  loc_00498B76: 8B852CFFFFFF          mov eax, var_D4
  loc_00498B7C: 50                    push eax
  loc_00498B7D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498B83: 898590FEFFFF          mov var_170, eax
  loc_00498B89: EB0A                  jmp 00498B95h
  loc_00498B8B: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_00498B95: 8B4DCC                mov ecx, var_34
  loc_00498B98: 898D28FFFFFF          mov var_D8, ecx
  loc_00498B9E: C7458004000280        mov var_80, 80020004h
  loc_00498BA5: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00498BAF: 8D55D0                lea edx, var_30
  loc_00498BB2: 52                    push edx
  loc_00498BB3: B810000000            mov eax, 00000010h
  loc_00498BB8: E8D33AF7FF            call 0040C690h ; __vbaChkstk
  loc_00498BBD: 8BC4                  mov eax, esp
  loc_00498BBF: 8B8D78FFFFFF          mov ecx, var_88
  loc_00498BC5: 8908                  mov [eax], ecx
  loc_00498BC7: 8B957CFFFFFF          mov edx, var_84
  loc_00498BCD: 895004                mov [eax+00000004h], edx
  loc_00498BD0: 8B4D80                mov ecx, var_80
  loc_00498BD3: 894808                mov [eax+00000008h], ecx
  loc_00498BD6: 8B5584                mov edx, var_7C
  loc_00498BD9: 89500C                mov [eax+0000000Ch], edx
  loc_00498BDC: 6A00                  push 00000000h
  loc_00498BDE: 6A01                  push 00000001h
  loc_00498BE0: 6A06                  push 00000006h
  loc_00498BE2: 680C9E4100            push 00419E0Ch ; "Vl_Bingo"
  loc_00498BE7: 8B8520FFFFFF          mov eax, var_E0
  loc_00498BED: 8B08                  mov ecx, [eax]
  loc_00498BEF: 8B9520FFFFFF          mov edx, var_E0
  loc_00498BF5: 52                    push edx
  loc_00498BF6: FF5148                call [ecx+00000048h]
loc_00498BF9:   DBE2 fnclex
  loc_00498BFB: 898530FFFFFF          mov var_D0, eax
  loc_00498C01: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498C08: 7D23                  jge 00498C2Dh
  loc_00498C0A: 6A48                  push 00000048h
  loc_00498C0C: 68F0C34100            push 0041C3F0h
  loc_00498C11: 8B8520FFFFFF          mov eax, var_E0
  loc_00498C17: 50                    push eax
  loc_00498C18: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00498C1E: 51                    push ecx
  loc_00498C1F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498C25: 89858CFEFFFF          mov var_174, eax
  loc_00498C2B: EB0A                  jmp 00498C37h
  loc_00498C2D: C7858CFEFFFF00000000  mov var_174, 00000000h
  loc_00498C37: 8B55D0                mov edx, var_30
  loc_00498C3A: 8995F4FEFFFF          mov var_10C, edx
  loc_00498C40: C745D000000000        mov var_30, 00000000h
  loc_00498C47: 8B85F4FEFFFF          mov eax, var_10C
  loc_00498C4D: 50                    push eax
  loc_00498C4E: 8D4DC8                lea ecx, var_38
  loc_00498C51: 51                    push ecx
  loc_00498C52: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00498C58: 50                    push eax
  loc_00498C59: 8B9528FFFFFF          mov edx, var_D8
  loc_00498C5F: 8B02                  mov eax, [edx]
  loc_00498C61: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00498C67: 51                    push ecx
  loc_00498C68: FF5028                call [eax+00000028h]
loc_00498C6B:   DBE2 fnclex
  loc_00498C6D: 898524FFFFFF          mov var_DC, eax
  loc_00498C73: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00498C7A: 7D23                  jge 00498C9Fh
  loc_00498C7C: 6A28                  push 00000028h
  loc_00498C7E: 6810C54100            push 0041C510h
  loc_00498C83: 8B9528FFFFFF          mov edx, var_D8
  loc_00498C89: 52                    push edx
  loc_00498C8A: 8B8524FFFFFF          mov eax, var_DC
  loc_00498C90: 50                    push eax
  loc_00498C91: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498C97: 898588FEFFFF          mov var_178, eax
  loc_00498C9D: EB0A                  jmp 00498CA9h
  loc_00498C9F: C78588FEFFFF00000000  mov var_178, 00000000h
  loc_00498CA9: 8D4DCC                lea ecx, var_34
  loc_00498CAC: 51                    push ecx
  loc_00498CAD: 8D55C8                lea edx, var_38
  loc_00498CB0: 52                    push edx
  loc_00498CB1: 6A02                  push 00000002h
  loc_00498CB3: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00498CB9: 83C40C                add esp, 0000000Ch
  loc_00498CBC: C745FC4A000000        mov var_4, 0000004Ah
  loc_00498CC3: 8D45CC                lea eax, var_34
  loc_00498CC6: 50                    push eax
  loc_00498CC7: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498CCD: 8B11                  mov edx, [ecx]
  loc_00498CCF: 8B8520FFFFFF          mov eax, var_E0
  loc_00498CD5: 50                    push eax
  loc_00498CD6: FF524C                call [edx+0000004Ch]
loc_00498CD9:   DBE2 fnclex
  loc_00498CDB: 89852CFFFFFF          mov var_D4, eax
  loc_00498CE1: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_00498CE8: 7D23                  jge 00498D0Dh
  loc_00498CEA: 6A4C                  push 0000004Ch
  loc_00498CEC: 68F0C34100            push 0041C3F0h
  loc_00498CF1: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498CF7: 51                    push ecx
  loc_00498CF8: 8B952CFFFFFF          mov edx, var_D4
  loc_00498CFE: 52                    push edx
  loc_00498CFF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498D05: 898584FEFFFF          mov var_17C, eax
  loc_00498D0B: EB0A                  jmp 00498D17h
  loc_00498D0D: C78584FEFFFF00000000  mov var_17C, 00000000h
  loc_00498D17: 8B45CC                mov eax, var_34
  loc_00498D1A: 898528FFFFFF          mov var_D8, eax
  loc_00498D20: C7458004000280        mov var_80, 80020004h
  loc_00498D27: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00498D31: 8D4DD0                lea ecx, var_30
  loc_00498D34: 51                    push ecx
  loc_00498D35: B810000000            mov eax, 00000010h
  loc_00498D3A: E85139F7FF            call 0040C690h ; __vbaChkstk
  loc_00498D3F: 8BD4                  mov edx, esp
  loc_00498D41: 8B8578FFFFFF          mov eax, var_88
  loc_00498D47: 8902                  mov [edx], eax
  loc_00498D49: 8B8D7CFFFFFF          mov ecx, var_84
  loc_00498D4F: 894A04                mov [edx+00000004h], ecx
  loc_00498D52: 8B4580                mov eax, var_80
  loc_00498D55: 894208                mov [edx+00000008h], eax
  loc_00498D58: 8B4D84                mov ecx, var_7C
  loc_00498D5B: 894A0C                mov [edx+0000000Ch], ecx
  loc_00498D5E: 6A00                  push 00000000h
  loc_00498D60: 6A01                  push 00000001h
  loc_00498D62: 6A02                  push 00000002h
  loc_00498D64: 68649E4100            push 00419E64h ; "Qt_BolaMaxima"
  loc_00498D69: 8B9520FFFFFF          mov edx, var_E0
  loc_00498D6F: 8B02                  mov eax, [edx]
  loc_00498D71: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498D77: 51                    push ecx
  loc_00498D78: FF5048                call [eax+00000048h]
loc_00498D7B:   DBE2 fnclex
  loc_00498D7D: 898530FFFFFF          mov var_D0, eax
  loc_00498D83: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498D8A: 7D23                  jge 00498DAFh
  loc_00498D8C: 6A48                  push 00000048h
  loc_00498D8E: 68F0C34100            push 0041C3F0h
  loc_00498D93: 8B9520FFFFFF          mov edx, var_E0
  loc_00498D99: 52                    push edx
  loc_00498D9A: 8B8530FFFFFF          mov eax, var_D0
  loc_00498DA0: 50                    push eax
  loc_00498DA1: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498DA7: 898580FEFFFF          mov var_180, eax
  loc_00498DAD: EB0A                  jmp 00498DB9h
  loc_00498DAF: C78580FEFFFF00000000  mov var_180, 00000000h
  loc_00498DB9: 8B4DD0                mov ecx, var_30
  loc_00498DBC: 898DF0FEFFFF          mov var_110, ecx
  loc_00498DC2: C745D000000000        mov var_30, 00000000h
  loc_00498DC9: 8B95F0FEFFFF          mov edx, var_110
  loc_00498DCF: 52                    push edx
  loc_00498DD0: 8D45C8                lea eax, var_38
  loc_00498DD3: 50                    push eax
  loc_00498DD4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00498DDA: 50                    push eax
  loc_00498DDB: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00498DE1: 8B11                  mov edx, [ecx]
  loc_00498DE3: 8B8528FFFFFF          mov eax, var_D8
  loc_00498DE9: 50                    push eax
  loc_00498DEA: FF5228                call [edx+00000028h]
loc_00498DED:   DBE2 fnclex
  loc_00498DEF: 898524FFFFFF          mov var_DC, eax
  loc_00498DF5: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00498DFC: 7D23                  jge 00498E21h
  loc_00498DFE: 6A28                  push 00000028h
  loc_00498E00: 6810C54100            push 0041C510h
  loc_00498E05: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00498E0B: 51                    push ecx
  loc_00498E0C: 8B9524FFFFFF          mov edx, var_DC
  loc_00498E12: 52                    push edx
  loc_00498E13: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498E19: 89857CFEFFFF          mov var_184, eax
  loc_00498E1F: EB0A                  jmp 00498E2Bh
  loc_00498E21: C7857CFEFFFF00000000  mov var_184, 00000000h
  loc_00498E2B: 8D45CC                lea eax, var_34
  loc_00498E2E: 50                    push eax
  loc_00498E2F: 8D4DC8                lea ecx, var_38
  loc_00498E32: 51                    push ecx
  loc_00498E33: 6A02                  push 00000002h
  loc_00498E35: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00498E3B: 83C40C                add esp, 0000000Ch
  loc_00498E3E: C745FC4C000000        mov var_4, 0000004Ch
  loc_00498E45: 8D55CC                lea edx, var_34
  loc_00498E48: 52                    push edx
  loc_00498E49: 8B8520FFFFFF          mov eax, var_E0
  loc_00498E4F: 8B08                  mov ecx, [eax]
  loc_00498E51: 8B9520FFFFFF          mov edx, var_E0
  loc_00498E57: 52                    push edx
  loc_00498E58: FF514C                call [ecx+0000004Ch]
loc_00498E5B:   DBE2 fnclex
  loc_00498E5D: 89852CFFFFFF          mov var_D4, eax
  loc_00498E63: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_00498E6A: 7D23                  jge 00498E8Fh
  loc_00498E6C: 6A4C                  push 0000004Ch
  loc_00498E6E: 68F0C34100            push 0041C3F0h
  loc_00498E73: 8B8520FFFFFF          mov eax, var_E0
  loc_00498E79: 50                    push eax
  loc_00498E7A: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00498E80: 51                    push ecx
  loc_00498E81: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498E87: 898578FEFFFF          mov var_188, eax
  loc_00498E8D: EB0A                  jmp 00498E99h
  loc_00498E8F: C78578FEFFFF00000000  mov var_188, 00000000h
  loc_00498E99: 8B55CC                mov edx, var_34
  loc_00498E9C: 899528FFFFFF          mov var_D8, edx
  loc_00498EA2: C7458004000280        mov var_80, 80020004h
  loc_00498EA9: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00498EB3: 8D45D0                lea eax, var_30
  loc_00498EB6: 50                    push eax
  loc_00498EB7: B810000000            mov eax, 00000010h
  loc_00498EBC: E8CF37F7FF            call 0040C690h ; __vbaChkstk
  loc_00498EC1: 8BCC                  mov ecx, esp
  loc_00498EC3: 8B9578FFFFFF          mov edx, var_88
  loc_00498EC9: 8911                  mov [ecx], edx
  loc_00498ECB: 8B857CFFFFFF          mov eax, var_84
  loc_00498ED1: 894104                mov [ecx+00000004h], eax
  loc_00498ED4: 8B5580                mov edx, var_80
  loc_00498ED7: 895108                mov [ecx+00000008h], edx
  loc_00498EDA: 8B4584                mov eax, var_7C
  loc_00498EDD: 89410C                mov [ecx+0000000Ch], eax
  loc_00498EE0: 6A00                  push 00000000h
  loc_00498EE2: 6A01                  push 00000001h
  loc_00498EE4: 6A10                  push 00000010h
  loc_00498EE6: 68B49E4100            push 00419EB4h ; "TipoSerie"
  loc_00498EEB: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498EF1: 8B11                  mov edx, [ecx]
  loc_00498EF3: 8B8520FFFFFF          mov eax, var_E0
  loc_00498EF9: 50                    push eax
  loc_00498EFA: FF5248                call [edx+00000048h]
loc_00498EFD:   DBE2 fnclex
  loc_00498EFF: 898530FFFFFF          mov var_D0, eax
  loc_00498F05: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00498F0C: 7D23                  jge 00498F31h
  loc_00498F0E: 6A48                  push 00000048h
  loc_00498F10: 68F0C34100            push 0041C3F0h
  loc_00498F15: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498F1B: 51                    push ecx
  loc_00498F1C: 8B9530FFFFFF          mov edx, var_D0
  loc_00498F22: 52                    push edx
  loc_00498F23: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498F29: 898574FEFFFF          mov var_18C, eax
  loc_00498F2F: EB0A                  jmp 00498F3Bh
  loc_00498F31: C78574FEFFFF00000000  mov var_18C, 00000000h
  loc_00498F3B: 8B45D0                mov eax, var_30
  loc_00498F3E: 8985ECFEFFFF          mov var_114, eax
  loc_00498F44: C745D000000000        mov var_30, 00000000h
  loc_00498F4B: 8B8DECFEFFFF          mov ecx, var_114
  loc_00498F51: 51                    push ecx
  loc_00498F52: 8D55C8                lea edx, var_38
  loc_00498F55: 52                    push edx
  loc_00498F56: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00498F5C: 50                    push eax
  loc_00498F5D: 8B8528FFFFFF          mov eax, var_D8
  loc_00498F63: 8B08                  mov ecx, [eax]
  loc_00498F65: 8B9528FFFFFF          mov edx, var_D8
  loc_00498F6B: 52                    push edx
  loc_00498F6C: FF5128                call [ecx+00000028h]
loc_00498F6F:   DBE2 fnclex
  loc_00498F71: 898524FFFFFF          mov var_DC, eax
  loc_00498F77: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00498F7E: 7D23                  jge 00498FA3h
  loc_00498F80: 6A28                  push 00000028h
  loc_00498F82: 6810C54100            push 0041C510h
  loc_00498F87: 8B8528FFFFFF          mov eax, var_D8
  loc_00498F8D: 50                    push eax
  loc_00498F8E: 8B8D24FFFFFF          mov ecx, var_DC
  loc_00498F94: 51                    push ecx
  loc_00498F95: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00498F9B: 898570FEFFFF          mov var_190, eax
  loc_00498FA1: EB0A                  jmp 00498FADh
  loc_00498FA3: C78570FEFFFF00000000  mov var_190, 00000000h
  loc_00498FAD: 8D55CC                lea edx, var_34
  loc_00498FB0: 52                    push edx
  loc_00498FB1: 8D45C8                lea eax, var_38
  loc_00498FB4: 50                    push eax
  loc_00498FB5: 6A02                  push 00000002h
  loc_00498FB7: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00498FBD: 83C40C                add esp, 0000000Ch
  loc_00498FC0: C745FC4E000000        mov var_4, 0000004Eh
  loc_00498FC7: 8D4DCC                lea ecx, var_34
  loc_00498FCA: 51                    push ecx
  loc_00498FCB: 8B9520FFFFFF          mov edx, var_E0
  loc_00498FD1: 8B02                  mov eax, [edx]
  loc_00498FD3: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00498FD9: 51                    push ecx
  loc_00498FDA: FF504C                call [eax+0000004Ch]
loc_00498FDD:   DBE2 fnclex
  loc_00498FDF: 89852CFFFFFF          mov var_D4, eax
  loc_00498FE5: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_00498FEC: 7D23                  jge 00499011h
  loc_00498FEE: 6A4C                  push 0000004Ch
  loc_00498FF0: 68F0C34100            push 0041C3F0h
  loc_00498FF5: 8B9520FFFFFF          mov edx, var_E0
  loc_00498FFB: 52                    push edx
  loc_00498FFC: 8B852CFFFFFF          mov eax, var_D4
  loc_00499002: 50                    push eax
  loc_00499003: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00499009: 89856CFEFFFF          mov var_194, eax
  loc_0049900F: EB0A                  jmp 0049901Bh
  loc_00499011: C7856CFEFFFF00000000  mov var_194, 00000000h
  loc_0049901B: 8B4DCC                mov ecx, var_34
  loc_0049901E: 898D28FFFFFF          mov var_D8, ecx
  loc_00499024: C7458004000280        mov var_80, 80020004h
  loc_0049902B: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00499035: 8D55D0                lea edx, var_30
  loc_00499038: 52                    push edx
  loc_00499039: B810000000            mov eax, 00000010h
  loc_0049903E: E84D36F7FF            call 0040C690h ; __vbaChkstk
  loc_00499043: 8BC4                  mov eax, esp
  loc_00499045: 8B8D78FFFFFF          mov ecx, var_88
  loc_0049904B: 8908                  mov [eax], ecx
  loc_0049904D: 8B957CFFFFFF          mov edx, var_84
  loc_00499053: 895004                mov [eax+00000004h], edx
  loc_00499056: 8B4D80                mov ecx, var_80
  loc_00499059: 894808                mov [eax+00000008h], ecx
  loc_0049905C: 8B5584                mov edx, var_7C
  loc_0049905F: 89500C                mov [eax+0000000Ch], edx
  loc_00499062: 6A04                  push 00000004h
  loc_00499064: 6A01                  push 00000001h
  loc_00499066: 6A03                  push 00000003h
  loc_00499068: 68909E4100            push 00419E90h ; "Qt_CartJogador"
  loc_0049906D: 8B8520FFFFFF          mov eax, var_E0
  loc_00499073: 8B08                  mov ecx, [eax]
  loc_00499075: 8B9520FFFFFF          mov edx, var_E0
  loc_0049907B: 52                    push edx
  loc_0049907C: FF5148                call [ecx+00000048h]
loc_0049907F:   DBE2 fnclex
  loc_00499081: 898530FFFFFF          mov var_D0, eax
  loc_00499087: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_0049908E: 7D23                  jge 004990B3h
  loc_00499090: 6A48                  push 00000048h
  loc_00499092: 68F0C34100            push 0041C3F0h
  loc_00499097: 8B8520FFFFFF          mov eax, var_E0
  loc_0049909D: 50                    push eax
  loc_0049909E: 8B8D30FFFFFF          mov ecx, var_D0
  loc_004990A4: 51                    push ecx
  loc_004990A5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004990AB: 898568FEFFFF          mov var_198, eax
  loc_004990B1: EB0A                  jmp 004990BDh
  loc_004990B3: C78568FEFFFF00000000  mov var_198, 00000000h
  loc_004990BD: 8B55D0                mov edx, var_30
  loc_004990C0: 8995E8FEFFFF          mov var_118, edx
  loc_004990C6: C745D000000000        mov var_30, 00000000h
  loc_004990CD: 8B85E8FEFFFF          mov eax, var_118
  loc_004990D3: 50                    push eax
  loc_004990D4: 8D4DC8                lea ecx, var_38
  loc_004990D7: 51                    push ecx
  loc_004990D8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004990DE: 50                    push eax
  loc_004990DF: 8B9528FFFFFF          mov edx, var_D8
  loc_004990E5: 8B02                  mov eax, [edx]
  loc_004990E7: 8B8D28FFFFFF          mov ecx, var_D8
  loc_004990ED: 51                    push ecx
  loc_004990EE: FF5028                call [eax+00000028h]
loc_004990F1:   DBE2 fnclex
  loc_004990F3: 898524FFFFFF          mov var_DC, eax
  loc_004990F9: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00499100: 7D23                  jge 00499125h
  loc_00499102: 6A28                  push 00000028h
  loc_00499104: 6810C54100            push 0041C510h
  loc_00499109: 8B9528FFFFFF          mov edx, var_D8
  loc_0049910F: 52                    push edx
  loc_00499110: 8B8524FFFFFF          mov eax, var_DC
  loc_00499116: 50                    push eax
  loc_00499117: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049911D: 898564FEFFFF          mov var_19C, eax
  loc_00499123: EB0A                  jmp 0049912Fh
  loc_00499125: C78564FEFFFF00000000  mov var_19C, 00000000h
  loc_0049912F: 8D4DCC                lea ecx, var_34
  loc_00499132: 51                    push ecx
  loc_00499133: 8D55C8                lea edx, var_38
  loc_00499136: 52                    push edx
  loc_00499137: 6A02                  push 00000002h
  loc_00499139: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049913F: 83C40C                add esp, 0000000Ch
  loc_00499142: C745FC50000000        mov var_4, 00000050h
  loc_00499149: 8D45CC                lea eax, var_34
  loc_0049914C: 50                    push eax
  loc_0049914D: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00499153: 8B11                  mov edx, [ecx]
  loc_00499155: 8B8520FFFFFF          mov eax, var_E0
  loc_0049915B: 50                    push eax
  loc_0049915C: FF524C                call [edx+0000004Ch]
loc_0049915F:   DBE2 fnclex
  loc_00499161: 89852CFFFFFF          mov var_D4, eax
  loc_00499167: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_0049916E: 7D23                  jge 00499193h
  loc_00499170: 6A4C                  push 0000004Ch
  loc_00499172: 68F0C34100            push 0041C3F0h
  loc_00499177: 8B8D20FFFFFF          mov ecx, var_E0
  loc_0049917D: 51                    push ecx
  loc_0049917E: 8B952CFFFFFF          mov edx, var_D4
  loc_00499184: 52                    push edx
  loc_00499185: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049918B: 898560FEFFFF          mov var_1A0, eax
  loc_00499191: EB0A                  jmp 0049919Dh
  loc_00499193: C78560FEFFFF00000000  mov var_1A0, 00000000h
  loc_0049919D: 8B45CC                mov eax, var_34
  loc_004991A0: 898528FFFFFF          mov var_D8, eax
  loc_004991A6: C7458004000280        mov var_80, 80020004h
  loc_004991AD: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_004991B7: 8D4DD0                lea ecx, var_30
  loc_004991BA: 51                    push ecx
  loc_004991BB: B810000000            mov eax, 00000010h
  loc_004991C0: E8CB34F7FF            call 0040C690h ; __vbaChkstk
  loc_004991C5: 8BD4                  mov edx, esp
  loc_004991C7: 8B8578FFFFFF          mov eax, var_88
  loc_004991CD: 8902                  mov [edx], eax
  loc_004991CF: 8B8D7CFFFFFF          mov ecx, var_84
  loc_004991D5: 894A04                mov [edx+00000004h], ecx
  loc_004991D8: 8B4580                mov eax, var_80
  loc_004991DB: 894208                mov [edx+00000008h], eax
  loc_004991DE: 8B4D84                mov ecx, var_7C
  loc_004991E1: 894A0C                mov [edx+0000000Ch], ecx
  loc_004991E4: 6A00                  push 00000000h
  loc_004991E6: 6A01                  push 00000001h
  loc_004991E8: 6A10                  push 00000010h
  loc_004991EA: 68D89D4100            push 00419DD8h ; "TipoRodada"
  loc_004991EF: 8B9520FFFFFF          mov edx, var_E0
  loc_004991F5: 8B02                  mov eax, [edx]
  loc_004991F7: 8B8D20FFFFFF          mov ecx, var_E0
  loc_004991FD: 51                    push ecx
  loc_004991FE: FF5048                call [eax+00000048h]
loc_00499201:   DBE2 fnclex
  loc_00499203: 898530FFFFFF          mov var_D0, eax
  loc_00499209: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00499210: 7D23                  jge 00499235h
  loc_00499212: 6A48                  push 00000048h
  loc_00499214: 68F0C34100            push 0041C3F0h
  loc_00499219: 8B9520FFFFFF          mov edx, var_E0
  loc_0049921F: 52                    push edx
  loc_00499220: 8B8530FFFFFF          mov eax, var_D0
  loc_00499226: 50                    push eax
  loc_00499227: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049922D: 89855CFEFFFF          mov var_1A4, eax
  loc_00499233: EB0A                  jmp 0049923Fh
  loc_00499235: C7855CFEFFFF00000000  mov var_1A4, 00000000h
  loc_0049923F: 8B4DD0                mov ecx, var_30
  loc_00499242: 898DE4FEFFFF          mov var_11C, ecx
  loc_00499248: C745D000000000        mov var_30, 00000000h
  loc_0049924F: 8B95E4FEFFFF          mov edx, var_11C
  loc_00499255: 52                    push edx
  loc_00499256: 8D45C8                lea eax, var_38
  loc_00499259: 50                    push eax
  loc_0049925A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499260: 50                    push eax
  loc_00499261: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00499267: 8B11                  mov edx, [ecx]
  loc_00499269: 8B8528FFFFFF          mov eax, var_D8
  loc_0049926F: 50                    push eax
  loc_00499270: FF5228                call [edx+00000028h]
loc_00499273:   DBE2 fnclex
  loc_00499275: 898524FFFFFF          mov var_DC, eax
  loc_0049927B: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00499282: 7D23                  jge 004992A7h
  loc_00499284: 6A28                  push 00000028h
  loc_00499286: 6810C54100            push 0041C510h
  loc_0049928B: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00499291: 51                    push ecx
  loc_00499292: 8B9524FFFFFF          mov edx, var_DC
  loc_00499298: 52                    push edx
  loc_00499299: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049929F: 898558FEFFFF          mov var_1A8, eax
  loc_004992A5: EB0A                  jmp 004992B1h
  loc_004992A7: C78558FEFFFF00000000  mov var_1A8, 00000000h
  loc_004992B1: 8D45CC                lea eax, var_34
  loc_004992B4: 50                    push eax
  loc_004992B5: 8D4DC8                lea ecx, var_38
  loc_004992B8: 51                    push ecx
  loc_004992B9: 6A02                  push 00000002h
  loc_004992BB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004992C1: 83C40C                add esp, 0000000Ch
  loc_004992C4: C745FC52000000        mov var_4, 00000052h
  loc_004992CB: 8D55CC                lea edx, var_34
  loc_004992CE: 52                    push edx
  loc_004992CF: 8B8520FFFFFF          mov eax, var_E0
  loc_004992D5: 8B08                  mov ecx, [eax]
  loc_004992D7: 8B9520FFFFFF          mov edx, var_E0
  loc_004992DD: 52                    push edx
  loc_004992DE: FF514C                call [ecx+0000004Ch]
loc_004992E1:   DBE2 fnclex
  loc_004992E3: 89852CFFFFFF          mov var_D4, eax
  loc_004992E9: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004992F0: 7D23                  jge 00499315h
  loc_004992F2: 6A4C                  push 0000004Ch
  loc_004992F4: 68F0C34100            push 0041C3F0h
  loc_004992F9: 8B8520FFFFFF          mov eax, var_E0
  loc_004992FF: 50                    push eax
  loc_00499300: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00499306: 51                    push ecx
  loc_00499307: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049930D: 898554FEFFFF          mov var_1AC, eax
  loc_00499313: EB0A                  jmp 0049931Fh
  loc_00499315: C78554FEFFFF00000000  mov var_1AC, 00000000h
  loc_0049931F: 8B55CC                mov edx, var_34
  loc_00499322: 899528FFFFFF          mov var_D8, edx
  loc_00499328: C7458004000280        mov var_80, 80020004h
  loc_0049932F: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_00499339: 8D45D0                lea eax, var_30
  loc_0049933C: 50                    push eax
  loc_0049933D: B810000000            mov eax, 00000010h
  loc_00499342: E84933F7FF            call 0040C690h ; __vbaChkstk
  loc_00499347: 8BCC                  mov ecx, esp
  loc_00499349: 8B9578FFFFFF          mov edx, var_88
  loc_0049934F: 8911                  mov [ecx], edx
  loc_00499351: 8B857CFFFFFF          mov eax, var_84
  loc_00499357: 894104                mov [ecx+00000004h], eax
  loc_0049935A: 8B5580                mov edx, var_80
  loc_0049935D: 895108                mov [ecx+00000008h], edx
  loc_00499360: 8B4584                mov eax, var_7C
  loc_00499363: 89410C                mov [ecx+0000000Ch], eax
  loc_00499366: 6A00                  push 00000000h
  loc_00499368: 6A01                  push 00000001h
  loc_0049936A: 6A02                  push 00000002h
  loc_0049936C: 68F89E4100            push 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_00499371: 8B8D20FFFFFF          mov ecx, var_E0
  loc_00499377: 8B11                  mov edx, [ecx]
  loc_00499379: 8B8520FFFFFF          mov eax, var_E0
  loc_0049937F: 50                    push eax
  loc_00499380: FF5248                call [edx+00000048h]
loc_00499383:   DBE2 fnclex
  loc_00499385: 898530FFFFFF          mov var_D0, eax
  loc_0049938B: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00499392: 7D23                  jge 004993B7h
  loc_00499394: 6A48                  push 00000048h
  loc_00499396: 68F0C34100            push 0041C3F0h
  loc_0049939B: 8B8D20FFFFFF          mov ecx, var_E0
  loc_004993A1: 51                    push ecx
  loc_004993A2: 8B9530FFFFFF          mov edx, var_D0
  loc_004993A8: 52                    push edx
  loc_004993A9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004993AF: 898550FEFFFF          mov var_1B0, eax
  loc_004993B5: EB0A                  jmp 004993C1h
  loc_004993B7: C78550FEFFFF00000000  mov var_1B0, 00000000h
  loc_004993C1: 8B45D0                mov eax, var_30
  loc_004993C4: 8985E0FEFFFF          mov var_120, eax
  loc_004993CA: C745D000000000        mov var_30, 00000000h
  loc_004993D1: 8B8DE0FEFFFF          mov ecx, var_120
  loc_004993D7: 51                    push ecx
  loc_004993D8: 8D55C8                lea edx, var_38
  loc_004993DB: 52                    push edx
  loc_004993DC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004993E2: 50                    push eax
  loc_004993E3: 8B8528FFFFFF          mov eax, var_D8
  loc_004993E9: 8B08                  mov ecx, [eax]
  loc_004993EB: 8B9528FFFFFF          mov edx, var_D8
  loc_004993F1: 52                    push edx
  loc_004993F2: FF5128                call [ecx+00000028h]
loc_004993F5:   DBE2 fnclex
  loc_004993F7: 898524FFFFFF          mov var_DC, eax
  loc_004993FD: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00499404: 7D23                  jge 00499429h
  loc_00499406: 6A28                  push 00000028h
  loc_00499408: 6810C54100            push 0041C510h
  loc_0049940D: 8B8528FFFFFF          mov eax, var_D8
  loc_00499413: 50                    push eax
  loc_00499414: 8B8D24FFFFFF          mov ecx, var_DC
  loc_0049941A: 51                    push ecx
  loc_0049941B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00499421: 89854CFEFFFF          mov var_1B4, eax
  loc_00499427: EB0A                  jmp 00499433h
  loc_00499429: C7854CFEFFFF00000000  mov var_1B4, 00000000h
  loc_00499433: 8D55CC                lea edx, var_34
  loc_00499436: 52                    push edx
  loc_00499437: 8D45C8                lea eax, var_38
  loc_0049943A: 50                    push eax
  loc_0049943B: 6A02                  push 00000002h
  loc_0049943D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00499443: 83C40C                add esp, 0000000Ch
  loc_00499446: C745FC54000000        mov var_4, 00000054h
  loc_0049944D: 8D4DCC                lea ecx, var_34
  loc_00499450: 51                    push ecx
  loc_00499451: 8B9520FFFFFF          mov edx, var_E0
  loc_00499457: 8B02                  mov eax, [edx]
  loc_00499459: 8B8D20FFFFFF          mov ecx, var_E0
  loc_0049945F: 51                    push ecx
  loc_00499460: FF504C                call [eax+0000004Ch]
loc_00499463:   DBE2 fnclex
  loc_00499465: 89852CFFFFFF          mov var_D4, eax
  loc_0049946B: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_00499472: 7D23                  jge 00499497h
  loc_00499474: 6A4C                  push 0000004Ch
  loc_00499476: 68F0C34100            push 0041C3F0h
  loc_0049947B: 8B9520FFFFFF          mov edx, var_E0
  loc_00499481: 52                    push edx
  loc_00499482: 8B852CFFFFFF          mov eax, var_D4
  loc_00499488: 50                    push eax
  loc_00499489: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049948F: 898548FEFFFF          mov var_1B8, eax
  loc_00499495: EB0A                  jmp 004994A1h
  loc_00499497: C78548FEFFFF00000000  mov var_1B8, 00000000h
  loc_004994A1: 8B4DCC                mov ecx, var_34
  loc_004994A4: 898D28FFFFFF          mov var_D8, ecx
  loc_004994AA: C7458004000280        mov var_80, 80020004h
  loc_004994B1: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_004994BB: 8D55D0                lea edx, var_30
  loc_004994BE: 52                    push edx
  loc_004994BF: B810000000            mov eax, 00000010h
  loc_004994C4: E8C731F7FF            call 0040C690h ; __vbaChkstk
  loc_004994C9: 8BC4                  mov eax, esp
  loc_004994CB: 8B8D78FFFFFF          mov ecx, var_88
  loc_004994D1: 8908                  mov [eax], ecx
  loc_004994D3: 8B957CFFFFFF          mov edx, var_84
  loc_004994D9: 895004                mov [eax+00000004h], edx
  loc_004994DC: 8B4D80                mov ecx, var_80
  loc_004994DF: 894808                mov [eax+00000008h], ecx
  loc_004994E2: 8B5584                mov edx, var_7C
  loc_004994E5: 89500C                mov [eax+0000000Ch], edx
  loc_004994E8: 6A00                  push 00000000h
  loc_004994EA: 6A01                  push 00000001h
  loc_004994EC: 6A10                  push 00000010h
  loc_004994EE: 68FCD04100            push 0041D0FCh ; "Situacao"
  loc_004994F3: 8B8520FFFFFF          mov eax, var_E0
  loc_004994F9: 8B08                  mov ecx, [eax]
  loc_004994FB: 8B9520FFFFFF          mov edx, var_E0
  loc_00499501: 52                    push edx
  loc_00499502: FF5148                call [ecx+00000048h]
loc_00499505:   DBE2 fnclex
  loc_00499507: 898530FFFFFF          mov var_D0, eax
  loc_0049950D: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_00499514: 7D23                  jge 00499539h
  loc_00499516: 6A48                  push 00000048h
  loc_00499518: 68F0C34100            push 0041C3F0h
  loc_0049951D: 8B8520FFFFFF          mov eax, var_E0
  loc_00499523: 50                    push eax
  loc_00499524: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0049952A: 51                    push ecx
  loc_0049952B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00499531: 898544FEFFFF          mov var_1BC, eax
  loc_00499537: EB0A                  jmp 00499543h
  loc_00499539: C78544FEFFFF00000000  mov var_1BC, 00000000h
  loc_00499543: 8B55D0                mov edx, var_30
  loc_00499546: 8995DCFEFFFF          mov var_124, edx
  loc_0049954C: C745D000000000        mov var_30, 00000000h
  loc_00499553: 8B85DCFEFFFF          mov eax, var_124
  loc_00499559: 50                    push eax
  loc_0049955A: 8D4DC8                lea ecx, var_38
  loc_0049955D: 51                    push ecx
  loc_0049955E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499564: 50                    push eax
  loc_00499565: 8B9528FFFFFF          mov edx, var_D8
  loc_0049956B: 8B02                  mov eax, [edx]
  loc_0049956D: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00499573: 51                    push ecx
  loc_00499574: FF5028                call [eax+00000028h]
loc_00499577:   DBE2 fnclex
  loc_00499579: 898524FFFFFF          mov var_DC, eax
  loc_0049957F: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00499586: 7D23                  jge 004995ABh
  loc_00499588: 6A28                  push 00000028h
  loc_0049958A: 6810C54100            push 0041C510h
  loc_0049958F: 8B9528FFFFFF          mov edx, var_D8
  loc_00499595: 52                    push edx
  loc_00499596: 8B8524FFFFFF          mov eax, var_DC
  loc_0049959C: 50                    push eax
  loc_0049959D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004995A3: 898540FEFFFF          mov var_1C0, eax
  loc_004995A9: EB0A                  jmp 004995B5h
  loc_004995AB: C78540FEFFFF00000000  mov var_1C0, 00000000h
  loc_004995B5: 8D4DCC                lea ecx, var_34
  loc_004995B8: 51                    push ecx
  loc_004995B9: 8D55C8                lea edx, var_38
  loc_004995BC: 52                    push edx
  loc_004995BD: 6A02                  push 00000002h
  loc_004995BF: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004995C5: 83C40C                add esp, 0000000Ch
  loc_004995C8: C745FC56000000        mov var_4, 00000056h
  loc_004995CF: 6A00                  push 00000000h
  loc_004995D1: 8D8520FFFFFF          lea eax, var_E0
  loc_004995D7: 50                    push eax
  loc_004995D8: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004995DE: E9FD010000            jmp 004997E0h
  loc_004995E3: C745FC59000000        mov var_4, 00000059h
  loc_004995EA: BA08894100            mov edx, 00418908h ; "Form_Load"
  loc_004995EF: 8D4DD8                lea ecx, var_28
  loc_004995F2: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004995F8: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_004995FD: 8D4DDC                lea ecx, var_24
  loc_00499600: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00499606: 8D4DD8                lea ecx, var_28
  loc_00499609: 51                    push ecx
  loc_0049960A: 8D55DC                lea edx, var_24
  loc_0049960D: 52                    push edx
  loc_0049960E: E8BDF30300            call 004D89D0h
  loc_00499613: 89851CFFFFFF          mov var_E4, eax
  loc_00499619: 8D45D8                lea eax, var_28
  loc_0049961C: 50                    push eax
  loc_0049961D: 8D4DDC                lea ecx, var_24
  loc_00499620: 51                    push ecx
  loc_00499621: 6A02                  push 00000002h
  loc_00499623: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00499629: 83C40C                add esp, 0000000Ch
  loc_0049962C: 8B951CFFFFFF          mov edx, var_E4
  loc_00499632: 89953CFEFFFF          mov var_1C4, edx
  loc_00499638: 83BD3CFEFFFF03        cmp var_1C4, 00000003h
  loc_0049963F: 7424                  jz 00499665h
  loc_00499641: 83BD3CFEFFFF04        cmp var_1C4, 00000004h
  loc_00499648: 0F8472010000          jz 004997C0h
  loc_0049964E: 83BD3CFEFFFF05        cmp var_1C4, 00000005h
  loc_00499655: 0F8476010000          jz 004997D1h
  loc_0049965B: E980010000            jmp 004997E0h
  loc_00499660: E97B010000            jmp 004997E0h
  loc_00499665: C745FC5B000000        mov var_4, 0000005Bh
  loc_0049966C: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00499672: 50                    push eax
  loc_00499673: 8D45CC                lea eax, var_34
  loc_00499676: 50                    push eax
  loc_00499677: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049967D: 898528FFFFFF          mov var_D8, eax
  loc_00499683: C7459004000280        mov var_70, 80020004h
  loc_0049968A: C745880A000000        mov var_78, 0000000Ah
  loc_00499691: C745A004000280        mov var_60, 80020004h
  loc_00499698: C745980A000000        mov var_68, 0000000Ah
  loc_0049969F: C745B004000280        mov var_50, 80020004h
  loc_004996A6: C745A80A000000        mov var_58, 0000000Ah
  loc_004996AD: C745C004000280        mov var_40, 80020004h
  loc_004996B4: C745B80A000000        mov var_48, 0000000Ah
  loc_004996BB: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004996C1: 50                    push eax
  loc_004996C2: 8D4DD0                lea ecx, var_30
  loc_004996C5: 51                    push ecx
  loc_004996C6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004996CC: 898530FFFFFF          mov var_D0, eax
  loc_004996D2: 8D9544FFFFFF          lea edx, var_BC
  loc_004996D8: 52                    push edx
  loc_004996D9: 8B8530FFFFFF          mov eax, var_D0
  loc_004996DF: 8B08                  mov ecx, [eax]
  loc_004996E1: 8B9530FFFFFF          mov edx, var_D0
  loc_004996E7: 52                    push edx
  loc_004996E8: FF511C                call [ecx+0000001Ch]
loc_004996EB:   DBE2 fnclex
  loc_004996ED: 89852CFFFFFF          mov var_D4, eax
  loc_004996F3: 83BD2CFFFFFF00        cmp var_D4, 00000000h
  loc_004996FA: 7D23                  jge 0049971Fh
  loc_004996FC: 6A1C                  push 0000001Ch
  loc_004996FE: 68D4884100            push 004188D4h
  loc_00499703: 8B8530FFFFFF          mov eax, var_D0
  loc_00499709: 50                    push eax
  loc_0049970A: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00499710: 51                    push ecx
  loc_00499711: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00499717: 898538FEFFFF          mov var_1C8, eax
  loc_0049971D: EB0A                  jmp 00499729h
  loc_0049971F: C78538FEFFFF00000000  mov var_1C8, 00000000h
  loc_00499729: 8D5588                lea edx, var_78
  loc_0049972C: 52                    push edx
  loc_0049972D: 8D4598                lea eax, var_68
  loc_00499730: 50                    push eax
  loc_00499731: 8D4DA8                lea ecx, var_58
  loc_00499734: 51                    push ecx
  loc_00499735: 8D55B8                lea edx, var_48
  loc_00499738: 52                    push edx
  loc_00499739: 8B8544FFFFFF          mov eax, var_BC
  loc_0049973F: 50                    push eax
  loc_00499740: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00499746: 8B11                  mov edx, [ecx]
  loc_00499748: 8B8528FFFFFF          mov eax, var_D8
  loc_0049974E: 50                    push eax
  loc_0049974F: FF5244                call [edx+00000044h]
loc_00499752:   DBE2 fnclex
  loc_00499754: 898524FFFFFF          mov var_DC, eax
  loc_0049975A: 83BD24FFFFFF00        cmp var_DC, 00000000h
  loc_00499761: 7D23                  jge 00499786h
  loc_00499763: 6A44                  push 00000044h
  loc_00499765: 68D4884100            push 004188D4h
  loc_0049976A: 8B8D28FFFFFF          mov ecx, var_D8
  loc_00499770: 51                    push ecx
  loc_00499771: 8B9524FFFFFF          mov edx, var_DC
  loc_00499777: 52                    push edx
  loc_00499778: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049977E: 898534FEFFFF          mov var_1CC, eax
  loc_00499784: EB0A                  jmp 00499790h
  loc_00499786: C78534FEFFFF00000000  mov var_1CC, 00000000h
  loc_00499790: 8D45CC                lea eax, var_34
  loc_00499793: 50                    push eax
  loc_00499794: 8D4DD0                lea ecx, var_30
  loc_00499797: 51                    push ecx
  loc_00499798: 6A02                  push 00000002h
  loc_0049979A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004997A0: 83C40C                add esp, 0000000Ch
  loc_004997A3: 8D5588                lea edx, var_78
  loc_004997A6: 52                    push edx
  loc_004997A7: 8D4598                lea eax, var_68
  loc_004997AA: 50                    push eax
  loc_004997AB: 8D4DA8                lea ecx, var_58
  loc_004997AE: 51                    push ecx
  loc_004997AF: 8D55B8                lea edx, var_48
  loc_004997B2: 52                    push edx
  loc_004997B3: 6A04                  push 00000004h
  loc_004997B5: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004997BB: 83C414                add esp, 00000014h
  loc_004997BE: EB20                  jmp 004997E0h
  loc_004997C0: C745FC5D000000        mov var_4, 0000005Dh
  loc_004997C7: 6AFE                  push FFFFFFFEh
  loc_004997C9: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004997CF: EB0F                  jmp 004997E0h
  loc_004997D1: C745FC5F000000        mov var_4, 0000005Fh
  loc_004997D8: 6AFF                  push FFFFFFFFh
  loc_004997DA: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004997E0: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004997E6: 9B                    fwait
  loc_004997E7: 6845984900            push 00499845h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_004997EC: EB4A                  jmp 00499838h
  loc_004997EE: 8D45D4                lea eax, var_2C
  loc_004997F1: 50                    push eax
  loc_004997F2: 8D4DD8                lea ecx, var_28
  loc_004997F5: 51                    push ecx
  loc_004997F6: 8D55DC                lea edx, var_24
  loc_004997F9: 52                    push edx
  loc_004997FA: 6A03                  push 00000003h
  loc_004997FC: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00499802: 83C410                add esp, 00000010h
  loc_00499805: 8D45C8                lea eax, var_38
  loc_00499808: 50                    push eax
  loc_00499809: 8D4DCC                lea ecx, var_34
  loc_0049980C: 51                    push ecx
  loc_0049980D: 8D55D0                lea edx, var_30
  loc_00499810: 52                    push edx
  loc_00499811: 6A03                  push 00000003h
  loc_00499813: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00499819: 83C410                add esp, 00000010h
  loc_0049981C: 8D4588                lea eax, var_78
  loc_0049981F: 50                    push eax
  loc_00499820: 8D4D98                lea ecx, var_68
  loc_00499823: 51                    push ecx
  loc_00499824: 8D55A8                lea edx, var_58
  loc_00499827: 52                    push edx
  loc_00499828: 8D45B8                lea eax, var_48
  loc_0049982B: 50                    push eax
  loc_0049982C: 6A04                  push 00000004h
  loc_0049982E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00499834: 83C414                add esp, 00000014h
loc_00499837:   C3 ret
  loc_00499838: 8D8D20FFFFFF          lea ecx, var_E0
  loc_0049983E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
loc_00499844:   C3 ret
  loc_00499845: 8B4D08                mov ecx, arg_8
  loc_00499848: 8B11                  mov edx, [ecx]
  loc_0049984A: 8B4508                mov eax, arg_8
  loc_0049984D: 50                    push eax
  loc_0049984E: FF5208                call [edx+00000008h]
  loc_00499851: 8B45F0                mov eax, var_10
  loc_00499854: 8B4DE0                mov ecx, var_20
  loc_00499857: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049985E: 5F                    pop edi
  loc_0049985F: 5E                    pop esi
  loc_00499860: 5B                    pop ebx
  loc_00499861: 8BE5                  mov esp, ebp
  loc_00499863: 5D                    pop ebp
  loc_00499864: C20400                retn 0004h
End Sub

Private Sub Form_Unload(Cancel As Integer) '499870
  loc_00499870: 55                    push ebp
  loc_00499871: 8BEC                  mov ebp, esp
  loc_00499873: 83EC18                sub esp, 00000018h
  loc_00499876: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049987B: 64A100000000          mov eax, fs:[00000000h]
  loc_00499881: 50                    push eax
  loc_00499882: 64892500000000        mov fs:[00000000h], esp
  loc_00499889: B8C8000000            mov eax, 000000C8h
  loc_0049988E: E8FD2DF7FF            call 0040C690h ; __vbaChkstk
  loc_00499893: 53                    push ebx
  loc_00499894: 56                    push esi
  loc_00499895: 57                    push edi
  loc_00499896: 8965E8                mov var_18, esp
  loc_00499899: C745EC984A4000        mov var_14, 00404A98h
  loc_004998A0: 8B4508                mov eax, arg_8
  loc_004998A3: 83E001                and eax, 00000001h
  loc_004998A6: 8945F0                mov var_10, eax
  loc_004998A9: 8B4D08                mov ecx, arg_8
  loc_004998AC: 83E1FE                and ecx, FFFFFFFEh
  loc_004998AF: 894D08                mov arg_8, ecx
  loc_004998B2: C745F400000000        mov var_C, 00000000h
  loc_004998B9: 8B5508                mov edx, arg_8
  loc_004998BC: 8B02                  mov eax, [edx]
  loc_004998BE: 8B4D08                mov ecx, arg_8
  loc_004998C1: 51                    push ecx
  loc_004998C2: FF5004                call [eax+00000004h]
  loc_004998C5: C745FC01000000        mov var_4, 00000001h
  loc_004998CC: C745FC02000000        mov var_4, 00000002h
  loc_004998D3: 6A01                  push 00000001h
  loc_004998D5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004998DB: C745FC04000000        mov var_4, 00000004h
  loc_004998E2: 6A00                  push 00000000h
  loc_004998E4: 6A00                  push 00000000h
  loc_004998E6: 8B5508                mov edx, arg_8
  loc_004998E9: 8B02                  mov eax, [edx]
  loc_004998EB: 8B4D08                mov ecx, arg_8
  loc_004998EE: 51                    push ecx
  loc_004998EF: FF905C030000          call [eax+0000035Ch]
  loc_004998F5: 50                    push eax
  loc_004998F6: 8D55D4                lea edx, var_2C
  loc_004998F9: 52                    push edx
  loc_004998FA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499900: 50                    push eax
  loc_00499901: 8D45C0                lea eax, var_40
  loc_00499904: 50                    push eax
  loc_00499905: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049990B: 83C410                add esp, 00000010h
  loc_0049990E: 50                    push eax
  loc_0049990F: 8D4DDC                lea ecx, var_24
  loc_00499912: 51                    push ecx
  loc_00499913: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499919: 50                    push eax
  loc_0049991A: 68849D4100            push 00419D84h ; "Vl_Cartela"
  loc_0049991F: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499924: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499929: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_0049992F: 8D4DDC                lea ecx, var_24
  loc_00499932: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499938: 8D4DD4                lea ecx, var_2C
  loc_0049993B: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499941: 8D4DC0                lea ecx, var_40
  loc_00499944: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049994A: C745FC06000000        mov var_4, 00000006h
  loc_00499951: 6A00                  push 00000000h
  loc_00499953: 6A00                  push 00000000h
  loc_00499955: 8B5508                mov edx, arg_8
  loc_00499958: 8B02                  mov eax, [edx]
  loc_0049995A: 8B4D08                mov ecx, arg_8
  loc_0049995D: 51                    push ecx
  loc_0049995E: FF9064030000          call [eax+00000364h]
  loc_00499964: 50                    push eax
  loc_00499965: 8D55D4                lea edx, var_2C
  loc_00499968: 52                    push edx
  loc_00499969: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049996F: 50                    push eax
  loc_00499970: 8D45C0                lea eax, var_40
  loc_00499973: 50                    push eax
  loc_00499974: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049997A: 83C410                add esp, 00000010h
  loc_0049997D: 50                    push eax
  loc_0049997E: 8D4DDC                lea ecx, var_24
  loc_00499981: 51                    push ecx
  loc_00499982: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499988: 50                    push eax
  loc_00499989: 68C09D4100            push 00419DC0h ; "Vl_Serie"
  loc_0049998E: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499993: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499998: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_0049999E: 8D4DDC                lea ecx, var_24
  loc_004999A1: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004999A7: 8D4DD4                lea ecx, var_2C
  loc_004999AA: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004999B0: 8D4DC0                lea ecx, var_40
  loc_004999B3: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004999B9: C745FC08000000        mov var_4, 00000008h
  loc_004999C0: 6A00                  push 00000000h
  loc_004999C2: 6A00                  push 00000000h
  loc_004999C4: 8B5508                mov edx, arg_8
  loc_004999C7: 8B02                  mov eax, [edx]
  loc_004999C9: 8B4D08                mov ecx, arg_8
  loc_004999CC: 51                    push ecx
  loc_004999CD: FF9068030000          call [eax+00000368h]
  loc_004999D3: 50                    push eax
  loc_004999D4: 8D55D4                lea edx, var_2C
  loc_004999D7: 52                    push edx
  loc_004999D8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004999DE: 50                    push eax
  loc_004999DF: 8D45C0                lea eax, var_40
  loc_004999E2: 50                    push eax
  loc_004999E3: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004999E9: 83C410                add esp, 00000010h
  loc_004999EC: 50                    push eax
  loc_004999ED: 8D4DDC                lea ecx, var_24
  loc_004999F0: 51                    push ecx
  loc_004999F1: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004999F7: 50                    push eax
  loc_004999F8: 68F49D4100            push 00419DF4h ; "Vl_Linha"
  loc_004999FD: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499A02: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499A07: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00499A0D: 8D4DDC                lea ecx, var_24
  loc_00499A10: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499A16: 8D4DD4                lea ecx, var_2C
  loc_00499A19: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499A1F: 8D4DC0                lea ecx, var_40
  loc_00499A22: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00499A28: C745FC0A000000        mov var_4, 0000000Ah
  loc_00499A2F: 6A00                  push 00000000h
  loc_00499A31: 6A00                  push 00000000h
  loc_00499A33: 8B5508                mov edx, arg_8
  loc_00499A36: 8B02                  mov eax, [edx]
  loc_00499A38: 8B4D08                mov ecx, arg_8
  loc_00499A3B: 51                    push ecx
  loc_00499A3C: FF9074030000          call [eax+00000374h]
  loc_00499A42: 50                    push eax
  loc_00499A43: 8D55D4                lea edx, var_2C
  loc_00499A46: 52                    push edx
  loc_00499A47: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499A4D: 50                    push eax
  loc_00499A4E: 8D45C0                lea eax, var_40
  loc_00499A51: 50                    push eax
  loc_00499A52: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00499A58: 83C410                add esp, 00000010h
  loc_00499A5B: 50                    push eax
  loc_00499A5C: 8D4DDC                lea ecx, var_24
  loc_00499A5F: 51                    push ecx
  loc_00499A60: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499A66: 50                    push eax
  loc_00499A67: 680C9E4100            push 00419E0Ch ; "Vl_Bingo"
  loc_00499A6C: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499A71: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499A76: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00499A7C: 8D4DDC                lea ecx, var_24
  loc_00499A7F: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499A85: 8D4DD4                lea ecx, var_2C
  loc_00499A88: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499A8E: 8D4DC0                lea ecx, var_40
  loc_00499A91: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00499A97: C745FC0C000000        mov var_4, 0000000Ch
  loc_00499A9E: 6A00                  push 00000000h
  loc_00499AA0: 6A00                  push 00000000h
  loc_00499AA2: 8B5508                mov edx, arg_8
  loc_00499AA5: 8B02                  mov eax, [edx]
  loc_00499AA7: 8B4D08                mov ecx, arg_8
  loc_00499AAA: 51                    push ecx
  loc_00499AAB: FF9060030000          call [eax+00000360h]
  loc_00499AB1: 50                    push eax
  loc_00499AB2: 8D55D4                lea edx, var_2C
  loc_00499AB5: 52                    push edx
  loc_00499AB6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499ABC: 50                    push eax
  loc_00499ABD: 8D45C0                lea eax, var_40
  loc_00499AC0: 50                    push eax
  loc_00499AC1: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00499AC7: 83C410                add esp, 00000010h
  loc_00499ACA: 50                    push eax
  loc_00499ACB: 8D4DDC                lea ecx, var_24
  loc_00499ACE: 51                    push ecx
  loc_00499ACF: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499AD5: 50                    push eax
  loc_00499AD6: 6874D44100            push 0041D474h ; "BolaMaxima"
  loc_00499ADB: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499AE0: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499AE5: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00499AEB: 8D4DDC                lea ecx, var_24
  loc_00499AEE: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499AF4: 8D4DD4                lea ecx, var_2C
  loc_00499AF7: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499AFD: 8D4DC0                lea ecx, var_40
  loc_00499B00: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00499B06: C745FC0E000000        mov var_4, 0000000Eh
  loc_00499B0D: 6A00                  push 00000000h
  loc_00499B0F: 6A2E                  push 0000002Eh
  loc_00499B11: 8B5508                mov edx, arg_8
  loc_00499B14: 8B02                  mov eax, [edx]
  loc_00499B16: 8B4D08                mov ecx, arg_8
  loc_00499B19: 51                    push ecx
  loc_00499B1A: FF906C030000          call [eax+0000036Ch]
  loc_00499B20: 50                    push eax
  loc_00499B21: 8D55D4                lea edx, var_2C
  loc_00499B24: 52                    push edx
  loc_00499B25: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499B2B: 50                    push eax
  loc_00499B2C: 8D45C0                lea eax, var_40
  loc_00499B2F: 50                    push eax
  loc_00499B30: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00499B36: 83C410                add esp, 00000010h
  loc_00499B39: 50                    push eax
  loc_00499B3A: 8D4DDC                lea ecx, var_24
  loc_00499B3D: 51                    push ecx
  loc_00499B3E: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499B44: 50                    push eax
  loc_00499B45: 68D89D4100            push 00419DD8h ; "TipoRodada"
  loc_00499B4A: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499B4F: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499B54: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00499B5A: 8D4DDC                lea ecx, var_24
  loc_00499B5D: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499B63: 8D4DD4                lea ecx, var_2C
  loc_00499B66: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499B6C: 8D4DC0                lea ecx, var_40
  loc_00499B6F: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00499B75: C745FC10000000        mov var_4, 00000010h
  loc_00499B7C: 6A00                  push 00000000h
  loc_00499B7E: 6A2E                  push 0000002Eh
  loc_00499B80: 8B5508                mov edx, arg_8
  loc_00499B83: 8B02                  mov eax, [edx]
  loc_00499B85: 8B4D08                mov ecx, arg_8
  loc_00499B88: 51                    push ecx
  loc_00499B89: FF9070030000          call [eax+00000370h]
  loc_00499B8F: 50                    push eax
  loc_00499B90: 8D55D4                lea edx, var_2C
  loc_00499B93: 52                    push edx
  loc_00499B94: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499B9A: 50                    push eax
  loc_00499B9B: 8D45C0                lea eax, var_40
  loc_00499B9E: 50                    push eax
  loc_00499B9F: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00499BA5: 83C410                add esp, 00000010h
  loc_00499BA8: 50                    push eax
  loc_00499BA9: 8D4DDC                lea ecx, var_24
  loc_00499BAC: 51                    push ecx
  loc_00499BAD: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499BB3: 50                    push eax
  loc_00499BB4: 68B49E4100            push 00419EB4h ; "TipoSerie"
  loc_00499BB9: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499BBE: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499BC3: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00499BC9: 8D4DDC                lea ecx, var_24
  loc_00499BCC: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499BD2: 8D4DD4                lea ecx, var_2C
  loc_00499BD5: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499BDB: 8D4DC0                lea ecx, var_40
  loc_00499BDE: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00499BE4: C745FC12000000        mov var_4, 00000012h
  loc_00499BEB: 6A00                  push 00000000h
  loc_00499BED: 6A00                  push 00000000h
  loc_00499BEF: 8B5508                mov edx, arg_8
  loc_00499BF2: 8B02                  mov eax, [edx]
  loc_00499BF4: 8B4D08                mov ecx, arg_8
  loc_00499BF7: 51                    push ecx
  loc_00499BF8: FF9078030000          call [eax+00000378h]
  loc_00499BFE: 50                    push eax
  loc_00499BFF: 8D55D4                lea edx, var_2C
  loc_00499C02: 52                    push edx
  loc_00499C03: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499C09: 50                    push eax
  loc_00499C0A: 8D45C0                lea eax, var_40
  loc_00499C0D: 50                    push eax
  loc_00499C0E: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00499C14: 83C410                add esp, 00000010h
  loc_00499C17: 50                    push eax
  loc_00499C18: 8D4DDC                lea ecx, var_24
  loc_00499C1B: 51                    push ecx
  loc_00499C1C: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00499C22: 50                    push eax
  loc_00499C23: 68909E4100            push 00419E90h ; "Qt_CartJogador"
  loc_00499C28: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00499C2D: 6890D34100            push 0041D390h ; "BINGO"
  loc_00499C32: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00499C38: 8D4DDC                lea ecx, var_24
  loc_00499C3B: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00499C41: 8D4DD4                lea ecx, var_2C
  loc_00499C44: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00499C4A: 8D4DC0                lea ecx, var_40
  loc_00499C4D: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00499C53: E9FD010000            jmp 00499E55h
  loc_00499C58: C745FC15000000        mov var_4, 00000015h
  loc_00499C5F: BA48D64100            mov edx, 0041D648h ; "Form_Unload"
  loc_00499C64: 8D4DD8                lea ecx, var_28
  loc_00499C67: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00499C6D: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_00499C72: 8D4DDC                lea ecx, var_24
  loc_00499C75: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00499C7B: 8D55D8                lea edx, var_28
  loc_00499C7E: 52                    push edx
  loc_00499C7F: 8D45DC                lea eax, var_24
  loc_00499C82: 50                    push eax
  loc_00499C83: E848ED0300            call 004D89D0h
  loc_00499C88: 898538FFFFFF          mov var_C8, eax
  loc_00499C8E: 8D4DD8                lea ecx, var_28
  loc_00499C91: 51                    push ecx
  loc_00499C92: 8D55DC                lea edx, var_24
  loc_00499C95: 52                    push edx
  loc_00499C96: 6A02                  push 00000002h
  loc_00499C98: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00499C9E: 83C40C                add esp, 0000000Ch
  loc_00499CA1: 8B8538FFFFFF          mov eax, var_C8
  loc_00499CA7: 898520FFFFFF          mov var_E0, eax
  loc_00499CAD: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_00499CB4: 7424                  jz 00499CDAh
  loc_00499CB6: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_00499CBD: 0F8472010000          jz 00499E35h
  loc_00499CC3: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_00499CCA: 0F8476010000          jz 00499E46h
  loc_00499CD0: E980010000            jmp 00499E55h
  loc_00499CD5: E97B010000            jmp 00499E55h
  loc_00499CDA: C745FC17000000        mov var_4, 00000017h
  loc_00499CE1: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00499CE7: 50                    push eax
  loc_00499CE8: 8D4DD0                lea ecx, var_30
  loc_00499CEB: 51                    push ecx
  loc_00499CEC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499CF2: 898540FFFFFF          mov var_C0, eax
  loc_00499CF8: C7459804000280        mov var_68, 80020004h
  loc_00499CFF: C745900A000000        mov var_70, 0000000Ah
  loc_00499D06: C745A804000280        mov var_58, 80020004h
  loc_00499D0D: C745A00A000000        mov var_60, 0000000Ah
  loc_00499D14: C745B804000280        mov var_48, 80020004h
  loc_00499D1B: C745B00A000000        mov var_50, 0000000Ah
  loc_00499D22: C745C804000280        mov var_38, 80020004h
  loc_00499D29: C745C00A000000        mov var_40, 0000000Ah
  loc_00499D30: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00499D36: 50                    push eax
  loc_00499D37: 8D55D4                lea edx, var_2C
  loc_00499D3A: 52                    push edx
  loc_00499D3B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499D41: 898548FFFFFF          mov var_B8, eax
  loc_00499D47: 8D854CFFFFFF          lea eax, var_B4
  loc_00499D4D: 50                    push eax
  loc_00499D4E: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00499D54: 8B11                  mov edx, [ecx]
  loc_00499D56: 8B8548FFFFFF          mov eax, var_B8
  loc_00499D5C: 50                    push eax
  loc_00499D5D: FF521C                call [edx+0000001Ch]
loc_00499D60:   DBE2 fnclex
  loc_00499D62: 898544FFFFFF          mov var_BC, eax
  loc_00499D68: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00499D6F: 7D23                  jge 00499D94h
  loc_00499D71: 6A1C                  push 0000001Ch
  loc_00499D73: 68D4884100            push 004188D4h
  loc_00499D78: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00499D7E: 51                    push ecx
  loc_00499D7F: 8B9544FFFFFF          mov edx, var_BC
  loc_00499D85: 52                    push edx
  loc_00499D86: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00499D8C: 89851CFFFFFF          mov var_E4, eax
  loc_00499D92: EB0A                  jmp 00499D9Eh
  loc_00499D94: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_00499D9E: 8D4590                lea eax, var_70
  loc_00499DA1: 50                    push eax
  loc_00499DA2: 8D4DA0                lea ecx, var_60
  loc_00499DA5: 51                    push ecx
  loc_00499DA6: 8D55B0                lea edx, var_50
  loc_00499DA9: 52                    push edx
  loc_00499DAA: 8D45C0                lea eax, var_40
  loc_00499DAD: 50                    push eax
  loc_00499DAE: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00499DB4: 51                    push ecx
  loc_00499DB5: 8B9540FFFFFF          mov edx, var_C0
  loc_00499DBB: 8B02                  mov eax, [edx]
  loc_00499DBD: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00499DC3: 51                    push ecx
  loc_00499DC4: FF5044                call [eax+00000044h]
loc_00499DC7:   DBE2 fnclex
  loc_00499DC9: 89853CFFFFFF          mov var_C4, eax
  loc_00499DCF: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00499DD6: 7D23                  jge 00499DFBh
  loc_00499DD8: 6A44                  push 00000044h
  loc_00499DDA: 68D4884100            push 004188D4h
  loc_00499DDF: 8B9540FFFFFF          mov edx, var_C0
  loc_00499DE5: 52                    push edx
  loc_00499DE6: 8B853CFFFFFF          mov eax, var_C4
  loc_00499DEC: 50                    push eax
  loc_00499DED: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00499DF3: 898518FFFFFF          mov var_E8, eax
  loc_00499DF9: EB0A                  jmp 00499E05h
  loc_00499DFB: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_00499E05: 8D4DD0                lea ecx, var_30
  loc_00499E08: 51                    push ecx
  loc_00499E09: 8D55D4                lea edx, var_2C
  loc_00499E0C: 52                    push edx
  loc_00499E0D: 6A02                  push 00000002h
  loc_00499E0F: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00499E15: 83C40C                add esp, 0000000Ch
  loc_00499E18: 8D4590                lea eax, var_70
  loc_00499E1B: 50                    push eax
  loc_00499E1C: 8D4DA0                lea ecx, var_60
  loc_00499E1F: 51                    push ecx
  loc_00499E20: 8D55B0                lea edx, var_50
  loc_00499E23: 52                    push edx
  loc_00499E24: 8D45C0                lea eax, var_40
  loc_00499E27: 50                    push eax
  loc_00499E28: 6A04                  push 00000004h
  loc_00499E2A: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00499E30: 83C414                add esp, 00000014h
  loc_00499E33: EB20                  jmp 00499E55h
  loc_00499E35: C745FC19000000        mov var_4, 00000019h
  loc_00499E3C: 6AFE                  push FFFFFFFEh
  loc_00499E3E: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00499E44: EB0F                  jmp 00499E55h
  loc_00499E46: C745FC1B000000        mov var_4, 0000001Bh
  loc_00499E4D: 6AFF                  push FFFFFFFFh
  loc_00499E4F: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00499E55: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00499E5B: 68A59E4900            push 00499EA5h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_00499E60: EB42                  jmp 00499EA4h
  loc_00499E62: 8D4DD8                lea ecx, var_28
  loc_00499E65: 51                    push ecx
  loc_00499E66: 8D55DC                lea edx, var_24
  loc_00499E69: 52                    push edx
  loc_00499E6A: 6A02                  push 00000002h
  loc_00499E6C: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00499E72: 83C40C                add esp, 0000000Ch
  loc_00499E75: 8D45D0                lea eax, var_30
  loc_00499E78: 50                    push eax
  loc_00499E79: 8D4DD4                lea ecx, var_2C
  loc_00499E7C: 51                    push ecx
  loc_00499E7D: 6A02                  push 00000002h
  loc_00499E7F: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00499E85: 83C40C                add esp, 0000000Ch
  loc_00499E88: 8D5590                lea edx, var_70
  loc_00499E8B: 52                    push edx
  loc_00499E8C: 8D45A0                lea eax, var_60
  loc_00499E8F: 50                    push eax
  loc_00499E90: 8D4DB0                lea ecx, var_50
  loc_00499E93: 51                    push ecx
  loc_00499E94: 8D55C0                lea edx, var_40
  loc_00499E97: 52                    push edx
  loc_00499E98: 6A04                  push 00000004h
  loc_00499E9A: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00499EA0: 83C414                add esp, 00000014h
loc_00499EA3:   C3 ret
loc_00499EA4:   C3 ret
  loc_00499EA5: 8B4508                mov eax, arg_8
  loc_00499EA8: 8B08                  mov ecx, [eax]
  loc_00499EAA: 8B5508                mov edx, arg_8
  loc_00499EAD: 52                    push edx
  loc_00499EAE: FF5108                call [ecx+00000008h]
  loc_00499EB1: 8B45F0                mov eax, var_10
  loc_00499EB4: 8B4DE0                mov ecx, var_20
  loc_00499EB7: 64890D00000000        mov fs:[00000000h], ecx
  loc_00499EBE: 5F                    pop edi
  loc_00499EBF: 5E                    pop esi
  loc_00499EC0: 5B                    pop ebx
  loc_00499EC1: 8BE5                  mov esp, ebp
  loc_00499EC3: 5D                    pop ebp
  loc_00499EC4: C20800                retn 0008h
End Sub

Private Sub txtVl_Bingo_KeyPress(KeyAscii As Integer) '49AE30
  loc_0049AE30: 55                    push ebp
  loc_0049AE31: 8BEC                  mov ebp, esp
  loc_0049AE33: 83EC18                sub esp, 00000018h
  loc_0049AE36: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049AE3B: 64A100000000          mov eax, fs:[00000000h]
  loc_0049AE41: 50                    push eax
  loc_0049AE42: 64892500000000        mov fs:[00000000h], esp
  loc_0049AE49: B8CC000000            mov eax, 000000CCh
  loc_0049AE4E: E83D18F7FF            call 0040C690h ; __vbaChkstk
  loc_0049AE53: 53                    push ebx
  loc_0049AE54: 56                    push esi
  loc_0049AE55: 57                    push edi
  loc_0049AE56: 8965E8                mov var_18, esp
  loc_0049AE59: C745EC104E4000        mov var_14, 00404E10h
  loc_0049AE60: 8B4508                mov eax, arg_8
  loc_0049AE63: 83E001                and eax, 00000001h
  loc_0049AE66: 8945F0                mov var_10, eax
  loc_0049AE69: 8B4D08                mov ecx, arg_8
  loc_0049AE6C: 83E1FE                and ecx, FFFFFFFEh
  loc_0049AE6F: 894D08                mov arg_8, ecx
  loc_0049AE72: C745F400000000        mov var_C, 00000000h
  loc_0049AE79: 8B5508                mov edx, arg_8
  loc_0049AE7C: 8B02                  mov eax, [edx]
  loc_0049AE7E: 8B4D08                mov ecx, arg_8
  loc_0049AE81: 51                    push ecx
  loc_0049AE82: FF5004                call [eax+00000004h]
  loc_0049AE85: C745FC01000000        mov var_4, 00000001h
  loc_0049AE8C: C745FC02000000        mov var_4, 00000002h
  loc_0049AE93: 6A01                  push 00000001h
  loc_0049AE95: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049AE9B: C745FC04000000        mov var_4, 00000004h
  loc_0049AEA2: 8B550C                mov edx, arg_C
  loc_0049AEA5: 52                    push edx
  loc_0049AEA6: 8B4508                mov eax, arg_8
  loc_0049AEA9: 8B08                  mov ecx, [eax]
  loc_0049AEAB: 8B5508                mov edx, arg_8
  loc_0049AEAE: 52                    push edx
  loc_0049AEAF: FF912C070000          call [ecx+0000072Ch]
  loc_0049AEB5: 898548FFFFFF          mov var_B8, eax
  loc_0049AEBB: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_0049AEC2: 7D23                  jge 0049AEE7h
  loc_0049AEC4: 682C070000            push 0000072Ch
  loc_0049AEC9: 684CCE4100            push 0041CE4Ch ; "蓇駳锧䃂貱ᤞ䒦婤浣䅤慰慧r"
  loc_0049AECE: 8B4508                mov eax, arg_8
  loc_0049AED1: 50                    push eax
  loc_0049AED2: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049AED8: 51                    push ecx
  loc_0049AED9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049AEDF: 898520FFFFFF          mov var_E0, eax
  loc_0049AEE5: EB0A                  jmp 0049AEF1h
  loc_0049AEE7: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_0049AEF1: E9FD010000            jmp 0049B0F3h
  loc_0049AEF6: C745FC07000000        mov var_4, 00000007h
  loc_0049AEFD: BAB89F4100            mov edx, 00419FB8h ; "txtVl_Bingo_KeyPress"
  loc_0049AF02: 8D4DD8                lea ecx, var_28
  loc_0049AF05: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049AF0B: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049AF10: 8D4DDC                lea ecx, var_24
  loc_0049AF13: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049AF19: 8D55D8                lea edx, var_28
  loc_0049AF1C: 52                    push edx
  loc_0049AF1D: 8D45DC                lea eax, var_24
  loc_0049AF20: 50                    push eax
  loc_0049AF21: E8AADA0300            call 004D89D0h
  loc_0049AF26: 898538FFFFFF          mov var_C8, eax
  loc_0049AF2C: 8D4DD8                lea ecx, var_28
  loc_0049AF2F: 51                    push ecx
  loc_0049AF30: 8D55DC                lea edx, var_24
  loc_0049AF33: 52                    push edx
  loc_0049AF34: 6A02                  push 00000002h
  loc_0049AF36: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049AF3C: 83C40C                add esp, 0000000Ch
  loc_0049AF3F: 8B8538FFFFFF          mov eax, var_C8
  loc_0049AF45: 89851CFFFFFF          mov var_E4, eax
  loc_0049AF4B: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_0049AF52: 7424                  jz 0049AF78h
  loc_0049AF54: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0049AF5B: 0F8472010000          jz 0049B0D3h
  loc_0049AF61: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_0049AF68: 0F8476010000          jz 0049B0E4h
  loc_0049AF6E: E980010000            jmp 0049B0F3h
  loc_0049AF73: E97B010000            jmp 0049B0F3h
  loc_0049AF78: C745FC09000000        mov var_4, 00000009h
  loc_0049AF7F: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049AF85: 50                    push eax
  loc_0049AF86: 8D4DD0                lea ecx, var_30
  loc_0049AF89: 51                    push ecx
  loc_0049AF8A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049AF90: 898540FFFFFF          mov var_C0, eax
  loc_0049AF96: C7459804000280        mov var_68, 80020004h
  loc_0049AF9D: C745900A000000        mov var_70, 0000000Ah
  loc_0049AFA4: C745A804000280        mov var_58, 80020004h
  loc_0049AFAB: C745A00A000000        mov var_60, 0000000Ah
  loc_0049AFB2: C745B804000280        mov var_48, 80020004h
  loc_0049AFB9: C745B00A000000        mov var_50, 0000000Ah
  loc_0049AFC0: C745C804000280        mov var_38, 80020004h
  loc_0049AFC7: C745C00A000000        mov var_40, 0000000Ah
  loc_0049AFCE: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049AFD4: 50                    push eax
  loc_0049AFD5: 8D55D4                lea edx, var_2C
  loc_0049AFD8: 52                    push edx
  loc_0049AFD9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049AFDF: 898548FFFFFF          mov var_B8, eax
  loc_0049AFE5: 8D854CFFFFFF          lea eax, var_B4
  loc_0049AFEB: 50                    push eax
  loc_0049AFEC: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049AFF2: 8B11                  mov edx, [ecx]
  loc_0049AFF4: 8B8548FFFFFF          mov eax, var_B8
  loc_0049AFFA: 50                    push eax
  loc_0049AFFB: FF521C                call [edx+0000001Ch]
loc_0049AFFE:   DBE2 fnclex
  loc_0049B000: 898544FFFFFF          mov var_BC, eax
  loc_0049B006: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0049B00D: 7D23                  jge 0049B032h
  loc_0049B00F: 6A1C                  push 0000001Ch
  loc_0049B011: 68D4884100            push 004188D4h
  loc_0049B016: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B01C: 51                    push ecx
  loc_0049B01D: 8B9544FFFFFF          mov edx, var_BC
  loc_0049B023: 52                    push edx
  loc_0049B024: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B02A: 898518FFFFFF          mov var_E8, eax
  loc_0049B030: EB0A                  jmp 0049B03Ch
  loc_0049B032: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0049B03C: 8D4590                lea eax, var_70
  loc_0049B03F: 50                    push eax
  loc_0049B040: 8D4DA0                lea ecx, var_60
  loc_0049B043: 51                    push ecx
  loc_0049B044: 8D55B0                lea edx, var_50
  loc_0049B047: 52                    push edx
  loc_0049B048: 8D45C0                lea eax, var_40
  loc_0049B04B: 50                    push eax
  loc_0049B04C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0049B052: 51                    push ecx
  loc_0049B053: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B059: 8B02                  mov eax, [edx]
  loc_0049B05B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0049B061: 51                    push ecx
  loc_0049B062: FF5044                call [eax+00000044h]
loc_0049B065:   DBE2 fnclex
  loc_0049B067: 89853CFFFFFF          mov var_C4, eax
  loc_0049B06D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0049B074: 7D23                  jge 0049B099h
  loc_0049B076: 6A44                  push 00000044h
  loc_0049B078: 68D4884100            push 004188D4h
  loc_0049B07D: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B083: 52                    push edx
  loc_0049B084: 8B853CFFFFFF          mov eax, var_C4
  loc_0049B08A: 50                    push eax
  loc_0049B08B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B091: 898514FFFFFF          mov var_EC, eax
  loc_0049B097: EB0A                  jmp 0049B0A3h
  loc_0049B099: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0049B0A3: 8D4DD0                lea ecx, var_30
  loc_0049B0A6: 51                    push ecx
  loc_0049B0A7: 8D55D4                lea edx, var_2C
  loc_0049B0AA: 52                    push edx
  loc_0049B0AB: 6A02                  push 00000002h
  loc_0049B0AD: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049B0B3: 83C40C                add esp, 0000000Ch
  loc_0049B0B6: 8D4590                lea eax, var_70
  loc_0049B0B9: 50                    push eax
  loc_0049B0BA: 8D4DA0                lea ecx, var_60
  loc_0049B0BD: 51                    push ecx
  loc_0049B0BE: 8D55B0                lea edx, var_50
  loc_0049B0C1: 52                    push edx
  loc_0049B0C2: 8D45C0                lea eax, var_40
  loc_0049B0C5: 50                    push eax
  loc_0049B0C6: 6A04                  push 00000004h
  loc_0049B0C8: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049B0CE: 83C414                add esp, 00000014h
  loc_0049B0D1: EB20                  jmp 0049B0F3h
  loc_0049B0D3: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049B0DA: 6AFE                  push FFFFFFFEh
  loc_0049B0DC: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049B0E2: EB0F                  jmp 0049B0F3h
  loc_0049B0E4: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049B0EB: 6AFF                  push FFFFFFFFh
  loc_0049B0ED: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049B0F3: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049B0F9: 6843B14900            push 0049B143h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0049B0FE: EB42                  jmp 0049B142h
  loc_0049B100: 8D4DD8                lea ecx, var_28
  loc_0049B103: 51                    push ecx
  loc_0049B104: 8D55DC                lea edx, var_24
  loc_0049B107: 52                    push edx
  loc_0049B108: 6A02                  push 00000002h
  loc_0049B10A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049B110: 83C40C                add esp, 0000000Ch
  loc_0049B113: 8D45D0                lea eax, var_30
  loc_0049B116: 50                    push eax
  loc_0049B117: 8D4DD4                lea ecx, var_2C
  loc_0049B11A: 51                    push ecx
  loc_0049B11B: 6A02                  push 00000002h
  loc_0049B11D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049B123: 83C40C                add esp, 0000000Ch
  loc_0049B126: 8D5590                lea edx, var_70
  loc_0049B129: 52                    push edx
  loc_0049B12A: 8D45A0                lea eax, var_60
  loc_0049B12D: 50                    push eax
  loc_0049B12E: 8D4DB0                lea ecx, var_50
  loc_0049B131: 51                    push ecx
  loc_0049B132: 8D55C0                lea edx, var_40
  loc_0049B135: 52                    push edx
  loc_0049B136: 6A04                  push 00000004h
  loc_0049B138: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049B13E: 83C414                add esp, 00000014h
loc_0049B141:   C3 ret
loc_0049B142:   C3 ret
  loc_0049B143: 8B4508                mov eax, arg_8
  loc_0049B146: 8B08                  mov ecx, [eax]
  loc_0049B148: 8B5508                mov edx, arg_8
  loc_0049B14B: 52                    push edx
  loc_0049B14C: FF5108                call [ecx+00000008h]
  loc_0049B14F: 8B45F0                mov eax, var_10
  loc_0049B152: 8B4DE0                mov ecx, var_20
  loc_0049B155: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049B15C: 5F                    pop edi
  loc_0049B15D: 5E                    pop esi
  loc_0049B15E: 5B                    pop ebx
  loc_0049B15F: 8BE5                  mov esp, ebp
  loc_0049B161: 5D                    pop ebp
  loc_0049B162: C20800                retn 0008h
End Sub

Private Sub grd_AfterDelete() '499ED0
  loc_00499ED0: 55                    push ebp
  loc_00499ED1: 8BEC                  mov ebp, esp
  loc_00499ED3: 83EC18                sub esp, 00000018h
  loc_00499ED6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00499EDB: 64A100000000          mov eax, fs:[00000000h]
  loc_00499EE1: 50                    push eax
  loc_00499EE2: 64892500000000        mov fs:[00000000h], esp
  loc_00499EE9: B80C010000            mov eax, 0000010Ch
  loc_00499EEE: E89D27F7FF            call 0040C690h ; __vbaChkstk
  loc_00499EF3: 53                    push ebx
  loc_00499EF4: 56                    push esi
  loc_00499EF5: 57                    push edi
  loc_00499EF6: 8965E8                mov var_18, esp
  loc_00499EF9: C745EC884B4000        mov var_14, 00404B88h
  loc_00499F00: 8B4508                mov eax, arg_8
  loc_00499F03: 83E001                and eax, 00000001h
  loc_00499F06: 8945F0                mov var_10, eax
  loc_00499F09: 8B4D08                mov ecx, arg_8
  loc_00499F0C: 83E1FE                and ecx, FFFFFFFEh
  loc_00499F0F: 894D08                mov arg_8, ecx
  loc_00499F12: C745F400000000        mov var_C, 00000000h
  loc_00499F19: 8B5508                mov edx, arg_8
  loc_00499F1C: 8B02                  mov eax, [edx]
  loc_00499F1E: 8B4D08                mov ecx, arg_8
  loc_00499F21: 51                    push ecx
  loc_00499F22: FF5004                call [eax+00000004h]
  loc_00499F25: C745FC01000000        mov var_4, 00000001h
  loc_00499F2C: C745FC02000000        mov var_4, 00000002h
  loc_00499F33: 6A01                  push 00000001h
  loc_00499F35: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00499F3B: C745FC04000000        mov var_4, 00000004h
  loc_00499F42: 8B5508                mov edx, arg_8
  loc_00499F45: 668B423A              mov ax, [edx+0000003Ah]
  loc_00499F49: 662D0100              sub ax, 0001h
  loc_00499F4D: 0F808F040000          jo 0049A3E2h
  loc_00499F53: 8B4D08                mov ecx, arg_8
  loc_00499F56: 6689413A              mov [ecx+0000003Ah], ax
  loc_00499F5A: C745FC06000000        mov var_4, 00000006h
  loc_00499F61: 8B5508                mov edx, arg_8
  loc_00499F64: 8B02                  mov eax, [edx]
  loc_00499F66: 8B4D08                mov ecx, arg_8
  loc_00499F69: 51                    push ecx
  loc_00499F6A: FF9008030000          call [eax+00000308h]
  loc_00499F70: 50                    push eax
  loc_00499F71: 8D55D4                lea edx, var_2C
  loc_00499F74: 52                    push edx
  loc_00499F75: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00499F7B: 898508FFFFFF          mov var_F8, eax
  loc_00499F81: 8B4508                mov eax, arg_8
  loc_00499F84: 668B483A              mov cx, [eax+0000003Ah]
  loc_00499F88: 51                    push ecx
  loc_00499F89: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_00499F8F: 8BD0                  mov edx, eax
  loc_00499F91: 8D4DDC                lea ecx, var_24
  loc_00499F94: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_00499F9A: 50                    push eax
  loc_00499F9B: 68A8D24100            push 0041D2A8h ; " Rodada"
  loc_00499FA0: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00499FA6: 894598                mov var_68, eax
  loc_00499FA9: C7459008000000        mov var_70, 00000008h
  loc_00499FB0: C78538FFFFFF588F4100  mov var_C8, 00418F58h
  loc_00499FBA: C78530FFFFFF08000000  mov var_D0, 00000008h
  loc_00499FC4: 8D9530FFFFFF          lea edx, var_D0
  loc_00499FCA: 8D4DB0                lea ecx, var_50
  loc_00499FCD: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00499FD3: C78548FFFFFF3C894100  mov var_B8, 0041893Ch ; "s"
  loc_00499FDD: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_00499FE7: 8D9540FFFFFF          lea edx, var_C0
  loc_00499FED: 8D4DC0                lea ecx, var_40
  loc_00499FF0: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00499FF6: 8B5508                mov edx, arg_8
  loc_00499FF9: 33C0                  xor eax, eax
  loc_00499FFB: 66837A3A01            cmp [edx+0000003Ah], 0001h
  loc_0049A000: 0F9FC0                setg al
  loc_0049A003: F7D8                  neg eax
  loc_0049A005: 66898558FFFFFF        mov var_A8, ax
  loc_0049A00C: C78550FFFFFF0B000000  mov var_B0, 0000000Bh
  loc_0049A016: 8D4DB0                lea ecx, var_50
  loc_0049A019: 51                    push ecx
  loc_0049A01A: 8D55C0                lea edx, var_40
  loc_0049A01D: 52                    push edx
  loc_0049A01E: 8D8550FFFFFF          lea eax, var_B0
  loc_0049A024: 50                    push eax
  loc_0049A025: 8D4DA0                lea ecx, var_60
  loc_0049A028: 51                    push ecx
  loc_0049A029: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_0049A02F: C78518FFFFFF588F4100  mov var_E8, 00418F58h
  loc_0049A039: C78510FFFFFF08000000  mov var_F0, 00000008h
  loc_0049A043: 8D9510FFFFFF          lea edx, var_F0
  loc_0049A049: 8D8D70FFFFFF          lea ecx, var_90
  loc_0049A04F: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049A055: 8B5508                mov edx, arg_8
  loc_0049A058: 33C0                  xor eax, eax
  loc_0049A05A: 66837A3A00            cmp [edx+0000003Ah], 0000h
  loc_0049A05F: 0F94C0                setz al
  loc_0049A062: F7D8                  neg eax
  loc_0049A064: 66898528FFFFFF        mov var_D8, ax
  loc_0049A06B: C78520FFFFFF0B000000  mov var_E0, 0000000Bh
  loc_0049A075: 8D4D90                lea ecx, var_70
  loc_0049A078: 51                    push ecx
  loc_0049A079: 8D55A0                lea edx, var_60
  loc_0049A07C: 52                    push edx
  loc_0049A07D: 8D4580                lea eax, var_80
  loc_0049A080: 50                    push eax
  loc_0049A081: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0049A087: 50                    push eax
  loc_0049A088: 8D8D70FFFFFF          lea ecx, var_90
  loc_0049A08E: 51                    push ecx
  loc_0049A08F: 8D9520FFFFFF          lea edx, var_E0
  loc_0049A095: 52                    push edx
  loc_0049A096: 8D8560FFFFFF          lea eax, var_A0
  loc_0049A09C: 50                    push eax
  loc_0049A09D: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_0049A0A3: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0049A0A9: 51                    push ecx
  loc_0049A0AA: 8D55D8                lea edx, var_28
  loc_0049A0AD: 52                    push edx
  loc_0049A0AE: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0049A0B4: 50                    push eax
  loc_0049A0B5: 8B8508FFFFFF          mov eax, var_F8
  loc_0049A0BB: 8B08                  mov ecx, [eax]
  loc_0049A0BD: 8B9508FFFFFF          mov edx, var_F8
  loc_0049A0C3: 52                    push edx
  loc_0049A0C4: FF5154                call [ecx+00000054h]
loc_0049A0C7:   DBE2 fnclex
  loc_0049A0C9: 898504FFFFFF          mov var_FC, eax
  loc_0049A0CF: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_0049A0D6: 7D23                  jge 0049A0FBh
  loc_0049A0D8: 6A54                  push 00000054h
  loc_0049A0DA: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0049A0DF: 8B8508FFFFFF          mov eax, var_F8
  loc_0049A0E5: 50                    push eax
  loc_0049A0E6: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0049A0EC: 51                    push ecx
  loc_0049A0ED: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A0F3: 8985E0FEFFFF          mov var_120, eax
  loc_0049A0F9: EB0A                  jmp 0049A105h
  loc_0049A0FB: C785E0FEFFFF00000000  mov var_120, 00000000h
  loc_0049A105: 8D55D8                lea edx, var_28
  loc_0049A108: 52                    push edx
  loc_0049A109: 8D45DC                lea eax, var_24
  loc_0049A10C: 50                    push eax
  loc_0049A10D: 6A02                  push 00000002h
  loc_0049A10F: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049A115: 83C40C                add esp, 0000000Ch
  loc_0049A118: 8D4DD4                lea ecx, var_2C
  loc_0049A11B: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049A121: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0049A127: 51                    push ecx
  loc_0049A128: 8D5580                lea edx, var_80
  loc_0049A12B: 52                    push edx
  loc_0049A12C: 8D8570FFFFFF          lea eax, var_90
  loc_0049A132: 50                    push eax
  loc_0049A133: 8D8D20FFFFFF          lea ecx, var_E0
  loc_0049A139: 51                    push ecx
  loc_0049A13A: 8D55A0                lea edx, var_60
  loc_0049A13D: 52                    push edx
  loc_0049A13E: 8D4590                lea eax, var_70
  loc_0049A141: 50                    push eax
  loc_0049A142: 8D4DB0                lea ecx, var_50
  loc_0049A145: 51                    push ecx
  loc_0049A146: 8D55C0                lea edx, var_40
  loc_0049A149: 52                    push edx
  loc_0049A14A: 8D8550FFFFFF          lea eax, var_B0
  loc_0049A150: 50                    push eax
  loc_0049A151: 6A09                  push 00000009h
  loc_0049A153: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049A159: 83C428                add esp, 00000028h
  loc_0049A15C: E9FD010000            jmp 0049A35Eh
  loc_0049A161: C745FC09000000        mov var_4, 00000009h
  loc_0049A168: BA84D64100            mov edx, 0041D684h ; "grd_AfterDelete"
  loc_0049A16D: 8D4DD8                lea ecx, var_28
  loc_0049A170: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049A176: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049A17B: 8D4DDC                lea ecx, var_24
  loc_0049A17E: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049A184: 8D4DD8                lea ecx, var_28
  loc_0049A187: 51                    push ecx
  loc_0049A188: 8D55DC                lea edx, var_24
  loc_0049A18B: 52                    push edx
  loc_0049A18C: E83FE80300            call 004D89D0h
  loc_0049A191: 8985F8FEFFFF          mov var_108, eax
  loc_0049A197: 8D45D8                lea eax, var_28
  loc_0049A19A: 50                    push eax
  loc_0049A19B: 8D4DDC                lea ecx, var_24
  loc_0049A19E: 51                    push ecx
  loc_0049A19F: 6A02                  push 00000002h
  loc_0049A1A1: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049A1A7: 83C40C                add esp, 0000000Ch
  loc_0049A1AA: 8B95F8FEFFFF          mov edx, var_108
  loc_0049A1B0: 8995DCFEFFFF          mov var_124, edx
  loc_0049A1B6: 83BDDCFEFFFF03        cmp var_124, 00000003h
  loc_0049A1BD: 7424                  jz 0049A1E3h
  loc_0049A1BF: 83BDDCFEFFFF04        cmp var_124, 00000004h
  loc_0049A1C6: 0F8472010000          jz 0049A33Eh
  loc_0049A1CC: 83BDDCFEFFFF05        cmp var_124, 00000005h
  loc_0049A1D3: 0F8476010000          jz 0049A34Fh
  loc_0049A1D9: E980010000            jmp 0049A35Eh
  loc_0049A1DE: E97B010000            jmp 0049A35Eh
  loc_0049A1E3: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049A1EA: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049A1F0: 50                    push eax
  loc_0049A1F1: 8D45D0                lea eax, var_30
  loc_0049A1F4: 50                    push eax
  loc_0049A1F5: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A1FB: 898500FFFFFF          mov var_100, eax
  loc_0049A201: C7459804000280        mov var_68, 80020004h
  loc_0049A208: C745900A000000        mov var_70, 0000000Ah
  loc_0049A20F: C745A804000280        mov var_58, 80020004h
  loc_0049A216: C745A00A000000        mov var_60, 0000000Ah
  loc_0049A21D: C745B804000280        mov var_48, 80020004h
  loc_0049A224: C745B00A000000        mov var_50, 0000000Ah
  loc_0049A22B: C745C804000280        mov var_38, 80020004h
  loc_0049A232: C745C00A000000        mov var_40, 0000000Ah
  loc_0049A239: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049A23F: 50                    push eax
  loc_0049A240: 8D4DD4                lea ecx, var_2C
  loc_0049A243: 51                    push ecx
  loc_0049A244: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A24A: 898508FFFFFF          mov var_F8, eax
  loc_0049A250: 8D950CFFFFFF          lea edx, var_F4
  loc_0049A256: 52                    push edx
  loc_0049A257: 8B8508FFFFFF          mov eax, var_F8
  loc_0049A25D: 8B08                  mov ecx, [eax]
  loc_0049A25F: 8B9508FFFFFF          mov edx, var_F8
  loc_0049A265: 52                    push edx
  loc_0049A266: FF511C                call [ecx+0000001Ch]
loc_0049A269:   DBE2 fnclex
  loc_0049A26B: 898504FFFFFF          mov var_FC, eax
  loc_0049A271: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_0049A278: 7D23                  jge 0049A29Dh
  loc_0049A27A: 6A1C                  push 0000001Ch
  loc_0049A27C: 68D4884100            push 004188D4h
  loc_0049A281: 8B8508FFFFFF          mov eax, var_F8
  loc_0049A287: 50                    push eax
  loc_0049A288: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0049A28E: 51                    push ecx
  loc_0049A28F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A295: 8985D8FEFFFF          mov var_128, eax
  loc_0049A29B: EB0A                  jmp 0049A2A7h
  loc_0049A29D: C785D8FEFFFF00000000  mov var_128, 00000000h
  loc_0049A2A7: 8D5590                lea edx, var_70
  loc_0049A2AA: 52                    push edx
  loc_0049A2AB: 8D45A0                lea eax, var_60
  loc_0049A2AE: 50                    push eax
  loc_0049A2AF: 8D4DB0                lea ecx, var_50
  loc_0049A2B2: 51                    push ecx
  loc_0049A2B3: 8D55C0                lea edx, var_40
  loc_0049A2B6: 52                    push edx
  loc_0049A2B7: 8B850CFFFFFF          mov eax, var_F4
  loc_0049A2BD: 50                    push eax
  loc_0049A2BE: 8B8D00FFFFFF          mov ecx, var_100
  loc_0049A2C4: 8B11                  mov edx, [ecx]
  loc_0049A2C6: 8B8500FFFFFF          mov eax, var_100
  loc_0049A2CC: 50                    push eax
  loc_0049A2CD: FF5244                call [edx+00000044h]
loc_0049A2D0:   DBE2 fnclex
  loc_0049A2D2: 8985FCFEFFFF          mov var_104, eax
  loc_0049A2D8: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_0049A2DF: 7D23                  jge 0049A304h
  loc_0049A2E1: 6A44                  push 00000044h
  loc_0049A2E3: 68D4884100            push 004188D4h
  loc_0049A2E8: 8B8D00FFFFFF          mov ecx, var_100
  loc_0049A2EE: 51                    push ecx
  loc_0049A2EF: 8B95FCFEFFFF          mov edx, var_104
  loc_0049A2F5: 52                    push edx
  loc_0049A2F6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A2FC: 8985D4FEFFFF          mov var_12C, eax
  loc_0049A302: EB0A                  jmp 0049A30Eh
  loc_0049A304: C785D4FEFFFF00000000  mov var_12C, 00000000h
  loc_0049A30E: 8D45D0                lea eax, var_30
  loc_0049A311: 50                    push eax
  loc_0049A312: 8D4DD4                lea ecx, var_2C
  loc_0049A315: 51                    push ecx
  loc_0049A316: 6A02                  push 00000002h
  loc_0049A318: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049A31E: 83C40C                add esp, 0000000Ch
  loc_0049A321: 8D5590                lea edx, var_70
  loc_0049A324: 52                    push edx
  loc_0049A325: 8D45A0                lea eax, var_60
  loc_0049A328: 50                    push eax
  loc_0049A329: 8D4DB0                lea ecx, var_50
  loc_0049A32C: 51                    push ecx
  loc_0049A32D: 8D55C0                lea edx, var_40
  loc_0049A330: 52                    push edx
  loc_0049A331: 6A04                  push 00000004h
  loc_0049A333: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049A339: 83C414                add esp, 00000014h
  loc_0049A33C: EB20                  jmp 0049A35Eh
  loc_0049A33E: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049A345: 6AFE                  push FFFFFFFEh
  loc_0049A347: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049A34D: EB0F                  jmp 0049A35Eh
  loc_0049A34F: C745FC0F000000        mov var_4, 0000000Fh
  loc_0049A356: 6AFF                  push FFFFFFFFh
  loc_0049A358: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049A35E: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049A364: 68C0A34900            push 0049A3C0h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_0049A369: EB54                  jmp 0049A3BFh
  loc_0049A36B: 8D45D8                lea eax, var_28
  loc_0049A36E: 50                    push eax
  loc_0049A36F: 8D4DDC                lea ecx, var_24
  loc_0049A372: 51                    push ecx
  loc_0049A373: 6A02                  push 00000002h
  loc_0049A375: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049A37B: 83C40C                add esp, 0000000Ch
  loc_0049A37E: 8D55D0                lea edx, var_30
  loc_0049A381: 52                    push edx
  loc_0049A382: 8D45D4                lea eax, var_2C
  loc_0049A385: 50                    push eax
  loc_0049A386: 6A02                  push 00000002h
  loc_0049A388: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049A38E: 83C40C                add esp, 0000000Ch
  loc_0049A391: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0049A397: 51                    push ecx
  loc_0049A398: 8D9570FFFFFF          lea edx, var_90
  loc_0049A39E: 52                    push edx
  loc_0049A39F: 8D4580                lea eax, var_80
  loc_0049A3A2: 50                    push eax
  loc_0049A3A3: 8D4D90                lea ecx, var_70
  loc_0049A3A6: 51                    push ecx
  loc_0049A3A7: 8D55A0                lea edx, var_60
  loc_0049A3AA: 52                    push edx
  loc_0049A3AB: 8D45B0                lea eax, var_50
  loc_0049A3AE: 50                    push eax
  loc_0049A3AF: 8D4DC0                lea ecx, var_40
  loc_0049A3B2: 51                    push ecx
  loc_0049A3B3: 6A07                  push 00000007h
  loc_0049A3B5: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049A3BB: 83C420                add esp, 00000020h
loc_0049A3BE:   C3 ret
loc_0049A3BF:   C3 ret
  loc_0049A3C0: 8B5508                mov edx, arg_8
  loc_0049A3C3: 8B02                  mov eax, [edx]
  loc_0049A3C5: 8B4D08                mov ecx, arg_8
  loc_0049A3C8: 51                    push ecx
  loc_0049A3C9: FF5008                call [eax+00000008h]
  loc_0049A3CC: 8B45F0                mov eax, var_10
  loc_0049A3CF: 8B4DE0                mov ecx, var_20
  loc_0049A3D2: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049A3D9: 5F                    pop edi
  loc_0049A3DA: 5E                    pop esi
  loc_0049A3DB: 5B                    pop ebx
  loc_0049A3DC: 8BE5                  mov esp, ebp
  loc_0049A3DE: 5D                    pop ebp
  loc_0049A3DF: C20400                retn 0004h
End Sub

Private Sub grd_HeadClick(ColIndex As Integer) '49A3F0
  loc_0049A3F0: 55                    push ebp
  loc_0049A3F1: 8BEC                  mov ebp, esp
  loc_0049A3F3: 83EC18                sub esp, 00000018h
  loc_0049A3F6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049A3FB: 64A100000000          mov eax, fs:[00000000h]
  loc_0049A401: 50                    push eax
  loc_0049A402: 64892500000000        mov fs:[00000000h], esp
  loc_0049A409: B8D0000000            mov eax, 000000D0h
  loc_0049A40E: E87D22F7FF            call 0040C690h ; __vbaChkstk
  loc_0049A413: 53                    push ebx
  loc_0049A414: 56                    push esi
  loc_0049A415: 57                    push edi
  loc_0049A416: 8965E8                mov var_18, esp
  loc_0049A419: C745EC304C4000        mov var_14, 00404C30h
  loc_0049A420: 8B4508                mov eax, arg_8
  loc_0049A423: 83E001                and eax, 00000001h
  loc_0049A426: 8945F0                mov var_10, eax
  loc_0049A429: 8B4D08                mov ecx, arg_8
  loc_0049A42C: 83E1FE                and ecx, FFFFFFFEh
  loc_0049A42F: 894D08                mov arg_8, ecx
  loc_0049A432: C745F400000000        mov var_C, 00000000h
  loc_0049A439: 8B5508                mov edx, arg_8
  loc_0049A43C: 8B02                  mov eax, [edx]
  loc_0049A43E: 8B4D08                mov ecx, arg_8
  loc_0049A441: 51                    push ecx
  loc_0049A442: FF5004                call [eax+00000004h]
  loc_0049A445: C745FC01000000        mov var_4, 00000001h
  loc_0049A44C: C745FC02000000        mov var_4, 00000002h
  loc_0049A453: 6A01                  push 00000001h
  loc_0049A455: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049A45B: C745FC04000000        mov var_4, 00000004h
  loc_0049A462: 668B550C              mov dx, arg_C
  loc_0049A466: 66895584              mov var_7C, dx
  loc_0049A46A: C7857CFFFFFF02000000  mov var_84, 00000002h
  loc_0049A474: 6A00                  push 00000000h
  loc_0049A476: 6A08                  push 00000008h
  loc_0049A478: 6888C54100            push 0041C588h ; "㓗ൢ�ᇑ�怀悗킉h"
  loc_0049A47D: B810000000            mov eax, 00000010h
  loc_0049A482: E80922F7FF            call 0040C690h ; __vbaChkstk
  loc_0049A487: 8BC4                  mov eax, esp
  loc_0049A489: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0049A48F: 8908                  mov [eax], ecx
  loc_0049A491: 8B5580                mov edx, var_80
  loc_0049A494: 895004                mov [eax+00000004h], edx
  loc_0049A497: 8B4D84                mov ecx, var_7C
  loc_0049A49A: 894808                mov [eax+00000008h], ecx
  loc_0049A49D: 8B5588                mov edx, var_78
  loc_0049A4A0: 89500C                mov [eax+0000000Ch], edx
  loc_0049A4A3: 6A01                  push 00000001h
  loc_0049A4A5: 6A00                  push 00000000h
  loc_0049A4A7: 68D8C64100            push 0041C6D8h ; "㓖ൢ�ᇑ�怀悗킉"
  loc_0049A4AC: 6A00                  push 00000000h
  loc_0049A4AE: 6A08                  push 00000008h
  loc_0049A4B0: 8B4508                mov eax, arg_8
  loc_0049A4B3: 8B08                  mov ecx, [eax]
  loc_0049A4B5: 8B5508                mov edx, arg_8
  loc_0049A4B8: 52                    push edx
  loc_0049A4B9: FF918C030000          call [ecx+0000038Ch]
  loc_0049A4BF: 50                    push eax
  loc_0049A4C0: 8D45D4                lea eax, var_2C
  loc_0049A4C3: 50                    push eax
  loc_0049A4C4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A4CA: 50                    push eax
  loc_0049A4CB: 8D4DBC                lea ecx, var_44
  loc_0049A4CE: 51                    push ecx
  loc_0049A4CF: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A4D5: 83C410                add esp, 00000010h
  loc_0049A4D8: 50                    push eax
  loc_0049A4D9: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0049A4DF: 50                    push eax
  loc_0049A4E0: 8D55D0                lea edx, var_30
  loc_0049A4E3: 52                    push edx
  loc_0049A4E4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A4EA: 50                    push eax
  loc_0049A4EB: 8D45AC                lea eax, var_54
  loc_0049A4EE: 50                    push eax
  loc_0049A4EF: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A4F5: 83C420                add esp, 00000020h
  loc_0049A4F8: 50                    push eax
  loc_0049A4F9: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0049A4FF: 50                    push eax
  loc_0049A500: 8D4DCC                lea ecx, var_34
  loc_0049A503: 51                    push ecx
  loc_0049A504: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A50A: 50                    push eax
  loc_0049A50B: 8D559C                lea edx, var_64
  loc_0049A50E: 52                    push edx
  loc_0049A50F: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A515: 83C410                add esp, 00000010h
  loc_0049A518: 50                    push eax
  loc_0049A519: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_0049A51F: 8BD0                  mov edx, eax
  loc_0049A521: 8D4DDC                lea ecx, var_24
  loc_0049A524: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049A52A: 50                    push eax
  loc_0049A52B: 8B4508                mov eax, arg_8
  loc_0049A52E: 8B4834                mov ecx, [eax+00000034h]
  loc_0049A531: 8B5508                mov edx, arg_8
  loc_0049A534: 8B4234                mov eax, [edx+00000034h]
  loc_0049A537: 8B10                  mov edx, [eax]
  loc_0049A539: 51                    push ecx
  loc_0049A53A: FF92D4000000          call [edx+000000D4h]
loc_0049A540:   DBE2 fnclex
  loc_0049A542: 898544FFFFFF          mov var_BC, eax
  loc_0049A548: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0049A54F: 7D26                  jge 0049A577h
  loc_0049A551: 68D4000000            push 000000D4h
  loc_0049A556: 68CC9C4100            push 00419CCCh
  loc_0049A55B: 8B4508                mov eax, arg_8
  loc_0049A55E: 8B4834                mov ecx, [eax+00000034h]
  loc_0049A561: 51                    push ecx
  loc_0049A562: 8B9544FFFFFF          mov edx, var_BC
  loc_0049A568: 52                    push edx
  loc_0049A569: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A56F: 89851CFFFFFF          mov var_E4, eax
  loc_0049A575: EB0A                  jmp 0049A581h
  loc_0049A577: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0049A581: 8D4DDC                lea ecx, var_24
  loc_0049A584: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_0049A58A: 8D45CC                lea eax, var_34
  loc_0049A58D: 50                    push eax
  loc_0049A58E: 8D4DD0                lea ecx, var_30
  loc_0049A591: 51                    push ecx
  loc_0049A592: 8D55D4                lea edx, var_2C
  loc_0049A595: 52                    push edx
  loc_0049A596: 6A03                  push 00000003h
  loc_0049A598: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049A59E: 83C410                add esp, 00000010h
  loc_0049A5A1: 8D459C                lea eax, var_64
  loc_0049A5A4: 50                    push eax
  loc_0049A5A5: 8D4DAC                lea ecx, var_54
  loc_0049A5A8: 51                    push ecx
  loc_0049A5A9: 8D55BC                lea edx, var_44
  loc_0049A5AC: 52                    push edx
  loc_0049A5AD: 6A03                  push 00000003h
  loc_0049A5AF: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049A5B5: 83C410                add esp, 00000010h
  loc_0049A5B8: E9FD010000            jmp 0049A7BAh
  loc_0049A5BD: C745FC07000000        mov var_4, 00000007h
  loc_0049A5C4: BAA8D64100            mov edx, 0041D6A8h ; "grd_HeadClick"
  loc_0049A5C9: 8D4DD8                lea ecx, var_28
  loc_0049A5CC: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049A5D2: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049A5D7: 8D4DDC                lea ecx, var_24
  loc_0049A5DA: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049A5E0: 8D45D8                lea eax, var_28
  loc_0049A5E3: 50                    push eax
  loc_0049A5E4: 8D4DDC                lea ecx, var_24
  loc_0049A5E7: 51                    push ecx
  loc_0049A5E8: E8E3E30300            call 004D89D0h
  loc_0049A5ED: 898534FFFFFF          mov var_CC, eax
  loc_0049A5F3: 8D55D8                lea edx, var_28
  loc_0049A5F6: 52                    push edx
  loc_0049A5F7: 8D45DC                lea eax, var_24
  loc_0049A5FA: 50                    push eax
  loc_0049A5FB: 6A02                  push 00000002h
  loc_0049A5FD: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049A603: 83C40C                add esp, 0000000Ch
  loc_0049A606: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0049A60C: 898D18FFFFFF          mov var_E8, ecx
  loc_0049A612: 83BD18FFFFFF03        cmp var_E8, 00000003h
  loc_0049A619: 7424                  jz 0049A63Fh
  loc_0049A61B: 83BD18FFFFFF04        cmp var_E8, 00000004h
  loc_0049A622: 0F8472010000          jz 0049A79Ah
  loc_0049A628: 83BD18FFFFFF05        cmp var_E8, 00000005h
  loc_0049A62F: 0F8476010000          jz 0049A7ABh
  loc_0049A635: E980010000            jmp 0049A7BAh
  loc_0049A63A: E97B010000            jmp 0049A7BAh
  loc_0049A63F: C745FC09000000        mov var_4, 00000009h
  loc_0049A646: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049A64C: 50                    push eax
  loc_0049A64D: 8D55D0                lea edx, var_30
  loc_0049A650: 52                    push edx
  loc_0049A651: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A657: 89853CFFFFFF          mov var_C4, eax
  loc_0049A65D: C7459404000280        mov var_6C, 80020004h
  loc_0049A664: C7458C0A000000        mov var_74, 0000000Ah
  loc_0049A66B: C745A404000280        mov var_5C, 80020004h
  loc_0049A672: C7459C0A000000        mov var_64, 0000000Ah
  loc_0049A679: C745B404000280        mov var_4C, 80020004h
  loc_0049A680: C745AC0A000000        mov var_54, 0000000Ah
  loc_0049A687: C745C404000280        mov var_3C, 80020004h
  loc_0049A68E: C745BC0A000000        mov var_44, 0000000Ah
  loc_0049A695: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049A69B: 50                    push eax
  loc_0049A69C: 8D45D4                lea eax, var_2C
  loc_0049A69F: 50                    push eax
  loc_0049A6A0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049A6A6: 898544FFFFFF          mov var_BC, eax
  loc_0049A6AC: 8D8D48FFFFFF          lea ecx, var_B8
  loc_0049A6B2: 51                    push ecx
  loc_0049A6B3: 8B9544FFFFFF          mov edx, var_BC
  loc_0049A6B9: 8B02                  mov eax, [edx]
  loc_0049A6BB: 8B8D44FFFFFF          mov ecx, var_BC
  loc_0049A6C1: 51                    push ecx
  loc_0049A6C2: FF501C                call [eax+0000001Ch]
loc_0049A6C5:   DBE2 fnclex
  loc_0049A6C7: 898540FFFFFF          mov var_C0, eax
  loc_0049A6CD: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_0049A6D4: 7D23                  jge 0049A6F9h
  loc_0049A6D6: 6A1C                  push 0000001Ch
  loc_0049A6D8: 68D4884100            push 004188D4h
  loc_0049A6DD: 8B9544FFFFFF          mov edx, var_BC
  loc_0049A6E3: 52                    push edx
  loc_0049A6E4: 8B8540FFFFFF          mov eax, var_C0
  loc_0049A6EA: 50                    push eax
  loc_0049A6EB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A6F1: 898514FFFFFF          mov var_EC, eax
  loc_0049A6F7: EB0A                  jmp 0049A703h
  loc_0049A6F9: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0049A703: 8D4D8C                lea ecx, var_74
  loc_0049A706: 51                    push ecx
  loc_0049A707: 8D559C                lea edx, var_64
  loc_0049A70A: 52                    push edx
  loc_0049A70B: 8D45AC                lea eax, var_54
  loc_0049A70E: 50                    push eax
  loc_0049A70F: 8D4DBC                lea ecx, var_44
  loc_0049A712: 51                    push ecx
  loc_0049A713: 8B9548FFFFFF          mov edx, var_B8
  loc_0049A719: 52                    push edx
  loc_0049A71A: 8B853CFFFFFF          mov eax, var_C4
  loc_0049A720: 8B08                  mov ecx, [eax]
  loc_0049A722: 8B953CFFFFFF          mov edx, var_C4
  loc_0049A728: 52                    push edx
  loc_0049A729: FF5144                call [ecx+00000044h]
loc_0049A72C:   DBE2 fnclex
  loc_0049A72E: 898538FFFFFF          mov var_C8, eax
  loc_0049A734: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_0049A73B: 7D23                  jge 0049A760h
  loc_0049A73D: 6A44                  push 00000044h
  loc_0049A73F: 68D4884100            push 004188D4h
  loc_0049A744: 8B853CFFFFFF          mov eax, var_C4
  loc_0049A74A: 50                    push eax
  loc_0049A74B: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0049A751: 51                    push ecx
  loc_0049A752: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A758: 898510FFFFFF          mov var_F0, eax
  loc_0049A75E: EB0A                  jmp 0049A76Ah
  loc_0049A760: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_0049A76A: 8D55D0                lea edx, var_30
  loc_0049A76D: 52                    push edx
  loc_0049A76E: 8D45D4                lea eax, var_2C
  loc_0049A771: 50                    push eax
  loc_0049A772: 6A02                  push 00000002h
  loc_0049A774: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049A77A: 83C40C                add esp, 0000000Ch
  loc_0049A77D: 8D4D8C                lea ecx, var_74
  loc_0049A780: 51                    push ecx
  loc_0049A781: 8D559C                lea edx, var_64
  loc_0049A784: 52                    push edx
  loc_0049A785: 8D45AC                lea eax, var_54
  loc_0049A788: 50                    push eax
  loc_0049A789: 8D4DBC                lea ecx, var_44
  loc_0049A78C: 51                    push ecx
  loc_0049A78D: 6A04                  push 00000004h
  loc_0049A78F: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049A795: 83C414                add esp, 00000014h
  loc_0049A798: EB20                  jmp 0049A7BAh
  loc_0049A79A: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049A7A1: 6AFE                  push FFFFFFFEh
  loc_0049A7A3: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049A7A9: EB0F                  jmp 0049A7BAh
  loc_0049A7AB: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049A7B2: 6AFF                  push FFFFFFFFh
  loc_0049A7B4: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049A7BA: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049A7C0: 680EA84900            push 0049A80Eh ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_0049A7C5: EB46                  jmp 0049A80Dh
  loc_0049A7C7: 8D55D8                lea edx, var_28
  loc_0049A7CA: 52                    push edx
  loc_0049A7CB: 8D45DC                lea eax, var_24
  loc_0049A7CE: 50                    push eax
  loc_0049A7CF: 6A02                  push 00000002h
  loc_0049A7D1: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049A7D7: 83C40C                add esp, 0000000Ch
  loc_0049A7DA: 8D4DCC                lea ecx, var_34
  loc_0049A7DD: 51                    push ecx
  loc_0049A7DE: 8D55D0                lea edx, var_30
  loc_0049A7E1: 52                    push edx
  loc_0049A7E2: 8D45D4                lea eax, var_2C
  loc_0049A7E5: 50                    push eax
  loc_0049A7E6: 6A03                  push 00000003h
  loc_0049A7E8: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049A7EE: 83C410                add esp, 00000010h
  loc_0049A7F1: 8D4D8C                lea ecx, var_74
  loc_0049A7F4: 51                    push ecx
  loc_0049A7F5: 8D559C                lea edx, var_64
  loc_0049A7F8: 52                    push edx
  loc_0049A7F9: 8D45AC                lea eax, var_54
  loc_0049A7FC: 50                    push eax
  loc_0049A7FD: 8D4DBC                lea ecx, var_44
  loc_0049A800: 51                    push ecx
  loc_0049A801: 6A04                  push 00000004h
  loc_0049A803: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049A809: 83C414                add esp, 00000014h
loc_0049A80C:   C3 ret
loc_0049A80D:   C3 ret
  loc_0049A80E: 8B5508                mov edx, arg_8
  loc_0049A811: 8B02                  mov eax, [edx]
  loc_0049A813: 8B4D08                mov ecx, arg_8
  loc_0049A816: 51                    push ecx
  loc_0049A817: FF5008                call [eax+00000008h]
  loc_0049A81A: 8B45F0                mov eax, var_10
  loc_0049A81D: 8B4DE0                mov ecx, var_20
  loc_0049A820: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049A827: 5F                    pop edi
  loc_0049A828: 5E                    pop esi
  loc_0049A829: 5B                    pop ebx
  loc_0049A82A: 8BE5                  mov esp, ebp
  loc_0049A82C: 5D                    pop ebp
  loc_0049A82D: C20800                retn 0008h
End Sub

Private Sub txtVl_Cartela_KeyPress(KeyAscii As Integer) '49B170
  loc_0049B170: 55                    push ebp
  loc_0049B171: 8BEC                  mov ebp, esp
  loc_0049B173: 83EC18                sub esp, 00000018h
  loc_0049B176: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049B17B: 64A100000000          mov eax, fs:[00000000h]
  loc_0049B181: 50                    push eax
  loc_0049B182: 64892500000000        mov fs:[00000000h], esp
  loc_0049B189: B8C8000000            mov eax, 000000C8h
  loc_0049B18E: E8FD14F7FF            call 0040C690h ; __vbaChkstk
  loc_0049B193: 53                    push ebx
  loc_0049B194: 56                    push esi
  loc_0049B195: 57                    push edi
  loc_0049B196: 8965E8                mov var_18, esp
  loc_0049B199: C745ECB04E4000        mov var_14, 00404EB0h
  loc_0049B1A0: 8B4508                mov eax, arg_8
  loc_0049B1A3: 83E001                and eax, 00000001h
  loc_0049B1A6: 8945F0                mov var_10, eax
  loc_0049B1A9: 8B4D08                mov ecx, arg_8
  loc_0049B1AC: 83E1FE                and ecx, FFFFFFFEh
  loc_0049B1AF: 894D08                mov arg_8, ecx
  loc_0049B1B2: C745F400000000        mov var_C, 00000000h
  loc_0049B1B9: 8B5508                mov edx, arg_8
  loc_0049B1BC: 8B02                  mov eax, [edx]
  loc_0049B1BE: 8B4D08                mov ecx, arg_8
  loc_0049B1C1: 51                    push ecx
  loc_0049B1C2: FF5004                call [eax+00000004h]
  loc_0049B1C5: C745FC01000000        mov var_4, 00000001h
  loc_0049B1CC: C745FC02000000        mov var_4, 00000002h
  loc_0049B1D3: 6A01                  push 00000001h
  loc_0049B1D5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049B1DB: C745FC04000000        mov var_4, 00000004h
  loc_0049B1E2: 68D0934100            push 004193D0h ; "."
  loc_0049B1E7: FF155C104000          call [0040105Ch] ; rtcAnsiValueBstr
  loc_0049B1ED: 8B550C                mov edx, arg_C
  loc_0049B1F0: 663902                cmp [edx], ax
  loc_0049B1F3: 7518                  jnz 0049B20Dh
  loc_0049B1F5: C745FC06000000        mov var_4, 00000006h
  loc_0049B1FC: 68C8934100            push 004193C8h
  loc_0049B201: FF155C104000          call [0040105Ch] ; rtcAnsiValueBstr
  loc_0049B207: 8B4D0C                mov ecx, arg_C
  loc_0049B20A: 668901                mov [ecx], ax
  loc_0049B20D: E9FD010000            jmp 0049B40Fh
  loc_0049B212: C745FC0B000000        mov var_4, 0000000Bh
  loc_0049B219: BAE89F4100            mov edx, 00419FE8h ; "txtVl_Cartela_KeyPress"
  loc_0049B21E: 8D4DD8                lea ecx, var_28
  loc_0049B221: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049B227: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049B22C: 8D4DDC                lea ecx, var_24
  loc_0049B22F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049B235: 8D55D8                lea edx, var_28
  loc_0049B238: 52                    push edx
  loc_0049B239: 8D45DC                lea eax, var_24
  loc_0049B23C: 50                    push eax
  loc_0049B23D: E88ED70300            call 004D89D0h
  loc_0049B242: 898538FFFFFF          mov var_C8, eax
  loc_0049B248: 8D4DD8                lea ecx, var_28
  loc_0049B24B: 51                    push ecx
  loc_0049B24C: 8D55DC                lea edx, var_24
  loc_0049B24F: 52                    push edx
  loc_0049B250: 6A02                  push 00000002h
  loc_0049B252: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049B258: 83C40C                add esp, 0000000Ch
  loc_0049B25B: 8B8538FFFFFF          mov eax, var_C8
  loc_0049B261: 898520FFFFFF          mov var_E0, eax
  loc_0049B267: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_0049B26E: 7424                  jz 0049B294h
  loc_0049B270: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_0049B277: 0F8472010000          jz 0049B3EFh
  loc_0049B27D: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_0049B284: 0F8476010000          jz 0049B400h
  loc_0049B28A: E980010000            jmp 0049B40Fh
  loc_0049B28F: E97B010000            jmp 0049B40Fh
  loc_0049B294: C745FC0D000000        mov var_4, 0000000Dh
  loc_0049B29B: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049B2A1: 50                    push eax
  loc_0049B2A2: 8D4DD0                lea ecx, var_30
  loc_0049B2A5: 51                    push ecx
  loc_0049B2A6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049B2AC: 898540FFFFFF          mov var_C0, eax
  loc_0049B2B2: C7459804000280        mov var_68, 80020004h
  loc_0049B2B9: C745900A000000        mov var_70, 0000000Ah
  loc_0049B2C0: C745A804000280        mov var_58, 80020004h
  loc_0049B2C7: C745A00A000000        mov var_60, 0000000Ah
  loc_0049B2CE: C745B804000280        mov var_48, 80020004h
  loc_0049B2D5: C745B00A000000        mov var_50, 0000000Ah
  loc_0049B2DC: C745C804000280        mov var_38, 80020004h
  loc_0049B2E3: C745C00A000000        mov var_40, 0000000Ah
  loc_0049B2EA: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049B2F0: 50                    push eax
  loc_0049B2F1: 8D55D4                lea edx, var_2C
  loc_0049B2F4: 52                    push edx
  loc_0049B2F5: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049B2FB: 898548FFFFFF          mov var_B8, eax
  loc_0049B301: 8D854CFFFFFF          lea eax, var_B4
  loc_0049B307: 50                    push eax
  loc_0049B308: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B30E: 8B11                  mov edx, [ecx]
  loc_0049B310: 8B8548FFFFFF          mov eax, var_B8
  loc_0049B316: 50                    push eax
  loc_0049B317: FF521C                call [edx+0000001Ch]
loc_0049B31A:   DBE2 fnclex
  loc_0049B31C: 898544FFFFFF          mov var_BC, eax
  loc_0049B322: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0049B329: 7D23                  jge 0049B34Eh
  loc_0049B32B: 6A1C                  push 0000001Ch
  loc_0049B32D: 68D4884100            push 004188D4h
  loc_0049B332: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049B338: 51                    push ecx
  loc_0049B339: 8B9544FFFFFF          mov edx, var_BC
  loc_0049B33F: 52                    push edx
  loc_0049B340: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B346: 89851CFFFFFF          mov var_E4, eax
  loc_0049B34C: EB0A                  jmp 0049B358h
  loc_0049B34E: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0049B358: 8D4590                lea eax, var_70
  loc_0049B35B: 50                    push eax
  loc_0049B35C: 8D4DA0                lea ecx, var_60
  loc_0049B35F: 51                    push ecx
  loc_0049B360: 8D55B0                lea edx, var_50
  loc_0049B363: 52                    push edx
  loc_0049B364: 8D45C0                lea eax, var_40
  loc_0049B367: 50                    push eax
  loc_0049B368: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0049B36E: 51                    push ecx
  loc_0049B36F: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B375: 8B02                  mov eax, [edx]
  loc_0049B377: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0049B37D: 51                    push ecx
  loc_0049B37E: FF5044                call [eax+00000044h]
loc_0049B381:   DBE2 fnclex
  loc_0049B383: 89853CFFFFFF          mov var_C4, eax
  loc_0049B389: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0049B390: 7D23                  jge 0049B3B5h
  loc_0049B392: 6A44                  push 00000044h
  loc_0049B394: 68D4884100            push 004188D4h
  loc_0049B399: 8B9540FFFFFF          mov edx, var_C0
  loc_0049B39F: 52                    push edx
  loc_0049B3A0: 8B853CFFFFFF          mov eax, var_C4
  loc_0049B3A6: 50                    push eax
  loc_0049B3A7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B3AD: 898518FFFFFF          mov var_E8, eax
  loc_0049B3B3: EB0A                  jmp 0049B3BFh
  loc_0049B3B5: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0049B3BF: 8D4DD0                lea ecx, var_30
  loc_0049B3C2: 51                    push ecx
  loc_0049B3C3: 8D55D4                lea edx, var_2C
  loc_0049B3C6: 52                    push edx
  loc_0049B3C7: 6A02                  push 00000002h
  loc_0049B3C9: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049B3CF: 83C40C                add esp, 0000000Ch
  loc_0049B3D2: 8D4590                lea eax, var_70
  loc_0049B3D5: 50                    push eax
  loc_0049B3D6: 8D4DA0                lea ecx, var_60
  loc_0049B3D9: 51                    push ecx
  loc_0049B3DA: 8D55B0                lea edx, var_50
  loc_0049B3DD: 52                    push edx
  loc_0049B3DE: 8D45C0                lea eax, var_40
  loc_0049B3E1: 50                    push eax
  loc_0049B3E2: 6A04                  push 00000004h
  loc_0049B3E4: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049B3EA: 83C414                add esp, 00000014h
  loc_0049B3ED: EB20                  jmp 0049B40Fh
  loc_0049B3EF: C745FC0F000000        mov var_4, 0000000Fh
  loc_0049B3F6: 6AFE                  push FFFFFFFEh
  loc_0049B3F8: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049B3FE: EB0F                  jmp 0049B40Fh
  loc_0049B400: C745FC11000000        mov var_4, 00000011h
  loc_0049B407: 6AFF                  push FFFFFFFFh
  loc_0049B409: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049B40F: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049B415: 685FB44900            push 0049B45Fh ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0049B41A: EB42                  jmp 0049B45Eh
  loc_0049B41C: 8D4DD8                lea ecx, var_28
  loc_0049B41F: 51                    push ecx
  loc_0049B420: 8D55DC                lea edx, var_24
  loc_0049B423: 52                    push edx
  loc_0049B424: 6A02                  push 00000002h
  loc_0049B426: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049B42C: 83C40C                add esp, 0000000Ch
  loc_0049B42F: 8D45D0                lea eax, var_30
  loc_0049B432: 50                    push eax
  loc_0049B433: 8D4DD4                lea ecx, var_2C
  loc_0049B436: 51                    push ecx
  loc_0049B437: 6A02                  push 00000002h
  loc_0049B439: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049B43F: 83C40C                add esp, 0000000Ch
  loc_0049B442: 8D5590                lea edx, var_70
  loc_0049B445: 52                    push edx
  loc_0049B446: 8D45A0                lea eax, var_60
  loc_0049B449: 50                    push eax
  loc_0049B44A: 8D4DB0                lea ecx, var_50
  loc_0049B44D: 51                    push ecx
  loc_0049B44E: 8D55C0                lea edx, var_40
  loc_0049B451: 52                    push edx
  loc_0049B452: 6A04                  push 00000004h
  loc_0049B454: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049B45A: 83C414                add esp, 00000014h
loc_0049B45D:   C3 ret
loc_0049B45E:   C3 ret
  loc_0049B45F: 8B4508                mov eax, arg_8
  loc_0049B462: 8B08                  mov ecx, [eax]
  loc_0049B464: 8B5508                mov edx, arg_8
  loc_0049B467: 52                    push edx
  loc_0049B468: FF5108                call [ecx+00000008h]
  loc_0049B46B: 8B45F0                mov eax, var_10
  loc_0049B46E: 8B4DE0                mov ecx, var_20
  loc_0049B471: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049B478: 5F                    pop edi
  loc_0049B479: 5E                    pop esi
  loc_0049B47A: 5B                    pop ebx
  loc_0049B47B: 8BE5                  mov esp, ebp
  loc_0049B47D: 5D                    pop ebp
  loc_0049B47E: C20800                retn 0008h
End Sub

Private Sub cmdVisualizar_Click() '496850
  loc_00496850: 55                    push ebp
  loc_00496851: 8BEC                  mov ebp, esp
  loc_00496853: 83EC18                sub esp, 00000018h
  loc_00496856: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049685B: 64A100000000          mov eax, fs:[00000000h]
  loc_00496861: 50                    push eax
  loc_00496862: 64892500000000        mov fs:[00000000h], esp
  loc_00496869: B8C8010000            mov eax, 000001C8h
  loc_0049686E: E81D5EF7FF            call 0040C690h ; __vbaChkstk
  loc_00496873: 53                    push ebx
  loc_00496874: 56                    push esi
  loc_00496875: 57                    push edi
  loc_00496876: 8965E8                mov var_18, esp
  loc_00496879: C745EC78464000        mov var_14, 00404678h
  loc_00496880: 8B4508                mov eax, arg_8
  loc_00496883: 83E001                and eax, 00000001h
  loc_00496886: 8945F0                mov var_10, eax
  loc_00496889: 8B4D08                mov ecx, arg_8
  loc_0049688C: 83E1FE                and ecx, FFFFFFFEh
  loc_0049688F: 894D08                mov arg_8, ecx
  loc_00496892: C745F400000000        mov var_C, 00000000h
  loc_00496899: 8B5508                mov edx, arg_8
  loc_0049689C: 8B02                  mov eax, [edx]
  loc_0049689E: 8B4D08                mov ecx, arg_8
  loc_004968A1: 51                    push ecx
  loc_004968A2: FF5004                call [eax+00000004h]
  loc_004968A5: C745FC01000000        mov var_4, 00000001h
  loc_004968AC: C745FC02000000        mov var_4, 00000002h
  loc_004968B3: 6A01                  push 00000001h
  loc_004968B5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004968BB: C745FC04000000        mov var_4, 00000004h
  loc_004968C2: 8B5508                mov edx, arg_8
  loc_004968C5: 0FBF4238              movsx eax, [edx+00000038h]
  loc_004968C9: 85C0                  test eax, eax
  loc_004968CB: 0F8434080000          jz 00497105h
  loc_004968D1: C745FC06000000        mov var_4, 00000006h
  loc_004968D8: 6A00                  push 00000000h
  loc_004968DA: 6A00                  push 00000000h
  loc_004968DC: 8B4D08                mov ecx, arg_8
  loc_004968DF: 8B11                  mov edx, [ecx]
  loc_004968E1: 8B4508                mov eax, arg_8
  loc_004968E4: 50                    push eax
  loc_004968E5: FF924C030000          call [edx+0000034Ch]
  loc_004968EB: 50                    push eax
  loc_004968EC: 8D4DD4                lea ecx, var_2C
  loc_004968EF: 51                    push ecx
  loc_004968F0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004968F6: 50                    push eax
  loc_004968F7: 8D55B8                lea edx, var_48
  loc_004968FA: 52                    push edx
  loc_004968FB: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496901: 83C410                add esp, 00000010h
  loc_00496904: C785C0FEFFFF3CD34100  mov var_140, 0041D33Ch ; "DD/MM/YYYY"
  loc_0049690E: C785B8FEFFFF08000000  mov var_148, 00000008h
  loc_00496918: 8D95B8FEFFFF          lea edx, var_148
  loc_0049691E: 8D4DA8                lea ecx, var_58
  loc_00496921: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00496927: 6A01                  push 00000001h
  loc_00496929: 6A01                  push 00000001h
  loc_0049692B: 8D45A8                lea eax, var_58
  loc_0049692E: 50                    push eax
  loc_0049692F: 8D4DB8                lea ecx, var_48
  loc_00496932: 51                    push ecx
  loc_00496933: 8D5598                lea edx, var_68
  loc_00496936: 52                    push edx
  loc_00496937: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_0049693D: 6A00                  push 00000000h
  loc_0049693F: 6A00                  push 00000000h
  loc_00496941: 8B4508                mov eax, arg_8
  loc_00496944: 8B08                  mov ecx, [eax]
  loc_00496946: 8B5508                mov edx, arg_8
  loc_00496949: 52                    push edx
  loc_0049694A: FF9154030000          call [ecx+00000354h]
  loc_00496950: 50                    push eax
  loc_00496951: 8D45D0                lea eax, var_30
  loc_00496954: 50                    push eax
  loc_00496955: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049695B: 50                    push eax
  loc_0049695C: 8D8D78FFFFFF          lea ecx, var_88
  loc_00496962: 51                    push ecx
  loc_00496963: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496969: 83C410                add esp, 00000010h
  loc_0049696C: C785A0FEFFFF58D34100  mov var_160, 0041D358h ; "HH:MM:SS"
  loc_00496976: C78598FEFFFF08000000  mov var_168, 00000008h
  loc_00496980: 8D9598FEFFFF          lea edx, var_168
  loc_00496986: 8D8D68FFFFFF          lea ecx, var_98
  loc_0049698C: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00496992: 6A01                  push 00000001h
  loc_00496994: 6A01                  push 00000001h
  loc_00496996: 8D9568FFFFFF          lea edx, var_98
  loc_0049699C: 52                    push edx
  loc_0049699D: 8D8578FFFFFF          lea eax, var_88
  loc_004969A3: 50                    push eax
  loc_004969A4: 8D8D58FFFFFF          lea ecx, var_A8
  loc_004969AA: 51                    push ecx
  loc_004969AB: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_004969B1: 6A00                  push 00000000h
  loc_004969B3: 6A00                  push 00000000h
  loc_004969B5: 8B5508                mov edx, arg_8
  loc_004969B8: 8B02                  mov eax, [edx]
  loc_004969BA: 8B4D08                mov ecx, arg_8
  loc_004969BD: 51                    push ecx
  loc_004969BE: FF9098030000          call [eax+00000398h]
  loc_004969C4: 50                    push eax
  loc_004969C5: 8D55CC                lea edx, var_34
  loc_004969C8: 52                    push edx
  loc_004969C9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004969CF: 50                    push eax
  loc_004969D0: 8D8538FFFFFF          lea eax, var_C8
  loc_004969D6: 50                    push eax
  loc_004969D7: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004969DD: 83C410                add esp, 00000010h
  loc_004969E0: C78590FEFFFF3CD34100  mov var_170, 0041D33Ch ; "DD/MM/YYYY"
  loc_004969EA: C78588FEFFFF08000000  mov var_178, 00000008h
  loc_004969F4: 8D9588FEFFFF          lea edx, var_178
  loc_004969FA: 8D8D28FFFFFF          lea ecx, var_D8
  loc_00496A00: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00496A06: 6A01                  push 00000001h
  loc_00496A08: 6A01                  push 00000001h
  loc_00496A0A: 8D8D28FFFFFF          lea ecx, var_D8
  loc_00496A10: 51                    push ecx
  loc_00496A11: 8D9538FFFFFF          lea edx, var_C8
  loc_00496A17: 52                    push edx
  loc_00496A18: 8D8518FFFFFF          lea eax, var_E8
  loc_00496A1E: 50                    push eax
  loc_00496A1F: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_00496A25: 6A00                  push 00000000h
  loc_00496A27: 6A00                  push 00000000h
  loc_00496A29: 8B4D08                mov ecx, arg_8
  loc_00496A2C: 8B11                  mov edx, [ecx]
  loc_00496A2E: 8B4508                mov eax, arg_8
  loc_00496A31: 50                    push eax
  loc_00496A32: FF9258030000          call [edx+00000358h]
  loc_00496A38: 50                    push eax
  loc_00496A39: 8D4DC8                lea ecx, var_38
  loc_00496A3C: 51                    push ecx
  loc_00496A3D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496A43: 50                    push eax
  loc_00496A44: 8D95F8FEFFFF          lea edx, var_108
  loc_00496A4A: 52                    push edx
  loc_00496A4B: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496A51: 83C410                add esp, 00000010h
  loc_00496A54: C78570FEFFFF58D34100  mov var_190, 0041D358h ; "HH:MM:SS"
  loc_00496A5E: C78568FEFFFF08000000  mov var_198, 00000008h
  loc_00496A68: 8D9568FEFFFF          lea edx, var_198
  loc_00496A6E: 8D8DE8FEFFFF          lea ecx, var_118
  loc_00496A74: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00496A7A: 6A01                  push 00000001h
  loc_00496A7C: 6A01                  push 00000001h
  loc_00496A7E: 8D85E8FEFFFF          lea eax, var_118
  loc_00496A84: 50                    push eax
  loc_00496A85: 8D8DF8FEFFFF          lea ecx, var_108
  loc_00496A8B: 51                    push ecx
  loc_00496A8C: 8D95D8FEFFFF          lea edx, var_128
  loc_00496A92: 52                    push edx
  loc_00496A93: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_00496A99: C78580FEFFFF1C964100  mov var_180, 0041961Ch
  loc_00496AA3: C78578FEFFFF08000000  mov var_188, 00000008h
  loc_00496AAD: 8D8518FFFFFF          lea eax, var_E8
  loc_00496AB3: 50                    push eax
  loc_00496AB4: 8D8D78FEFFFF          lea ecx, var_188
  loc_00496ABA: 51                    push ecx
  loc_00496ABB: 8D9508FFFFFF          lea edx, var_F8
  loc_00496AC1: 52                    push edx
  loc_00496AC2: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00496AC8: 50                    push eax
  loc_00496AC9: 8D85D8FEFFFF          lea eax, var_128
  loc_00496ACF: 50                    push eax
  loc_00496AD0: 8D8DC8FEFFFF          lea ecx, var_138
  loc_00496AD6: 51                    push ecx
  loc_00496AD7: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00496ADD: 50                    push eax
  loc_00496ADE: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00496AE4: 83EC08                sub esp, 00000008h
  loc_00496AE7: DD1C24                fstp real8 ptr [esp]
  loc_00496AEA: FF159C114000          call [0040119Ch] ; __vbaDateR8
  loc_00496AF0: DD9D50FEFFFF          fstp real8 ptr var_1B0
  loc_00496AF6: C785B0FEFFFF1C964100  mov var_150, 0041961Ch
  loc_00496B00: C785A8FEFFFF08000000  mov var_158, 00000008h
  loc_00496B0A: 8D5598                lea edx, var_68
  loc_00496B0D: 52                    push edx
  loc_00496B0E: 8D85A8FEFFFF          lea eax, var_158
  loc_00496B14: 50                    push eax
  loc_00496B15: 8D4D88                lea ecx, var_78
  loc_00496B18: 51                    push ecx
  loc_00496B19: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00496B1F: 50                    push eax
  loc_00496B20: 8D9558FFFFFF          lea edx, var_A8
  loc_00496B26: 52                    push edx
  loc_00496B27: 8D8548FFFFFF          lea eax, var_B8
  loc_00496B2D: 50                    push eax
  loc_00496B2E: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00496B34: 50                    push eax
  loc_00496B35: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_00496B3B: 83EC08                sub esp, 00000008h
  loc_00496B3E: DD1C24                fstp real8 ptr [esp]
  loc_00496B41: FF159C114000          call [0040119Ch] ; __vbaDateR8
  loc_00496B47: DD9D58FEFFFF          fstp real8 ptr var_1A8
  loc_00496B4D: 8D8D50FEFFFF          lea ecx, var_1B0
  loc_00496B53: 51                    push ecx
  loc_00496B54: 8D9558FEFFFF          lea edx, var_1A8
  loc_00496B5A: 52                    push edx
  loc_00496B5B: 8B4508                mov eax, arg_8
  loc_00496B5E: 8B08                  mov ecx, [eax]
  loc_00496B60: 8B5508                mov edx, arg_8
  loc_00496B63: 52                    push edx
  loc_00496B64: FF9138070000          call [ecx+00000738h]
  loc_00496B6A: 8D45C8                lea eax, var_38
  loc_00496B6D: 50                    push eax
  loc_00496B6E: 8D4DCC                lea ecx, var_34
  loc_00496B71: 51                    push ecx
  loc_00496B72: 8D55D0                lea edx, var_30
  loc_00496B75: 52                    push edx
  loc_00496B76: 8D45D4                lea eax, var_2C
  loc_00496B79: 50                    push eax
  loc_00496B7A: 6A04                  push 00000004h
  loc_00496B7C: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00496B82: 83C414                add esp, 00000014h
  loc_00496B85: 8D8DC8FEFFFF          lea ecx, var_138
  loc_00496B8B: 51                    push ecx
  loc_00496B8C: 8D95C8FEFFFF          lea edx, var_138
  loc_00496B92: 52                    push edx
  loc_00496B93: 8D85D8FEFFFF          lea eax, var_128
  loc_00496B99: 50                    push eax
  loc_00496B9A: 8D8D08FFFFFF          lea ecx, var_F8
  loc_00496BA0: 51                    push ecx
  loc_00496BA1: 8D95E8FEFFFF          lea edx, var_118
  loc_00496BA7: 52                    push edx
  loc_00496BA8: 8D85F8FEFFFF          lea eax, var_108
  loc_00496BAE: 50                    push eax
  loc_00496BAF: 8D8D18FFFFFF          lea ecx, var_E8
  loc_00496BB5: 51                    push ecx
  loc_00496BB6: 8D9528FFFFFF          lea edx, var_D8
  loc_00496BBC: 52                    push edx
  loc_00496BBD: 8D8538FFFFFF          lea eax, var_C8
  loc_00496BC3: 50                    push eax
  loc_00496BC4: 8D8D48FFFFFF          lea ecx, var_B8
  loc_00496BCA: 51                    push ecx
  loc_00496BCB: 8D9548FFFFFF          lea edx, var_B8
  loc_00496BD1: 52                    push edx
  loc_00496BD2: 8D8558FFFFFF          lea eax, var_A8
  loc_00496BD8: 50                    push eax
  loc_00496BD9: 8D4D88                lea ecx, var_78
  loc_00496BDC: 51                    push ecx
  loc_00496BDD: 8D9568FFFFFF          lea edx, var_98
  loc_00496BE3: 52                    push edx
  loc_00496BE4: 8D8578FFFFFF          lea eax, var_88
  loc_00496BEA: 50                    push eax
  loc_00496BEB: 8D4D98                lea ecx, var_68
  loc_00496BEE: 51                    push ecx
  loc_00496BEF: 8D55A8                lea edx, var_58
  loc_00496BF2: 52                    push edx
  loc_00496BF3: 8D45B8                lea eax, var_48
  loc_00496BF6: 50                    push eax
  loc_00496BF7: 6A12                  push 00000012h
  loc_00496BF9: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00496BFF: 83C44C                add esp, 0000004Ch
  loc_00496C02: C745FC08000000        mov var_4, 00000008h
  loc_00496C09: 66C78564FEFFFFFFFF    mov var_19C, FFFFFFh
  loc_00496C12: 8D8D64FEFFFF          lea ecx, var_19C
  loc_00496C18: 51                    push ecx
  loc_00496C19: 8B5508                mov edx, arg_8
  loc_00496C1C: 8B02                  mov eax, [edx]
  loc_00496C1E: 8B4D08                mov ecx, arg_8
  loc_00496C21: 51                    push ecx
  loc_00496C22: FF903C070000          call [eax+0000073Ch]
  loc_00496C28: C745FC0A000000        mov var_4, 0000000Ah
  loc_00496C2F: C785C0FEFFFF70D34100  mov var_140, 0041D370h ; "&Nova Seleção"
  loc_00496C39: C785B8FEFFFF08000000  mov var_148, 00000008h
  loc_00496C43: B810000000            mov eax, 00000010h
  loc_00496C48: E8435AF7FF            call 0040C690h ; __vbaChkstk
  loc_00496C4D: 8BD4                  mov edx, esp
  loc_00496C4F: 8B85B8FEFFFF          mov eax, var_148
  loc_00496C55: 8902                  mov [edx], eax
  loc_00496C57: 8B8DBCFEFFFF          mov ecx, var_144
  loc_00496C5D: 894A04                mov [edx+00000004h], ecx
  loc_00496C60: 8B85C0FEFFFF          mov eax, var_140
  loc_00496C66: 894208                mov [edx+00000008h], eax
  loc_00496C69: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_00496C6F: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496C72: 68FAFDFFFF            push FFFFFDFAh
  loc_00496C77: 8B5508                mov edx, arg_8
  loc_00496C7A: 8B02                  mov eax, [edx]
  loc_00496C7C: 8B4D08                mov ecx, arg_8
  loc_00496C7F: 51                    push ecx
  loc_00496C80: FF9050030000          call [eax+00000350h]
  loc_00496C86: 50                    push eax
  loc_00496C87: 8D55D4                lea edx, var_2C
  loc_00496C8A: 52                    push edx
  loc_00496C8B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496C91: 50                    push eax
  loc_00496C92: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00496C98: 8D4DD4                lea ecx, var_2C
  loc_00496C9B: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00496CA1: C745FC0C000000        mov var_4, 0000000Ch
  loc_00496CA8: 8B4508                mov eax, arg_8
  loc_00496CAB: 66C740380000          mov [eax+00000038h], 0000h
  loc_00496CB1: C745FC0E000000        mov var_4, 0000000Eh
  loc_00496CB8: 6A00                  push 00000000h
  loc_00496CBA: 6A00                  push 00000000h
  loc_00496CBC: 8B4D08                mov ecx, arg_8
  loc_00496CBF: 8B11                  mov edx, [ecx]
  loc_00496CC1: 8B4508                mov eax, arg_8
  loc_00496CC4: 50                    push eax
  loc_00496CC5: FF924C030000          call [edx+0000034Ch]
  loc_00496CCB: 50                    push eax
  loc_00496CCC: 8D4DD4                lea ecx, var_2C
  loc_00496CCF: 51                    push ecx
  loc_00496CD0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496CD6: 50                    push eax
  loc_00496CD7: 8D55B8                lea edx, var_48
  loc_00496CDA: 52                    push edx
  loc_00496CDB: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496CE1: 83C410                add esp, 00000010h
  loc_00496CE4: 8BC8                  mov ecx, eax
  loc_00496CE6: B810000000            mov eax, 00000010h
  loc_00496CEB: E8A059F7FF            call 0040C690h ; __vbaChkstk
  loc_00496CF0: 8BD4                  mov edx, esp
  loc_00496CF2: 8B01                  mov eax, [ecx]
  loc_00496CF4: 8902                  mov [edx], eax
  loc_00496CF6: 8B4104                mov eax, [ecx+00000004h]
  loc_00496CF9: 894204                mov [edx+00000004h], eax
  loc_00496CFC: 8B4108                mov eax, [ecx+00000008h]
  loc_00496CFF: 894208                mov [edx+00000008h], eax
  loc_00496D02: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00496D05: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496D08: 6A00                  push 00000000h
  loc_00496D0A: 8B5508                mov edx, arg_8
  loc_00496D0D: 8B02                  mov eax, [edx]
  loc_00496D0F: 8B4D08                mov ecx, arg_8
  loc_00496D12: 51                    push ecx
  loc_00496D13: FF909C030000          call [eax+0000039Ch]
  loc_00496D19: 50                    push eax
  loc_00496D1A: 8D55D0                lea edx, var_30
  loc_00496D1D: 52                    push edx
  loc_00496D1E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496D24: 50                    push eax
  loc_00496D25: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00496D2B: 8D45D0                lea eax, var_30
  loc_00496D2E: 50                    push eax
  loc_00496D2F: 8D4DD4                lea ecx, var_2C
  loc_00496D32: 51                    push ecx
  loc_00496D33: 6A02                  push 00000002h
  loc_00496D35: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00496D3B: 83C40C                add esp, 0000000Ch
  loc_00496D3E: 8D4DB8                lea ecx, var_48
  loc_00496D41: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00496D47: C745FC10000000        mov var_4, 00000010h
  loc_00496D4E: 6A00                  push 00000000h
  loc_00496D50: 6A00                  push 00000000h
  loc_00496D52: 8B5508                mov edx, arg_8
  loc_00496D55: 8B02                  mov eax, [edx]
  loc_00496D57: 8B4D08                mov ecx, arg_8
  loc_00496D5A: 51                    push ecx
  loc_00496D5B: FF9054030000          call [eax+00000354h]
  loc_00496D61: 50                    push eax
  loc_00496D62: 8D55D4                lea edx, var_2C
  loc_00496D65: 52                    push edx
  loc_00496D66: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496D6C: 50                    push eax
  loc_00496D6D: 8D45B8                lea eax, var_48
  loc_00496D70: 50                    push eax
  loc_00496D71: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496D77: 83C410                add esp, 00000010h
  loc_00496D7A: 8BC8                  mov ecx, eax
  loc_00496D7C: B810000000            mov eax, 00000010h
  loc_00496D81: E80A59F7FF            call 0040C690h ; __vbaChkstk
  loc_00496D86: 8BD4                  mov edx, esp
  loc_00496D88: 8B01                  mov eax, [ecx]
  loc_00496D8A: 8902                  mov [edx], eax
  loc_00496D8C: 8B4104                mov eax, [ecx+00000004h]
  loc_00496D8F: 894204                mov [edx+00000004h], eax
  loc_00496D92: 8B4108                mov eax, [ecx+00000008h]
  loc_00496D95: 894208                mov [edx+00000008h], eax
  loc_00496D98: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00496D9B: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496D9E: 6A00                  push 00000000h
  loc_00496DA0: 8B5508                mov edx, arg_8
  loc_00496DA3: 8B02                  mov eax, [edx]
  loc_00496DA5: 8B4D08                mov ecx, arg_8
  loc_00496DA8: 51                    push ecx
  loc_00496DA9: FF9084030000          call [eax+00000384h]
  loc_00496DAF: 50                    push eax
  loc_00496DB0: 8D55D0                lea edx, var_30
  loc_00496DB3: 52                    push edx
  loc_00496DB4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496DBA: 50                    push eax
  loc_00496DBB: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00496DC1: 8D45D0                lea eax, var_30
  loc_00496DC4: 50                    push eax
  loc_00496DC5: 8D4DD4                lea ecx, var_2C
  loc_00496DC8: 51                    push ecx
  loc_00496DC9: 6A02                  push 00000002h
  loc_00496DCB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00496DD1: 83C40C                add esp, 0000000Ch
  loc_00496DD4: 8D4DB8                lea ecx, var_48
  loc_00496DD7: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00496DDD: C745FC12000000        mov var_4, 00000012h
  loc_00496DE4: 6A00                  push 00000000h
  loc_00496DE6: 6A00                  push 00000000h
  loc_00496DE8: 8B5508                mov edx, arg_8
  loc_00496DEB: 8B02                  mov eax, [edx]
  loc_00496DED: 8B4D08                mov ecx, arg_8
  loc_00496DF0: 51                    push ecx
  loc_00496DF1: FF9098030000          call [eax+00000398h]
  loc_00496DF7: 50                    push eax
  loc_00496DF8: 8D55D4                lea edx, var_2C
  loc_00496DFB: 52                    push edx
  loc_00496DFC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496E02: 50                    push eax
  loc_00496E03: 8D45B8                lea eax, var_48
  loc_00496E06: 50                    push eax
  loc_00496E07: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496E0D: 83C410                add esp, 00000010h
  loc_00496E10: 8BC8                  mov ecx, eax
  loc_00496E12: B810000000            mov eax, 00000010h
  loc_00496E17: E87458F7FF            call 0040C690h ; __vbaChkstk
  loc_00496E1C: 8BD4                  mov edx, esp
  loc_00496E1E: 8B01                  mov eax, [ecx]
  loc_00496E20: 8902                  mov [edx], eax
  loc_00496E22: 8B4104                mov eax, [ecx+00000004h]
  loc_00496E25: 894204                mov [edx+00000004h], eax
  loc_00496E28: 8B4108                mov eax, [ecx+00000008h]
  loc_00496E2B: 894208                mov [edx+00000008h], eax
  loc_00496E2E: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00496E31: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496E34: 6A00                  push 00000000h
  loc_00496E36: 8B5508                mov edx, arg_8
  loc_00496E39: 8B02                  mov eax, [edx]
  loc_00496E3B: 8B4D08                mov ecx, arg_8
  loc_00496E3E: 51                    push ecx
  loc_00496E3F: FF90A0030000          call [eax+000003A0h]
  loc_00496E45: 50                    push eax
  loc_00496E46: 8D55D0                lea edx, var_30
  loc_00496E49: 52                    push edx
  loc_00496E4A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496E50: 50                    push eax
  loc_00496E51: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00496E57: 8D45D0                lea eax, var_30
  loc_00496E5A: 50                    push eax
  loc_00496E5B: 8D4DD4                lea ecx, var_2C
  loc_00496E5E: 51                    push ecx
  loc_00496E5F: 6A02                  push 00000002h
  loc_00496E61: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00496E67: 83C40C                add esp, 0000000Ch
  loc_00496E6A: 8D4DB8                lea ecx, var_48
  loc_00496E6D: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00496E73: C745FC14000000        mov var_4, 00000014h
  loc_00496E7A: 6A00                  push 00000000h
  loc_00496E7C: 6A00                  push 00000000h
  loc_00496E7E: 8B5508                mov edx, arg_8
  loc_00496E81: 8B02                  mov eax, [edx]
  loc_00496E83: 8B4D08                mov ecx, arg_8
  loc_00496E86: 51                    push ecx
  loc_00496E87: FF9058030000          call [eax+00000358h]
  loc_00496E8D: 50                    push eax
  loc_00496E8E: 8D55D4                lea edx, var_2C
  loc_00496E91: 52                    push edx
  loc_00496E92: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496E98: 50                    push eax
  loc_00496E99: 8D45B8                lea eax, var_48
  loc_00496E9C: 50                    push eax
  loc_00496E9D: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496EA3: 83C410                add esp, 00000010h
  loc_00496EA6: 8BC8                  mov ecx, eax
  loc_00496EA8: B810000000            mov eax, 00000010h
  loc_00496EAD: E8DE57F7FF            call 0040C690h ; __vbaChkstk
  loc_00496EB2: 8BD4                  mov edx, esp
  loc_00496EB4: 8B01                  mov eax, [ecx]
  loc_00496EB6: 8902                  mov [edx], eax
  loc_00496EB8: 8B4104                mov eax, [ecx+00000004h]
  loc_00496EBB: 894204                mov [edx+00000004h], eax
  loc_00496EBE: 8B4108                mov eax, [ecx+00000008h]
  loc_00496EC1: 894208                mov [edx+00000008h], eax
  loc_00496EC4: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00496EC7: 894A0C                mov [edx+0000000Ch], ecx
  loc_00496ECA: 6A00                  push 00000000h
  loc_00496ECC: 8B5508                mov edx, arg_8
  loc_00496ECF: 8B02                  mov eax, [edx]
  loc_00496ED1: 8B4D08                mov ecx, arg_8
  loc_00496ED4: 51                    push ecx
  loc_00496ED5: FF9088030000          call [eax+00000388h]
  loc_00496EDB: 50                    push eax
  loc_00496EDC: 8D55D0                lea edx, var_30
  loc_00496EDF: 52                    push edx
  loc_00496EE0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496EE6: 50                    push eax
  loc_00496EE7: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00496EED: 8D45D0                lea eax, var_30
  loc_00496EF0: 50                    push eax
  loc_00496EF1: 8D4DD4                lea ecx, var_2C
  loc_00496EF4: 51                    push ecx
  loc_00496EF5: 6A02                  push 00000002h
  loc_00496EF7: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00496EFD: 83C40C                add esp, 0000000Ch
  loc_00496F00: 8D4DB8                lea ecx, var_48
  loc_00496F03: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00496F09: C745FC16000000        mov var_4, 00000016h
  loc_00496F10: 6A00                  push 00000000h
  loc_00496F12: 6800100180            push 80011000h
  loc_00496F17: 8B5508                mov edx, arg_8
  loc_00496F1A: 8B02                  mov eax, [edx]
  loc_00496F1C: 8B4D08                mov ecx, arg_8
  loc_00496F1F: 51                    push ecx
  loc_00496F20: FF905C030000          call [eax+0000035Ch]
  loc_00496F26: 50                    push eax
  loc_00496F27: 8D55D4                lea edx, var_2C
  loc_00496F2A: 52                    push edx
  loc_00496F2B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496F31: 50                    push eax
  loc_00496F32: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_00496F38: 83C40C                add esp, 0000000Ch
  loc_00496F3B: 8D4DD4                lea ecx, var_2C
  loc_00496F3E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00496F44: C745FC18000000        mov var_4, 00000018h
  loc_00496F4B: 6A00                  push 00000000h
  loc_00496F4D: 6A00                  push 00000000h
  loc_00496F4F: 8B4508                mov eax, arg_8
  loc_00496F52: 8B08                  mov ecx, [eax]
  loc_00496F54: 8B5508                mov edx, arg_8
  loc_00496F57: 52                    push edx
  loc_00496F58: FF914C030000          call [ecx+0000034Ch]
  loc_00496F5E: 50                    push eax
  loc_00496F5F: 8D45D4                lea eax, var_2C
  loc_00496F62: 50                    push eax
  loc_00496F63: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496F69: 50                    push eax
  loc_00496F6A: 8D4DB8                lea ecx, var_48
  loc_00496F6D: 51                    push ecx
  loc_00496F6E: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496F74: 83C410                add esp, 00000010h
  loc_00496F77: 50                    push eax
  loc_00496F78: 8D55DC                lea edx, var_24
  loc_00496F7B: 52                    push edx
  loc_00496F7C: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00496F82: 50                    push eax
  loc_00496F83: 68BCD34100            push 0041D3BCh ; "Dt_Inicio"
  loc_00496F88: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00496F8D: 6890D34100            push 0041D390h ; "BINGO"
  loc_00496F92: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00496F98: 8D4DDC                lea ecx, var_24
  loc_00496F9B: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00496FA1: 8D4DD4                lea ecx, var_2C
  loc_00496FA4: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00496FAA: 8D4DB8                lea ecx, var_48
  loc_00496FAD: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00496FB3: C745FC1A000000        mov var_4, 0000001Ah
  loc_00496FBA: 6A00                  push 00000000h
  loc_00496FBC: 6A00                  push 00000000h
  loc_00496FBE: 8B4508                mov eax, arg_8
  loc_00496FC1: 8B08                  mov ecx, [eax]
  loc_00496FC3: 8B5508                mov edx, arg_8
  loc_00496FC6: 52                    push edx
  loc_00496FC7: FF9154030000          call [ecx+00000354h]
  loc_00496FCD: 50                    push eax
  loc_00496FCE: 8D45D4                lea eax, var_2C
  loc_00496FD1: 50                    push eax
  loc_00496FD2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00496FD8: 50                    push eax
  loc_00496FD9: 8D4DB8                lea ecx, var_48
  loc_00496FDC: 51                    push ecx
  loc_00496FDD: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00496FE3: 83C410                add esp, 00000010h
  loc_00496FE6: 50                    push eax
  loc_00496FE7: 8D55DC                lea edx, var_24
  loc_00496FEA: 52                    push edx
  loc_00496FEB: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00496FF1: 50                    push eax
  loc_00496FF2: 68D4D34100            push 0041D3D4h ; "Hr_Inicio"
  loc_00496FF7: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_00496FFC: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497001: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00497007: 8D4DDC                lea ecx, var_24
  loc_0049700A: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00497010: 8D4DD4                lea ecx, var_2C
  loc_00497013: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497019: 8D4DB8                lea ecx, var_48
  loc_0049701C: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497022: C745FC1C000000        mov var_4, 0000001Ch
  loc_00497029: 6A00                  push 00000000h
  loc_0049702B: 6A00                  push 00000000h
  loc_0049702D: 8B4508                mov eax, arg_8
  loc_00497030: 8B08                  mov ecx, [eax]
  loc_00497032: 8B5508                mov edx, arg_8
  loc_00497035: 52                    push edx
  loc_00497036: FF9198030000          call [ecx+00000398h]
  loc_0049703C: 50                    push eax
  loc_0049703D: 8D45D4                lea eax, var_2C
  loc_00497040: 50                    push eax
  loc_00497041: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497047: 50                    push eax
  loc_00497048: 8D4DB8                lea ecx, var_48
  loc_0049704B: 51                    push ecx
  loc_0049704C: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00497052: 83C410                add esp, 00000010h
  loc_00497055: 50                    push eax
  loc_00497056: 8D55DC                lea edx, var_24
  loc_00497059: 52                    push edx
  loc_0049705A: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_00497060: 50                    push eax
  loc_00497061: 68ECD34100            push 0041D3ECh ; "Dt_Fim"
  loc_00497066: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_0049706B: 6890D34100            push 0041D390h ; "BINGO"
  loc_00497070: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_00497076: 8D4DDC                lea ecx, var_24
  loc_00497079: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_0049707F: 8D4DD4                lea ecx, var_2C
  loc_00497082: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497088: 8D4DB8                lea ecx, var_48
  loc_0049708B: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497091: C745FC1E000000        mov var_4, 0000001Eh
  loc_00497098: 6A00                  push 00000000h
  loc_0049709A: 6A00                  push 00000000h
  loc_0049709C: 8B4508                mov eax, arg_8
  loc_0049709F: 8B08                  mov ecx, [eax]
  loc_004970A1: 8B5508                mov edx, arg_8
  loc_004970A4: 52                    push edx
  loc_004970A5: FF9158030000          call [ecx+00000358h]
  loc_004970AB: 50                    push eax
  loc_004970AC: 8D45D4                lea eax, var_2C
  loc_004970AF: 50                    push eax
  loc_004970B0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004970B6: 50                    push eax
  loc_004970B7: 8D4DB8                lea ecx, var_48
  loc_004970BA: 51                    push ecx
  loc_004970BB: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004970C1: 83C410                add esp, 00000010h
  loc_004970C4: 50                    push eax
  loc_004970C5: 8D55DC                lea edx, var_24
  loc_004970C8: 52                    push edx
  loc_004970C9: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004970CF: 50                    push eax
  loc_004970D0: 6800D44100            push 0041D400h ; "Hr_Fim"
  loc_004970D5: 68A0D34100            push 0041D3A0h ; "ProgDiaria"
  loc_004970DA: 6890D34100            push 0041D390h ; "BINGO"
  loc_004970DF: FF1510104000          call [00401010h] ; rtcSaveSetting
  loc_004970E5: 8D4DDC                lea ecx, var_24
  loc_004970E8: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004970EE: 8D4DD4                lea ecx, var_2C
  loc_004970F1: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004970F7: 8D4DB8                lea ecx, var_48
  loc_004970FA: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497100: E9E1010000            jmp 004972E6h
  loc_00497105: C745FC22000000        mov var_4, 00000022h
  loc_0049710C: C745C000000000        mov var_40, 00000000h
  loc_00497113: C745B809000000        mov var_48, 00000009h
  loc_0049711A: B810000000            mov eax, 00000010h
  loc_0049711F: E86C55F7FF            call 0040C690h ; __vbaChkstk
  loc_00497124: 8BC4                  mov eax, esp
  loc_00497126: 8B4DB8                mov ecx, var_48
  loc_00497129: 8908                  mov [eax], ecx
  loc_0049712B: 8B55BC                mov edx, var_44
  loc_0049712E: 895004                mov [eax+00000004h], edx
  loc_00497131: 8B4DC0                mov ecx, var_40
  loc_00497134: 894808                mov [eax+00000008h], ecx
  loc_00497137: 8B55C4                mov edx, var_3C
  loc_0049713A: 89500C                mov [eax+0000000Ch], edx
  loc_0049713D: 6A00                  push 00000000h
  loc_0049713F: 6A09                  push 00000009h
  loc_00497141: 8B4508                mov eax, arg_8
  loc_00497144: 8B08                  mov ecx, [eax]
  loc_00497146: 8B5508                mov edx, arg_8
  loc_00497149: 52                    push edx
  loc_0049714A: FF918C030000          call [ecx+0000038Ch]
  loc_00497150: 50                    push eax
  loc_00497151: 8D45D4                lea eax, var_2C
  loc_00497154: 50                    push eax
  loc_00497155: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049715B: 50                    push eax
  loc_0049715C: FF154C124000          call [0040124Ch] ; __vbaLateIdStAd
  loc_00497162: 83C41C                add esp, 0000001Ch
  loc_00497165: 8D4DD4                lea ecx, var_2C
  loc_00497168: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049716E: 8D4DB8                lea ecx, var_48
  loc_00497171: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00497177: C745FC24000000        mov var_4, 00000024h
  loc_0049717E: 66C78564FEFFFF0000    mov var_19C, 0000h
  loc_00497187: 8D8D64FEFFFF          lea ecx, var_19C
  loc_0049718D: 51                    push ecx
  loc_0049718E: 8B5508                mov edx, arg_8
  loc_00497191: 8B02                  mov eax, [edx]
  loc_00497193: 8B4D08                mov ecx, arg_8
  loc_00497196: 51                    push ecx
  loc_00497197: FF903C070000          call [eax+0000073Ch]
  loc_0049719D: C745FC26000000        mov var_4, 00000026h
  loc_004971A4: C785C0FEFFFF14D44100  mov var_140, 0041D414h ; "Definir &Programação"
  loc_004971AE: C785B8FEFFFF08000000  mov var_148, 00000008h
  loc_004971B8: B810000000            mov eax, 00000010h
  loc_004971BD: E8CE54F7FF            call 0040C690h ; __vbaChkstk
  loc_004971C2: 8BD4                  mov edx, esp
  loc_004971C4: 8B85B8FEFFFF          mov eax, var_148
  loc_004971CA: 8902                  mov [edx], eax
  loc_004971CC: 8B8DBCFEFFFF          mov ecx, var_144
  loc_004971D2: 894A04                mov [edx+00000004h], ecx
  loc_004971D5: 8B85C0FEFFFF          mov eax, var_140
  loc_004971DB: 894208                mov [edx+00000008h], eax
  loc_004971DE: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_004971E4: 894A0C                mov [edx+0000000Ch], ecx
  loc_004971E7: 68FAFDFFFF            push FFFFFDFAh
  loc_004971EC: 8B5508                mov edx, arg_8
  loc_004971EF: 8B02                  mov eax, [edx]
  loc_004971F1: 8B4D08                mov ecx, arg_8
  loc_004971F4: 51                    push ecx
  loc_004971F5: FF9050030000          call [eax+00000350h]
  loc_004971FB: 50                    push eax
  loc_004971FC: 8D55D4                lea edx, var_2C
  loc_004971FF: 52                    push edx
  loc_00497200: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497206: 50                    push eax
  loc_00497207: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049720D: 8D4DD4                lea ecx, var_2C
  loc_00497210: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00497216: C745FC28000000        mov var_4, 00000028h
  loc_0049721D: 8B4508                mov eax, arg_8
  loc_00497220: 8B08                  mov ecx, [eax]
  loc_00497222: 8B5508                mov edx, arg_8
  loc_00497225: 52                    push edx
  loc_00497226: FF9108030000          call [ecx+00000308h]
  loc_0049722C: 50                    push eax
  loc_0049722D: 8D45D4                lea eax, var_2C
  loc_00497230: 50                    push eax
  loc_00497231: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497237: 89854CFEFFFF          mov var_1B4, eax
  loc_0049723D: 68588F4100            push 00418F58h
  loc_00497242: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_00497248: 8B11                  mov edx, [ecx]
  loc_0049724A: 8B854CFEFFFF          mov eax, var_1B4
  loc_00497250: 50                    push eax
  loc_00497251: FF5254                call [edx+00000054h]
loc_00497254:   DBE2 fnclex
  loc_00497256: 898548FEFFFF          mov var_1B8, eax
  loc_0049725C: 83BD48FEFFFF00        cmp var_1B8, 00000000h
  loc_00497263: 7D23                  jge 00497288h
  loc_00497265: 6A54                  push 00000054h
  loc_00497267: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0049726C: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_00497272: 51                    push ecx
  loc_00497273: 8B9548FEFFFF          mov edx, var_1B8
  loc_00497279: 52                    push edx
  loc_0049727A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00497280: 898524FEFFFF          mov var_1DC, eax
  loc_00497286: EB0A                  jmp 00497292h
  loc_00497288: C78524FEFFFF00000000  mov var_1DC, 00000000h
  loc_00497292: 8D4DD4                lea ecx, var_2C
  loc_00497295: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049729B: C745FC2A000000        mov var_4, 0000002Ah
  loc_004972A2: 8B4508                mov eax, arg_8
  loc_004972A5: 66C74038FFFF          mov [eax+00000038h], FFFFFFh
  loc_004972AB: C745FC2C000000        mov var_4, 0000002Ch
  loc_004972B2: 6A00                  push 00000000h
  loc_004972B4: 6800100180            push 80011000h
  loc_004972B9: 8B4D08                mov ecx, arg_8
  loc_004972BC: 8B11                  mov edx, [ecx]
  loc_004972BE: 8B4508                mov eax, arg_8
  loc_004972C1: 50                    push eax
  loc_004972C2: FF924C030000          call [edx+0000034Ch]
  loc_004972C8: 50                    push eax
  loc_004972C9: 8D4DD4                lea ecx, var_2C
  loc_004972CC: 51                    push ecx
  loc_004972CD: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004972D3: 50                    push eax
  loc_004972D4: FF1544104000          call [00401044h] ; __vbaLateIdCall
  loc_004972DA: 83C40C                add esp, 0000000Ch
  loc_004972DD: 8D4DD4                lea ecx, var_2C
  loc_004972E0: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004972E6: E9FD010000            jmp 004974E8h
  loc_004972EB: C745FC31000000        mov var_4, 00000031h
  loc_004972F2: BA10D34100            mov edx, 0041D310h ; "cmdVisualizar_Click"
  loc_004972F7: 8D4DD8                lea ecx, var_28
  loc_004972FA: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00497300: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_00497305: 8D4DDC                lea ecx, var_24
  loc_00497308: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049730E: 8D55D8                lea edx, var_28
  loc_00497311: 52                    push edx
  loc_00497312: 8D45DC                lea eax, var_24
  loc_00497315: 50                    push eax
  loc_00497316: E8B5160400            call 004D89D0h
  loc_0049731B: 89853CFEFFFF          mov var_1C4, eax
  loc_00497321: 8D4DD8                lea ecx, var_28
  loc_00497324: 51                    push ecx
  loc_00497325: 8D55DC                lea edx, var_24
  loc_00497328: 52                    push edx
  loc_00497329: 6A02                  push 00000002h
  loc_0049732B: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00497331: 83C40C                add esp, 0000000Ch
  loc_00497334: 8B853CFEFFFF          mov eax, var_1C4
  loc_0049733A: 898520FEFFFF          mov var_1E0, eax
  loc_00497340: 83BD20FEFFFF03        cmp var_1E0, 00000003h
  loc_00497347: 7424                  jz 0049736Dh
  loc_00497349: 83BD20FEFFFF04        cmp var_1E0, 00000004h
  loc_00497350: 0F8472010000          jz 004974C8h
  loc_00497356: 83BD20FEFFFF05        cmp var_1E0, 00000005h
  loc_0049735D: 0F8476010000          jz 004974D9h
  loc_00497363: E980010000            jmp 004974E8h
  loc_00497368: E97B010000            jmp 004974E8h
  loc_0049736D: C745FC33000000        mov var_4, 00000033h
  loc_00497374: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049737A: 50                    push eax
  loc_0049737B: 8D4DD0                lea ecx, var_30
  loc_0049737E: 51                    push ecx
  loc_0049737F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00497385: 898544FEFFFF          mov var_1BC, eax
  loc_0049738B: C7459004000280        mov var_70, 80020004h
  loc_00497392: C745880A000000        mov var_78, 0000000Ah
  loc_00497399: C745A004000280        mov var_60, 80020004h
  loc_004973A0: C745980A000000        mov var_68, 0000000Ah
  loc_004973A7: C745B004000280        mov var_50, 80020004h
  loc_004973AE: C745A80A000000        mov var_58, 0000000Ah
  loc_004973B5: C745C004000280        mov var_40, 80020004h
  loc_004973BC: C745B80A000000        mov var_48, 0000000Ah
  loc_004973C3: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004973C9: 50                    push eax
  loc_004973CA: 8D55D4                lea edx, var_2C
  loc_004973CD: 52                    push edx
  loc_004973CE: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004973D4: 89854CFEFFFF          mov var_1B4, eax
  loc_004973DA: 8D8560FEFFFF          lea eax, var_1A0
  loc_004973E0: 50                    push eax
  loc_004973E1: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_004973E7: 8B11                  mov edx, [ecx]
  loc_004973E9: 8B854CFEFFFF          mov eax, var_1B4
  loc_004973EF: 50                    push eax
  loc_004973F0: FF521C                call [edx+0000001Ch]
loc_004973F3:   DBE2 fnclex
  loc_004973F5: 898548FEFFFF          mov var_1B8, eax
  loc_004973FB: 83BD48FEFFFF00        cmp var_1B8, 00000000h
  loc_00497402: 7D23                  jge 00497427h
  loc_00497404: 6A1C                  push 0000001Ch
  loc_00497406: 68D4884100            push 004188D4h
  loc_0049740B: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_00497411: 51                    push ecx
  loc_00497412: 8B9548FEFFFF          mov edx, var_1B8
  loc_00497418: 52                    push edx
  loc_00497419: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049741F: 89851CFEFFFF          mov var_1E4, eax
  loc_00497425: EB0A                  jmp 00497431h
  loc_00497427: C7851CFEFFFF00000000  mov var_1E4, 00000000h
  loc_00497431: 8D4588                lea eax, var_78
  loc_00497434: 50                    push eax
  loc_00497435: 8D4D98                lea ecx, var_68
  loc_00497438: 51                    push ecx
  loc_00497439: 8D55A8                lea edx, var_58
  loc_0049743C: 52                    push edx
  loc_0049743D: 8D45B8                lea eax, var_48
  loc_00497440: 50                    push eax
  loc_00497441: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00497447: 51                    push ecx
  loc_00497448: 8B9544FEFFFF          mov edx, var_1BC
  loc_0049744E: 8B02                  mov eax, [edx]
  loc_00497450: 8B8D44FEFFFF          mov ecx, var_1BC
  loc_00497456: 51                    push ecx
  loc_00497457: FF5044                call [eax+00000044h]
loc_0049745A:   DBE2 fnclex
  loc_0049745C: 898540FEFFFF          mov var_1C0, eax
  loc_00497462: 83BD40FEFFFF00        cmp var_1C0, 00000000h
  loc_00497469: 7D23                  jge 0049748Eh
  loc_0049746B: 6A44                  push 00000044h
  loc_0049746D: 68D4884100            push 004188D4h
  loc_00497472: 8B9544FEFFFF          mov edx, var_1BC
  loc_00497478: 52                    push edx
  loc_00497479: 8B8540FEFFFF          mov eax, var_1C0
  loc_0049747F: 50                    push eax
  loc_00497480: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00497486: 898518FEFFFF          mov var_1E8, eax
  loc_0049748C: EB0A                  jmp 00497498h
  loc_0049748E: C78518FEFFFF00000000  mov var_1E8, 00000000h
  loc_00497498: 8D4DD0                lea ecx, var_30
  loc_0049749B: 51                    push ecx
  loc_0049749C: 8D55D4                lea edx, var_2C
  loc_0049749F: 52                    push edx
  loc_004974A0: 6A02                  push 00000002h
  loc_004974A2: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004974A8: 83C40C                add esp, 0000000Ch
  loc_004974AB: 8D4588                lea eax, var_78
  loc_004974AE: 50                    push eax
  loc_004974AF: 8D4D98                lea ecx, var_68
  loc_004974B2: 51                    push ecx
  loc_004974B3: 8D55A8                lea edx, var_58
  loc_004974B6: 52                    push edx
  loc_004974B7: 8D45B8                lea eax, var_48
  loc_004974BA: 50                    push eax
  loc_004974BB: 6A04                  push 00000004h
  loc_004974BD: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004974C3: 83C414                add esp, 00000014h
  loc_004974C6: EB20                  jmp 004974E8h
  loc_004974C8: C745FC35000000        mov var_4, 00000035h
  loc_004974CF: 6AFE                  push FFFFFFFEh
  loc_004974D1: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004974D7: EB0F                  jmp 004974E8h
  loc_004974D9: C745FC37000000        mov var_4, 00000037h
  loc_004974E0: 6AFF                  push FFFFFFFFh
  loc_004974E2: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004974E8: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004974EE: 9B                    fwait
  loc_004974EF: 6898754900            push 00497598h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_004974F4: E99E000000            jmp 00497597h
  loc_004974F9: 8D4DD8                lea ecx, var_28
  loc_004974FC: 51                    push ecx
  loc_004974FD: 8D55DC                lea edx, var_24
  loc_00497500: 52                    push edx
  loc_00497501: 6A02                  push 00000002h
  loc_00497503: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00497509: 83C40C                add esp, 0000000Ch
  loc_0049750C: 8D45C8                lea eax, var_38
  loc_0049750F: 50                    push eax
  loc_00497510: 8D4DCC                lea ecx, var_34
  loc_00497513: 51                    push ecx
  loc_00497514: 8D55D0                lea edx, var_30
  loc_00497517: 52                    push edx
  loc_00497518: 8D45D4                lea eax, var_2C
  loc_0049751B: 50                    push eax
  loc_0049751C: 6A04                  push 00000004h
  loc_0049751E: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00497524: 83C414                add esp, 00000014h
  loc_00497527: 8D8DC8FEFFFF          lea ecx, var_138
  loc_0049752D: 51                    push ecx
  loc_0049752E: 8D95D8FEFFFF          lea edx, var_128
  loc_00497534: 52                    push edx
  loc_00497535: 8D85E8FEFFFF          lea eax, var_118
  loc_0049753B: 50                    push eax
  loc_0049753C: 8D8DF8FEFFFF          lea ecx, var_108
  loc_00497542: 51                    push ecx
  loc_00497543: 8D9508FFFFFF          lea edx, var_F8
  loc_00497549: 52                    push edx
  loc_0049754A: 8D8518FFFFFF          lea eax, var_E8
  loc_00497550: 50                    push eax
  loc_00497551: 8D8D28FFFFFF          lea ecx, var_D8
  loc_00497557: 51                    push ecx
  loc_00497558: 8D9538FFFFFF          lea edx, var_C8
  loc_0049755E: 52                    push edx
  loc_0049755F: 8D8548FFFFFF          lea eax, var_B8
  loc_00497565: 50                    push eax
  loc_00497566: 8D8D58FFFFFF          lea ecx, var_A8
  loc_0049756C: 51                    push ecx
  loc_0049756D: 8D9568FFFFFF          lea edx, var_98
  loc_00497573: 52                    push edx
  loc_00497574: 8D8578FFFFFF          lea eax, var_88
  loc_0049757A: 50                    push eax
  loc_0049757B: 8D4D88                lea ecx, var_78
  loc_0049757E: 51                    push ecx
  loc_0049757F: 8D5598                lea edx, var_68
  loc_00497582: 52                    push edx
  loc_00497583: 8D45A8                lea eax, var_58
  loc_00497586: 50                    push eax
  loc_00497587: 8D4DB8                lea ecx, var_48
  loc_0049758A: 51                    push ecx
  loc_0049758B: 6A10                  push 00000010h
  loc_0049758D: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00497593: 83C444                add esp, 00000044h
loc_00497596:   C3 ret
loc_00497597:   C3 ret
  loc_00497598: 8B5508                mov edx, arg_8
  loc_0049759B: 8B02                  mov eax, [edx]
  loc_0049759D: 8B4D08                mov ecx, arg_8
  loc_004975A0: 51                    push ecx
  loc_004975A1: FF5008                call [eax+00000008h]
  loc_004975A4: 8B45F0                mov eax, var_10
  loc_004975A7: 8B4DE0                mov ecx, var_20
  loc_004975AA: 64890D00000000        mov fs:[00000000h], ecx
  loc_004975B1: 5F                    pop edi
  loc_004975B2: 5E                    pop esi
  loc_004975B3: 5B                    pop ebx
  loc_004975B4: 8BE5                  mov esp, ebp
  loc_004975B6: 5D                    pop ebp
  loc_004975B7: C20400                retn 0004h
End Sub

Private Sub cboTipoRodada_MouseMove(Button As Integer, Shift As Integer, X As OLE_XPOS_PIXELS, Y As OLE_YPOS_PIXELS) '490BB0
  loc_00490BB0: 55                    push ebp
  loc_00490BB1: 8BEC                  mov ebp, esp
  loc_00490BB3: 83EC18                sub esp, 00000018h
  loc_00490BB6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00490BBB: 64A100000000          mov eax, fs:[00000000h]
  loc_00490BC1: 50                    push eax
  loc_00490BC2: 64892500000000        mov fs:[00000000h], esp
  loc_00490BC9: B8C8000000            mov eax, 000000C8h
  loc_00490BCE: E8BDBAF7FF            call 0040C690h ; __vbaChkstk
  loc_00490BD3: 53                    push ebx
  loc_00490BD4: 56                    push esi
  loc_00490BD5: 57                    push edi
  loc_00490BD6: 8965E8                mov var_18, esp
  loc_00490BD9: C745EC183E4000        mov var_14, 00403E18h
  loc_00490BE0: 8B4508                mov eax, arg_8
  loc_00490BE3: 83E001                and eax, 00000001h
  loc_00490BE6: 8945F0                mov var_10, eax
  loc_00490BE9: 8B4D08                mov ecx, arg_8
  loc_00490BEC: 83E1FE                and ecx, FFFFFFFEh
  loc_00490BEF: 894D08                mov arg_8, ecx
  loc_00490BF2: C745F400000000        mov var_C, 00000000h
  loc_00490BF9: 8B5508                mov edx, arg_8
  loc_00490BFC: 8B02                  mov eax, [edx]
  loc_00490BFE: 8B4D08                mov ecx, arg_8
  loc_00490C01: 51                    push ecx
  loc_00490C02: FF5004                call [eax+00000004h]
  loc_00490C05: C745FC01000000        mov var_4, 00000001h
  loc_00490C0C: C745FC02000000        mov var_4, 00000002h
  loc_00490C13: 6A01                  push 00000001h
  loc_00490C15: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00490C1B: C745FC04000000        mov var_4, 00000004h
  loc_00490C22: C74588FFFFFFFF        mov var_78, FFFFFFFFh
  loc_00490C29: C745800B000000        mov var_80, 0000000Bh
  loc_00490C30: B810000000            mov eax, 00000010h
  loc_00490C35: E856BAF7FF            call 0040C690h ; __vbaChkstk
  loc_00490C3A: 8BD4                  mov edx, esp
  loc_00490C3C: 8B4580                mov eax, var_80
  loc_00490C3F: 8902                  mov [edx], eax
  loc_00490C41: 8B4D84                mov ecx, var_7C
  loc_00490C44: 894A04                mov [edx+00000004h], ecx
  loc_00490C47: 8B4588                mov eax, var_78
  loc_00490C4A: 894208                mov [edx+00000008h], eax
  loc_00490C4D: 8B4D8C                mov ecx, var_74
  loc_00490C50: 894A0C                mov [edx+0000000Ch], ecx
  loc_00490C53: 6A0F                  push 0000000Fh
  loc_00490C55: 8B5508                mov edx, arg_8
  loc_00490C58: 8B02                  mov eax, [edx]
  loc_00490C5A: 8B4D08                mov ecx, arg_8
  loc_00490C5D: 51                    push ecx
  loc_00490C5E: FF906C030000          call [eax+0000036Ch]
  loc_00490C64: 50                    push eax
  loc_00490C65: 8D55D4                lea edx, var_2C
  loc_00490C68: 52                    push edx
  loc_00490C69: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00490C6F: 50                    push eax
  loc_00490C70: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00490C76: 8D4DD4                lea ecx, var_2C
  loc_00490C79: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00490C7F: E9FD010000            jmp 00490E81h
  loc_00490C84: C745FC07000000        mov var_4, 00000007h
  loc_00490C8B: BA14934100            mov edx, 00419314h ; "cboTipoRodada_KeyPress"
  loc_00490C90: 8D4DD8                lea ecx, var_28
  loc_00490C93: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00490C99: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_00490C9E: 8D4DDC                lea ecx, var_24
  loc_00490CA1: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00490CA7: 8D45D8                lea eax, var_28
  loc_00490CAA: 50                    push eax
  loc_00490CAB: 8D4DDC                lea ecx, var_24
  loc_00490CAE: 51                    push ecx
  loc_00490CAF: E81C7D0400            call 004D89D0h
  loc_00490CB4: 898538FFFFFF          mov var_C8, eax
  loc_00490CBA: 8D55D8                lea edx, var_28
  loc_00490CBD: 52                    push edx
  loc_00490CBE: 8D45DC                lea eax, var_24
  loc_00490CC1: 50                    push eax
  loc_00490CC2: 6A02                  push 00000002h
  loc_00490CC4: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00490CCA: 83C40C                add esp, 0000000Ch
  loc_00490CCD: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00490CD3: 898D20FFFFFF          mov var_E0, ecx
  loc_00490CD9: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_00490CE0: 7424                  jz 00490D06h
  loc_00490CE2: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_00490CE9: 0F8472010000          jz 00490E61h
  loc_00490CEF: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_00490CF6: 0F8476010000          jz 00490E72h
  loc_00490CFC: E980010000            jmp 00490E81h
  loc_00490D01: E97B010000            jmp 00490E81h
  loc_00490D06: C745FC09000000        mov var_4, 00000009h
  loc_00490D0D: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00490D13: 50                    push eax
  loc_00490D14: 8D55D0                lea edx, var_30
  loc_00490D17: 52                    push edx
  loc_00490D18: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00490D1E: 898540FFFFFF          mov var_C0, eax
  loc_00490D24: C7459804000280        mov var_68, 80020004h
  loc_00490D2B: C745900A000000        mov var_70, 0000000Ah
  loc_00490D32: C745A804000280        mov var_58, 80020004h
  loc_00490D39: C745A00A000000        mov var_60, 0000000Ah
  loc_00490D40: C745B804000280        mov var_48, 80020004h
  loc_00490D47: C745B00A000000        mov var_50, 0000000Ah
  loc_00490D4E: C745C804000280        mov var_38, 80020004h
  loc_00490D55: C745C00A000000        mov var_40, 0000000Ah
  loc_00490D5C: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00490D62: 50                    push eax
  loc_00490D63: 8D45D4                lea eax, var_2C
  loc_00490D66: 50                    push eax
  loc_00490D67: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00490D6D: 898548FFFFFF          mov var_B8, eax
  loc_00490D73: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_00490D79: 51                    push ecx
  loc_00490D7A: 8B9548FFFFFF          mov edx, var_B8
  loc_00490D80: 8B02                  mov eax, [edx]
  loc_00490D82: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00490D88: 51                    push ecx
  loc_00490D89: FF501C                call [eax+0000001Ch]
loc_00490D8C:   DBE2 fnclex
  loc_00490D8E: 898544FFFFFF          mov var_BC, eax
  loc_00490D94: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00490D9B: 7D23                  jge 00490DC0h
  loc_00490D9D: 6A1C                  push 0000001Ch
  loc_00490D9F: 68D4884100            push 004188D4h
  loc_00490DA4: 8B9548FFFFFF          mov edx, var_B8
  loc_00490DAA: 52                    push edx
  loc_00490DAB: 8B8544FFFFFF          mov eax, var_BC
  loc_00490DB1: 50                    push eax
  loc_00490DB2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00490DB8: 89851CFFFFFF          mov var_E4, eax
  loc_00490DBE: EB0A                  jmp 00490DCAh
  loc_00490DC0: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_00490DCA: 8D4D90                lea ecx, var_70
  loc_00490DCD: 51                    push ecx
  loc_00490DCE: 8D55A0                lea edx, var_60
  loc_00490DD1: 52                    push edx
  loc_00490DD2: 8D45B0                lea eax, var_50
  loc_00490DD5: 50                    push eax
  loc_00490DD6: 8D4DC0                lea ecx, var_40
  loc_00490DD9: 51                    push ecx
  loc_00490DDA: 8B954CFFFFFF          mov edx, var_B4
  loc_00490DE0: 52                    push edx
  loc_00490DE1: 8B8540FFFFFF          mov eax, var_C0
  loc_00490DE7: 8B08                  mov ecx, [eax]
  loc_00490DE9: 8B9540FFFFFF          mov edx, var_C0
  loc_00490DEF: 52                    push edx
  loc_00490DF0: FF5144                call [ecx+00000044h]
loc_00490DF3:   DBE2 fnclex
  loc_00490DF5: 89853CFFFFFF          mov var_C4, eax
  loc_00490DFB: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00490E02: 7D23                  jge 00490E27h
  loc_00490E04: 6A44                  push 00000044h
  loc_00490E06: 68D4884100            push 004188D4h
  loc_00490E0B: 8B8540FFFFFF          mov eax, var_C0
  loc_00490E11: 50                    push eax
  loc_00490E12: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00490E18: 51                    push ecx
  loc_00490E19: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00490E1F: 898518FFFFFF          mov var_E8, eax
  loc_00490E25: EB0A                  jmp 00490E31h
  loc_00490E27: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_00490E31: 8D55D0                lea edx, var_30
  loc_00490E34: 52                    push edx
  loc_00490E35: 8D45D4                lea eax, var_2C
  loc_00490E38: 50                    push eax
  loc_00490E39: 6A02                  push 00000002h
  loc_00490E3B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00490E41: 83C40C                add esp, 0000000Ch
  loc_00490E44: 8D4D90                lea ecx, var_70
  loc_00490E47: 51                    push ecx
  loc_00490E48: 8D55A0                lea edx, var_60
  loc_00490E4B: 52                    push edx
  loc_00490E4C: 8D45B0                lea eax, var_50
  loc_00490E4F: 50                    push eax
  loc_00490E50: 8D4DC0                lea ecx, var_40
  loc_00490E53: 51                    push ecx
  loc_00490E54: 6A04                  push 00000004h
  loc_00490E56: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00490E5C: 83C414                add esp, 00000014h
  loc_00490E5F: EB20                  jmp 00490E81h
  loc_00490E61: C745FC0B000000        mov var_4, 0000000Bh
  loc_00490E68: 6AFE                  push FFFFFFFEh
  loc_00490E6A: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00490E70: EB0F                  jmp 00490E81h
  loc_00490E72: C745FC0D000000        mov var_4, 0000000Dh
  loc_00490E79: 6AFF                  push FFFFFFFFh
  loc_00490E7B: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00490E81: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00490E87: 68D10E4900            push 00490ED1h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_00490E8C: EB42                  jmp 00490ED0h
  loc_00490E8E: 8D55D8                lea edx, var_28
  loc_00490E91: 52                    push edx
  loc_00490E92: 8D45DC                lea eax, var_24
  loc_00490E95: 50                    push eax
  loc_00490E96: 6A02                  push 00000002h
  loc_00490E98: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00490E9E: 83C40C                add esp, 0000000Ch
  loc_00490EA1: 8D4DD0                lea ecx, var_30
  loc_00490EA4: 51                    push ecx
  loc_00490EA5: 8D55D4                lea edx, var_2C
  loc_00490EA8: 52                    push edx
  loc_00490EA9: 6A02                  push 00000002h
  loc_00490EAB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00490EB1: 83C40C                add esp, 0000000Ch
  loc_00490EB4: 8D4590                lea eax, var_70
  loc_00490EB7: 50                    push eax
  loc_00490EB8: 8D4DA0                lea ecx, var_60
  loc_00490EBB: 51                    push ecx
  loc_00490EBC: 8D55B0                lea edx, var_50
  loc_00490EBF: 52                    push edx
  loc_00490EC0: 8D45C0                lea eax, var_40
  loc_00490EC3: 50                    push eax
  loc_00490EC4: 6A04                  push 00000004h
  loc_00490EC6: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00490ECC: 83C414                add esp, 00000014h
loc_00490ECF:   C3 ret
loc_00490ED0:   C3 ret
  loc_00490ED1: 8B4D08                mov ecx, arg_8
  loc_00490ED4: 8B11                  mov edx, [ecx]
  loc_00490ED6: 8B4508                mov eax, arg_8
  loc_00490ED9: 50                    push eax
  loc_00490EDA: FF5208                call [edx+00000008h]
  loc_00490EDD: 8B45F0                mov eax, var_10
  loc_00490EE0: 8B4DE0                mov ecx, var_20
  loc_00490EE3: 64890D00000000        mov fs:[00000000h], ecx
  loc_00490EEA: 5F                    pop edi
  loc_00490EEB: 5E                    pop esi
  loc_00490EEC: 5B                    pop ebx
  loc_00490EED: 8BE5                  mov esp, ebp
  loc_00490EEF: 5D                    pop ebp
  loc_00490EF0: C20800                retn 0008h
End Sub

Private Sub cmdAtualizar_Click() '4913F0
  loc_004913F0: 55                    push ebp
  loc_004913F1: 8BEC                  mov ebp, esp
  loc_004913F3: 83EC18                sub esp, 00000018h
  loc_004913F6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004913FB: 64A100000000          mov eax, fs:[00000000h]
  loc_00491401: 50                    push eax
  loc_00491402: 64892500000000        mov fs:[00000000h], esp
  loc_00491409: B8FC020000            mov eax, 000002FCh
  loc_0049140E: E87DB2F7FF            call 0040C690h ; __vbaChkstk
  loc_00491413: 53                    push ebx
  loc_00491414: 56                    push esi
  loc_00491415: 57                    push edi
  loc_00491416: 8965E8                mov var_18, esp
  loc_00491419: C745EC903F4000        mov var_14, 00403F90h
  loc_00491420: 8B4508                mov eax, arg_8
  loc_00491423: 83E001                and eax, 00000001h
  loc_00491426: 8945F0                mov var_10, eax
  loc_00491429: 8B4D08                mov ecx, arg_8
  loc_0049142C: 83E1FE                and ecx, FFFFFFFEh
  loc_0049142F: 894D08                mov arg_8, ecx
  loc_00491432: C745F400000000        mov var_C, 00000000h
  loc_00491439: 8B5508                mov edx, arg_8
  loc_0049143C: 8B02                  mov eax, [edx]
  loc_0049143E: 8B4D08                mov ecx, arg_8
  loc_00491441: 51                    push ecx
  loc_00491442: FF5004                call [eax+00000004h]
  loc_00491445: C745FC01000000        mov var_4, 00000001h
  loc_0049144C: C745FC02000000        mov var_4, 00000002h
  loc_00491453: 6A01                  push 00000001h
  loc_00491455: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049145B: C745FC04000000        mov var_4, 00000004h
  loc_00491462: FF1570124000          call [00401270h] ; rtcBeep
  loc_00491468: C745FC06000000        mov var_4, 00000006h
  loc_0049146F: C7458804000280        mov var_78, 80020004h
  loc_00491476: C745800A000000        mov var_80, 0000000Ah
  loc_0049147D: C7459804000280        mov var_68, 80020004h
  loc_00491484: C745900A000000        mov var_70, 0000000Ah
  loc_0049148B: C785B8FEFFFFE8CF4100  mov var_148, 0041CFE8h ; "Programação Diária"
  loc_00491495: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_0049149F: 8D95B0FEFFFF          lea edx, var_150
  loc_004914A5: 8D4DA0                lea ecx, var_60
  loc_004914A8: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004914AE: C785C8FEFFFF14D04100  mov var_138, 0041D014h ; "Confirma Atualização da Programação ?"
  loc_004914B8: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_004914C2: 8D95C0FEFFFF          lea edx, var_140
  loc_004914C8: 8D4DB0                lea ecx, var_50
  loc_004914CB: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004914D1: 8D5580                lea edx, var_80
  loc_004914D4: 52                    push edx
  loc_004914D5: 8D4590                lea eax, var_70
  loc_004914D8: 50                    push eax
  loc_004914D9: 8D4DA0                lea ecx, var_60
  loc_004914DC: 51                    push ecx
  loc_004914DD: 6824010000            push 00000124h
  loc_004914E2: 8D55B0                lea edx, var_50
  loc_004914E5: 52                    push edx
  loc_004914E6: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_004914EC: 33C9                  xor ecx, ecx
  loc_004914EE: 83F806                cmp eax, 00000006h
  loc_004914F1: 0F94C1                setz cl
  loc_004914F4: F7D9                  neg ecx
  loc_004914F6: 66898D60FEFFFF        mov var_1A0, cx
  loc_004914FD: 8D5580                lea edx, var_80
  loc_00491500: 52                    push edx
  loc_00491501: 8D4590                lea eax, var_70
  loc_00491504: 50                    push eax
  loc_00491505: 8D4DA0                lea ecx, var_60
  loc_00491508: 51                    push ecx
  loc_00491509: 8D55B0                lea edx, var_50
  loc_0049150C: 52                    push edx
  loc_0049150D: 6A04                  push 00000004h
  loc_0049150F: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00491515: 83C414                add esp, 00000014h
  loc_00491518: 0FBF8560FEFFFF        movsx eax, var_1A0
  loc_0049151F: 85C0                  test eax, eax
  loc_00491521: 0F8453250000          jz 00493A7Ah
  loc_00491527: C745FC08000000        mov var_4, 00000008h
  loc_0049152E: B90B000000            mov ecx, 0000000Bh
  loc_00491533: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_00491539: 50                    push eax
  loc_0049153A: 8B4D08                mov ecx, arg_8
  loc_0049153D: 8B11                  mov edx, [ecx]
  loc_0049153F: 8B4508                mov eax, arg_8
  loc_00491542: 50                    push eax
  loc_00491543: FF92A4000000          call [edx+000000A4h]
loc_00491549:   DBE2 fnclex
  loc_0049154B: 898560FEFFFF          mov var_1A0, eax
  loc_00491551: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00491558: 7D23                  jge 0049157Dh
  loc_0049155A: 68A4000000            push 000000A4h
  loc_0049155F: 681CCE4100            push 0041CE1Ch ; "⫡⣹팻䍺炶➹쇳럍霻鴂䷜犙盪绶몑ᦗ䡚㖧ᤁᅖエ蓇駳锧䃂貱ᤞ䒦婤浣䅤慰慧r"
  loc_00491564: 8B4D08                mov ecx, arg_8
  loc_00491567: 51                    push ecx
  loc_00491568: 8B9560FEFFFF          mov edx, var_1A0
  loc_0049156E: 52                    push edx
  loc_0049156F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491575: 8985F4FDFFFF          mov var_20C, eax
  loc_0049157B: EB0A                  jmp 00491587h
  loc_0049157D: C785F4FDFFFF00000000  mov var_20C, 00000000h
  loc_00491587: C745FC0A000000        mov var_4, 0000000Ah
  loc_0049158E: C785C8FEFFFF1C964100  mov var_138, 0041961Ch
  loc_00491598: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_004915A2: 6A00                  push 00000000h
  loc_004915A4: 6A00                  push 00000000h
  loc_004915A6: 8B4508                mov eax, arg_8
  loc_004915A9: 8B08                  mov ecx, [eax]
  loc_004915AB: 8B5508                mov edx, arg_8
  loc_004915AE: 52                    push edx
  loc_004915AF: FF914C030000          call [ecx+0000034Ch]
  loc_004915B5: 50                    push eax
  loc_004915B6: 8D45D0                lea eax, var_30
  loc_004915B9: 50                    push eax
  loc_004915BA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004915C0: 50                    push eax
  loc_004915C1: 8D4DB0                lea ecx, var_50
  loc_004915C4: 51                    push ecx
  loc_004915C5: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004915CB: 83C410                add esp, 00000010h
  loc_004915CE: 50                    push eax
  loc_004915CF: 8D95C0FEFFFF          lea edx, var_140
  loc_004915D5: 52                    push edx
  loc_004915D6: 8D45A0                lea eax, var_60
  loc_004915D9: 50                    push eax
  loc_004915DA: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004915E0: 50                    push eax
  loc_004915E1: 6A00                  push 00000000h
  loc_004915E3: 6A00                  push 00000000h
  loc_004915E5: 8B4D08                mov ecx, arg_8
  loc_004915E8: 8B11                  mov edx, [ecx]
  loc_004915EA: 8B4508                mov eax, arg_8
  loc_004915ED: 50                    push eax
  loc_004915EE: FF9254030000          call [edx+00000354h]
  loc_004915F4: 50                    push eax
  loc_004915F5: 8D4DCC                lea ecx, var_34
  loc_004915F8: 51                    push ecx
  loc_004915F9: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004915FF: 50                    push eax
  loc_00491600: 8D5590                lea edx, var_70
  loc_00491603: 52                    push edx
  loc_00491604: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0049160A: 83C410                add esp, 00000010h
  loc_0049160D: 50                    push eax
  loc_0049160E: 8D4580                lea eax, var_80
  loc_00491611: 50                    push eax
  loc_00491612: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00491618: 50                    push eax
  loc_00491619: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_0049161F: 83EC08                sub esp, 00000008h
  loc_00491622: DD1C24                fstp real8 ptr [esp]
  loc_00491625: 8D8D70FFFFFF          lea ecx, var_90
  loc_0049162B: 51                    push ecx
  loc_0049162C: E8BF1DFFFF            call 004833F0h
  loc_00491631: C78598FEFFFF1C964100  mov var_168, 0041961Ch
  loc_0049163B: C78590FEFFFF08000000  mov var_170, 00000008h
  loc_00491645: 6A00                  push 00000000h
  loc_00491647: 6A00                  push 00000000h
  loc_00491649: 8B5508                mov edx, arg_8
  loc_0049164C: 8B02                  mov eax, [edx]
  loc_0049164E: 8B4D08                mov ecx, arg_8
  loc_00491651: 51                    push ecx
  loc_00491652: FF9098030000          call [eax+00000398h]
  loc_00491658: 50                    push eax
  loc_00491659: 8D55C8                lea edx, var_38
  loc_0049165C: 52                    push edx
  loc_0049165D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00491663: 50                    push eax
  loc_00491664: 8D8540FFFFFF          lea eax, var_C0
  loc_0049166A: 50                    push eax
  loc_0049166B: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00491671: 83C410                add esp, 00000010h
  loc_00491674: 50                    push eax
  loc_00491675: 8D8D90FEFFFF          lea ecx, var_170
  loc_0049167B: 51                    push ecx
  loc_0049167C: 8D9530FFFFFF          lea edx, var_D0
  loc_00491682: 52                    push edx
  loc_00491683: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_00491689: 50                    push eax
  loc_0049168A: 6A00                  push 00000000h
  loc_0049168C: 6A00                  push 00000000h
  loc_0049168E: 8B4508                mov eax, arg_8
  loc_00491691: 8B08                  mov ecx, [eax]
  loc_00491693: 8B5508                mov edx, arg_8
  loc_00491696: 52                    push edx
  loc_00491697: FF9158030000          call [ecx+00000358h]
  loc_0049169D: 50                    push eax
  loc_0049169E: 8D45C4                lea eax, var_3C
  loc_004916A1: 50                    push eax
  loc_004916A2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004916A8: 50                    push eax
  loc_004916A9: 8D8D20FFFFFF          lea ecx, var_E0
  loc_004916AF: 51                    push ecx
  loc_004916B0: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004916B6: 83C410                add esp, 00000010h
  loc_004916B9: 50                    push eax
  loc_004916BA: 8D9510FFFFFF          lea edx, var_F0
  loc_004916C0: 52                    push edx
  loc_004916C1: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004916C7: 50                    push eax
  loc_004916C8: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_004916CE: 83EC08                sub esp, 00000008h
  loc_004916D1: DD1C24                fstp real8 ptr [esp]
  loc_004916D4: 8D8500FFFFFF          lea eax, var_100
  loc_004916DA: 50                    push eax
  loc_004916DB: E8101DFFFF            call 004833F0h
  loc_004916E0: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_004916E7: 751C                  jnz 00491705h
  loc_004916E9: 68A8C04D00            push 004DC0A8h
  loc_004916EE: 6854964100            push 00419654h
  loc_004916F3: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004916F9: C785F0FDFFFFA8C04D00  mov var_210, 004DC0A8h
  loc_00491703: EB0A                  jmp 0049170Fh
  loc_00491705: C785F0FDFFFFA8C04D00  mov var_210, 004DC0A8h
  loc_0049170F: 8B8DF0FDFFFF          mov ecx, var_210
  loc_00491715: 8B11                  mov edx, [ecx]
  loc_00491717: 899560FEFFFF          mov var_1A0, edx
  loc_0049171D: C785D8FEFFFF04000280  mov var_128, 80020004h
  loc_00491727: C785D0FEFFFF0A000000  mov var_130, 0000000Ah
  loc_00491731: 8D8DD0FEFFFF          lea ecx, var_130
  loc_00491737: FF1510134000          call [00401310h] ; __vbaFreeVarg
  loc_0049173D: C785B8FEFFFF64D04100  mov var_148, 0041D064h ; "DELETE FROM Programacao Where Data >= '"
  loc_00491747: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00491751: C785A8FEFFFFB8D04100  mov var_158, 0041D0B8h ; "' and Data <= '"
  loc_0049175B: C785A0FEFFFF08000000  mov var_160, 00000008h
  loc_00491765: C78588FEFFFF50A74100  mov var_178, 0041A750h ; "'"
  loc_0049176F: C78580FEFFFF08000000  mov var_180, 00000008h
  loc_00491779: 8D45C0                lea eax, var_40
  loc_0049177C: 50                    push eax
  loc_0049177D: 6AFF                  push FFFFFFFFh
  loc_0049177F: 8D8DD0FEFFFF          lea ecx, var_130
  loc_00491785: 51                    push ecx
  loc_00491786: 8D95B0FEFFFF          lea edx, var_150
  loc_0049178C: 52                    push edx
  loc_0049178D: 8D8570FFFFFF          lea eax, var_90
  loc_00491793: 50                    push eax
  loc_00491794: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0049179A: 51                    push ecx
  loc_0049179B: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004917A1: 50                    push eax
  loc_004917A2: 8D95A0FEFFFF          lea edx, var_160
  loc_004917A8: 52                    push edx
  loc_004917A9: 8D8550FFFFFF          lea eax, var_B0
  loc_004917AF: 50                    push eax
  loc_004917B0: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004917B6: 50                    push eax
  loc_004917B7: 8D8D00FFFFFF          lea ecx, var_100
  loc_004917BD: 51                    push ecx
  loc_004917BE: 8D95F0FEFFFF          lea edx, var_110
  loc_004917C4: 52                    push edx
  loc_004917C5: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004917CB: 50                    push eax
  loc_004917CC: 8D8580FEFFFF          lea eax, var_180
  loc_004917D2: 50                    push eax
  loc_004917D3: 8D8DE0FEFFFF          lea ecx, var_120
  loc_004917D9: 51                    push ecx
  loc_004917DA: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004917E0: 50                    push eax
  loc_004917E1: 8D55D8                lea edx, var_28
  loc_004917E4: 52                    push edx
  loc_004917E5: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004917EB: 50                    push eax
  loc_004917EC: 8B8560FEFFFF          mov eax, var_1A0
  loc_004917F2: 8B08                  mov ecx, [eax]
  loc_004917F4: 8B9560FEFFFF          mov edx, var_1A0
  loc_004917FA: 52                    push edx
  loc_004917FB: FF5140                call [ecx+00000040h]
loc_004917FE:   DBE2 fnclex
  loc_00491800: 89855CFEFFFF          mov var_1A4, eax
  loc_00491806: 83BD5CFEFFFF00        cmp var_1A4, 00000000h
  loc_0049180D: 7D23                  jge 00491832h
  loc_0049180F: 6A40                  push 00000040h
  loc_00491811: 68448F4100            push 00418F44h
  loc_00491816: 8B8560FEFFFF          mov eax, var_1A0
  loc_0049181C: 50                    push eax
  loc_0049181D: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00491823: 51                    push ecx
  loc_00491824: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049182A: 8985ECFDFFFF          mov var_214, eax
  loc_00491830: EB0A                  jmp 0049183Ch
  loc_00491832: C785ECFDFFFF00000000  mov var_214, 00000000h
  loc_0049183C: 8D4DD8                lea ecx, var_28
  loc_0049183F: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_00491845: 8D55C0                lea edx, var_40
  loc_00491848: 52                    push edx
  loc_00491849: 8D45C4                lea eax, var_3C
  loc_0049184C: 50                    push eax
  loc_0049184D: 8D4DC8                lea ecx, var_38
  loc_00491850: 51                    push ecx
  loc_00491851: 8D55CC                lea edx, var_34
  loc_00491854: 52                    push edx
  loc_00491855: 8D45D0                lea eax, var_30
  loc_00491858: 50                    push eax
  loc_00491859: 6A05                  push 00000005h
  loc_0049185B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00491861: 83C418                add esp, 00000018h
  loc_00491864: 8D8DD0FEFFFF          lea ecx, var_130
  loc_0049186A: 51                    push ecx
  loc_0049186B: 8D95E0FEFFFF          lea edx, var_120
  loc_00491871: 52                    push edx
  loc_00491872: 8D85F0FEFFFF          lea eax, var_110
  loc_00491878: 50                    push eax
  loc_00491879: 8D8D00FFFFFF          lea ecx, var_100
  loc_0049187F: 51                    push ecx
  loc_00491880: 8D9550FFFFFF          lea edx, var_B0
  loc_00491886: 52                    push edx
  loc_00491887: 8D8510FFFFFF          lea eax, var_F0
  loc_0049188D: 50                    push eax
  loc_0049188E: 8D8D20FFFFFF          lea ecx, var_E0
  loc_00491894: 51                    push ecx
  loc_00491895: 8D9530FFFFFF          lea edx, var_D0
  loc_0049189B: 52                    push edx
  loc_0049189C: 8D8540FFFFFF          lea eax, var_C0
  loc_004918A2: 50                    push eax
  loc_004918A3: 8D8D60FFFFFF          lea ecx, var_A0
  loc_004918A9: 51                    push ecx
  loc_004918AA: 8D9570FFFFFF          lea edx, var_90
  loc_004918B0: 52                    push edx
  loc_004918B1: 8D4580                lea eax, var_80
  loc_004918B4: 50                    push eax
  loc_004918B5: 8D4D90                lea ecx, var_70
  loc_004918B8: 51                    push ecx
  loc_004918B9: 8D55A0                lea edx, var_60
  loc_004918BC: 52                    push edx
  loc_004918BD: 8D45B0                lea eax, var_50
  loc_004918C0: 50                    push eax
  loc_004918C1: 6A0F                  push 0000000Fh
  loc_004918C3: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004918C9: 83C440                add esp, 00000040h
  loc_004918CC: C745FC0D000000        mov var_4, 0000000Dh
  loc_004918D3: 8D4DD0                lea ecx, var_30
  loc_004918D6: 51                    push ecx
  loc_004918D7: 6AFF                  push FFFFFFFFh
  loc_004918D9: 8B5508                mov edx, arg_8
  loc_004918DC: 8B4234                mov eax, [edx+00000034h]
  loc_004918DF: 8B4D08                mov ecx, arg_8
  loc_004918E2: 8B5134                mov edx, [ecx+00000034h]
  loc_004918E5: 8B0A                  mov ecx, [edx]
  loc_004918E7: 50                    push eax
  loc_004918E8: FF913C010000          call [ecx+0000013Ch]
loc_004918EE:   DBE2 fnclex
  loc_004918F0: 898560FEFFFF          mov var_1A0, eax
  loc_004918F6: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_004918FD: 7D26                  jge 00491925h
  loc_004918FF: 683C010000            push 0000013Ch
  loc_00491904: 68D8D04100            push 0041D0D8h
  loc_00491909: 8B5508                mov edx, arg_8
  loc_0049190C: 8B4234                mov eax, [edx+00000034h]
  loc_0049190F: 50                    push eax
  loc_00491910: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00491916: 51                    push ecx
  loc_00491917: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049191D: 8985E8FDFFFF          mov var_218, eax
  loc_00491923: EB0A                  jmp 0049192Fh
  loc_00491925: C785E8FDFFFF00000000  mov var_218, 00000000h
  loc_0049192F: 8B55D0                mov edx, var_30
  loc_00491932: 899524FEFFFF          mov var_1DC, edx
  loc_00491938: C745D000000000        mov var_30, 00000000h
  loc_0049193F: 8B8524FEFFFF          mov eax, var_1DC
  loc_00491945: 50                    push eax
  loc_00491946: 8D8D40FEFFFF          lea ecx, var_1C0
  loc_0049194C: 51                    push ecx
  loc_0049194D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00491953: C745FC0F000000        mov var_4, 0000000Fh
  loc_0049195A: 8D956CFEFFFF          lea edx, var_194
  loc_00491960: 52                    push edx
  loc_00491961: 8B8540FEFFFF          mov eax, var_1C0
  loc_00491967: 8B08                  mov ecx, [eax]
  loc_00491969: 8B9540FEFFFF          mov edx, var_1C0
  loc_0049196F: 52                    push edx
  loc_00491970: FF5134                call [ecx+00000034h]
loc_00491973:   DBE2 fnclex
  loc_00491975: 898560FEFFFF          mov var_1A0, eax
  loc_0049197B: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00491982: 7D23                  jge 004919A7h
  loc_00491984: 6A34                  push 00000034h
  loc_00491986: 68CC9C4100            push 00419CCCh
  loc_0049198B: 8B8540FEFFFF          mov eax, var_1C0
  loc_00491991: 50                    push eax
  loc_00491992: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00491998: 51                    push ecx
  loc_00491999: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049199F: 8985E4FDFFFF          mov var_21C, eax
  loc_004919A5: EB0A                  jmp 004919B1h
  loc_004919A7: C785E4FDFFFF00000000  mov var_21C, 00000000h
  loc_004919B1: 8D9568FEFFFF          lea edx, var_198
  loc_004919B7: 52                    push edx
  loc_004919B8: 8B8540FEFFFF          mov eax, var_1C0
  loc_004919BE: 8B08                  mov ecx, [eax]
  loc_004919C0: 8B9540FEFFFF          mov edx, var_1C0
  loc_004919C6: 52                    push edx
  loc_004919C7: FF5150                call [ecx+00000050h]
loc_004919CA:   DBE2 fnclex
  loc_004919CC: 89855CFEFFFF          mov var_1A4, eax
  loc_004919D2: 83BD5CFEFFFF00        cmp var_1A4, 00000000h
  loc_004919D9: 7D23                  jge 004919FEh
  loc_004919DB: 6A50                  push 00000050h
  loc_004919DD: 68CC9C4100            push 00419CCCh
  loc_004919E2: 8B8540FEFFFF          mov eax, var_1C0
  loc_004919E8: 50                    push eax
  loc_004919E9: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_004919EF: 51                    push ecx
  loc_004919F0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004919F6: 8985E0FDFFFF          mov var_220, eax
  loc_004919FC: EB0A                  jmp 00491A08h
  loc_004919FE: C785E0FDFFFF00000000  mov var_220, 00000000h
  loc_00491A08: 0FBF956CFEFFFF        movsx edx, var_194
  loc_00491A0F: F7DA                  neg edx
  loc_00491A11: 1BD2                  sbb edx, edx
  loc_00491A13: 42                    inc edx
  loc_00491A14: 0FBF8568FEFFFF        movsx eax, var_198
  loc_00491A1B: F7D8                  neg eax
  loc_00491A1D: 1BC0                  sbb eax, eax
  loc_00491A1F: 40                    inc eax
  loc_00491A20: 0BD0                  or edx, eax
  loc_00491A22: 85D2                  test edx, edx
  loc_00491A24: 745D                  jz 00491A83h
  loc_00491A26: C745FC10000000        mov var_4, 00000010h
  loc_00491A2D: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491A33: 8B11                  mov edx, [ecx]
  loc_00491A35: 8B8540FEFFFF          mov eax, var_1C0
  loc_00491A3B: 50                    push eax
  loc_00491A3C: FF9298000000          call [edx+00000098h]
loc_00491A42:   DBE2 fnclex
  loc_00491A44: 898560FEFFFF          mov var_1A0, eax
  loc_00491A4A: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00491A51: 7D26                  jge 00491A79h
  loc_00491A53: 6898000000            push 00000098h
  loc_00491A58: 68CC9C4100            push 00419CCCh
  loc_00491A5D: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491A63: 51                    push ecx
  loc_00491A64: 8B9560FEFFFF          mov edx, var_1A0
  loc_00491A6A: 52                    push edx
  loc_00491A6B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491A71: 8985DCFDFFFF          mov var_224, eax
  loc_00491A77: EB0A                  jmp 00491A83h
  loc_00491A79: C785DCFDFFFF00000000  mov var_224, 00000000h
  loc_00491A83: C745FC13000000        mov var_4, 00000013h
  loc_00491A8A: 8D856CFEFFFF          lea eax, var_194
  loc_00491A90: 50                    push eax
  loc_00491A91: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491A97: 8B11                  mov edx, [ecx]
  loc_00491A99: 8B8540FEFFFF          mov eax, var_1C0
  loc_00491A9F: 50                    push eax
  loc_00491AA0: FF5250                call [edx+00000050h]
loc_00491AA3:   DBE2 fnclex
  loc_00491AA5: 898560FEFFFF          mov var_1A0, eax
  loc_00491AAB: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00491AB2: 7D23                  jge 00491AD7h
  loc_00491AB4: 6A50                  push 00000050h
  loc_00491AB6: 68CC9C4100            push 00419CCCh
  loc_00491ABB: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491AC1: 51                    push ecx
  loc_00491AC2: 8B9560FEFFFF          mov edx, var_1A0
  loc_00491AC8: 52                    push edx
  loc_00491AC9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491ACF: 8985D8FDFFFF          mov var_228, eax
  loc_00491AD5: EB0A                  jmp 00491AE1h
  loc_00491AD7: C785D8FDFFFF00000000  mov var_228, 00000000h
  loc_00491AE1: 0FBF856CFEFFFF        movsx eax, var_194
  loc_00491AE8: 85C0                  test eax, eax
  loc_00491AEA: 0F856E1E0000          jnz 0049395Eh
  loc_00491AF0: C745FC15000000        mov var_4, 00000015h
  loc_00491AF7: 8D4DC8                lea ecx, var_38
  loc_00491AFA: 51                    push ecx
  loc_00491AFB: 8B5508                mov edx, arg_8
  loc_00491AFE: 8B423C                mov eax, [edx+0000003Ch]
  loc_00491B01: 8B4D08                mov ecx, arg_8
  loc_00491B04: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00491B07: 8B0A                  mov ecx, [edx]
  loc_00491B09: 50                    push eax
  loc_00491B0A: FF514C                call [ecx+0000004Ch]
loc_00491B0D:   DBE2 fnclex
  loc_00491B0F: 898554FEFFFF          mov var_1AC, eax
  loc_00491B15: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00491B1C: 7D23                  jge 00491B41h
  loc_00491B1E: 6A4C                  push 0000004Ch
  loc_00491B20: 68F0C34100            push 0041C3F0h
  loc_00491B25: 8B5508                mov edx, arg_8
  loc_00491B28: 8B423C                mov eax, [edx+0000003Ch]
  loc_00491B2B: 50                    push eax
  loc_00491B2C: 8B8D54FEFFFF          mov ecx, var_1AC
  loc_00491B32: 51                    push ecx
  loc_00491B33: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491B39: 8985D4FDFFFF          mov var_22C, eax
  loc_00491B3F: EB0A                  jmp 00491B4Bh
  loc_00491B41: C785D4FDFFFF00000000  mov var_22C, 00000000h
  loc_00491B4B: 8B55C8                mov edx, var_38
  loc_00491B4E: 899550FEFFFF          mov var_1B0, edx
  loc_00491B54: C785B8FEFFFF64C84100  mov var_148, 0041C864h ; "Data"
  loc_00491B5E: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00491B68: 8D45C4                lea eax, var_3C
  loc_00491B6B: 50                    push eax
  loc_00491B6C: B810000000            mov eax, 00000010h
  loc_00491B71: E81AABF7FF            call 0040C690h ; __vbaChkstk
  loc_00491B76: 8BCC                  mov ecx, esp
  loc_00491B78: 8B95B0FEFFFF          mov edx, var_150
  loc_00491B7E: 8911                  mov [ecx], edx
  loc_00491B80: 8B85B4FEFFFF          mov eax, var_14C
  loc_00491B86: 894104                mov [ecx+00000004h], eax
  loc_00491B89: 8B95B8FEFFFF          mov edx, var_148
  loc_00491B8F: 895108                mov [ecx+00000008h], edx
  loc_00491B92: 8B85BCFEFFFF          mov eax, var_144
  loc_00491B98: 89410C                mov [ecx+0000000Ch], eax
  loc_00491B9B: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_00491BA1: 8B11                  mov edx, [ecx]
  loc_00491BA3: 8B8550FEFFFF          mov eax, var_1B0
  loc_00491BA9: 50                    push eax
  loc_00491BAA: FF5230                call [edx+00000030h]
loc_00491BAD:   DBE2 fnclex
  loc_00491BAF: 89854CFEFFFF          mov var_1B4, eax
  loc_00491BB5: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00491BBC: 7D23                  jge 00491BE1h
  loc_00491BBE: 6A30                  push 00000030h
  loc_00491BC0: 6820C54100            push 0041C520h
  loc_00491BC5: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_00491BCB: 51                    push ecx
  loc_00491BCC: 8B954CFEFFFF          mov edx, var_1B4
  loc_00491BD2: 52                    push edx
  loc_00491BD3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491BD9: 8985D0FDFFFF          mov var_230, eax
  loc_00491BDF: EB0A                  jmp 00491BEBh
  loc_00491BE1: C785D0FDFFFF00000000  mov var_230, 00000000h
  loc_00491BEB: 8B45C4                mov eax, var_3C
  loc_00491BEE: 898548FEFFFF          mov var_1B8, eax
  loc_00491BF4: 8D4DD0                lea ecx, var_30
  loc_00491BF7: 51                    push ecx
  loc_00491BF8: 8B9540FEFFFF          mov edx, var_1C0
  loc_00491BFE: 8B02                  mov eax, [edx]
  loc_00491C00: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491C06: 51                    push ecx
  loc_00491C07: FF5054                call [eax+00000054h]
loc_00491C0A:   DBE2 fnclex
  loc_00491C0C: 898560FEFFFF          mov var_1A0, eax
  loc_00491C12: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00491C19: 7D23                  jge 00491C3Eh
  loc_00491C1B: 6A54                  push 00000054h
  loc_00491C1D: 68CC9C4100            push 00419CCCh
  loc_00491C22: 8B9540FEFFFF          mov edx, var_1C0
  loc_00491C28: 52                    push edx
  loc_00491C29: 8B8560FEFFFF          mov eax, var_1A0
  loc_00491C2F: 50                    push eax
  loc_00491C30: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491C36: 8985CCFDFFFF          mov var_234, eax
  loc_00491C3C: EB0A                  jmp 00491C48h
  loc_00491C3E: C785CCFDFFFF00000000  mov var_234, 00000000h
  loc_00491C48: 8B4DD0                mov ecx, var_30
  loc_00491C4B: 898D5CFEFFFF          mov var_1A4, ecx
  loc_00491C51: C785C8FEFFFFECD04100  mov var_138, 0041D0ECh ; "data"
  loc_00491C5B: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00491C65: 8D55CC                lea edx, var_34
  loc_00491C68: 52                    push edx
  loc_00491C69: B810000000            mov eax, 00000010h
  loc_00491C6E: E81DAAF7FF            call 0040C690h ; __vbaChkstk
  loc_00491C73: 8BC4                  mov eax, esp
  loc_00491C75: 8B8DC0FEFFFF          mov ecx, var_140
  loc_00491C7B: 8908                  mov [eax], ecx
  loc_00491C7D: 8B95C4FEFFFF          mov edx, var_13C
  loc_00491C83: 895004                mov [eax+00000004h], edx
  loc_00491C86: 8B8DC8FEFFFF          mov ecx, var_138
  loc_00491C8C: 894808                mov [eax+00000008h], ecx
  loc_00491C8F: 8B95CCFEFFFF          mov edx, var_134
  loc_00491C95: 89500C                mov [eax+0000000Ch], edx
  loc_00491C98: 8B855CFEFFFF          mov eax, var_1A4
  loc_00491C9E: 8B08                  mov ecx, [eax]
  loc_00491CA0: 8B955CFEFFFF          mov edx, var_1A4
  loc_00491CA6: 52                    push edx
  loc_00491CA7: FF5128                call [ecx+00000028h]
loc_00491CAA:   DBE2 fnclex
  loc_00491CAC: 898558FEFFFF          mov var_1A8, eax
  loc_00491CB2: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00491CB9: 7D23                  jge 00491CDEh
  loc_00491CBB: 6A28                  push 00000028h
  loc_00491CBD: 689C9D4100            push 00419D9Ch
  loc_00491CC2: 8B855CFEFFFF          mov eax, var_1A4
  loc_00491CC8: 50                    push eax
  loc_00491CC9: 8B8D58FEFFFF          mov ecx, var_1A8
  loc_00491CCF: 51                    push ecx
  loc_00491CD0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491CD6: 8985C8FDFFFF          mov var_238, eax
  loc_00491CDC: EB0A                  jmp 00491CE8h
  loc_00491CDE: C785C8FDFFFF00000000  mov var_238, 00000000h
  loc_00491CE8: 8B55CC                mov edx, var_34
  loc_00491CEB: 899520FEFFFF          mov var_1E0, edx
  loc_00491CF1: C745CC00000000        mov var_34, 00000000h
  loc_00491CF8: 8B8520FEFFFF          mov eax, var_1E0
  loc_00491CFE: 8945B8                mov var_48, eax
  loc_00491D01: C745B009000000        mov var_50, 00000009h
  loc_00491D08: B810000000            mov eax, 00000010h
  loc_00491D0D: E87EA9F7FF            call 0040C690h ; __vbaChkstk
  loc_00491D12: 8BCC                  mov ecx, esp
  loc_00491D14: 8B55B0                mov edx, var_50
  loc_00491D17: 8911                  mov [ecx], edx
  loc_00491D19: 8B45B4                mov eax, var_4C
  loc_00491D1C: 894104                mov [ecx+00000004h], eax
  loc_00491D1F: 8B55B8                mov edx, var_48
  loc_00491D22: 895108                mov [ecx+00000008h], edx
  loc_00491D25: 8B45BC                mov eax, var_44
  loc_00491D28: 89410C                mov [ecx+0000000Ch], eax
  loc_00491D2B: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00491D31: 8B11                  mov edx, [ecx]
  loc_00491D33: 8B8548FEFFFF          mov eax, var_1B8
  loc_00491D39: 50                    push eax
  loc_00491D3A: FF522C                call [edx+0000002Ch]
loc_00491D3D:   DBE2 fnclex
  loc_00491D3F: 898544FEFFFF          mov var_1BC, eax
  loc_00491D45: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_00491D4C: 7D23                  jge 00491D71h
  loc_00491D4E: 6A2C                  push 0000002Ch
  loc_00491D50: 6830C54100            push 0041C530h
  loc_00491D55: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00491D5B: 51                    push ecx
  loc_00491D5C: 8B9544FEFFFF          mov edx, var_1BC
  loc_00491D62: 52                    push edx
  loc_00491D63: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491D69: 8985C4FDFFFF          mov var_23C, eax
  loc_00491D6F: EB0A                  jmp 00491D7Bh
  loc_00491D71: C785C4FDFFFF00000000  mov var_23C, 00000000h
  loc_00491D7B: 8D45C4                lea eax, var_3C
  loc_00491D7E: 50                    push eax
  loc_00491D7F: 8D4DC8                lea ecx, var_38
  loc_00491D82: 51                    push ecx
  loc_00491D83: 8D55D0                lea edx, var_30
  loc_00491D86: 52                    push edx
  loc_00491D87: 6A03                  push 00000003h
  loc_00491D89: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00491D8F: 83C410                add esp, 00000010h
  loc_00491D92: 8D4DB0                lea ecx, var_50
  loc_00491D95: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00491D9B: C745FC17000000        mov var_4, 00000017h
  loc_00491DA2: 8D45C8                lea eax, var_38
  loc_00491DA5: 50                    push eax
  loc_00491DA6: 8B4D08                mov ecx, arg_8
  loc_00491DA9: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00491DAC: 8B4508                mov eax, arg_8
  loc_00491DAF: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00491DB2: 8B01                  mov eax, [ecx]
  loc_00491DB4: 52                    push edx
  loc_00491DB5: FF504C                call [eax+0000004Ch]
loc_00491DB8:   DBE2 fnclex
  loc_00491DBA: 898554FEFFFF          mov var_1AC, eax
  loc_00491DC0: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00491DC7: 7D23                  jge 00491DECh
  loc_00491DC9: 6A4C                  push 0000004Ch
  loc_00491DCB: 68F0C34100            push 0041C3F0h
  loc_00491DD0: 8B4D08                mov ecx, arg_8
  loc_00491DD3: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00491DD6: 52                    push edx
  loc_00491DD7: 8B8554FEFFFF          mov eax, var_1AC
  loc_00491DDD: 50                    push eax
  loc_00491DDE: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491DE4: 8985C0FDFFFF          mov var_240, eax
  loc_00491DEA: EB0A                  jmp 00491DF6h
  loc_00491DEC: C785C0FDFFFF00000000  mov var_240, 00000000h
  loc_00491DF6: 8B4DC8                mov ecx, var_38
  loc_00491DF9: 898D50FEFFFF          mov var_1B0, ecx
  loc_00491DFF: C785B8FEFFFF849D4100  mov var_148, 00419D84h ; "Vl_Cartela"
  loc_00491E09: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00491E13: 8D55C4                lea edx, var_3C
  loc_00491E16: 52                    push edx
  loc_00491E17: B810000000            mov eax, 00000010h
  loc_00491E1C: E86FA8F7FF            call 0040C690h ; __vbaChkstk
  loc_00491E21: 8BC4                  mov eax, esp
  loc_00491E23: 8B8DB0FEFFFF          mov ecx, var_150
  loc_00491E29: 8908                  mov [eax], ecx
  loc_00491E2B: 8B95B4FEFFFF          mov edx, var_14C
  loc_00491E31: 895004                mov [eax+00000004h], edx
  loc_00491E34: 8B8DB8FEFFFF          mov ecx, var_148
  loc_00491E3A: 894808                mov [eax+00000008h], ecx
  loc_00491E3D: 8B95BCFEFFFF          mov edx, var_144
  loc_00491E43: 89500C                mov [eax+0000000Ch], edx
  loc_00491E46: 8B8550FEFFFF          mov eax, var_1B0
  loc_00491E4C: 8B08                  mov ecx, [eax]
  loc_00491E4E: 8B9550FEFFFF          mov edx, var_1B0
  loc_00491E54: 52                    push edx
  loc_00491E55: FF5130                call [ecx+00000030h]
loc_00491E58:   DBE2 fnclex
  loc_00491E5A: 89854CFEFFFF          mov var_1B4, eax
  loc_00491E60: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00491E67: 7D23                  jge 00491E8Ch
  loc_00491E69: 6A30                  push 00000030h
  loc_00491E6B: 6820C54100            push 0041C520h
  loc_00491E70: 8B8550FEFFFF          mov eax, var_1B0
  loc_00491E76: 50                    push eax
  loc_00491E77: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_00491E7D: 51                    push ecx
  loc_00491E7E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491E84: 8985BCFDFFFF          mov var_244, eax
  loc_00491E8A: EB0A                  jmp 00491E96h
  loc_00491E8C: C785BCFDFFFF00000000  mov var_244, 00000000h
  loc_00491E96: 8B55C4                mov edx, var_3C
  loc_00491E99: 899548FEFFFF          mov var_1B8, edx
  loc_00491E9F: 8D45D0                lea eax, var_30
  loc_00491EA2: 50                    push eax
  loc_00491EA3: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491EA9: 8B11                  mov edx, [ecx]
  loc_00491EAB: 8B8540FEFFFF          mov eax, var_1C0
  loc_00491EB1: 50                    push eax
  loc_00491EB2: FF5254                call [edx+00000054h]
loc_00491EB5:   DBE2 fnclex
  loc_00491EB7: 898560FEFFFF          mov var_1A0, eax
  loc_00491EBD: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00491EC4: 7D23                  jge 00491EE9h
  loc_00491EC6: 6A54                  push 00000054h
  loc_00491EC8: 68CC9C4100            push 00419CCCh
  loc_00491ECD: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00491ED3: 51                    push ecx
  loc_00491ED4: 8B9560FEFFFF          mov edx, var_1A0
  loc_00491EDA: 52                    push edx
  loc_00491EDB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491EE1: 8985B8FDFFFF          mov var_248, eax
  loc_00491EE7: EB0A                  jmp 00491EF3h
  loc_00491EE9: C785B8FDFFFF00000000  mov var_248, 00000000h
  loc_00491EF3: 8B45D0                mov eax, var_30
  loc_00491EF6: 89855CFEFFFF          mov var_1A4, eax
  loc_00491EFC: C785C8FEFFFF849D4100  mov var_138, 00419D84h ; "Vl_Cartela"
  loc_00491F06: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00491F10: 8D4DCC                lea ecx, var_34
  loc_00491F13: 51                    push ecx
  loc_00491F14: B810000000            mov eax, 00000010h
  loc_00491F19: E872A7F7FF            call 0040C690h ; __vbaChkstk
  loc_00491F1E: 8BD4                  mov edx, esp
  loc_00491F20: 8B85C0FEFFFF          mov eax, var_140
  loc_00491F26: 8902                  mov [edx], eax
  loc_00491F28: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_00491F2E: 894A04                mov [edx+00000004h], ecx
  loc_00491F31: 8B85C8FEFFFF          mov eax, var_138
  loc_00491F37: 894208                mov [edx+00000008h], eax
  loc_00491F3A: 8B8DCCFEFFFF          mov ecx, var_134
  loc_00491F40: 894A0C                mov [edx+0000000Ch], ecx
  loc_00491F43: 8B955CFEFFFF          mov edx, var_1A4
  loc_00491F49: 8B02                  mov eax, [edx]
  loc_00491F4B: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00491F51: 51                    push ecx
  loc_00491F52: FF5028                call [eax+00000028h]
loc_00491F55:   DBE2 fnclex
  loc_00491F57: 898558FEFFFF          mov var_1A8, eax
  loc_00491F5D: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00491F64: 7D23                  jge 00491F89h
  loc_00491F66: 6A28                  push 00000028h
  loc_00491F68: 689C9D4100            push 00419D9Ch
  loc_00491F6D: 8B955CFEFFFF          mov edx, var_1A4
  loc_00491F73: 52                    push edx
  loc_00491F74: 8B8558FEFFFF          mov eax, var_1A8
  loc_00491F7A: 50                    push eax
  loc_00491F7B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00491F81: 8985B4FDFFFF          mov var_24C, eax
  loc_00491F87: EB0A                  jmp 00491F93h
  loc_00491F89: C785B4FDFFFF00000000  mov var_24C, 00000000h
  loc_00491F93: 8B4DCC                mov ecx, var_34
  loc_00491F96: 898D1CFEFFFF          mov var_1E4, ecx
  loc_00491F9C: C745CC00000000        mov var_34, 00000000h
  loc_00491FA3: 8B951CFEFFFF          mov edx, var_1E4
  loc_00491FA9: 8955B8                mov var_48, edx
  loc_00491FAC: C745B009000000        mov var_50, 00000009h
  loc_00491FB3: B810000000            mov eax, 00000010h
  loc_00491FB8: E8D3A6F7FF            call 0040C690h ; __vbaChkstk
  loc_00491FBD: 8BC4                  mov eax, esp
  loc_00491FBF: 8B4DB0                mov ecx, var_50
  loc_00491FC2: 8908                  mov [eax], ecx
  loc_00491FC4: 8B55B4                mov edx, var_4C
  loc_00491FC7: 895004                mov [eax+00000004h], edx
  loc_00491FCA: 8B4DB8                mov ecx, var_48
  loc_00491FCD: 894808                mov [eax+00000008h], ecx
  loc_00491FD0: 8B55BC                mov edx, var_44
  loc_00491FD3: 89500C                mov [eax+0000000Ch], edx
  loc_00491FD6: 8B8548FEFFFF          mov eax, var_1B8
  loc_00491FDC: 8B08                  mov ecx, [eax]
  loc_00491FDE: 8B9548FEFFFF          mov edx, var_1B8
  loc_00491FE4: 52                    push edx
  loc_00491FE5: FF512C                call [ecx+0000002Ch]
loc_00491FE8:   DBE2 fnclex
  loc_00491FEA: 898544FEFFFF          mov var_1BC, eax
  loc_00491FF0: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_00491FF7: 7D23                  jge 0049201Ch
  loc_00491FF9: 6A2C                  push 0000002Ch
  loc_00491FFB: 6830C54100            push 0041C530h
  loc_00492000: 8B8548FEFFFF          mov eax, var_1B8
  loc_00492006: 50                    push eax
  loc_00492007: 8B8D44FEFFFF          mov ecx, var_1BC
  loc_0049200D: 51                    push ecx
  loc_0049200E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492014: 8985B0FDFFFF          mov var_250, eax
  loc_0049201A: EB0A                  jmp 00492026h
  loc_0049201C: C785B0FDFFFF00000000  mov var_250, 00000000h
  loc_00492026: 8D55C4                lea edx, var_3C
  loc_00492029: 52                    push edx
  loc_0049202A: 8D45C8                lea eax, var_38
  loc_0049202D: 50                    push eax
  loc_0049202E: 8D4DD0                lea ecx, var_30
  loc_00492031: 51                    push ecx
  loc_00492032: 6A03                  push 00000003h
  loc_00492034: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049203A: 83C410                add esp, 00000010h
  loc_0049203D: 8D4DB0                lea ecx, var_50
  loc_00492040: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00492046: C745FC19000000        mov var_4, 00000019h
  loc_0049204D: 8D55C8                lea edx, var_38
  loc_00492050: 52                    push edx
  loc_00492051: 8B4508                mov eax, arg_8
  loc_00492054: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00492057: 8B5508                mov edx, arg_8
  loc_0049205A: 8B423C                mov eax, [edx+0000003Ch]
  loc_0049205D: 8B10                  mov edx, [eax]
  loc_0049205F: 51                    push ecx
  loc_00492060: FF524C                call [edx+0000004Ch]
loc_00492063:   DBE2 fnclex
  loc_00492065: 898554FEFFFF          mov var_1AC, eax
  loc_0049206B: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00492072: 7D23                  jge 00492097h
  loc_00492074: 6A4C                  push 0000004Ch
  loc_00492076: 68F0C34100            push 0041C3F0h
  loc_0049207B: 8B4508                mov eax, arg_8
  loc_0049207E: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00492081: 51                    push ecx
  loc_00492082: 8B9554FEFFFF          mov edx, var_1AC
  loc_00492088: 52                    push edx
  loc_00492089: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049208F: 8985ACFDFFFF          mov var_254, eax
  loc_00492095: EB0A                  jmp 004920A1h
  loc_00492097: C785ACFDFFFF00000000  mov var_254, 00000000h
  loc_004920A1: 8B45C8                mov eax, var_38
  loc_004920A4: 898550FEFFFF          mov var_1B0, eax
  loc_004920AA: C785B8FEFFFFC09D4100  mov var_148, 00419DC0h ; "Vl_Serie"
  loc_004920B4: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_004920BE: 8D4DC4                lea ecx, var_3C
  loc_004920C1: 51                    push ecx
  loc_004920C2: B810000000            mov eax, 00000010h
  loc_004920C7: E8C4A5F7FF            call 0040C690h ; __vbaChkstk
  loc_004920CC: 8BD4                  mov edx, esp
  loc_004920CE: 8B85B0FEFFFF          mov eax, var_150
  loc_004920D4: 8902                  mov [edx], eax
  loc_004920D6: 8B8DB4FEFFFF          mov ecx, var_14C
  loc_004920DC: 894A04                mov [edx+00000004h], ecx
  loc_004920DF: 8B85B8FEFFFF          mov eax, var_148
  loc_004920E5: 894208                mov [edx+00000008h], eax
  loc_004920E8: 8B8DBCFEFFFF          mov ecx, var_144
  loc_004920EE: 894A0C                mov [edx+0000000Ch], ecx
  loc_004920F1: 8B9550FEFFFF          mov edx, var_1B0
  loc_004920F7: 8B02                  mov eax, [edx]
  loc_004920F9: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_004920FF: 51                    push ecx
  loc_00492100: FF5030                call [eax+00000030h]
loc_00492103:   DBE2 fnclex
  loc_00492105: 89854CFEFFFF          mov var_1B4, eax
  loc_0049210B: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00492112: 7D23                  jge 00492137h
  loc_00492114: 6A30                  push 00000030h
  loc_00492116: 6820C54100            push 0041C520h
  loc_0049211B: 8B9550FEFFFF          mov edx, var_1B0
  loc_00492121: 52                    push edx
  loc_00492122: 8B854CFEFFFF          mov eax, var_1B4
  loc_00492128: 50                    push eax
  loc_00492129: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049212F: 8985A8FDFFFF          mov var_258, eax
  loc_00492135: EB0A                  jmp 00492141h
  loc_00492137: C785A8FDFFFF00000000  mov var_258, 00000000h
  loc_00492141: 8B4DC4                mov ecx, var_3C
  loc_00492144: 898D48FEFFFF          mov var_1B8, ecx
  loc_0049214A: 8D55D0                lea edx, var_30
  loc_0049214D: 52                    push edx
  loc_0049214E: 8B8540FEFFFF          mov eax, var_1C0
  loc_00492154: 8B08                  mov ecx, [eax]
  loc_00492156: 8B9540FEFFFF          mov edx, var_1C0
  loc_0049215C: 52                    push edx
  loc_0049215D: FF5154                call [ecx+00000054h]
loc_00492160:   DBE2 fnclex
  loc_00492162: 898560FEFFFF          mov var_1A0, eax
  loc_00492168: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_0049216F: 7D23                  jge 00492194h
  loc_00492171: 6A54                  push 00000054h
  loc_00492173: 68CC9C4100            push 00419CCCh
  loc_00492178: 8B8540FEFFFF          mov eax, var_1C0
  loc_0049217E: 50                    push eax
  loc_0049217F: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00492185: 51                    push ecx
  loc_00492186: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049218C: 8985A4FDFFFF          mov var_25C, eax
  loc_00492192: EB0A                  jmp 0049219Eh
  loc_00492194: C785A4FDFFFF00000000  mov var_25C, 00000000h
  loc_0049219E: 8B55D0                mov edx, var_30
  loc_004921A1: 89955CFEFFFF          mov var_1A4, edx
  loc_004921A7: C785C8FEFFFFC09D4100  mov var_138, 00419DC0h ; "Vl_Serie"
  loc_004921B1: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_004921BB: 8D45CC                lea eax, var_34
  loc_004921BE: 50                    push eax
  loc_004921BF: B810000000            mov eax, 00000010h
  loc_004921C4: E8C7A4F7FF            call 0040C690h ; __vbaChkstk
  loc_004921C9: 8BCC                  mov ecx, esp
  loc_004921CB: 8B95C0FEFFFF          mov edx, var_140
  loc_004921D1: 8911                  mov [ecx], edx
  loc_004921D3: 8B85C4FEFFFF          mov eax, var_13C
  loc_004921D9: 894104                mov [ecx+00000004h], eax
  loc_004921DC: 8B95C8FEFFFF          mov edx, var_138
  loc_004921E2: 895108                mov [ecx+00000008h], edx
  loc_004921E5: 8B85CCFEFFFF          mov eax, var_134
  loc_004921EB: 89410C                mov [ecx+0000000Ch], eax
  loc_004921EE: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_004921F4: 8B11                  mov edx, [ecx]
  loc_004921F6: 8B855CFEFFFF          mov eax, var_1A4
  loc_004921FC: 50                    push eax
  loc_004921FD: FF5228                call [edx+00000028h]
loc_00492200:   DBE2 fnclex
  loc_00492202: 898558FEFFFF          mov var_1A8, eax
  loc_00492208: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_0049220F: 7D23                  jge 00492234h
  loc_00492211: 6A28                  push 00000028h
  loc_00492213: 689C9D4100            push 00419D9Ch
  loc_00492218: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_0049221E: 51                    push ecx
  loc_0049221F: 8B9558FEFFFF          mov edx, var_1A8
  loc_00492225: 52                    push edx
  loc_00492226: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049222C: 8985A0FDFFFF          mov var_260, eax
  loc_00492232: EB0A                  jmp 0049223Eh
  loc_00492234: C785A0FDFFFF00000000  mov var_260, 00000000h
  loc_0049223E: 8B45CC                mov eax, var_34
  loc_00492241: 898518FEFFFF          mov var_1E8, eax
  loc_00492247: C745CC00000000        mov var_34, 00000000h
  loc_0049224E: 8B8D18FEFFFF          mov ecx, var_1E8
  loc_00492254: 894DB8                mov var_48, ecx
  loc_00492257: C745B009000000        mov var_50, 00000009h
  loc_0049225E: B810000000            mov eax, 00000010h
  loc_00492263: E828A4F7FF            call 0040C690h ; __vbaChkstk
  loc_00492268: 8BD4                  mov edx, esp
  loc_0049226A: 8B45B0                mov eax, var_50
  loc_0049226D: 8902                  mov [edx], eax
  loc_0049226F: 8B4DB4                mov ecx, var_4C
  loc_00492272: 894A04                mov [edx+00000004h], ecx
  loc_00492275: 8B45B8                mov eax, var_48
  loc_00492278: 894208                mov [edx+00000008h], eax
  loc_0049227B: 8B4DBC                mov ecx, var_44
  loc_0049227E: 894A0C                mov [edx+0000000Ch], ecx
  loc_00492281: 8B9548FEFFFF          mov edx, var_1B8
  loc_00492287: 8B02                  mov eax, [edx]
  loc_00492289: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049228F: 51                    push ecx
  loc_00492290: FF502C                call [eax+0000002Ch]
loc_00492293:   DBE2 fnclex
  loc_00492295: 898544FEFFFF          mov var_1BC, eax
  loc_0049229B: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_004922A2: 7D23                  jge 004922C7h
  loc_004922A4: 6A2C                  push 0000002Ch
  loc_004922A6: 6830C54100            push 0041C530h
  loc_004922AB: 8B9548FEFFFF          mov edx, var_1B8
  loc_004922B1: 52                    push edx
  loc_004922B2: 8B8544FEFFFF          mov eax, var_1BC
  loc_004922B8: 50                    push eax
  loc_004922B9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004922BF: 89859CFDFFFF          mov var_264, eax
  loc_004922C5: EB0A                  jmp 004922D1h
  loc_004922C7: C7859CFDFFFF00000000  mov var_264, 00000000h
  loc_004922D1: 8D4DC4                lea ecx, var_3C
  loc_004922D4: 51                    push ecx
  loc_004922D5: 8D55C8                lea edx, var_38
  loc_004922D8: 52                    push edx
  loc_004922D9: 8D45D0                lea eax, var_30
  loc_004922DC: 50                    push eax
  loc_004922DD: 6A03                  push 00000003h
  loc_004922DF: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004922E5: 83C410                add esp, 00000010h
  loc_004922E8: 8D4DB0                lea ecx, var_50
  loc_004922EB: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004922F1: C745FC1B000000        mov var_4, 0000001Bh
  loc_004922F8: 8D4DC8                lea ecx, var_38
  loc_004922FB: 51                    push ecx
  loc_004922FC: 8B5508                mov edx, arg_8
  loc_004922FF: 8B423C                mov eax, [edx+0000003Ch]
  loc_00492302: 8B4D08                mov ecx, arg_8
  loc_00492305: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00492308: 8B0A                  mov ecx, [edx]
  loc_0049230A: 50                    push eax
  loc_0049230B: FF514C                call [ecx+0000004Ch]
loc_0049230E:   DBE2 fnclex
  loc_00492310: 898554FEFFFF          mov var_1AC, eax
  loc_00492316: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_0049231D: 7D23                  jge 00492342h
  loc_0049231F: 6A4C                  push 0000004Ch
  loc_00492321: 68F0C34100            push 0041C3F0h
  loc_00492326: 8B5508                mov edx, arg_8
  loc_00492329: 8B423C                mov eax, [edx+0000003Ch]
  loc_0049232C: 50                    push eax
  loc_0049232D: 8B8D54FEFFFF          mov ecx, var_1AC
  loc_00492333: 51                    push ecx
  loc_00492334: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049233A: 898598FDFFFF          mov var_268, eax
  loc_00492340: EB0A                  jmp 0049234Ch
  loc_00492342: C78598FDFFFF00000000  mov var_268, 00000000h
  loc_0049234C: 8B55C8                mov edx, var_38
  loc_0049234F: 899550FEFFFF          mov var_1B0, edx
  loc_00492355: C785B8FEFFFFF49D4100  mov var_148, 00419DF4h ; "Vl_Linha"
  loc_0049235F: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00492369: 8D45C4                lea eax, var_3C
  loc_0049236C: 50                    push eax
  loc_0049236D: B810000000            mov eax, 00000010h
  loc_00492372: E819A3F7FF            call 0040C690h ; __vbaChkstk
  loc_00492377: 8BCC                  mov ecx, esp
  loc_00492379: 8B95B0FEFFFF          mov edx, var_150
  loc_0049237F: 8911                  mov [ecx], edx
  loc_00492381: 8B85B4FEFFFF          mov eax, var_14C
  loc_00492387: 894104                mov [ecx+00000004h], eax
  loc_0049238A: 8B95B8FEFFFF          mov edx, var_148
  loc_00492390: 895108                mov [ecx+00000008h], edx
  loc_00492393: 8B85BCFEFFFF          mov eax, var_144
  loc_00492399: 89410C                mov [ecx+0000000Ch], eax
  loc_0049239C: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_004923A2: 8B11                  mov edx, [ecx]
  loc_004923A4: 8B8550FEFFFF          mov eax, var_1B0
  loc_004923AA: 50                    push eax
  loc_004923AB: FF5230                call [edx+00000030h]
loc_004923AE:   DBE2 fnclex
  loc_004923B0: 89854CFEFFFF          mov var_1B4, eax
  loc_004923B6: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_004923BD: 7D23                  jge 004923E2h
  loc_004923BF: 6A30                  push 00000030h
  loc_004923C1: 6820C54100            push 0041C520h
  loc_004923C6: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_004923CC: 51                    push ecx
  loc_004923CD: 8B954CFEFFFF          mov edx, var_1B4
  loc_004923D3: 52                    push edx
  loc_004923D4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004923DA: 898594FDFFFF          mov var_26C, eax
  loc_004923E0: EB0A                  jmp 004923ECh
  loc_004923E2: C78594FDFFFF00000000  mov var_26C, 00000000h
  loc_004923EC: 8B45C4                mov eax, var_3C
  loc_004923EF: 898548FEFFFF          mov var_1B8, eax
  loc_004923F5: 8D4DD0                lea ecx, var_30
  loc_004923F8: 51                    push ecx
  loc_004923F9: 8B9540FEFFFF          mov edx, var_1C0
  loc_004923FF: 8B02                  mov eax, [edx]
  loc_00492401: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00492407: 51                    push ecx
  loc_00492408: FF5054                call [eax+00000054h]
loc_0049240B:   DBE2 fnclex
  loc_0049240D: 898560FEFFFF          mov var_1A0, eax
  loc_00492413: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_0049241A: 7D23                  jge 0049243Fh
  loc_0049241C: 6A54                  push 00000054h
  loc_0049241E: 68CC9C4100            push 00419CCCh
  loc_00492423: 8B9540FEFFFF          mov edx, var_1C0
  loc_00492429: 52                    push edx
  loc_0049242A: 8B8560FEFFFF          mov eax, var_1A0
  loc_00492430: 50                    push eax
  loc_00492431: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492437: 898590FDFFFF          mov var_270, eax
  loc_0049243D: EB0A                  jmp 00492449h
  loc_0049243F: C78590FDFFFF00000000  mov var_270, 00000000h
  loc_00492449: 8B4DD0                mov ecx, var_30
  loc_0049244C: 898D5CFEFFFF          mov var_1A4, ecx
  loc_00492452: C785C8FEFFFFF49D4100  mov var_138, 00419DF4h ; "Vl_Linha"
  loc_0049245C: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00492466: 8D55CC                lea edx, var_34
  loc_00492469: 52                    push edx
  loc_0049246A: B810000000            mov eax, 00000010h
  loc_0049246F: E81CA2F7FF            call 0040C690h ; __vbaChkstk
  loc_00492474: 8BC4                  mov eax, esp
  loc_00492476: 8B8DC0FEFFFF          mov ecx, var_140
  loc_0049247C: 8908                  mov [eax], ecx
  loc_0049247E: 8B95C4FEFFFF          mov edx, var_13C
  loc_00492484: 895004                mov [eax+00000004h], edx
  loc_00492487: 8B8DC8FEFFFF          mov ecx, var_138
  loc_0049248D: 894808                mov [eax+00000008h], ecx
  loc_00492490: 8B95CCFEFFFF          mov edx, var_134
  loc_00492496: 89500C                mov [eax+0000000Ch], edx
  loc_00492499: 8B855CFEFFFF          mov eax, var_1A4
  loc_0049249F: 8B08                  mov ecx, [eax]
  loc_004924A1: 8B955CFEFFFF          mov edx, var_1A4
  loc_004924A7: 52                    push edx
  loc_004924A8: FF5128                call [ecx+00000028h]
loc_004924AB:   DBE2 fnclex
  loc_004924AD: 898558FEFFFF          mov var_1A8, eax
  loc_004924B3: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_004924BA: 7D23                  jge 004924DFh
  loc_004924BC: 6A28                  push 00000028h
  loc_004924BE: 689C9D4100            push 00419D9Ch
  loc_004924C3: 8B855CFEFFFF          mov eax, var_1A4
  loc_004924C9: 50                    push eax
  loc_004924CA: 8B8D58FEFFFF          mov ecx, var_1A8
  loc_004924D0: 51                    push ecx
  loc_004924D1: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004924D7: 89858CFDFFFF          mov var_274, eax
  loc_004924DD: EB0A                  jmp 004924E9h
  loc_004924DF: C7858CFDFFFF00000000  mov var_274, 00000000h
  loc_004924E9: 8B55CC                mov edx, var_34
  loc_004924EC: 899514FEFFFF          mov var_1EC, edx
  loc_004924F2: C745CC00000000        mov var_34, 00000000h
  loc_004924F9: 8B8514FEFFFF          mov eax, var_1EC
  loc_004924FF: 8945B8                mov var_48, eax
  loc_00492502: C745B009000000        mov var_50, 00000009h
  loc_00492509: B810000000            mov eax, 00000010h
  loc_0049250E: E87DA1F7FF            call 0040C690h ; __vbaChkstk
  loc_00492513: 8BCC                  mov ecx, esp
  loc_00492515: 8B55B0                mov edx, var_50
  loc_00492518: 8911                  mov [ecx], edx
  loc_0049251A: 8B45B4                mov eax, var_4C
  loc_0049251D: 894104                mov [ecx+00000004h], eax
  loc_00492520: 8B55B8                mov edx, var_48
  loc_00492523: 895108                mov [ecx+00000008h], edx
  loc_00492526: 8B45BC                mov eax, var_44
  loc_00492529: 89410C                mov [ecx+0000000Ch], eax
  loc_0049252C: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00492532: 8B11                  mov edx, [ecx]
  loc_00492534: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049253A: 50                    push eax
  loc_0049253B: FF522C                call [edx+0000002Ch]
loc_0049253E:   DBE2 fnclex
  loc_00492540: 898544FEFFFF          mov var_1BC, eax
  loc_00492546: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_0049254D: 7D23                  jge 00492572h
  loc_0049254F: 6A2C                  push 0000002Ch
  loc_00492551: 6830C54100            push 0041C530h
  loc_00492556: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049255C: 51                    push ecx
  loc_0049255D: 8B9544FEFFFF          mov edx, var_1BC
  loc_00492563: 52                    push edx
  loc_00492564: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049256A: 898588FDFFFF          mov var_278, eax
  loc_00492570: EB0A                  jmp 0049257Ch
  loc_00492572: C78588FDFFFF00000000  mov var_278, 00000000h
  loc_0049257C: 8D45C4                lea eax, var_3C
  loc_0049257F: 50                    push eax
  loc_00492580: 8D4DC8                lea ecx, var_38
  loc_00492583: 51                    push ecx
  loc_00492584: 8D55D0                lea edx, var_30
  loc_00492587: 52                    push edx
  loc_00492588: 6A03                  push 00000003h
  loc_0049258A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00492590: 83C410                add esp, 00000010h
  loc_00492593: 8D4DB0                lea ecx, var_50
  loc_00492596: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049259C: C745FC1D000000        mov var_4, 0000001Dh
  loc_004925A3: 8D45C8                lea eax, var_38
  loc_004925A6: 50                    push eax
  loc_004925A7: 8B4D08                mov ecx, arg_8
  loc_004925AA: 8B513C                mov edx, [ecx+0000003Ch]
  loc_004925AD: 8B4508                mov eax, arg_8
  loc_004925B0: 8B483C                mov ecx, [eax+0000003Ch]
  loc_004925B3: 8B01                  mov eax, [ecx]
  loc_004925B5: 52                    push edx
  loc_004925B6: FF504C                call [eax+0000004Ch]
loc_004925B9:   DBE2 fnclex
  loc_004925BB: 898554FEFFFF          mov var_1AC, eax
  loc_004925C1: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_004925C8: 7D23                  jge 004925EDh
  loc_004925CA: 6A4C                  push 0000004Ch
  loc_004925CC: 68F0C34100            push 0041C3F0h
  loc_004925D1: 8B4D08                mov ecx, arg_8
  loc_004925D4: 8B513C                mov edx, [ecx+0000003Ch]
  loc_004925D7: 52                    push edx
  loc_004925D8: 8B8554FEFFFF          mov eax, var_1AC
  loc_004925DE: 50                    push eax
  loc_004925DF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004925E5: 898584FDFFFF          mov var_27C, eax
  loc_004925EB: EB0A                  jmp 004925F7h
  loc_004925ED: C78584FDFFFF00000000  mov var_27C, 00000000h
  loc_004925F7: 8B4DC8                mov ecx, var_38
  loc_004925FA: 898D50FEFFFF          mov var_1B0, ecx
  loc_00492600: C785B8FEFFFF0C9E4100  mov var_148, 00419E0Ch ; "Vl_Bingo"
  loc_0049260A: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00492614: 8D55C4                lea edx, var_3C
  loc_00492617: 52                    push edx
  loc_00492618: B810000000            mov eax, 00000010h
  loc_0049261D: E86EA0F7FF            call 0040C690h ; __vbaChkstk
  loc_00492622: 8BC4                  mov eax, esp
  loc_00492624: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0049262A: 8908                  mov [eax], ecx
  loc_0049262C: 8B95B4FEFFFF          mov edx, var_14C
  loc_00492632: 895004                mov [eax+00000004h], edx
  loc_00492635: 8B8DB8FEFFFF          mov ecx, var_148
  loc_0049263B: 894808                mov [eax+00000008h], ecx
  loc_0049263E: 8B95BCFEFFFF          mov edx, var_144
  loc_00492644: 89500C                mov [eax+0000000Ch], edx
  loc_00492647: 8B8550FEFFFF          mov eax, var_1B0
  loc_0049264D: 8B08                  mov ecx, [eax]
  loc_0049264F: 8B9550FEFFFF          mov edx, var_1B0
  loc_00492655: 52                    push edx
  loc_00492656: FF5130                call [ecx+00000030h]
loc_00492659:   DBE2 fnclex
  loc_0049265B: 89854CFEFFFF          mov var_1B4, eax
  loc_00492661: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00492668: 7D23                  jge 0049268Dh
  loc_0049266A: 6A30                  push 00000030h
  loc_0049266C: 6820C54100            push 0041C520h
  loc_00492671: 8B8550FEFFFF          mov eax, var_1B0
  loc_00492677: 50                    push eax
  loc_00492678: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_0049267E: 51                    push ecx
  loc_0049267F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492685: 898580FDFFFF          mov var_280, eax
  loc_0049268B: EB0A                  jmp 00492697h
  loc_0049268D: C78580FDFFFF00000000  mov var_280, 00000000h
  loc_00492697: 8B55C4                mov edx, var_3C
  loc_0049269A: 899548FEFFFF          mov var_1B8, edx
  loc_004926A0: 8D45D0                lea eax, var_30
  loc_004926A3: 50                    push eax
  loc_004926A4: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_004926AA: 8B11                  mov edx, [ecx]
  loc_004926AC: 8B8540FEFFFF          mov eax, var_1C0
  loc_004926B2: 50                    push eax
  loc_004926B3: FF5254                call [edx+00000054h]
loc_004926B6:   DBE2 fnclex
  loc_004926B8: 898560FEFFFF          mov var_1A0, eax
  loc_004926BE: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_004926C5: 7D23                  jge 004926EAh
  loc_004926C7: 6A54                  push 00000054h
  loc_004926C9: 68CC9C4100            push 00419CCCh
  loc_004926CE: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_004926D4: 51                    push ecx
  loc_004926D5: 8B9560FEFFFF          mov edx, var_1A0
  loc_004926DB: 52                    push edx
  loc_004926DC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004926E2: 89857CFDFFFF          mov var_284, eax
  loc_004926E8: EB0A                  jmp 004926F4h
  loc_004926EA: C7857CFDFFFF00000000  mov var_284, 00000000h
  loc_004926F4: 8B45D0                mov eax, var_30
  loc_004926F7: 89855CFEFFFF          mov var_1A4, eax
  loc_004926FD: C785C8FEFFFF0C9E4100  mov var_138, 00419E0Ch ; "Vl_Bingo"
  loc_00492707: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00492711: 8D4DCC                lea ecx, var_34
  loc_00492714: 51                    push ecx
  loc_00492715: B810000000            mov eax, 00000010h
  loc_0049271A: E8719FF7FF            call 0040C690h ; __vbaChkstk
  loc_0049271F: 8BD4                  mov edx, esp
  loc_00492721: 8B85C0FEFFFF          mov eax, var_140
  loc_00492727: 8902                  mov [edx], eax
  loc_00492729: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_0049272F: 894A04                mov [edx+00000004h], ecx
  loc_00492732: 8B85C8FEFFFF          mov eax, var_138
  loc_00492738: 894208                mov [edx+00000008h], eax
  loc_0049273B: 8B8DCCFEFFFF          mov ecx, var_134
  loc_00492741: 894A0C                mov [edx+0000000Ch], ecx
  loc_00492744: 8B955CFEFFFF          mov edx, var_1A4
  loc_0049274A: 8B02                  mov eax, [edx]
  loc_0049274C: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00492752: 51                    push ecx
  loc_00492753: FF5028                call [eax+00000028h]
loc_00492756:   DBE2 fnclex
  loc_00492758: 898558FEFFFF          mov var_1A8, eax
  loc_0049275E: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00492765: 7D23                  jge 0049278Ah
  loc_00492767: 6A28                  push 00000028h
  loc_00492769: 689C9D4100            push 00419D9Ch
  loc_0049276E: 8B955CFEFFFF          mov edx, var_1A4
  loc_00492774: 52                    push edx
  loc_00492775: 8B8558FEFFFF          mov eax, var_1A8
  loc_0049277B: 50                    push eax
  loc_0049277C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492782: 898578FDFFFF          mov var_288, eax
  loc_00492788: EB0A                  jmp 00492794h
  loc_0049278A: C78578FDFFFF00000000  mov var_288, 00000000h
  loc_00492794: 8B4DCC                mov ecx, var_34
  loc_00492797: 898D10FEFFFF          mov var_1F0, ecx
  loc_0049279D: C745CC00000000        mov var_34, 00000000h
  loc_004927A4: 8B9510FEFFFF          mov edx, var_1F0
  loc_004927AA: 8955B8                mov var_48, edx
  loc_004927AD: C745B009000000        mov var_50, 00000009h
  loc_004927B4: B810000000            mov eax, 00000010h
  loc_004927B9: E8D29EF7FF            call 0040C690h ; __vbaChkstk
  loc_004927BE: 8BC4                  mov eax, esp
  loc_004927C0: 8B4DB0                mov ecx, var_50
  loc_004927C3: 8908                  mov [eax], ecx
  loc_004927C5: 8B55B4                mov edx, var_4C
  loc_004927C8: 895004                mov [eax+00000004h], edx
  loc_004927CB: 8B4DB8                mov ecx, var_48
  loc_004927CE: 894808                mov [eax+00000008h], ecx
  loc_004927D1: 8B55BC                mov edx, var_44
  loc_004927D4: 89500C                mov [eax+0000000Ch], edx
  loc_004927D7: 8B8548FEFFFF          mov eax, var_1B8
  loc_004927DD: 8B08                  mov ecx, [eax]
  loc_004927DF: 8B9548FEFFFF          mov edx, var_1B8
  loc_004927E5: 52                    push edx
  loc_004927E6: FF512C                call [ecx+0000002Ch]
loc_004927E9:   DBE2 fnclex
  loc_004927EB: 898544FEFFFF          mov var_1BC, eax
  loc_004927F1: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_004927F8: 7D23                  jge 0049281Dh
  loc_004927FA: 6A2C                  push 0000002Ch
  loc_004927FC: 6830C54100            push 0041C530h
  loc_00492801: 8B8548FEFFFF          mov eax, var_1B8
  loc_00492807: 50                    push eax
  loc_00492808: 8B8D44FEFFFF          mov ecx, var_1BC
  loc_0049280E: 51                    push ecx
  loc_0049280F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492815: 898574FDFFFF          mov var_28C, eax
  loc_0049281B: EB0A                  jmp 00492827h
  loc_0049281D: C78574FDFFFF00000000  mov var_28C, 00000000h
  loc_00492827: 8D55C4                lea edx, var_3C
  loc_0049282A: 52                    push edx
  loc_0049282B: 8D45C8                lea eax, var_38
  loc_0049282E: 50                    push eax
  loc_0049282F: 8D4DD0                lea ecx, var_30
  loc_00492832: 51                    push ecx
  loc_00492833: 6A03                  push 00000003h
  loc_00492835: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049283B: 83C410                add esp, 00000010h
  loc_0049283E: 8D4DB0                lea ecx, var_50
  loc_00492841: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00492847: C745FC1F000000        mov var_4, 0000001Fh
  loc_0049284E: 8D55C8                lea edx, var_38
  loc_00492851: 52                    push edx
  loc_00492852: 8B4508                mov eax, arg_8
  loc_00492855: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00492858: 8B5508                mov edx, arg_8
  loc_0049285B: 8B423C                mov eax, [edx+0000003Ch]
  loc_0049285E: 8B10                  mov edx, [eax]
  loc_00492860: 51                    push ecx
  loc_00492861: FF524C                call [edx+0000004Ch]
loc_00492864:   DBE2 fnclex
  loc_00492866: 898554FEFFFF          mov var_1AC, eax
  loc_0049286C: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00492873: 7D23                  jge 00492898h
  loc_00492875: 6A4C                  push 0000004Ch
  loc_00492877: 68F0C34100            push 0041C3F0h
  loc_0049287C: 8B4508                mov eax, arg_8
  loc_0049287F: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00492882: 51                    push ecx
  loc_00492883: 8B9554FEFFFF          mov edx, var_1AC
  loc_00492889: 52                    push edx
  loc_0049288A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492890: 898570FDFFFF          mov var_290, eax
  loc_00492896: EB0A                  jmp 004928A2h
  loc_00492898: C78570FDFFFF00000000  mov var_290, 00000000h
  loc_004928A2: 8B45C8                mov eax, var_38
  loc_004928A5: 898550FEFFFF          mov var_1B0, eax
  loc_004928AB: C785B8FEFFFF649E4100  mov var_148, 00419E64h ; "Qt_BolaMaxima"
  loc_004928B5: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_004928BF: 8D4DC4                lea ecx, var_3C
  loc_004928C2: 51                    push ecx
  loc_004928C3: B810000000            mov eax, 00000010h
  loc_004928C8: E8C39DF7FF            call 0040C690h ; __vbaChkstk
  loc_004928CD: 8BD4                  mov edx, esp
  loc_004928CF: 8B85B0FEFFFF          mov eax, var_150
  loc_004928D5: 8902                  mov [edx], eax
  loc_004928D7: 8B8DB4FEFFFF          mov ecx, var_14C
  loc_004928DD: 894A04                mov [edx+00000004h], ecx
  loc_004928E0: 8B85B8FEFFFF          mov eax, var_148
  loc_004928E6: 894208                mov [edx+00000008h], eax
  loc_004928E9: 8B8DBCFEFFFF          mov ecx, var_144
  loc_004928EF: 894A0C                mov [edx+0000000Ch], ecx
  loc_004928F2: 8B9550FEFFFF          mov edx, var_1B0
  loc_004928F8: 8B02                  mov eax, [edx]
  loc_004928FA: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_00492900: 51                    push ecx
  loc_00492901: FF5030                call [eax+00000030h]
loc_00492904:   DBE2 fnclex
  loc_00492906: 89854CFEFFFF          mov var_1B4, eax
  loc_0049290C: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00492913: 7D23                  jge 00492938h
  loc_00492915: 6A30                  push 00000030h
  loc_00492917: 6820C54100            push 0041C520h
  loc_0049291C: 8B9550FEFFFF          mov edx, var_1B0
  loc_00492922: 52                    push edx
  loc_00492923: 8B854CFEFFFF          mov eax, var_1B4
  loc_00492929: 50                    push eax
  loc_0049292A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492930: 89856CFDFFFF          mov var_294, eax
  loc_00492936: EB0A                  jmp 00492942h
  loc_00492938: C7856CFDFFFF00000000  mov var_294, 00000000h
  loc_00492942: 8B4DC4                mov ecx, var_3C
  loc_00492945: 898D48FEFFFF          mov var_1B8, ecx
  loc_0049294B: 8D55D0                lea edx, var_30
  loc_0049294E: 52                    push edx
  loc_0049294F: 8B8540FEFFFF          mov eax, var_1C0
  loc_00492955: 8B08                  mov ecx, [eax]
  loc_00492957: 8B9540FEFFFF          mov edx, var_1C0
  loc_0049295D: 52                    push edx
  loc_0049295E: FF5154                call [ecx+00000054h]
loc_00492961:   DBE2 fnclex
  loc_00492963: 898560FEFFFF          mov var_1A0, eax
  loc_00492969: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00492970: 7D23                  jge 00492995h
  loc_00492972: 6A54                  push 00000054h
  loc_00492974: 68CC9C4100            push 00419CCCh
  loc_00492979: 8B8540FEFFFF          mov eax, var_1C0
  loc_0049297F: 50                    push eax
  loc_00492980: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00492986: 51                    push ecx
  loc_00492987: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049298D: 898568FDFFFF          mov var_298, eax
  loc_00492993: EB0A                  jmp 0049299Fh
  loc_00492995: C78568FDFFFF00000000  mov var_298, 00000000h
  loc_0049299F: 8B55D0                mov edx, var_30
  loc_004929A2: 89955CFEFFFF          mov var_1A4, edx
  loc_004929A8: C785C8FEFFFF649E4100  mov var_138, 00419E64h ; "Qt_BolaMaxima"
  loc_004929B2: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_004929BC: 8D45CC                lea eax, var_34
  loc_004929BF: 50                    push eax
  loc_004929C0: B810000000            mov eax, 00000010h
  loc_004929C5: E8C69CF7FF            call 0040C690h ; __vbaChkstk
  loc_004929CA: 8BCC                  mov ecx, esp
  loc_004929CC: 8B95C0FEFFFF          mov edx, var_140
  loc_004929D2: 8911                  mov [ecx], edx
  loc_004929D4: 8B85C4FEFFFF          mov eax, var_13C
  loc_004929DA: 894104                mov [ecx+00000004h], eax
  loc_004929DD: 8B95C8FEFFFF          mov edx, var_138
  loc_004929E3: 895108                mov [ecx+00000008h], edx
  loc_004929E6: 8B85CCFEFFFF          mov eax, var_134
  loc_004929EC: 89410C                mov [ecx+0000000Ch], eax
  loc_004929EF: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_004929F5: 8B11                  mov edx, [ecx]
  loc_004929F7: 8B855CFEFFFF          mov eax, var_1A4
  loc_004929FD: 50                    push eax
  loc_004929FE: FF5228                call [edx+00000028h]
loc_00492A01:   DBE2 fnclex
  loc_00492A03: 898558FEFFFF          mov var_1A8, eax
  loc_00492A09: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00492A10: 7D23                  jge 00492A35h
  loc_00492A12: 6A28                  push 00000028h
  loc_00492A14: 689C9D4100            push 00419D9Ch
  loc_00492A19: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00492A1F: 51                    push ecx
  loc_00492A20: 8B9558FEFFFF          mov edx, var_1A8
  loc_00492A26: 52                    push edx
  loc_00492A27: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492A2D: 898564FDFFFF          mov var_29C, eax
  loc_00492A33: EB0A                  jmp 00492A3Fh
  loc_00492A35: C78564FDFFFF00000000  mov var_29C, 00000000h
  loc_00492A3F: 8B45CC                mov eax, var_34
  loc_00492A42: 89850CFEFFFF          mov var_1F4, eax
  loc_00492A48: C745CC00000000        mov var_34, 00000000h
  loc_00492A4F: 8B8D0CFEFFFF          mov ecx, var_1F4
  loc_00492A55: 894DB8                mov var_48, ecx
  loc_00492A58: C745B009000000        mov var_50, 00000009h
  loc_00492A5F: B810000000            mov eax, 00000010h
  loc_00492A64: E8279CF7FF            call 0040C690h ; __vbaChkstk
  loc_00492A69: 8BD4                  mov edx, esp
  loc_00492A6B: 8B45B0                mov eax, var_50
  loc_00492A6E: 8902                  mov [edx], eax
  loc_00492A70: 8B4DB4                mov ecx, var_4C
  loc_00492A73: 894A04                mov [edx+00000004h], ecx
  loc_00492A76: 8B45B8                mov eax, var_48
  loc_00492A79: 894208                mov [edx+00000008h], eax
  loc_00492A7C: 8B4DBC                mov ecx, var_44
  loc_00492A7F: 894A0C                mov [edx+0000000Ch], ecx
  loc_00492A82: 8B9548FEFFFF          mov edx, var_1B8
  loc_00492A88: 8B02                  mov eax, [edx]
  loc_00492A8A: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00492A90: 51                    push ecx
  loc_00492A91: FF502C                call [eax+0000002Ch]
loc_00492A94:   DBE2 fnclex
  loc_00492A96: 898544FEFFFF          mov var_1BC, eax
  loc_00492A9C: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_00492AA3: 7D23                  jge 00492AC8h
  loc_00492AA5: 6A2C                  push 0000002Ch
  loc_00492AA7: 6830C54100            push 0041C530h
  loc_00492AAC: 8B9548FEFFFF          mov edx, var_1B8
  loc_00492AB2: 52                    push edx
  loc_00492AB3: 8B8544FEFFFF          mov eax, var_1BC
  loc_00492AB9: 50                    push eax
  loc_00492ABA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492AC0: 898560FDFFFF          mov var_2A0, eax
  loc_00492AC6: EB0A                  jmp 00492AD2h
  loc_00492AC8: C78560FDFFFF00000000  mov var_2A0, 00000000h
  loc_00492AD2: 8D4DC4                lea ecx, var_3C
  loc_00492AD5: 51                    push ecx
  loc_00492AD6: 8D55C8                lea edx, var_38
  loc_00492AD9: 52                    push edx
  loc_00492ADA: 8D45D0                lea eax, var_30
  loc_00492ADD: 50                    push eax
  loc_00492ADE: 6A03                  push 00000003h
  loc_00492AE0: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00492AE6: 83C410                add esp, 00000010h
  loc_00492AE9: 8D4DB0                lea ecx, var_50
  loc_00492AEC: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00492AF2: C745FC21000000        mov var_4, 00000021h
  loc_00492AF9: 8D4DC8                lea ecx, var_38
  loc_00492AFC: 51                    push ecx
  loc_00492AFD: 8B5508                mov edx, arg_8
  loc_00492B00: 8B423C                mov eax, [edx+0000003Ch]
  loc_00492B03: 8B4D08                mov ecx, arg_8
  loc_00492B06: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00492B09: 8B0A                  mov ecx, [edx]
  loc_00492B0B: 50                    push eax
  loc_00492B0C: FF514C                call [ecx+0000004Ch]
loc_00492B0F:   DBE2 fnclex
  loc_00492B11: 898554FEFFFF          mov var_1AC, eax
  loc_00492B17: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00492B1E: 7D23                  jge 00492B43h
  loc_00492B20: 6A4C                  push 0000004Ch
  loc_00492B22: 68F0C34100            push 0041C3F0h
  loc_00492B27: 8B5508                mov edx, arg_8
  loc_00492B2A: 8B423C                mov eax, [edx+0000003Ch]
  loc_00492B2D: 50                    push eax
  loc_00492B2E: 8B8D54FEFFFF          mov ecx, var_1AC
  loc_00492B34: 51                    push ecx
  loc_00492B35: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492B3B: 89855CFDFFFF          mov var_2A4, eax
  loc_00492B41: EB0A                  jmp 00492B4Dh
  loc_00492B43: C7855CFDFFFF00000000  mov var_2A4, 00000000h
  loc_00492B4D: 8B55C8                mov edx, var_38
  loc_00492B50: 899550FEFFFF          mov var_1B0, edx
  loc_00492B56: C785B8FEFFFFB49E4100  mov var_148, 00419EB4h ; "TipoSerie"
  loc_00492B60: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00492B6A: 8D45C4                lea eax, var_3C
  loc_00492B6D: 50                    push eax
  loc_00492B6E: B810000000            mov eax, 00000010h
  loc_00492B73: E8189BF7FF            call 0040C690h ; __vbaChkstk
  loc_00492B78: 8BCC                  mov ecx, esp
  loc_00492B7A: 8B95B0FEFFFF          mov edx, var_150
  loc_00492B80: 8911                  mov [ecx], edx
  loc_00492B82: 8B85B4FEFFFF          mov eax, var_14C
  loc_00492B88: 894104                mov [ecx+00000004h], eax
  loc_00492B8B: 8B95B8FEFFFF          mov edx, var_148
  loc_00492B91: 895108                mov [ecx+00000008h], edx
  loc_00492B94: 8B85BCFEFFFF          mov eax, var_144
  loc_00492B9A: 89410C                mov [ecx+0000000Ch], eax
  loc_00492B9D: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_00492BA3: 8B11                  mov edx, [ecx]
  loc_00492BA5: 8B8550FEFFFF          mov eax, var_1B0
  loc_00492BAB: 50                    push eax
  loc_00492BAC: FF5230                call [edx+00000030h]
loc_00492BAF:   DBE2 fnclex
  loc_00492BB1: 89854CFEFFFF          mov var_1B4, eax
  loc_00492BB7: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00492BBE: 7D23                  jge 00492BE3h
  loc_00492BC0: 6A30                  push 00000030h
  loc_00492BC2: 6820C54100            push 0041C520h
  loc_00492BC7: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_00492BCD: 51                    push ecx
  loc_00492BCE: 8B954CFEFFFF          mov edx, var_1B4
  loc_00492BD4: 52                    push edx
  loc_00492BD5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492BDB: 898558FDFFFF          mov var_2A8, eax
  loc_00492BE1: EB0A                  jmp 00492BEDh
  loc_00492BE3: C78558FDFFFF00000000  mov var_2A8, 00000000h
  loc_00492BED: 8B45C4                mov eax, var_3C
  loc_00492BF0: 898548FEFFFF          mov var_1B8, eax
  loc_00492BF6: 8D4DD0                lea ecx, var_30
  loc_00492BF9: 51                    push ecx
  loc_00492BFA: 8B9540FEFFFF          mov edx, var_1C0
  loc_00492C00: 8B02                  mov eax, [edx]
  loc_00492C02: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00492C08: 51                    push ecx
  loc_00492C09: FF5054                call [eax+00000054h]
loc_00492C0C:   DBE2 fnclex
  loc_00492C0E: 898560FEFFFF          mov var_1A0, eax
  loc_00492C14: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00492C1B: 7D23                  jge 00492C40h
  loc_00492C1D: 6A54                  push 00000054h
  loc_00492C1F: 68CC9C4100            push 00419CCCh
  loc_00492C24: 8B9540FEFFFF          mov edx, var_1C0
  loc_00492C2A: 52                    push edx
  loc_00492C2B: 8B8560FEFFFF          mov eax, var_1A0
  loc_00492C31: 50                    push eax
  loc_00492C32: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492C38: 898554FDFFFF          mov var_2AC, eax
  loc_00492C3E: EB0A                  jmp 00492C4Ah
  loc_00492C40: C78554FDFFFF00000000  mov var_2AC, 00000000h
  loc_00492C4A: 8B4DD0                mov ecx, var_30
  loc_00492C4D: 898D5CFEFFFF          mov var_1A4, ecx
  loc_00492C53: C785C8FEFFFFB49E4100  mov var_138, 00419EB4h ; "TipoSerie"
  loc_00492C5D: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00492C67: 8D55CC                lea edx, var_34
  loc_00492C6A: 52                    push edx
  loc_00492C6B: B810000000            mov eax, 00000010h
  loc_00492C70: E81B9AF7FF            call 0040C690h ; __vbaChkstk
  loc_00492C75: 8BC4                  mov eax, esp
  loc_00492C77: 8B8DC0FEFFFF          mov ecx, var_140
  loc_00492C7D: 8908                  mov [eax], ecx
  loc_00492C7F: 8B95C4FEFFFF          mov edx, var_13C
  loc_00492C85: 895004                mov [eax+00000004h], edx
  loc_00492C88: 8B8DC8FEFFFF          mov ecx, var_138
  loc_00492C8E: 894808                mov [eax+00000008h], ecx
  loc_00492C91: 8B95CCFEFFFF          mov edx, var_134
  loc_00492C97: 89500C                mov [eax+0000000Ch], edx
  loc_00492C9A: 8B855CFEFFFF          mov eax, var_1A4
  loc_00492CA0: 8B08                  mov ecx, [eax]
  loc_00492CA2: 8B955CFEFFFF          mov edx, var_1A4
  loc_00492CA8: 52                    push edx
  loc_00492CA9: FF5128                call [ecx+00000028h]
loc_00492CAC:   DBE2 fnclex
  loc_00492CAE: 898558FEFFFF          mov var_1A8, eax
  loc_00492CB4: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00492CBB: 7D23                  jge 00492CE0h
  loc_00492CBD: 6A28                  push 00000028h
  loc_00492CBF: 689C9D4100            push 00419D9Ch
  loc_00492CC4: 8B855CFEFFFF          mov eax, var_1A4
  loc_00492CCA: 50                    push eax
  loc_00492CCB: 8B8D58FEFFFF          mov ecx, var_1A8
  loc_00492CD1: 51                    push ecx
  loc_00492CD2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492CD8: 898550FDFFFF          mov var_2B0, eax
  loc_00492CDE: EB0A                  jmp 00492CEAh
  loc_00492CE0: C78550FDFFFF00000000  mov var_2B0, 00000000h
  loc_00492CEA: 8B55CC                mov edx, var_34
  loc_00492CED: 899508FEFFFF          mov var_1F8, edx
  loc_00492CF3: C745CC00000000        mov var_34, 00000000h
  loc_00492CFA: 8B8508FEFFFF          mov eax, var_1F8
  loc_00492D00: 8945B8                mov var_48, eax
  loc_00492D03: C745B009000000        mov var_50, 00000009h
  loc_00492D0A: B810000000            mov eax, 00000010h
  loc_00492D0F: E87C99F7FF            call 0040C690h ; __vbaChkstk
  loc_00492D14: 8BCC                  mov ecx, esp
  loc_00492D16: 8B55B0                mov edx, var_50
  loc_00492D19: 8911                  mov [ecx], edx
  loc_00492D1B: 8B45B4                mov eax, var_4C
  loc_00492D1E: 894104                mov [ecx+00000004h], eax
  loc_00492D21: 8B55B8                mov edx, var_48
  loc_00492D24: 895108                mov [ecx+00000008h], edx
  loc_00492D27: 8B45BC                mov eax, var_44
  loc_00492D2A: 89410C                mov [ecx+0000000Ch], eax
  loc_00492D2D: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00492D33: 8B11                  mov edx, [ecx]
  loc_00492D35: 8B8548FEFFFF          mov eax, var_1B8
  loc_00492D3B: 50                    push eax
  loc_00492D3C: FF522C                call [edx+0000002Ch]
loc_00492D3F:   DBE2 fnclex
  loc_00492D41: 898544FEFFFF          mov var_1BC, eax
  loc_00492D47: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_00492D4E: 7D23                  jge 00492D73h
  loc_00492D50: 6A2C                  push 0000002Ch
  loc_00492D52: 6830C54100            push 0041C530h
  loc_00492D57: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00492D5D: 51                    push ecx
  loc_00492D5E: 8B9544FEFFFF          mov edx, var_1BC
  loc_00492D64: 52                    push edx
  loc_00492D65: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492D6B: 89854CFDFFFF          mov var_2B4, eax
  loc_00492D71: EB0A                  jmp 00492D7Dh
  loc_00492D73: C7854CFDFFFF00000000  mov var_2B4, 00000000h
  loc_00492D7D: 8D45C4                lea eax, var_3C
  loc_00492D80: 50                    push eax
  loc_00492D81: 8D4DC8                lea ecx, var_38
  loc_00492D84: 51                    push ecx
  loc_00492D85: 8D55D0                lea edx, var_30
  loc_00492D88: 52                    push edx
  loc_00492D89: 6A03                  push 00000003h
  loc_00492D8B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00492D91: 83C410                add esp, 00000010h
  loc_00492D94: 8D4DB0                lea ecx, var_50
  loc_00492D97: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00492D9D: C745FC23000000        mov var_4, 00000023h
  loc_00492DA4: 8D45C8                lea eax, var_38
  loc_00492DA7: 50                    push eax
  loc_00492DA8: 8B4D08                mov ecx, arg_8
  loc_00492DAB: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00492DAE: 8B4508                mov eax, arg_8
  loc_00492DB1: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00492DB4: 8B01                  mov eax, [ecx]
  loc_00492DB6: 52                    push edx
  loc_00492DB7: FF504C                call [eax+0000004Ch]
loc_00492DBA:   DBE2 fnclex
  loc_00492DBC: 898554FEFFFF          mov var_1AC, eax
  loc_00492DC2: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00492DC9: 7D23                  jge 00492DEEh
  loc_00492DCB: 6A4C                  push 0000004Ch
  loc_00492DCD: 68F0C34100            push 0041C3F0h
  loc_00492DD2: 8B4D08                mov ecx, arg_8
  loc_00492DD5: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00492DD8: 52                    push edx
  loc_00492DD9: 8B8554FEFFFF          mov eax, var_1AC
  loc_00492DDF: 50                    push eax
  loc_00492DE0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492DE6: 898548FDFFFF          mov var_2B8, eax
  loc_00492DEC: EB0A                  jmp 00492DF8h
  loc_00492DEE: C78548FDFFFF00000000  mov var_2B8, 00000000h
  loc_00492DF8: 8B4DC8                mov ecx, var_38
  loc_00492DFB: 898D50FEFFFF          mov var_1B0, ecx
  loc_00492E01: C785B8FEFFFF909E4100  mov var_148, 00419E90h ; "Qt_CartJogador"
  loc_00492E0B: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00492E15: 8D55C4                lea edx, var_3C
  loc_00492E18: 52                    push edx
  loc_00492E19: B810000000            mov eax, 00000010h
  loc_00492E1E: E86D98F7FF            call 0040C690h ; __vbaChkstk
  loc_00492E23: 8BC4                  mov eax, esp
  loc_00492E25: 8B8DB0FEFFFF          mov ecx, var_150
  loc_00492E2B: 8908                  mov [eax], ecx
  loc_00492E2D: 8B95B4FEFFFF          mov edx, var_14C
  loc_00492E33: 895004                mov [eax+00000004h], edx
  loc_00492E36: 8B8DB8FEFFFF          mov ecx, var_148
  loc_00492E3C: 894808                mov [eax+00000008h], ecx
  loc_00492E3F: 8B95BCFEFFFF          mov edx, var_144
  loc_00492E45: 89500C                mov [eax+0000000Ch], edx
  loc_00492E48: 8B8550FEFFFF          mov eax, var_1B0
  loc_00492E4E: 8B08                  mov ecx, [eax]
  loc_00492E50: 8B9550FEFFFF          mov edx, var_1B0
  loc_00492E56: 52                    push edx
  loc_00492E57: FF5130                call [ecx+00000030h]
loc_00492E5A:   DBE2 fnclex
  loc_00492E5C: 89854CFEFFFF          mov var_1B4, eax
  loc_00492E62: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00492E69: 7D23                  jge 00492E8Eh
  loc_00492E6B: 6A30                  push 00000030h
  loc_00492E6D: 6820C54100            push 0041C520h
  loc_00492E72: 8B8550FEFFFF          mov eax, var_1B0
  loc_00492E78: 50                    push eax
  loc_00492E79: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_00492E7F: 51                    push ecx
  loc_00492E80: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492E86: 898544FDFFFF          mov var_2BC, eax
  loc_00492E8C: EB0A                  jmp 00492E98h
  loc_00492E8E: C78544FDFFFF00000000  mov var_2BC, 00000000h
  loc_00492E98: 8B55C4                mov edx, var_3C
  loc_00492E9B: 899548FEFFFF          mov var_1B8, edx
  loc_00492EA1: 8D45D0                lea eax, var_30
  loc_00492EA4: 50                    push eax
  loc_00492EA5: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00492EAB: 8B11                  mov edx, [ecx]
  loc_00492EAD: 8B8540FEFFFF          mov eax, var_1C0
  loc_00492EB3: 50                    push eax
  loc_00492EB4: FF5254                call [edx+00000054h]
loc_00492EB7:   DBE2 fnclex
  loc_00492EB9: 898560FEFFFF          mov var_1A0, eax
  loc_00492EBF: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00492EC6: 7D23                  jge 00492EEBh
  loc_00492EC8: 6A54                  push 00000054h
  loc_00492ECA: 68CC9C4100            push 00419CCCh
  loc_00492ECF: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00492ED5: 51                    push ecx
  loc_00492ED6: 8B9560FEFFFF          mov edx, var_1A0
  loc_00492EDC: 52                    push edx
  loc_00492EDD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492EE3: 898540FDFFFF          mov var_2C0, eax
  loc_00492EE9: EB0A                  jmp 00492EF5h
  loc_00492EEB: C78540FDFFFF00000000  mov var_2C0, 00000000h
  loc_00492EF5: 8B45D0                mov eax, var_30
  loc_00492EF8: 89855CFEFFFF          mov var_1A4, eax
  loc_00492EFE: C785C8FEFFFF909E4100  mov var_138, 00419E90h ; "Qt_CartJogador"
  loc_00492F08: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00492F12: 8D4DCC                lea ecx, var_34
  loc_00492F15: 51                    push ecx
  loc_00492F16: B810000000            mov eax, 00000010h
  loc_00492F1B: E87097F7FF            call 0040C690h ; __vbaChkstk
  loc_00492F20: 8BD4                  mov edx, esp
  loc_00492F22: 8B85C0FEFFFF          mov eax, var_140
  loc_00492F28: 8902                  mov [edx], eax
  loc_00492F2A: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_00492F30: 894A04                mov [edx+00000004h], ecx
  loc_00492F33: 8B85C8FEFFFF          mov eax, var_138
  loc_00492F39: 894208                mov [edx+00000008h], eax
  loc_00492F3C: 8B8DCCFEFFFF          mov ecx, var_134
  loc_00492F42: 894A0C                mov [edx+0000000Ch], ecx
  loc_00492F45: 8B955CFEFFFF          mov edx, var_1A4
  loc_00492F4B: 8B02                  mov eax, [edx]
  loc_00492F4D: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00492F53: 51                    push ecx
  loc_00492F54: FF5028                call [eax+00000028h]
loc_00492F57:   DBE2 fnclex
  loc_00492F59: 898558FEFFFF          mov var_1A8, eax
  loc_00492F5F: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00492F66: 7D23                  jge 00492F8Bh
  loc_00492F68: 6A28                  push 00000028h
  loc_00492F6A: 689C9D4100            push 00419D9Ch
  loc_00492F6F: 8B955CFEFFFF          mov edx, var_1A4
  loc_00492F75: 52                    push edx
  loc_00492F76: 8B8558FEFFFF          mov eax, var_1A8
  loc_00492F7C: 50                    push eax
  loc_00492F7D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00492F83: 89853CFDFFFF          mov var_2C4, eax
  loc_00492F89: EB0A                  jmp 00492F95h
  loc_00492F8B: C7853CFDFFFF00000000  mov var_2C4, 00000000h
  loc_00492F95: 8B4DCC                mov ecx, var_34
  loc_00492F98: 898D04FEFFFF          mov var_1FC, ecx
  loc_00492F9E: C745CC00000000        mov var_34, 00000000h
  loc_00492FA5: 8B9504FEFFFF          mov edx, var_1FC
  loc_00492FAB: 8955B8                mov var_48, edx
  loc_00492FAE: C745B009000000        mov var_50, 00000009h
  loc_00492FB5: B810000000            mov eax, 00000010h
  loc_00492FBA: E8D196F7FF            call 0040C690h ; __vbaChkstk
  loc_00492FBF: 8BC4                  mov eax, esp
  loc_00492FC1: 8B4DB0                mov ecx, var_50
  loc_00492FC4: 8908                  mov [eax], ecx
  loc_00492FC6: 8B55B4                mov edx, var_4C
  loc_00492FC9: 895004                mov [eax+00000004h], edx
  loc_00492FCC: 8B4DB8                mov ecx, var_48
  loc_00492FCF: 894808                mov [eax+00000008h], ecx
  loc_00492FD2: 8B55BC                mov edx, var_44
  loc_00492FD5: 89500C                mov [eax+0000000Ch], edx
  loc_00492FD8: 8B8548FEFFFF          mov eax, var_1B8
  loc_00492FDE: 8B08                  mov ecx, [eax]
  loc_00492FE0: 8B9548FEFFFF          mov edx, var_1B8
  loc_00492FE6: 52                    push edx
  loc_00492FE7: FF512C                call [ecx+0000002Ch]
loc_00492FEA:   DBE2 fnclex
  loc_00492FEC: 898544FEFFFF          mov var_1BC, eax
  loc_00492FF2: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_00492FF9: 7D23                  jge 0049301Eh
  loc_00492FFB: 6A2C                  push 0000002Ch
  loc_00492FFD: 6830C54100            push 0041C530h
  loc_00493002: 8B8548FEFFFF          mov eax, var_1B8
  loc_00493008: 50                    push eax
  loc_00493009: 8B8D44FEFFFF          mov ecx, var_1BC
  loc_0049300F: 51                    push ecx
  loc_00493010: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493016: 898538FDFFFF          mov var_2C8, eax
  loc_0049301C: EB0A                  jmp 00493028h
  loc_0049301E: C78538FDFFFF00000000  mov var_2C8, 00000000h
  loc_00493028: 8D55C4                lea edx, var_3C
  loc_0049302B: 52                    push edx
  loc_0049302C: 8D45C8                lea eax, var_38
  loc_0049302F: 50                    push eax
  loc_00493030: 8D4DD0                lea ecx, var_30
  loc_00493033: 51                    push ecx
  loc_00493034: 6A03                  push 00000003h
  loc_00493036: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049303C: 83C410                add esp, 00000010h
  loc_0049303F: 8D4DB0                lea ecx, var_50
  loc_00493042: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00493048: C745FC25000000        mov var_4, 00000025h
  loc_0049304F: 8D55C8                lea edx, var_38
  loc_00493052: 52                    push edx
  loc_00493053: 8B4508                mov eax, arg_8
  loc_00493056: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00493059: 8B5508                mov edx, arg_8
  loc_0049305C: 8B423C                mov eax, [edx+0000003Ch]
  loc_0049305F: 8B10                  mov edx, [eax]
  loc_00493061: 51                    push ecx
  loc_00493062: FF524C                call [edx+0000004Ch]
loc_00493065:   DBE2 fnclex
  loc_00493067: 898554FEFFFF          mov var_1AC, eax
  loc_0049306D: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00493074: 7D23                  jge 00493099h
  loc_00493076: 6A4C                  push 0000004Ch
  loc_00493078: 68F0C34100            push 0041C3F0h
  loc_0049307D: 8B4508                mov eax, arg_8
  loc_00493080: 8B483C                mov ecx, [eax+0000003Ch]
  loc_00493083: 51                    push ecx
  loc_00493084: 8B9554FEFFFF          mov edx, var_1AC
  loc_0049308A: 52                    push edx
  loc_0049308B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493091: 898534FDFFFF          mov var_2CC, eax
  loc_00493097: EB0A                  jmp 004930A3h
  loc_00493099: C78534FDFFFF00000000  mov var_2CC, 00000000h
  loc_004930A3: 8B45C8                mov eax, var_38
  loc_004930A6: 898550FEFFFF          mov var_1B0, eax
  loc_004930AC: C785B8FEFFFFD89D4100  mov var_148, 00419DD8h ; "TipoRodada"
  loc_004930B6: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_004930C0: 8D4DC4                lea ecx, var_3C
  loc_004930C3: 51                    push ecx
  loc_004930C4: B810000000            mov eax, 00000010h
  loc_004930C9: E8C295F7FF            call 0040C690h ; __vbaChkstk
  loc_004930CE: 8BD4                  mov edx, esp
  loc_004930D0: 8B85B0FEFFFF          mov eax, var_150
  loc_004930D6: 8902                  mov [edx], eax
  loc_004930D8: 8B8DB4FEFFFF          mov ecx, var_14C
  loc_004930DE: 894A04                mov [edx+00000004h], ecx
  loc_004930E1: 8B85B8FEFFFF          mov eax, var_148
  loc_004930E7: 894208                mov [edx+00000008h], eax
  loc_004930EA: 8B8DBCFEFFFF          mov ecx, var_144
  loc_004930F0: 894A0C                mov [edx+0000000Ch], ecx
  loc_004930F3: 8B9550FEFFFF          mov edx, var_1B0
  loc_004930F9: 8B02                  mov eax, [edx]
  loc_004930FB: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_00493101: 51                    push ecx
  loc_00493102: FF5030                call [eax+00000030h]
loc_00493105:   DBE2 fnclex
  loc_00493107: 89854CFEFFFF          mov var_1B4, eax
  loc_0049310D: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_00493114: 7D23                  jge 00493139h
  loc_00493116: 6A30                  push 00000030h
  loc_00493118: 6820C54100            push 0041C520h
  loc_0049311D: 8B9550FEFFFF          mov edx, var_1B0
  loc_00493123: 52                    push edx
  loc_00493124: 8B854CFEFFFF          mov eax, var_1B4
  loc_0049312A: 50                    push eax
  loc_0049312B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493131: 898530FDFFFF          mov var_2D0, eax
  loc_00493137: EB0A                  jmp 00493143h
  loc_00493139: C78530FDFFFF00000000  mov var_2D0, 00000000h
  loc_00493143: 8B4DC4                mov ecx, var_3C
  loc_00493146: 898D48FEFFFF          mov var_1B8, ecx
  loc_0049314C: 8D55D0                lea edx, var_30
  loc_0049314F: 52                    push edx
  loc_00493150: 8B8540FEFFFF          mov eax, var_1C0
  loc_00493156: 8B08                  mov ecx, [eax]
  loc_00493158: 8B9540FEFFFF          mov edx, var_1C0
  loc_0049315E: 52                    push edx
  loc_0049315F: FF5154                call [ecx+00000054h]
loc_00493162:   DBE2 fnclex
  loc_00493164: 898560FEFFFF          mov var_1A0, eax
  loc_0049316A: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00493171: 7D23                  jge 00493196h
  loc_00493173: 6A54                  push 00000054h
  loc_00493175: 68CC9C4100            push 00419CCCh
  loc_0049317A: 8B8540FEFFFF          mov eax, var_1C0
  loc_00493180: 50                    push eax
  loc_00493181: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00493187: 51                    push ecx
  loc_00493188: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049318E: 89852CFDFFFF          mov var_2D4, eax
  loc_00493194: EB0A                  jmp 004931A0h
  loc_00493196: C7852CFDFFFF00000000  mov var_2D4, 00000000h
  loc_004931A0: 8B55D0                mov edx, var_30
  loc_004931A3: 89955CFEFFFF          mov var_1A4, edx
  loc_004931A9: C785C8FEFFFFD89D4100  mov var_138, 00419DD8h ; "TipoRodada"
  loc_004931B3: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_004931BD: 8D45CC                lea eax, var_34
  loc_004931C0: 50                    push eax
  loc_004931C1: B810000000            mov eax, 00000010h
  loc_004931C6: E8C594F7FF            call 0040C690h ; __vbaChkstk
  loc_004931CB: 8BCC                  mov ecx, esp
  loc_004931CD: 8B95C0FEFFFF          mov edx, var_140
  loc_004931D3: 8911                  mov [ecx], edx
  loc_004931D5: 8B85C4FEFFFF          mov eax, var_13C
  loc_004931DB: 894104                mov [ecx+00000004h], eax
  loc_004931DE: 8B95C8FEFFFF          mov edx, var_138
  loc_004931E4: 895108                mov [ecx+00000008h], edx
  loc_004931E7: 8B85CCFEFFFF          mov eax, var_134
  loc_004931ED: 89410C                mov [ecx+0000000Ch], eax
  loc_004931F0: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_004931F6: 8B11                  mov edx, [ecx]
  loc_004931F8: 8B855CFEFFFF          mov eax, var_1A4
  loc_004931FE: 50                    push eax
  loc_004931FF: FF5228                call [edx+00000028h]
loc_00493202:   DBE2 fnclex
  loc_00493204: 898558FEFFFF          mov var_1A8, eax
  loc_0049320A: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00493211: 7D23                  jge 00493236h
  loc_00493213: 6A28                  push 00000028h
  loc_00493215: 689C9D4100            push 00419D9Ch
  loc_0049321A: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00493220: 51                    push ecx
  loc_00493221: 8B9558FEFFFF          mov edx, var_1A8
  loc_00493227: 52                    push edx
  loc_00493228: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049322E: 898528FDFFFF          mov var_2D8, eax
  loc_00493234: EB0A                  jmp 00493240h
  loc_00493236: C78528FDFFFF00000000  mov var_2D8, 00000000h
  loc_00493240: 8B45CC                mov eax, var_34
  loc_00493243: 898500FEFFFF          mov var_200, eax
  loc_00493249: C745CC00000000        mov var_34, 00000000h
  loc_00493250: 8B8D00FEFFFF          mov ecx, var_200
  loc_00493256: 894DB8                mov var_48, ecx
  loc_00493259: C745B009000000        mov var_50, 00000009h
  loc_00493260: B810000000            mov eax, 00000010h
  loc_00493265: E82694F7FF            call 0040C690h ; __vbaChkstk
  loc_0049326A: 8BD4                  mov edx, esp
  loc_0049326C: 8B45B0                mov eax, var_50
  loc_0049326F: 8902                  mov [edx], eax
  loc_00493271: 8B4DB4                mov ecx, var_4C
  loc_00493274: 894A04                mov [edx+00000004h], ecx
  loc_00493277: 8B45B8                mov eax, var_48
  loc_0049327A: 894208                mov [edx+00000008h], eax
  loc_0049327D: 8B4DBC                mov ecx, var_44
  loc_00493280: 894A0C                mov [edx+0000000Ch], ecx
  loc_00493283: 8B9548FEFFFF          mov edx, var_1B8
  loc_00493289: 8B02                  mov eax, [edx]
  loc_0049328B: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00493291: 51                    push ecx
  loc_00493292: FF502C                call [eax+0000002Ch]
loc_00493295:   DBE2 fnclex
  loc_00493297: 898544FEFFFF          mov var_1BC, eax
  loc_0049329D: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_004932A4: 7D23                  jge 004932C9h
  loc_004932A6: 6A2C                  push 0000002Ch
  loc_004932A8: 6830C54100            push 0041C530h
  loc_004932AD: 8B9548FEFFFF          mov edx, var_1B8
  loc_004932B3: 52                    push edx
  loc_004932B4: 8B8544FEFFFF          mov eax, var_1BC
  loc_004932BA: 50                    push eax
  loc_004932BB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004932C1: 898524FDFFFF          mov var_2DC, eax
  loc_004932C7: EB0A                  jmp 004932D3h
  loc_004932C9: C78524FDFFFF00000000  mov var_2DC, 00000000h
  loc_004932D3: 8D4DC4                lea ecx, var_3C
  loc_004932D6: 51                    push ecx
  loc_004932D7: 8D55C8                lea edx, var_38
  loc_004932DA: 52                    push edx
  loc_004932DB: 8D45D0                lea eax, var_30
  loc_004932DE: 50                    push eax
  loc_004932DF: 6A03                  push 00000003h
  loc_004932E1: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004932E7: 83C410                add esp, 00000010h
  loc_004932EA: 8D4DB0                lea ecx, var_50
  loc_004932ED: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004932F3: C745FC27000000        mov var_4, 00000027h
  loc_004932FA: 8D4DC8                lea ecx, var_38
  loc_004932FD: 51                    push ecx
  loc_004932FE: 8B5508                mov edx, arg_8
  loc_00493301: 8B423C                mov eax, [edx+0000003Ch]
  loc_00493304: 8B4D08                mov ecx, arg_8
  loc_00493307: 8B513C                mov edx, [ecx+0000003Ch]
  loc_0049330A: 8B0A                  mov ecx, [edx]
  loc_0049330C: 50                    push eax
  loc_0049330D: FF514C                call [ecx+0000004Ch]
loc_00493310:   DBE2 fnclex
  loc_00493312: 898554FEFFFF          mov var_1AC, eax
  loc_00493318: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_0049331F: 7D23                  jge 00493344h
  loc_00493321: 6A4C                  push 0000004Ch
  loc_00493323: 68F0C34100            push 0041C3F0h
  loc_00493328: 8B5508                mov edx, arg_8
  loc_0049332B: 8B423C                mov eax, [edx+0000003Ch]
  loc_0049332E: 50                    push eax
  loc_0049332F: 8B8D54FEFFFF          mov ecx, var_1AC
  loc_00493335: 51                    push ecx
  loc_00493336: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049333C: 898520FDFFFF          mov var_2E0, eax
  loc_00493342: EB0A                  jmp 0049334Eh
  loc_00493344: C78520FDFFFF00000000  mov var_2E0, 00000000h
  loc_0049334E: 8B55C8                mov edx, var_38
  loc_00493351: 899550FEFFFF          mov var_1B0, edx
  loc_00493357: C785B8FEFFFFF89E4100  mov var_148, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_00493361: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_0049336B: 8D45C4                lea eax, var_3C
  loc_0049336E: 50                    push eax
  loc_0049336F: B810000000            mov eax, 00000010h
  loc_00493374: E81793F7FF            call 0040C690h ; __vbaChkstk
  loc_00493379: 8BCC                  mov ecx, esp
  loc_0049337B: 8B95B0FEFFFF          mov edx, var_150
  loc_00493381: 8911                  mov [ecx], edx
  loc_00493383: 8B85B4FEFFFF          mov eax, var_14C
  loc_00493389: 894104                mov [ecx+00000004h], eax
  loc_0049338C: 8B95B8FEFFFF          mov edx, var_148
  loc_00493392: 895108                mov [ecx+00000008h], edx
  loc_00493395: 8B85BCFEFFFF          mov eax, var_144
  loc_0049339B: 89410C                mov [ecx+0000000Ch], eax
  loc_0049339E: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_004933A4: 8B11                  mov edx, [ecx]
  loc_004933A6: 8B8550FEFFFF          mov eax, var_1B0
  loc_004933AC: 50                    push eax
  loc_004933AD: FF5230                call [edx+00000030h]
loc_004933B0:   DBE2 fnclex
  loc_004933B2: 89854CFEFFFF          mov var_1B4, eax
  loc_004933B8: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_004933BF: 7D23                  jge 004933E4h
  loc_004933C1: 6A30                  push 00000030h
  loc_004933C3: 6820C54100            push 0041C520h
  loc_004933C8: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_004933CE: 51                    push ecx
  loc_004933CF: 8B954CFEFFFF          mov edx, var_1B4
  loc_004933D5: 52                    push edx
  loc_004933D6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004933DC: 89851CFDFFFF          mov var_2E4, eax
  loc_004933E2: EB0A                  jmp 004933EEh
  loc_004933E4: C7851CFDFFFF00000000  mov var_2E4, 00000000h
  loc_004933EE: 8B45C4                mov eax, var_3C
  loc_004933F1: 898548FEFFFF          mov var_1B8, eax
  loc_004933F7: 8D4DD0                lea ecx, var_30
  loc_004933FA: 51                    push ecx
  loc_004933FB: 8B9540FEFFFF          mov edx, var_1C0
  loc_00493401: 8B02                  mov eax, [edx]
  loc_00493403: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00493409: 51                    push ecx
  loc_0049340A: FF5054                call [eax+00000054h]
loc_0049340D:   DBE2 fnclex
  loc_0049340F: 898560FEFFFF          mov var_1A0, eax
  loc_00493415: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_0049341C: 7D23                  jge 00493441h
  loc_0049341E: 6A54                  push 00000054h
  loc_00493420: 68CC9C4100            push 00419CCCh
  loc_00493425: 8B9540FEFFFF          mov edx, var_1C0
  loc_0049342B: 52                    push edx
  loc_0049342C: 8B8560FEFFFF          mov eax, var_1A0
  loc_00493432: 50                    push eax
  loc_00493433: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493439: 898518FDFFFF          mov var_2E8, eax
  loc_0049343F: EB0A                  jmp 0049344Bh
  loc_00493441: C78518FDFFFF00000000  mov var_2E8, 00000000h
  loc_0049344B: 8B4DD0                mov ecx, var_30
  loc_0049344E: 898D5CFEFFFF          mov var_1A4, ecx
  loc_00493454: C785C8FEFFFFF89E4100  mov var_138, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_0049345E: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00493468: 8D55CC                lea edx, var_34
  loc_0049346B: 52                    push edx
  loc_0049346C: B810000000            mov eax, 00000010h
  loc_00493471: E81A92F7FF            call 0040C690h ; __vbaChkstk
  loc_00493476: 8BC4                  mov eax, esp
  loc_00493478: 8B8DC0FEFFFF          mov ecx, var_140
  loc_0049347E: 8908                  mov [eax], ecx
  loc_00493480: 8B95C4FEFFFF          mov edx, var_13C
  loc_00493486: 895004                mov [eax+00000004h], edx
  loc_00493489: 8B8DC8FEFFFF          mov ecx, var_138
  loc_0049348F: 894808                mov [eax+00000008h], ecx
  loc_00493492: 8B95CCFEFFFF          mov edx, var_134
  loc_00493498: 89500C                mov [eax+0000000Ch], edx
  loc_0049349B: 8B855CFEFFFF          mov eax, var_1A4
  loc_004934A1: 8B08                  mov ecx, [eax]
  loc_004934A3: 8B955CFEFFFF          mov edx, var_1A4
  loc_004934A9: 52                    push edx
  loc_004934AA: FF5128                call [ecx+00000028h]
loc_004934AD:   DBE2 fnclex
  loc_004934AF: 898558FEFFFF          mov var_1A8, eax
  loc_004934B5: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_004934BC: 7D23                  jge 004934E1h
  loc_004934BE: 6A28                  push 00000028h
  loc_004934C0: 689C9D4100            push 00419D9Ch
  loc_004934C5: 8B855CFEFFFF          mov eax, var_1A4
  loc_004934CB: 50                    push eax
  loc_004934CC: 8B8D58FEFFFF          mov ecx, var_1A8
  loc_004934D2: 51                    push ecx
  loc_004934D3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004934D9: 898514FDFFFF          mov var_2EC, eax
  loc_004934DF: EB0A                  jmp 004934EBh
  loc_004934E1: C78514FDFFFF00000000  mov var_2EC, 00000000h
  loc_004934EB: 8B55CC                mov edx, var_34
  loc_004934EE: 8995FCFDFFFF          mov var_204, edx
  loc_004934F4: C745CC00000000        mov var_34, 00000000h
  loc_004934FB: 8B85FCFDFFFF          mov eax, var_204
  loc_00493501: 8945B8                mov var_48, eax
  loc_00493504: C745B009000000        mov var_50, 00000009h
  loc_0049350B: B810000000            mov eax, 00000010h
  loc_00493510: E87B91F7FF            call 0040C690h ; __vbaChkstk
  loc_00493515: 8BCC                  mov ecx, esp
  loc_00493517: 8B55B0                mov edx, var_50
  loc_0049351A: 8911                  mov [ecx], edx
  loc_0049351C: 8B45B4                mov eax, var_4C
  loc_0049351F: 894104                mov [ecx+00000004h], eax
  loc_00493522: 8B55B8                mov edx, var_48
  loc_00493525: 895108                mov [ecx+00000008h], edx
  loc_00493528: 8B45BC                mov eax, var_44
  loc_0049352B: 89410C                mov [ecx+0000000Ch], eax
  loc_0049352E: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_00493534: 8B11                  mov edx, [ecx]
  loc_00493536: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049353C: 50                    push eax
  loc_0049353D: FF522C                call [edx+0000002Ch]
loc_00493540:   DBE2 fnclex
  loc_00493542: 898544FEFFFF          mov var_1BC, eax
  loc_00493548: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_0049354F: 7D23                  jge 00493574h
  loc_00493551: 6A2C                  push 0000002Ch
  loc_00493553: 6830C54100            push 0041C530h
  loc_00493558: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049355E: 51                    push ecx
  loc_0049355F: 8B9544FEFFFF          mov edx, var_1BC
  loc_00493565: 52                    push edx
  loc_00493566: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049356C: 898510FDFFFF          mov var_2F0, eax
  loc_00493572: EB0A                  jmp 0049357Eh
  loc_00493574: C78510FDFFFF00000000  mov var_2F0, 00000000h
  loc_0049357E: 8D45C4                lea eax, var_3C
  loc_00493581: 50                    push eax
  loc_00493582: 8D4DC8                lea ecx, var_38
  loc_00493585: 51                    push ecx
  loc_00493586: 8D55D0                lea edx, var_30
  loc_00493589: 52                    push edx
  loc_0049358A: 6A03                  push 00000003h
  loc_0049358C: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00493592: 83C410                add esp, 00000010h
  loc_00493595: 8D4DB0                lea ecx, var_50
  loc_00493598: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049359E: C745FC29000000        mov var_4, 00000029h
  loc_004935A5: 8D45C8                lea eax, var_38
  loc_004935A8: 50                    push eax
  loc_004935A9: 8B4D08                mov ecx, arg_8
  loc_004935AC: 8B513C                mov edx, [ecx+0000003Ch]
  loc_004935AF: 8B4508                mov eax, arg_8
  loc_004935B2: 8B483C                mov ecx, [eax+0000003Ch]
  loc_004935B5: 8B01                  mov eax, [ecx]
  loc_004935B7: 52                    push edx
  loc_004935B8: FF504C                call [eax+0000004Ch]
loc_004935BB:   DBE2 fnclex
  loc_004935BD: 898554FEFFFF          mov var_1AC, eax
  loc_004935C3: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_004935CA: 7D23                  jge 004935EFh
  loc_004935CC: 6A4C                  push 0000004Ch
  loc_004935CE: 68F0C34100            push 0041C3F0h
  loc_004935D3: 8B4D08                mov ecx, arg_8
  loc_004935D6: 8B513C                mov edx, [ecx+0000003Ch]
  loc_004935D9: 52                    push edx
  loc_004935DA: 8B8554FEFFFF          mov eax, var_1AC
  loc_004935E0: 50                    push eax
  loc_004935E1: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004935E7: 89850CFDFFFF          mov var_2F4, eax
  loc_004935ED: EB0A                  jmp 004935F9h
  loc_004935EF: C7850CFDFFFF00000000  mov var_2F4, 00000000h
  loc_004935F9: 8B4DC8                mov ecx, var_38
  loc_004935FC: 898D50FEFFFF          mov var_1B0, ecx
  loc_00493602: C785B8FEFFFFFCD04100  mov var_148, 0041D0FCh ; "Situacao"
  loc_0049360C: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00493616: 8D55C4                lea edx, var_3C
  loc_00493619: 52                    push edx
  loc_0049361A: B810000000            mov eax, 00000010h
  loc_0049361F: E86C90F7FF            call 0040C690h ; __vbaChkstk
  loc_00493624: 8BC4                  mov eax, esp
  loc_00493626: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0049362C: 8908                  mov [eax], ecx
  loc_0049362E: 8B95B4FEFFFF          mov edx, var_14C
  loc_00493634: 895004                mov [eax+00000004h], edx
  loc_00493637: 8B8DB8FEFFFF          mov ecx, var_148
  loc_0049363D: 894808                mov [eax+00000008h], ecx
  loc_00493640: 8B95BCFEFFFF          mov edx, var_144
  loc_00493646: 89500C                mov [eax+0000000Ch], edx
  loc_00493649: 8B8550FEFFFF          mov eax, var_1B0
  loc_0049364F: 8B08                  mov ecx, [eax]
  loc_00493651: 8B9550FEFFFF          mov edx, var_1B0
  loc_00493657: 52                    push edx
  loc_00493658: FF5130                call [ecx+00000030h]
loc_0049365B:   DBE2 fnclex
  loc_0049365D: 89854CFEFFFF          mov var_1B4, eax
  loc_00493663: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_0049366A: 7D23                  jge 0049368Fh
  loc_0049366C: 6A30                  push 00000030h
  loc_0049366E: 6820C54100            push 0041C520h
  loc_00493673: 8B8550FEFFFF          mov eax, var_1B0
  loc_00493679: 50                    push eax
  loc_0049367A: 8B8D4CFEFFFF          mov ecx, var_1B4
  loc_00493680: 51                    push ecx
  loc_00493681: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493687: 898508FDFFFF          mov var_2F8, eax
  loc_0049368D: EB0A                  jmp 00493699h
  loc_0049368F: C78508FDFFFF00000000  mov var_2F8, 00000000h
  loc_00493699: 8B55C4                mov edx, var_3C
  loc_0049369C: 899548FEFFFF          mov var_1B8, edx
  loc_004936A2: 8D45D0                lea eax, var_30
  loc_004936A5: 50                    push eax
  loc_004936A6: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_004936AC: 8B11                  mov edx, [ecx]
  loc_004936AE: 8B8540FEFFFF          mov eax, var_1C0
  loc_004936B4: 50                    push eax
  loc_004936B5: FF5254                call [edx+00000054h]
loc_004936B8:   DBE2 fnclex
  loc_004936BA: 898560FEFFFF          mov var_1A0, eax
  loc_004936C0: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_004936C7: 7D23                  jge 004936ECh
  loc_004936C9: 6A54                  push 00000054h
  loc_004936CB: 68CC9C4100            push 00419CCCh
  loc_004936D0: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_004936D6: 51                    push ecx
  loc_004936D7: 8B9560FEFFFF          mov edx, var_1A0
  loc_004936DD: 52                    push edx
  loc_004936DE: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004936E4: 898504FDFFFF          mov var_2FC, eax
  loc_004936EA: EB0A                  jmp 004936F6h
  loc_004936EC: C78504FDFFFF00000000  mov var_2FC, 00000000h
  loc_004936F6: 8B45D0                mov eax, var_30
  loc_004936F9: 89855CFEFFFF          mov var_1A4, eax
  loc_004936FF: C785C8FEFFFFFCD04100  mov var_138, 0041D0FCh ; "Situacao"
  loc_00493709: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00493713: 8D4DCC                lea ecx, var_34
  loc_00493716: 51                    push ecx
  loc_00493717: B810000000            mov eax, 00000010h
  loc_0049371C: E86F8FF7FF            call 0040C690h ; __vbaChkstk
  loc_00493721: 8BD4                  mov edx, esp
  loc_00493723: 8B85C0FEFFFF          mov eax, var_140
  loc_00493729: 8902                  mov [edx], eax
  loc_0049372B: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_00493731: 894A04                mov [edx+00000004h], ecx
  loc_00493734: 8B85C8FEFFFF          mov eax, var_138
  loc_0049373A: 894208                mov [edx+00000008h], eax
  loc_0049373D: 8B8DCCFEFFFF          mov ecx, var_134
  loc_00493743: 894A0C                mov [edx+0000000Ch], ecx
  loc_00493746: 8B955CFEFFFF          mov edx, var_1A4
  loc_0049374C: 8B02                  mov eax, [edx]
  loc_0049374E: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_00493754: 51                    push ecx
  loc_00493755: FF5028                call [eax+00000028h]
loc_00493758:   DBE2 fnclex
  loc_0049375A: 898558FEFFFF          mov var_1A8, eax
  loc_00493760: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_00493767: 7D23                  jge 0049378Ch
  loc_00493769: 6A28                  push 00000028h
  loc_0049376B: 689C9D4100            push 00419D9Ch
  loc_00493770: 8B955CFEFFFF          mov edx, var_1A4
  loc_00493776: 52                    push edx
  loc_00493777: 8B8558FEFFFF          mov eax, var_1A8
  loc_0049377D: 50                    push eax
  loc_0049377E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493784: 898500FDFFFF          mov var_300, eax
  loc_0049378A: EB0A                  jmp 00493796h
  loc_0049378C: C78500FDFFFF00000000  mov var_300, 00000000h
  loc_00493796: 8B4DCC                mov ecx, var_34
  loc_00493799: 898DF8FDFFFF          mov var_208, ecx
  loc_0049379F: C745CC00000000        mov var_34, 00000000h
  loc_004937A6: 8B95F8FDFFFF          mov edx, var_208
  loc_004937AC: 8955B8                mov var_48, edx
  loc_004937AF: C745B009000000        mov var_50, 00000009h
  loc_004937B6: B810000000            mov eax, 00000010h
  loc_004937BB: E8D08EF7FF            call 0040C690h ; __vbaChkstk
  loc_004937C0: 8BC4                  mov eax, esp
  loc_004937C2: 8B4DB0                mov ecx, var_50
  loc_004937C5: 8908                  mov [eax], ecx
  loc_004937C7: 8B55B4                mov edx, var_4C
  loc_004937CA: 895004                mov [eax+00000004h], edx
  loc_004937CD: 8B4DB8                mov ecx, var_48
  loc_004937D0: 894808                mov [eax+00000008h], ecx
  loc_004937D3: 8B55BC                mov edx, var_44
  loc_004937D6: 89500C                mov [eax+0000000Ch], edx
  loc_004937D9: 8B8548FEFFFF          mov eax, var_1B8
  loc_004937DF: 8B08                  mov ecx, [eax]
  loc_004937E1: 8B9548FEFFFF          mov edx, var_1B8
  loc_004937E7: 52                    push edx
  loc_004937E8: FF512C                call [ecx+0000002Ch]
loc_004937EB:   DBE2 fnclex
  loc_004937ED: 898544FEFFFF          mov var_1BC, eax
  loc_004937F3: 83BD44FEFFFF00        cmp var_1BC, 00000000h
  loc_004937FA: 7D23                  jge 0049381Fh
  loc_004937FC: 6A2C                  push 0000002Ch
  loc_004937FE: 6830C54100            push 0041C530h
  loc_00493803: 8B8548FEFFFF          mov eax, var_1B8
  loc_00493809: 50                    push eax
  loc_0049380A: 8B8D44FEFFFF          mov ecx, var_1BC
  loc_00493810: 51                    push ecx
  loc_00493811: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493817: 8985FCFCFFFF          mov var_304, eax
  loc_0049381D: EB0A                  jmp 00493829h
  loc_0049381F: C785FCFCFFFF00000000  mov var_304, 00000000h
  loc_00493829: 8D55C4                lea edx, var_3C
  loc_0049382C: 52                    push edx
  loc_0049382D: 8D45C8                lea eax, var_38
  loc_00493830: 50                    push eax
  loc_00493831: 8D4DD0                lea ecx, var_30
  loc_00493834: 51                    push ecx
  loc_00493835: 6A03                  push 00000003h
  loc_00493837: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049383D: 83C410                add esp, 00000010h
  loc_00493840: 8D4DB0                lea ecx, var_50
  loc_00493843: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00493849: C745FC2B000000        mov var_4, 0000002Bh
  loc_00493850: C745A804000280        mov var_58, 80020004h
  loc_00493857: C745A00A000000        mov var_60, 0000000Ah
  loc_0049385E: C745B804000280        mov var_48, 80020004h
  loc_00493865: C745B00A000000        mov var_50, 0000000Ah
  loc_0049386C: 8D4DB0                lea ecx, var_50
  loc_0049386F: FF1510134000          call [00401310h] ; __vbaFreeVarg
  loc_00493875: 8D55D0                lea edx, var_30
  loc_00493878: 52                    push edx
  loc_00493879: 6AFF                  push FFFFFFFFh
  loc_0049387B: 8D45A0                lea eax, var_60
  loc_0049387E: 50                    push eax
  loc_0049387F: 8D4DB0                lea ecx, var_50
  loc_00493882: 51                    push ecx
  loc_00493883: 8B5508                mov edx, arg_8
  loc_00493886: 8B423C                mov eax, [edx+0000003Ch]
  loc_00493889: 8B4D08                mov ecx, arg_8
  loc_0049388C: 8B513C                mov edx, [ecx+0000003Ch]
  loc_0049388F: 8B0A                  mov ecx, [edx]
  loc_00493891: 50                    push eax
  loc_00493892: FF5144                call [ecx+00000044h]
loc_00493895:   DBE2 fnclex
  loc_00493897: 898560FEFFFF          mov var_1A0, eax
  loc_0049389D: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_004938A4: 7D23                  jge 004938C9h
  loc_004938A6: 6A44                  push 00000044h
  loc_004938A8: 68F0C34100            push 0041C3F0h
  loc_004938AD: 8B5508                mov edx, arg_8
  loc_004938B0: 8B423C                mov eax, [edx+0000003Ch]
  loc_004938B3: 50                    push eax
  loc_004938B4: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_004938BA: 51                    push ecx
  loc_004938BB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004938C1: 8985F8FCFFFF          mov var_308, eax
  loc_004938C7: EB0A                  jmp 004938D3h
  loc_004938C9: C785F8FCFFFF00000000  mov var_308, 00000000h
  loc_004938D3: 8D4DD0                lea ecx, var_30
  loc_004938D6: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004938DC: 8D55A0                lea edx, var_60
  loc_004938DF: 52                    push edx
  loc_004938E0: 8D45B0                lea eax, var_50
  loc_004938E3: 50                    push eax
  loc_004938E4: 6A02                  push 00000002h
  loc_004938E6: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004938EC: 83C40C                add esp, 0000000Ch
  loc_004938EF: C745FC2D000000        mov var_4, 0000002Dh
  loc_004938F6: FF1510114000          call [00401110h] ; rtcDoEvents
  loc_004938FC: C745FC2F000000        mov var_4, 0000002Fh
  loc_00493903: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00493909: 8B11                  mov edx, [ecx]
  loc_0049390B: 8B8540FEFFFF          mov eax, var_1C0
  loc_00493911: 50                    push eax
  loc_00493912: FF9290000000          call [edx+00000090h]
loc_00493918:   DBE2 fnclex
  loc_0049391A: 898560FEFFFF          mov var_1A0, eax
  loc_00493920: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_00493927: 7D26                  jge 0049394Fh
  loc_00493929: 6890000000            push 00000090h
  loc_0049392E: 68CC9C4100            push 00419CCCh
  loc_00493933: 8B8D40FEFFFF          mov ecx, var_1C0
  loc_00493939: 51                    push ecx
  loc_0049393A: 8B9560FEFFFF          mov edx, var_1A0
  loc_00493940: 52                    push edx
  loc_00493941: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493947: 8985F4FCFFFF          mov var_30C, eax
  loc_0049394D: EB0A                  jmp 00493959h
  loc_0049394F: C785F4FCFFFF00000000  mov var_30C, 00000000h
  loc_00493959: E925E1FFFF            jmp 00491A83h
  loc_0049395E: C745FC33000000        mov var_4, 00000033h
  loc_00493965: 6A00                  push 00000000h
  loc_00493967: 8D8540FEFFFF          lea eax, var_1C0
  loc_0049396D: 50                    push eax
  loc_0049396E: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_00493974: C745FC35000000        mov var_4, 00000035h
  loc_0049397B: 33C9                  xor ecx, ecx
  loc_0049397D: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_00493983: 50                    push eax
  loc_00493984: 8B4D08                mov ecx, arg_8
  loc_00493987: 8B11                  mov edx, [ecx]
  loc_00493989: 8B4508                mov eax, arg_8
  loc_0049398C: 50                    push eax
  loc_0049398D: FF92A4000000          call [edx+000000A4h]
loc_00493993:   DBE2 fnclex
  loc_00493995: 898560FEFFFF          mov var_1A0, eax
  loc_0049399B: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_004939A2: 7D23                  jge 004939C7h
  loc_004939A4: 68A4000000            push 000000A4h
  loc_004939A9: 681CCE4100            push 0041CE1Ch ; "⫡⣹팻䍺炶➹쇳럍霻鴂䷜犙盪绶몑ᦗ䡚㖧ᤁᅖエ蓇駳锧䃂貱ᤞ䒦婤浣䅤慰慧r"
  loc_004939AE: 8B4D08                mov ecx, arg_8
  loc_004939B1: 51                    push ecx
  loc_004939B2: 8B9560FEFFFF          mov edx, var_1A0
  loc_004939B8: 52                    push edx
  loc_004939B9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004939BF: 8985F0FCFFFF          mov var_310, eax
  loc_004939C5: EB0A                  jmp 004939D1h
  loc_004939C7: C785F0FCFFFF00000000  mov var_310, 00000000h
  loc_004939D1: C745FC37000000        mov var_4, 00000037h
  loc_004939D8: FF1570124000          call [00401270h] ; rtcBeep
  loc_004939DE: C745FC39000000        mov var_4, 00000039h
  loc_004939E5: C7458804000280        mov var_78, 80020004h
  loc_004939EC: C745800A000000        mov var_80, 0000000Ah
  loc_004939F3: C7459804000280        mov var_68, 80020004h
  loc_004939FA: C745900A000000        mov var_70, 0000000Ah
  loc_00493A01: C785B8FEFFFFE8CF4100  mov var_148, 0041CFE8h ; "Programação Diária"
  loc_00493A0B: C785B0FEFFFF08000000  mov var_150, 00000008h
  loc_00493A15: 8D95B0FEFFFF          lea edx, var_150
  loc_00493A1B: 8D4DA0                lea ecx, var_60
  loc_00493A1E: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00493A24: C785C8FEFFFF14D14100  mov var_138, 0041D114h ; "Atualizado com sucesso !!!"
  loc_00493A2E: C785C0FEFFFF08000000  mov var_140, 00000008h
  loc_00493A38: 8D95C0FEFFFF          lea edx, var_140
  loc_00493A3E: 8D4DB0                lea ecx, var_50
  loc_00493A41: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00493A47: 8D4580                lea eax, var_80
  loc_00493A4A: 50                    push eax
  loc_00493A4B: 8D4D90                lea ecx, var_70
  loc_00493A4E: 51                    push ecx
  loc_00493A4F: 8D55A0                lea edx, var_60
  loc_00493A52: 52                    push edx
  loc_00493A53: 6A40                  push 00000040h
  loc_00493A55: 8D45B0                lea eax, var_50
  loc_00493A58: 50                    push eax
  loc_00493A59: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_00493A5F: 8D4D80                lea ecx, var_80
  loc_00493A62: 51                    push ecx
  loc_00493A63: 8D5590                lea edx, var_70
  loc_00493A66: 52                    push edx
  loc_00493A67: 8D45A0                lea eax, var_60
  loc_00493A6A: 50                    push eax
  loc_00493A6B: 8D4DB0                lea ecx, var_50
  loc_00493A6E: 51                    push ecx
  loc_00493A6F: 6A04                  push 00000004h
  loc_00493A71: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00493A77: 83C414                add esp, 00000014h
  loc_00493A7A: E9FD010000            jmp 00493C7Ch
  loc_00493A7F: C745FC3E000000        mov var_4, 0000003Eh
  loc_00493A86: BA48934100            mov edx, 00419348h ; "cmdAtualizar_Click"
  loc_00493A8B: 8D4DD4                lea ecx, var_2C
  loc_00493A8E: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00493A94: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_00493A99: 8D4DD8                lea ecx, var_28
  loc_00493A9C: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00493AA2: 8D55D4                lea edx, var_2C
  loc_00493AA5: 52                    push edx
  loc_00493AA6: 8D45D8                lea eax, var_28
  loc_00493AA9: 50                    push eax
  loc_00493AAA: E8214F0400            call 004D89D0h
  loc_00493AAF: 89853CFEFFFF          mov var_1C4, eax
  loc_00493AB5: 8D4DD4                lea ecx, var_2C
  loc_00493AB8: 51                    push ecx
  loc_00493AB9: 8D55D8                lea edx, var_28
  loc_00493ABC: 52                    push edx
  loc_00493ABD: 6A02                  push 00000002h
  loc_00493ABF: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00493AC5: 83C40C                add esp, 0000000Ch
  loc_00493AC8: 8B853CFEFFFF          mov eax, var_1C4
  loc_00493ACE: 8985ECFCFFFF          mov var_314, eax
  loc_00493AD4: 83BDECFCFFFF03        cmp var_314, 00000003h
  loc_00493ADB: 7424                  jz 00493B01h
  loc_00493ADD: 83BDECFCFFFF04        cmp var_314, 00000004h
  loc_00493AE4: 0F8472010000          jz 00493C5Ch
  loc_00493AEA: 83BDECFCFFFF05        cmp var_314, 00000005h
  loc_00493AF1: 0F8476010000          jz 00493C6Dh
  loc_00493AF7: E980010000            jmp 00493C7Ch
  loc_00493AFC: E97B010000            jmp 00493C7Ch
  loc_00493B01: C745FC40000000        mov var_4, 00000040h
  loc_00493B08: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00493B0E: 50                    push eax
  loc_00493B0F: 8D4DCC                lea ecx, var_34
  loc_00493B12: 51                    push ecx
  loc_00493B13: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493B19: 898558FEFFFF          mov var_1A8, eax
  loc_00493B1F: C7458804000280        mov var_78, 80020004h
  loc_00493B26: C745800A000000        mov var_80, 0000000Ah
  loc_00493B2D: C7459804000280        mov var_68, 80020004h
  loc_00493B34: C745900A000000        mov var_70, 0000000Ah
  loc_00493B3B: C745A804000280        mov var_58, 80020004h
  loc_00493B42: C745A00A000000        mov var_60, 0000000Ah
  loc_00493B49: C745B804000280        mov var_48, 80020004h
  loc_00493B50: C745B00A000000        mov var_50, 0000000Ah
  loc_00493B57: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00493B5D: 50                    push eax
  loc_00493B5E: 8D55D0                lea edx, var_30
  loc_00493B61: 52                    push edx
  loc_00493B62: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00493B68: 898560FEFFFF          mov var_1A0, eax
  loc_00493B6E: 8D8564FEFFFF          lea eax, var_19C
  loc_00493B74: 50                    push eax
  loc_00493B75: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00493B7B: 8B11                  mov edx, [ecx]
  loc_00493B7D: 8B8560FEFFFF          mov eax, var_1A0
  loc_00493B83: 50                    push eax
  loc_00493B84: FF521C                call [edx+0000001Ch]
loc_00493B87:   DBE2 fnclex
  loc_00493B89: 89855CFEFFFF          mov var_1A4, eax
  loc_00493B8F: 83BD5CFEFFFF00        cmp var_1A4, 00000000h
  loc_00493B96: 7D23                  jge 00493BBBh
  loc_00493B98: 6A1C                  push 0000001Ch
  loc_00493B9A: 68D4884100            push 004188D4h
  loc_00493B9F: 8B8D60FEFFFF          mov ecx, var_1A0
  loc_00493BA5: 51                    push ecx
  loc_00493BA6: 8B955CFEFFFF          mov edx, var_1A4
  loc_00493BAC: 52                    push edx
  loc_00493BAD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493BB3: 8985E8FCFFFF          mov var_318, eax
  loc_00493BB9: EB0A                  jmp 00493BC5h
  loc_00493BBB: C785E8FCFFFF00000000  mov var_318, 00000000h
  loc_00493BC5: 8D4580                lea eax, var_80
  loc_00493BC8: 50                    push eax
  loc_00493BC9: 8D4D90                lea ecx, var_70
  loc_00493BCC: 51                    push ecx
  loc_00493BCD: 8D55A0                lea edx, var_60
  loc_00493BD0: 52                    push edx
  loc_00493BD1: 8D45B0                lea eax, var_50
  loc_00493BD4: 50                    push eax
  loc_00493BD5: 8B8D64FEFFFF          mov ecx, var_19C
  loc_00493BDB: 51                    push ecx
  loc_00493BDC: 8B9558FEFFFF          mov edx, var_1A8
  loc_00493BE2: 8B02                  mov eax, [edx]
  loc_00493BE4: 8B8D58FEFFFF          mov ecx, var_1A8
  loc_00493BEA: 51                    push ecx
  loc_00493BEB: FF5044                call [eax+00000044h]
loc_00493BEE:   DBE2 fnclex
  loc_00493BF0: 898554FEFFFF          mov var_1AC, eax
  loc_00493BF6: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_00493BFD: 7D23                  jge 00493C22h
  loc_00493BFF: 6A44                  push 00000044h
  loc_00493C01: 68D4884100            push 004188D4h
  loc_00493C06: 8B9558FEFFFF          mov edx, var_1A8
  loc_00493C0C: 52                    push edx
  loc_00493C0D: 8B8554FEFFFF          mov eax, var_1AC
  loc_00493C13: 50                    push eax
  loc_00493C14: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00493C1A: 8985E4FCFFFF          mov var_31C, eax
  loc_00493C20: EB0A                  jmp 00493C2Ch
  loc_00493C22: C785E4FCFFFF00000000  mov var_31C, 00000000h
  loc_00493C2C: 8D4DCC                lea ecx, var_34
  loc_00493C2F: 51                    push ecx
  loc_00493C30: 8D55D0                lea edx, var_30
  loc_00493C33: 52                    push edx
  loc_00493C34: 6A02                  push 00000002h
  loc_00493C36: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00493C3C: 83C40C                add esp, 0000000Ch
  loc_00493C3F: 8D4580                lea eax, var_80
  loc_00493C42: 50                    push eax
  loc_00493C43: 8D4D90                lea ecx, var_70
  loc_00493C46: 51                    push ecx
  loc_00493C47: 8D55A0                lea edx, var_60
  loc_00493C4A: 52                    push edx
  loc_00493C4B: 8D45B0                lea eax, var_50
  loc_00493C4E: 50                    push eax
  loc_00493C4F: 6A04                  push 00000004h
  loc_00493C51: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00493C57: 83C414                add esp, 00000014h
  loc_00493C5A: EB20                  jmp 00493C7Ch
  loc_00493C5C: C745FC42000000        mov var_4, 00000042h
  loc_00493C63: 6AFE                  push FFFFFFFEh
  loc_00493C65: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00493C6B: EB0F                  jmp 00493C7Ch
  loc_00493C6D: C745FC44000000        mov var_4, 00000044h
  loc_00493C74: 6AFF                  push FFFFFFFFh
  loc_00493C76: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00493C7C: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00493C82: 9B                    fwait
  loc_00493C83: 683E3D4900            push 00493D3Eh ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_00493C88: E99B000000            jmp 00493D28h
  loc_00493C8D: 8D4DD4                lea ecx, var_2C
  loc_00493C90: 51                    push ecx
  loc_00493C91: 8D55D8                lea edx, var_28
  loc_00493C94: 52                    push edx
  loc_00493C95: 6A02                  push 00000002h
  loc_00493C97: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00493C9D: 83C40C                add esp, 0000000Ch
  loc_00493CA0: 8D45C0                lea eax, var_40
  loc_00493CA3: 50                    push eax
  loc_00493CA4: 8D4DC4                lea ecx, var_3C
  loc_00493CA7: 51                    push ecx
  loc_00493CA8: 8D55C8                lea edx, var_38
  loc_00493CAB: 52                    push edx
  loc_00493CAC: 8D45CC                lea eax, var_34
  loc_00493CAF: 50                    push eax
  loc_00493CB0: 8D4DD0                lea ecx, var_30
  loc_00493CB3: 51                    push ecx
  loc_00493CB4: 6A05                  push 00000005h
  loc_00493CB6: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00493CBC: 83C418                add esp, 00000018h
  loc_00493CBF: 8D95D0FEFFFF          lea edx, var_130
  loc_00493CC5: 52                    push edx
  loc_00493CC6: 8D85E0FEFFFF          lea eax, var_120
  loc_00493CCC: 50                    push eax
  loc_00493CCD: 8D8DF0FEFFFF          lea ecx, var_110
  loc_00493CD3: 51                    push ecx
  loc_00493CD4: 8D9500FFFFFF          lea edx, var_100
  loc_00493CDA: 52                    push edx
  loc_00493CDB: 8D8510FFFFFF          lea eax, var_F0
  loc_00493CE1: 50                    push eax
  loc_00493CE2: 8D8D20FFFFFF          lea ecx, var_E0
  loc_00493CE8: 51                    push ecx
  loc_00493CE9: 8D9530FFFFFF          lea edx, var_D0
  loc_00493CEF: 52                    push edx
  loc_00493CF0: 8D8540FFFFFF          lea eax, var_C0
  loc_00493CF6: 50                    push eax
  loc_00493CF7: 8D8D50FFFFFF          lea ecx, var_B0
  loc_00493CFD: 51                    push ecx
  loc_00493CFE: 8D9560FFFFFF          lea edx, var_A0
  loc_00493D04: 52                    push edx
  loc_00493D05: 8D8570FFFFFF          lea eax, var_90
  loc_00493D0B: 50                    push eax
  loc_00493D0C: 8D4D80                lea ecx, var_80
  loc_00493D0F: 51                    push ecx
  loc_00493D10: 8D5590                lea edx, var_70
  loc_00493D13: 52                    push edx
  loc_00493D14: 8D45A0                lea eax, var_60
  loc_00493D17: 50                    push eax
  loc_00493D18: 8D4DB0                lea ecx, var_50
  loc_00493D1B: 51                    push ecx
  loc_00493D1C: 6A0F                  push 0000000Fh
  loc_00493D1E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00493D24: 83C440                add esp, 00000040h
loc_00493D27:   C3 ret
  loc_00493D28: 8D8D40FEFFFF          lea ecx, var_1C0
  loc_00493D2E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00493D34: 8D4DDC                lea ecx, var_24
  loc_00493D37: FF15A8134000          call [004013A8h] ; __vbaFreeStr
loc_00493D3D:   C3 ret
  loc_00493D3E: 8B5508                mov edx, arg_8
  loc_00493D41: 8B02                  mov eax, [edx]
  loc_00493D43: 8B4D08                mov ecx, arg_8
  loc_00493D46: 51                    push ecx
  loc_00493D47: FF5008                call [eax+00000008h]
  loc_00493D4A: 8B45F0                mov eax, var_10
  loc_00493D4D: 8B4DE0                mov ecx, var_20
  loc_00493D50: 64890D00000000        mov fs:[00000000h], ecx
  loc_00493D57: 5F                    pop edi
  loc_00493D58: 5E                    pop esi
  loc_00493D59: 5B                    pop ebx
  loc_00493D5A: 8BE5                  mov esp, ebp
  loc_00493D5C: 5D                    pop ebp
  loc_00493D5D: C20400                retn 0004h
End Sub

Private Sub cmdFechar_Click() '494A40
  loc_00494A40: 55                    push ebp
  loc_00494A41: 8BEC                  mov ebp, esp
  loc_00494A43: 83EC18                sub esp, 00000018h
  loc_00494A46: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00494A4B: 64A100000000          mov eax, fs:[00000000h]
  loc_00494A51: 50                    push eax
  loc_00494A52: 64892500000000        mov fs:[00000000h], esp
  loc_00494A59: B8D0000000            mov eax, 000000D0h
  loc_00494A5E: E82D7CF7FF            call 0040C690h ; __vbaChkstk
  loc_00494A63: 53                    push ebx
  loc_00494A64: 56                    push esi
  loc_00494A65: 57                    push edi
  loc_00494A66: 8965E8                mov var_18, esp
  loc_00494A69: C745EC68434000        mov var_14, 00404368h
  loc_00494A70: 8B4508                mov eax, arg_8
  loc_00494A73: 83E001                and eax, 00000001h
  loc_00494A76: 8945F0                mov var_10, eax
  loc_00494A79: 8B4D08                mov ecx, arg_8
  loc_00494A7C: 83E1FE                and ecx, FFFFFFFEh
  loc_00494A7F: 894D08                mov arg_8, ecx
  loc_00494A82: C745F400000000        mov var_C, 00000000h
  loc_00494A89: 8B5508                mov edx, arg_8
  loc_00494A8C: 8B02                  mov eax, [edx]
  loc_00494A8E: 8B4D08                mov ecx, arg_8
  loc_00494A91: 51                    push ecx
  loc_00494A92: FF5004                call [eax+00000004h]
  loc_00494A95: C745FC01000000        mov var_4, 00000001h
  loc_00494A9C: C745FC02000000        mov var_4, 00000002h
  loc_00494AA3: 6A01                  push 00000001h
  loc_00494AA5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00494AAB: C745FC04000000        mov var_4, 00000004h
  loc_00494AB2: 833D20CB4D0000        cmp [004DCB20h], 00000000h
  loc_00494AB9: 751C                  jnz 00494AD7h
  loc_00494ABB: 6820CB4D00            push 004DCB20h
  loc_00494AC0: 688C9C4100            push 00419C8Ch
  loc_00494AC5: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_00494ACB: C78520FFFFFF20CB4D00  mov var_E0, 004DCB20h
  loc_00494AD5: EB0A                  jmp 00494AE1h
  loc_00494AD7: C78520FFFFFF20CB4D00  mov var_E0, 004DCB20h
  loc_00494AE1: 8B9520FFFFFF          mov edx, var_E0
  loc_00494AE7: 8B02                  mov eax, [edx]
  loc_00494AE9: 898548FFFFFF          mov var_B8, eax
  loc_00494AEF: 8B4D08                mov ecx, arg_8
  loc_00494AF2: 51                    push ecx
  loc_00494AF3: 8D55D4                lea edx, var_2C
  loc_00494AF6: 52                    push edx
  loc_00494AF7: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_00494AFD: 50                    push eax
  loc_00494AFE: 8B8548FFFFFF          mov eax, var_B8
  loc_00494B04: 8B08                  mov ecx, [eax]
  loc_00494B06: 8B9548FFFFFF          mov edx, var_B8
  loc_00494B0C: 52                    push edx
  loc_00494B0D: FF5110                call [ecx+00000010h]
loc_00494B10:   DBE2 fnclex
  loc_00494B12: 898544FFFFFF          mov var_BC, eax
  loc_00494B18: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00494B1F: 7D23                  jge 00494B44h
  loc_00494B21: 6A10                  push 00000010h
  loc_00494B23: 687C9C4100            push 00419C7Ch
  loc_00494B28: 8B8548FFFFFF          mov eax, var_B8
  loc_00494B2E: 50                    push eax
  loc_00494B2F: 8B8D44FFFFFF          mov ecx, var_BC
  loc_00494B35: 51                    push ecx
  loc_00494B36: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00494B3C: 89851CFFFFFF          mov var_E4, eax
  loc_00494B42: EB0A                  jmp 00494B4Eh
  loc_00494B44: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_00494B4E: 8D4DD4                lea ecx, var_2C
  loc_00494B51: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00494B57: E9FD010000            jmp 00494D59h
  loc_00494B5C: C745FC07000000        mov var_4, 00000007h
  loc_00494B63: BA4C9C4100            mov edx, 00419C4Ch ; "cmdFechar_Click"
  loc_00494B68: 8D4DD8                lea ecx, var_28
  loc_00494B6B: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00494B71: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_00494B76: 8D4DDC                lea ecx, var_24
  loc_00494B79: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00494B7F: 8D55D8                lea edx, var_28
  loc_00494B82: 52                    push edx
  loc_00494B83: 8D45DC                lea eax, var_24
  loc_00494B86: 50                    push eax
  loc_00494B87: E8443E0400            call 004D89D0h
  loc_00494B8C: 898538FFFFFF          mov var_C8, eax
  loc_00494B92: 8D4DD8                lea ecx, var_28
  loc_00494B95: 51                    push ecx
  loc_00494B96: 8D55DC                lea edx, var_24
  loc_00494B99: 52                    push edx
  loc_00494B9A: 6A02                  push 00000002h
  loc_00494B9C: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00494BA2: 83C40C                add esp, 0000000Ch
  loc_00494BA5: 8B8538FFFFFF          mov eax, var_C8
  loc_00494BAB: 898518FFFFFF          mov var_E8, eax
  loc_00494BB1: 83BD18FFFFFF03        cmp var_E8, 00000003h
  loc_00494BB8: 7424                  jz 00494BDEh
  loc_00494BBA: 83BD18FFFFFF04        cmp var_E8, 00000004h
  loc_00494BC1: 0F8472010000          jz 00494D39h
  loc_00494BC7: 83BD18FFFFFF05        cmp var_E8, 00000005h
  loc_00494BCE: 0F8476010000          jz 00494D4Ah
  loc_00494BD4: E980010000            jmp 00494D59h
  loc_00494BD9: E97B010000            jmp 00494D59h
  loc_00494BDE: C745FC09000000        mov var_4, 00000009h
  loc_00494BE5: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00494BEB: 50                    push eax
  loc_00494BEC: 8D4DD0                lea ecx, var_30
  loc_00494BEF: 51                    push ecx
  loc_00494BF0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494BF6: 898540FFFFFF          mov var_C0, eax
  loc_00494BFC: C7459804000280        mov var_68, 80020004h
  loc_00494C03: C745900A000000        mov var_70, 0000000Ah
  loc_00494C0A: C745A804000280        mov var_58, 80020004h
  loc_00494C11: C745A00A000000        mov var_60, 0000000Ah
  loc_00494C18: C745B804000280        mov var_48, 80020004h
  loc_00494C1F: C745B00A000000        mov var_50, 0000000Ah
  loc_00494C26: C745C804000280        mov var_38, 80020004h
  loc_00494C2D: C745C00A000000        mov var_40, 0000000Ah
  loc_00494C34: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00494C3A: 50                    push eax
  loc_00494C3B: 8D55D4                lea edx, var_2C
  loc_00494C3E: 52                    push edx
  loc_00494C3F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00494C45: 898548FFFFFF          mov var_B8, eax
  loc_00494C4B: 8D854CFFFFFF          lea eax, var_B4
  loc_00494C51: 50                    push eax
  loc_00494C52: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00494C58: 8B11                  mov edx, [ecx]
  loc_00494C5A: 8B8548FFFFFF          mov eax, var_B8
  loc_00494C60: 50                    push eax
  loc_00494C61: FF521C                call [edx+0000001Ch]
loc_00494C64:   DBE2 fnclex
  loc_00494C66: 898544FFFFFF          mov var_BC, eax
  loc_00494C6C: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00494C73: 7D23                  jge 00494C98h
  loc_00494C75: 6A1C                  push 0000001Ch
  loc_00494C77: 68D4884100            push 004188D4h
  loc_00494C7C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_00494C82: 51                    push ecx
  loc_00494C83: 8B9544FFFFFF          mov edx, var_BC
  loc_00494C89: 52                    push edx
  loc_00494C8A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00494C90: 898514FFFFFF          mov var_EC, eax
  loc_00494C96: EB0A                  jmp 00494CA2h
  loc_00494C98: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_00494CA2: 8D4590                lea eax, var_70
  loc_00494CA5: 50                    push eax
  loc_00494CA6: 8D4DA0                lea ecx, var_60
  loc_00494CA9: 51                    push ecx
  loc_00494CAA: 8D55B0                lea edx, var_50
  loc_00494CAD: 52                    push edx
  loc_00494CAE: 8D45C0                lea eax, var_40
  loc_00494CB1: 50                    push eax
  loc_00494CB2: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_00494CB8: 51                    push ecx
  loc_00494CB9: 8B9540FFFFFF          mov edx, var_C0
  loc_00494CBF: 8B02                  mov eax, [edx]
  loc_00494CC1: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00494CC7: 51                    push ecx
  loc_00494CC8: FF5044                call [eax+00000044h]
loc_00494CCB:   DBE2 fnclex
  loc_00494CCD: 89853CFFFFFF          mov var_C4, eax
  loc_00494CD3: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00494CDA: 7D23                  jge 00494CFFh
  loc_00494CDC: 6A44                  push 00000044h
  loc_00494CDE: 68D4884100            push 004188D4h
  loc_00494CE3: 8B9540FFFFFF          mov edx, var_C0
  loc_00494CE9: 52                    push edx
  loc_00494CEA: 8B853CFFFFFF          mov eax, var_C4
  loc_00494CF0: 50                    push eax
  loc_00494CF1: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00494CF7: 898510FFFFFF          mov var_F0, eax
  loc_00494CFD: EB0A                  jmp 00494D09h
  loc_00494CFF: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_00494D09: 8D4DD0                lea ecx, var_30
  loc_00494D0C: 51                    push ecx
  loc_00494D0D: 8D55D4                lea edx, var_2C
  loc_00494D10: 52                    push edx
  loc_00494D11: 6A02                  push 00000002h
  loc_00494D13: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494D19: 83C40C                add esp, 0000000Ch
  loc_00494D1C: 8D4590                lea eax, var_70
  loc_00494D1F: 50                    push eax
  loc_00494D20: 8D4DA0                lea ecx, var_60
  loc_00494D23: 51                    push ecx
  loc_00494D24: 8D55B0                lea edx, var_50
  loc_00494D27: 52                    push edx
  loc_00494D28: 8D45C0                lea eax, var_40
  loc_00494D2B: 50                    push eax
  loc_00494D2C: 6A04                  push 00000004h
  loc_00494D2E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00494D34: 83C414                add esp, 00000014h
  loc_00494D37: EB20                  jmp 00494D59h
  loc_00494D39: C745FC0B000000        mov var_4, 0000000Bh
  loc_00494D40: 6AFE                  push FFFFFFFEh
  loc_00494D42: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00494D48: EB0F                  jmp 00494D59h
  loc_00494D4A: C745FC0D000000        mov var_4, 0000000Dh
  loc_00494D51: 6AFF                  push FFFFFFFFh
  loc_00494D53: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00494D59: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00494D5F: 68A94D4900            push 00494DA9h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_00494D64: EB42                  jmp 00494DA8h
  loc_00494D66: 8D4DD8                lea ecx, var_28
  loc_00494D69: 51                    push ecx
  loc_00494D6A: 8D55DC                lea edx, var_24
  loc_00494D6D: 52                    push edx
  loc_00494D6E: 6A02                  push 00000002h
  loc_00494D70: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00494D76: 83C40C                add esp, 0000000Ch
  loc_00494D79: 8D45D0                lea eax, var_30
  loc_00494D7C: 50                    push eax
  loc_00494D7D: 8D4DD4                lea ecx, var_2C
  loc_00494D80: 51                    push ecx
  loc_00494D81: 6A02                  push 00000002h
  loc_00494D83: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00494D89: 83C40C                add esp, 0000000Ch
  loc_00494D8C: 8D5590                lea edx, var_70
  loc_00494D8F: 52                    push edx
  loc_00494D90: 8D45A0                lea eax, var_60
  loc_00494D93: 50                    push eax
  loc_00494D94: 8D4DB0                lea ecx, var_50
  loc_00494D97: 51                    push ecx
  loc_00494D98: 8D55C0                lea edx, var_40
  loc_00494D9B: 52                    push edx
  loc_00494D9C: 6A04                  push 00000004h
  loc_00494D9E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00494DA4: 83C414                add esp, 00000014h
loc_00494DA7:   C3 ret
loc_00494DA8:   C3 ret
  loc_00494DA9: 8B4508                mov eax, arg_8
  loc_00494DAC: 8B08                  mov ecx, [eax]
  loc_00494DAE: 8B5508                mov edx, arg_8
  loc_00494DB1: 52                    push edx
  loc_00494DB2: FF5108                call [ecx+00000008h]
  loc_00494DB5: 8B45F0                mov eax, var_10
  loc_00494DB8: 8B4DE0                mov ecx, var_20
  loc_00494DBB: 64890D00000000        mov fs:[00000000h], ecx
  loc_00494DC2: 5F                    pop edi
  loc_00494DC3: 5E                    pop esi
  loc_00494DC4: 5B                    pop ebx
  loc_00494DC5: 8BE5                  mov esp, ebp
  loc_00494DC7: 5D                    pop ebp
  loc_00494DC8: C20400                retn 0004h
End Sub

Private Sub Proc_10_16_49BB10(arg_C, arg_10) '49BB10
  loc_0049BB10: 55                    push ebp
  loc_0049BB11: 8BEC                  mov ebp, esp
  loc_0049BB13: 83EC18                sub esp, 00000018h
  loc_0049BB16: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049BB1B: 64A100000000          mov eax, fs:[00000000h]
  loc_0049BB21: 50                    push eax
  loc_0049BB22: 64892500000000        mov fs:[00000000h], esp
  loc_0049BB29: B8A8020000            mov eax, 000002A8h
  loc_0049BB2E: E85D0BF7FF            call 0040C690h ; __vbaChkstk
  loc_0049BB33: 53                    push ebx
  loc_0049BB34: 56                    push esi
  loc_0049BB35: 57                    push edi
  loc_0049BB36: 8965E8                mov var_18, esp
  loc_0049BB39: C745ECA8504000        mov var_14, 004050A8h
  loc_0049BB40: C745F000000000        mov var_10, 00000000h
  loc_0049BB47: C745F400000000        mov var_C, 00000000h
  loc_0049BB4E: C745FC01000000        mov var_4, 00000001h
  loc_0049BB55: C745FC02000000        mov var_4, 00000002h
  loc_0049BB5C: 6A01                  push 00000001h
  loc_0049BB5E: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049BB64: C745FC05000000        mov var_4, 00000005h
  loc_0049BB6B: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_0049BB75: 8D85FCFEFFFF          lea eax, var_104
  loc_0049BB7B: 50                    push eax
  loc_0049BB7C: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_0049BB82: DD5DCC                fstp real8 ptr var_34
  loc_0049BB85: C745FC08000000        mov var_4, 00000008h
  loc_0049BB8C: 68ECA64100            push 0041A6ECh
  loc_0049BB91: FF15EC114000          call [004011ECh] ; __vbaNew
  loc_0049BB97: 50                    push eax
  loc_0049BB98: 8D4DD8                lea ecx, var_28
  loc_0049BB9B: 51                    push ecx
  loc_0049BB9C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049BBA2: C745FC0A000000        mov var_4, 0000000Ah
  loc_0049BBA9: 8B55D8                mov edx, var_28
  loc_0049BBAC: 52                    push edx
  loc_0049BBAD: 8D8548FEFFFF          lea eax, var_1B8
  loc_0049BBB3: 50                    push eax
  loc_0049BBB4: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0049BBBA: C745FC0C000000        mov var_4, 0000000Ch
  loc_0049BBC1: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_0049BBC8: 751C                  jnz 0049BBE6h
  loc_0049BBCA: 68A8C04D00            push 004DC0A8h
  loc_0049BBCF: 6854964100            push 00419654h
  loc_0049BBD4: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_0049BBDA: C78518FEFFFFA8C04D00  mov var_1E8, 004DC0A8h
  loc_0049BBE4: EB0A                  jmp 0049BBF0h
  loc_0049BBE6: C78518FEFFFFA8C04D00  mov var_1E8, 004DC0A8h
  loc_0049BBF0: 8B8D18FEFFFF          mov ecx, var_1E8
  loc_0049BBF6: 8B11                  mov edx, [ecx]
  loc_0049BBF8: 899504FFFFFF          mov var_FC, edx
  loc_0049BBFE: C785FCFEFFFF09000000  mov var_104, 00000009h
  loc_0049BC08: B810000000            mov eax, 00000010h
  loc_0049BC0D: E87E0AF7FF            call 0040C690h ; __vbaChkstk
  loc_0049BC12: 8BC4                  mov eax, esp
  loc_0049BC14: 8B8DFCFEFFFF          mov ecx, var_104
  loc_0049BC1A: 8908                  mov [eax], ecx
  loc_0049BC1C: 8B9500FFFFFF          mov edx, var_100
  loc_0049BC22: 895004                mov [eax+00000004h], edx
  loc_0049BC25: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0049BC2B: 894808                mov [eax+00000008h], ecx
  loc_0049BC2E: 8B9508FFFFFF          mov edx, var_F8
  loc_0049BC34: 89500C                mov [eax+0000000Ch], edx
  loc_0049BC37: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049BC3D: 8B08                  mov ecx, [eax]
  loc_0049BC3F: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BC45: 52                    push edx
  loc_0049BC46: FF512C                call [ecx+0000002Ch]
loc_0049BC49:   DBE2 fnclex
  loc_0049BC4B: 8985A4FEFFFF          mov var_15C, eax
  loc_0049BC51: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049BC58: 7D23                  jge 0049BC7Dh
  loc_0049BC5A: 6A2C                  push 0000002Ch
  loc_0049BC5C: 68CC9C4100            push 00419CCCh
  loc_0049BC61: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049BC67: 50                    push eax
  loc_0049BC68: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049BC6E: 51                    push ecx
  loc_0049BC6F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BC75: 898514FEFFFF          mov var_1EC, eax
  loc_0049BC7B: EB0A                  jmp 0049BC87h
  loc_0049BC7D: C78514FEFFFF00000000  mov var_1EC, 00000000h
  loc_0049BC87: C745FC0E000000        mov var_4, 0000000Eh
  loc_0049BC8E: 6A03                  push 00000003h
  loc_0049BC90: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BC96: 8B02                  mov eax, [edx]
  loc_0049BC98: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049BC9E: 51                    push ecx
  loc_0049BC9F: FF90F0000000          call [eax+000000F0h]
loc_0049BCA5:   DBE2 fnclex
  loc_0049BCA7: 8985A4FEFFFF          mov var_15C, eax
  loc_0049BCAD: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049BCB4: 7D26                  jge 0049BCDCh
  loc_0049BCB6: 68F0000000            push 000000F0h
  loc_0049BCBB: 68CC9C4100            push 00419CCCh
  loc_0049BCC0: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BCC6: 52                    push edx
  loc_0049BCC7: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049BCCD: 50                    push eax
  loc_0049BCCE: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BCD4: 898510FEFFFF          mov var_1F0, eax
  loc_0049BCDA: EB0A                  jmp 0049BCE6h
  loc_0049BCDC: C78510FEFFFF00000000  mov var_1F0, 00000000h
  loc_0049BCE6: C745FC10000000        mov var_4, 00000010h
  loc_0049BCED: 6A01                  push 00000001h
  loc_0049BCEF: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049BCF5: 8B11                  mov edx, [ecx]
  loc_0049BCF7: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049BCFD: 50                    push eax
  loc_0049BCFE: FF524C                call [edx+0000004Ch]
loc_0049BD01:   DBE2 fnclex
  loc_0049BD03: 8985A4FEFFFF          mov var_15C, eax
  loc_0049BD09: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049BD10: 7D23                  jge 0049BD35h
  loc_0049BD12: 6A4C                  push 0000004Ch
  loc_0049BD14: 68CC9C4100            push 00419CCCh
  loc_0049BD19: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049BD1F: 51                    push ecx
  loc_0049BD20: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049BD26: 52                    push edx
  loc_0049BD27: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BD2D: 89850CFEFFFF          mov var_1F4, eax
  loc_0049BD33: EB0A                  jmp 0049BD3Fh
  loc_0049BD35: C7850CFEFFFF00000000  mov var_1F4, 00000000h
  loc_0049BD3F: C745FC12000000        mov var_4, 00000012h
  loc_0049BD46: 6A04                  push 00000004h
  loc_0049BD48: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049BD4E: 8B08                  mov ecx, [eax]
  loc_0049BD50: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BD56: 52                    push edx
  loc_0049BD57: FF515C                call [ecx+0000005Ch]
loc_0049BD5A:   DBE2 fnclex
  loc_0049BD5C: 8985A4FEFFFF          mov var_15C, eax
  loc_0049BD62: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049BD69: 7D23                  jge 0049BD8Eh
  loc_0049BD6B: 6A5C                  push 0000005Ch
  loc_0049BD6D: 68CC9C4100            push 00419CCCh
  loc_0049BD72: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049BD78: 50                    push eax
  loc_0049BD79: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049BD7F: 51                    push ecx
  loc_0049BD80: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BD86: 898508FEFFFF          mov var_1F8, eax
  loc_0049BD8C: EB0A                  jmp 0049BD98h
  loc_0049BD8E: C78508FEFFFF00000000  mov var_1F8, 00000000h
  loc_0049BD98: C745FC14000000        mov var_4, 00000014h
  loc_0049BD9F: 8B550C                mov edx, arg_C
  loc_0049BDA2: 8B02                  mov eax, [edx]
  loc_0049BDA4: 8985F4FEFFFF          mov var_10C, eax
  loc_0049BDAA: 8B4A04                mov ecx, [edx+00000004h]
  loc_0049BDAD: 898DF8FEFFFF          mov var_108, ecx
  loc_0049BDB3: C785ECFEFFFF07800000  mov var_114, 00008007h
  loc_0049BDBD: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_0049BDC7: 8D95ECFEFFFF          lea edx, var_114
  loc_0049BDCD: 52                    push edx
  loc_0049BDCE: 8D85FCFEFFFF          lea eax, var_104
  loc_0049BDD4: 50                    push eax
  loc_0049BDD5: FF1598114000          call [00401198h] ; __vbaVarTstEq
  loc_0049BDDB: 0FBFC8                movsx ecx, ax
  loc_0049BDDE: 85C9                  test ecx, ecx
  loc_0049BDE0: 7461                  jz 0049BE43h
  loc_0049BDE2: C745FC16000000        mov var_4, 00000016h
  loc_0049BDE9: 680CC94100            push 0041C90Ch ; "Select Top 0 * From Programacao"
  loc_0049BDEE: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BDF4: 8B02                  mov eax, [edx]
  loc_0049BDF6: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049BDFC: 51                    push ecx
  loc_0049BDFD: FF5070                call [eax+00000070h]
loc_0049BE00:   DBE2 fnclex
  loc_0049BE02: 8985A4FEFFFF          mov var_15C, eax
  loc_0049BE08: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049BE0F: 7D23                  jge 0049BE34h
  loc_0049BE11: 6A70                  push 00000070h
  loc_0049BE13: 68CC9C4100            push 00419CCCh
  loc_0049BE18: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BE1E: 52                    push edx
  loc_0049BE1F: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049BE25: 50                    push eax
  loc_0049BE26: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BE2C: 898504FEFFFF          mov var_1FC, eax
  loc_0049BE32: EB0A                  jmp 0049BE3Eh
  loc_0049BE34: C78504FEFFFF00000000  mov var_1FC, 00000000h
  loc_0049BE3E: E924020000            jmp 0049C067h
  loc_0049BE43: C745FC1A000000        mov var_4, 0000001Ah
  loc_0049BE4A: 6A00                  push 00000000h
  loc_0049BE4C: 6A00                  push 00000000h
  loc_0049BE4E: 6A01                  push 00000001h
  loc_0049BE50: 6A00                  push 00000000h
  loc_0049BE52: 8D8D10FFFFFF          lea ecx, var_F0
  loc_0049BE58: 51                    push ecx
  loc_0049BE59: 6A10                  push 00000010h
  loc_0049BE5B: 6880080000            push 00000880h
  loc_0049BE60: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_0049BE66: 83C41C                add esp, 0000001Ch
  loc_0049BE69: 8B550C                mov edx, arg_C
  loc_0049BE6C: 899504FFFFFF          mov var_FC, edx
  loc_0049BE72: C785FCFEFFFF07400000  mov var_104, 00004007h
  loc_0049BE7C: 8D95FCFEFFFF          lea edx, var_104
  loc_0049BE82: 8B8510FFFFFF          mov eax, var_F0
  loc_0049BE88: 33C9                  xor ecx, ecx
  loc_0049BE8A: 2B4814                sub ecx, [eax+00000014h]
  loc_0049BE8D: C1E104                shl ecx, 04h
  loc_0049BE90: 8B8510FFFFFF          mov eax, var_F0
  loc_0049BE96: 8B400C                mov eax, [eax+0000000Ch]
  loc_0049BE99: 03C8                  add ecx, eax
  loc_0049BE9B: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0049BEA1: 8D8D10FFFFFF          lea ecx, var_F0
  loc_0049BEA7: 51                    push ecx
  loc_0049BEA8: E8E32A0100            call 004AE990h
  loc_0049BEAD: 8BD0                  mov edx, eax
  loc_0049BEAF: 8D4DC8                lea ecx, var_38
  loc_0049BEB2: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BEB8: 8D9510FFFFFF          lea edx, var_F0
  loc_0049BEBE: 52                    push edx
  loc_0049BEBF: 6A00                  push 00000000h
  loc_0049BEC1: FF1554114000          call [00401154h] ; __vbaErase
  loc_0049BEC7: 6A00                  push 00000000h
  loc_0049BEC9: 6A00                  push 00000000h
  loc_0049BECB: 6A01                  push 00000001h
  loc_0049BECD: 6A00                  push 00000000h
  loc_0049BECF: 8D850CFFFFFF          lea eax, var_F4
  loc_0049BED5: 50                    push eax
  loc_0049BED6: 6A10                  push 00000010h
  loc_0049BED8: 6880080000            push 00000880h
  loc_0049BEDD: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_0049BEE3: 83C41C                add esp, 0000001Ch
  loc_0049BEE6: 8B4D10                mov ecx, arg_10
  loc_0049BEE9: 898DF4FEFFFF          mov var_10C, ecx
  loc_0049BEEF: C785ECFEFFFF07400000  mov var_114, 00004007h
  loc_0049BEF9: 8D95ECFEFFFF          lea edx, var_114
  loc_0049BEFF: 8B850CFFFFFF          mov eax, var_F4
  loc_0049BF05: 33C9                  xor ecx, ecx
  loc_0049BF07: 2B4814                sub ecx, [eax+00000014h]
  loc_0049BF0A: C1E104                shl ecx, 04h
  loc_0049BF0D: 8B850CFFFFFF          mov eax, var_F4
  loc_0049BF13: 8B400C                mov eax, [eax+0000000Ch]
  loc_0049BF16: 03C8                  add ecx, eax
  loc_0049BF18: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0049BF1E: 8D8D0CFFFFFF          lea ecx, var_F4
  loc_0049BF24: 51                    push ecx
  loc_0049BF25: E8662A0100            call 004AE990h
  loc_0049BF2A: 8BD0                  mov edx, eax
  loc_0049BF2C: 8D4DB8                lea ecx, var_48
  loc_0049BF2F: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BF35: 8D950CFFFFFF          lea edx, var_F4
  loc_0049BF3B: 52                    push edx
  loc_0049BF3C: 6A00                  push 00000000h
  loc_0049BF3E: FF1554114000          call [00401154h] ; __vbaErase
  loc_0049BF44: 6850C94100            push 0041C950h ; "Select * From Programacao "
  loc_0049BF49: 688CC94100            push 0041C98Ch ; "Where Data >= "
  loc_0049BF4E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BF54: 8BD0                  mov edx, eax
  loc_0049BF56: 8D4DC4                lea ecx, var_3C
  loc_0049BF59: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BF5F: 50                    push eax
  loc_0049BF60: 8B45C8                mov eax, var_38
  loc_0049BF63: 50                    push eax
  loc_0049BF64: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BF6A: 8BD0                  mov edx, eax
  loc_0049BF6C: 8D4DC0                lea ecx, var_40
  loc_0049BF6F: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BF75: 50                    push eax
  loc_0049BF76: 68C8B44100            push 0041B4C8h ; " and "
  loc_0049BF7B: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BF81: 8BD0                  mov edx, eax
  loc_0049BF83: 8D4DBC                lea ecx, var_44
  loc_0049BF86: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BF8C: 50                    push eax
  loc_0049BF8D: 68D4D74100            push 0041D7D4h ; "Data <= "
  loc_0049BF92: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BF98: 8BD0                  mov edx, eax
  loc_0049BF9A: 8D4DB4                lea ecx, var_4C
  loc_0049BF9D: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BFA3: 50                    push eax
  loc_0049BFA4: 8B4DB8                mov ecx, var_48
  loc_0049BFA7: 51                    push ecx
  loc_0049BFA8: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BFAE: 8BD0                  mov edx, eax
  loc_0049BFB0: 8D4DB0                lea ecx, var_50
  loc_0049BFB3: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BFB9: 50                    push eax
  loc_0049BFBA: 681C964100            push 0041961Ch
  loc_0049BFBF: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BFC5: 8BD0                  mov edx, eax
  loc_0049BFC7: 8D4DAC                lea ecx, var_54
  loc_0049BFCA: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BFD0: 50                    push eax
  loc_0049BFD1: 68ECD74100            push 0041D7ECh ; "Order By Data"
  loc_0049BFD6: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049BFDC: 8BD0                  mov edx, eax
  loc_0049BFDE: 8D4DA8                lea ecx, var_58
  loc_0049BFE1: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049BFE7: 50                    push eax
  loc_0049BFE8: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049BFEE: 8B02                  mov eax, [edx]
  loc_0049BFF0: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049BFF6: 51                    push ecx
  loc_0049BFF7: FF5070                call [eax+00000070h]
loc_0049BFFA:   DBE2 fnclex
  loc_0049BFFC: 8985A4FEFFFF          mov var_15C, eax
  loc_0049C002: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049C009: 7D23                  jge 0049C02Eh
  loc_0049C00B: 6A70                  push 00000070h
  loc_0049C00D: 68CC9C4100            push 00419CCCh
  loc_0049C012: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C018: 52                    push edx
  loc_0049C019: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049C01F: 50                    push eax
  loc_0049C020: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C026: 898500FEFFFF          mov var_200, eax
  loc_0049C02C: EB0A                  jmp 0049C038h
  loc_0049C02E: C78500FEFFFF00000000  mov var_200, 00000000h
  loc_0049C038: 8D4DA8                lea ecx, var_58
  loc_0049C03B: 51                    push ecx
  loc_0049C03C: 8D55AC                lea edx, var_54
  loc_0049C03F: 52                    push edx
  loc_0049C040: 8D45B0                lea eax, var_50
  loc_0049C043: 50                    push eax
  loc_0049C044: 8D4DB8                lea ecx, var_48
  loc_0049C047: 51                    push ecx
  loc_0049C048: 8D55B4                lea edx, var_4C
  loc_0049C04B: 52                    push edx
  loc_0049C04C: 8D45BC                lea eax, var_44
  loc_0049C04F: 50                    push eax
  loc_0049C050: 8D4DC0                lea ecx, var_40
  loc_0049C053: 51                    push ecx
  loc_0049C054: 8D55C8                lea edx, var_38
  loc_0049C057: 52                    push edx
  loc_0049C058: 8D45C4                lea eax, var_3C
  loc_0049C05B: 50                    push eax
  loc_0049C05C: 6A09                  push 00000009h
  loc_0049C05E: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049C064: 83C428                add esp, 00000028h
  loc_0049C067: C745FC1E000000        mov var_4, 0000001Eh
  loc_0049C06E: C785F4FEFFFF04000280  mov var_10C, 80020004h
  loc_0049C078: C785ECFEFFFF0A000000  mov var_114, 0000000Ah
  loc_0049C082: C78504FFFFFF04000280  mov var_FC, 80020004h
  loc_0049C08C: C785FCFEFFFF0A000000  mov var_104, 0000000Ah
  loc_0049C096: 6AFF                  push FFFFFFFFh
  loc_0049C098: 6AFF                  push FFFFFFFFh
  loc_0049C09A: 6AFF                  push FFFFFFFFh
  loc_0049C09C: B810000000            mov eax, 00000010h
  loc_0049C0A1: E8EA05F7FF            call 0040C690h ; __vbaChkstk
  loc_0049C0A6: 8BCC                  mov ecx, esp
  loc_0049C0A8: 8B95ECFEFFFF          mov edx, var_114
  loc_0049C0AE: 8911                  mov [ecx], edx
  loc_0049C0B0: 8B85F0FEFFFF          mov eax, var_110
  loc_0049C0B6: 894104                mov [ecx+00000004h], eax
  loc_0049C0B9: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049C0BF: 895108                mov [ecx+00000008h], edx
  loc_0049C0C2: 8B85F8FEFFFF          mov eax, var_108
  loc_0049C0C8: 89410C                mov [ecx+0000000Ch], eax
  loc_0049C0CB: B810000000            mov eax, 00000010h
  loc_0049C0D0: E8BB05F7FF            call 0040C690h ; __vbaChkstk
  loc_0049C0D5: 8BCC                  mov ecx, esp
  loc_0049C0D7: 8B95FCFEFFFF          mov edx, var_104
  loc_0049C0DD: 8911                  mov [ecx], edx
  loc_0049C0DF: 8B8500FFFFFF          mov eax, var_100
  loc_0049C0E5: 894104                mov [ecx+00000004h], eax
  loc_0049C0E8: 8B9504FFFFFF          mov edx, var_FC
  loc_0049C0EE: 895108                mov [ecx+00000008h], edx
  loc_0049C0F1: 8B8508FFFFFF          mov eax, var_F8
  loc_0049C0F7: 89410C                mov [ecx+0000000Ch], eax
  loc_0049C0FA: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C100: 8B11                  mov edx, [ecx]
  loc_0049C102: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049C108: 50                    push eax
  loc_0049C109: FF92A0000000          call [edx+000000A0h]
loc_0049C10F:   DBE2 fnclex
  loc_0049C111: 8985A4FEFFFF          mov var_15C, eax
  loc_0049C117: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049C11E: 7D26                  jge 0049C146h
  loc_0049C120: 68A0000000            push 000000A0h
  loc_0049C125: 68CC9C4100            push 00419CCCh
  loc_0049C12A: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C130: 51                    push ecx
  loc_0049C131: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049C137: 52                    push edx
  loc_0049C138: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C13E: 8985FCFDFFFF          mov var_204, eax
  loc_0049C144: EB0A                  jmp 0049C150h
  loc_0049C146: C785FCFDFFFF00000000  mov var_204, 00000000h
  loc_0049C150: C745FC20000000        mov var_4, 00000020h
  loc_0049C157: C7857CFFFFFF00000000  mov var_84, 00000000h
  loc_0049C161: C78574FFFFFF09000000  mov var_8C, 00000009h
  loc_0049C16B: B810000000            mov eax, 00000010h
  loc_0049C170: E81B05F7FF            call 0040C690h ; __vbaChkstk
  loc_0049C175: 8BC4                  mov eax, esp
  loc_0049C177: 8B8D74FFFFFF          mov ecx, var_8C
  loc_0049C17D: 8908                  mov [eax], ecx
  loc_0049C17F: 8B9578FFFFFF          mov edx, var_88
  loc_0049C185: 895004                mov [eax+00000004h], edx
  loc_0049C188: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0049C18E: 894808                mov [eax+00000008h], ecx
  loc_0049C191: 8B5580                mov edx, var_80
  loc_0049C194: 89500C                mov [eax+0000000Ch], edx
  loc_0049C197: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049C19D: 8B08                  mov ecx, [eax]
  loc_0049C19F: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C1A5: 52                    push edx
  loc_0049C1A6: FF512C                call [ecx+0000002Ch]
loc_0049C1A9:   DBE2 fnclex
  loc_0049C1AB: 8985A4FEFFFF          mov var_15C, eax
  loc_0049C1B1: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049C1B8: 7D23                  jge 0049C1DDh
  loc_0049C1BA: 6A2C                  push 0000002Ch
  loc_0049C1BC: 68CC9C4100            push 00419CCCh
  loc_0049C1C1: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049C1C7: 50                    push eax
  loc_0049C1C8: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049C1CE: 51                    push ecx
  loc_0049C1CF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C1D5: 8985F8FDFFFF          mov var_208, eax
  loc_0049C1DB: EB0A                  jmp 0049C1E7h
  loc_0049C1DD: C785F8FDFFFF00000000  mov var_208, 00000000h
  loc_0049C1E7: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049C1ED: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049C1F3: C745FC22000000        mov var_4, 00000022h
  loc_0049C1FA: 68ECA64100            push 0041A6ECh
  loc_0049C1FF: FF15EC114000          call [004011ECh] ; __vbaNew
  loc_0049C205: 50                    push eax
  loc_0049C206: 8D55A4                lea edx, var_5C
  loc_0049C209: 52                    push edx
  loc_0049C20A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049C210: 50                    push eax
  loc_0049C211: 8B4508                mov eax, arg_8
  loc_0049C214: 83C034                add eax, 00000034h
  loc_0049C217: 50                    push eax
  loc_0049C218: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0049C21E: 8D4DA4                lea ecx, var_5C
  loc_0049C221: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049C227: C745FC25000000        mov var_4, 00000025h
  loc_0049C22E: 8D4DA4                lea ecx, var_5C
  loc_0049C231: 51                    push ecx
  loc_0049C232: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C238: 8B02                  mov eax, [edx]
  loc_0049C23A: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C240: 51                    push ecx
  loc_0049C241: FF5054                call [eax+00000054h]
loc_0049C244:   DBE2 fnclex
  loc_0049C246: 8985A4FEFFFF          mov var_15C, eax
  loc_0049C24C: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049C253: 7D23                  jge 0049C278h
  loc_0049C255: 6A54                  push 00000054h
  loc_0049C257: 68CC9C4100            push 00419CCCh
  loc_0049C25C: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C262: 52                    push edx
  loc_0049C263: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049C269: 50                    push eax
  loc_0049C26A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C270: 8985F4FDFFFF          mov var_20C, eax
  loc_0049C276: EB0A                  jmp 0049C282h
  loc_0049C278: C785F4FDFFFF00000000  mov var_20C, 00000000h
  loc_0049C282: 8B4DA4                mov ecx, var_5C
  loc_0049C285: 898DA0FEFFFF          mov var_160, ecx
  loc_0049C28B: 8D95B0FEFFFF          lea edx, var_150
  loc_0049C291: 52                    push edx
  loc_0049C292: 8B85A0FEFFFF          mov eax, var_160
  loc_0049C298: 8B08                  mov ecx, [eax]
  loc_0049C29A: 8B95A0FEFFFF          mov edx, var_160
  loc_0049C2A0: 52                    push edx
  loc_0049C2A1: FF511C                call [ecx+0000001Ch]
loc_0049C2A4:   DBE2 fnclex
  loc_0049C2A6: 89859CFEFFFF          mov var_164, eax
  loc_0049C2AC: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049C2B3: 7D23                  jge 0049C2D8h
  loc_0049C2B5: 6A1C                  push 0000001Ch
  loc_0049C2B7: 6808D84100            push 0041D808h
  loc_0049C2BC: 8B85A0FEFFFF          mov eax, var_160
  loc_0049C2C2: 50                    push eax
  loc_0049C2C3: 8B8D9CFEFFFF          mov ecx, var_164
  loc_0049C2C9: 51                    push ecx
  loc_0049C2CA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C2D0: 8985F0FDFFFF          mov var_210, eax
  loc_0049C2D6: EB0A                  jmp 0049C2E2h
  loc_0049C2D8: C785F0FDFFFF00000000  mov var_210, 00000000h
  loc_0049C2E2: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0049C2E8: 83E901                sub ecx, 00000001h
  loc_0049C2EB: 0F809A1D0000          jo 0049E08Bh
  loc_0049C2F1: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_0049C2F7: 66898540FEFFFF        mov var_1C0, ax
  loc_0049C2FE: 66C78544FEFFFF0100    mov var_1BC, 0001h
  loc_0049C307: 66C745D40000          mov var_2C, 0000h
  loc_0049C30D: 8D4DA4                lea ecx, var_5C
  loc_0049C310: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049C316: EB15                  jmp 0049C32Dh
  loc_0049C318: 668B55D4              mov dx, var_2C
  loc_0049C31C: 66039544FEFFFF        add dx, var_1BC
  loc_0049C323: 0F80621D0000          jo 0049E08Bh
  loc_0049C329: 668955D4              mov var_2C, dx
  loc_0049C32D: 668B45D4              mov ax, var_2C
  loc_0049C331: 663B8540FEFFFF        cmp ax, var_1C0
  loc_0049C338: 0F8FA5060000          jg 0049C9E3h
  loc_0049C33E: C745FC27000000        mov var_4, 00000027h
  loc_0049C345: 8D4DA4                lea ecx, var_5C
  loc_0049C348: 51                    push ecx
  loc_0049C349: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C34F: 8B02                  mov eax, [edx]
  loc_0049C351: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C357: 51                    push ecx
  loc_0049C358: FF5054                call [eax+00000054h]
loc_0049C35B:   DBE2 fnclex
  loc_0049C35D: 8985A4FEFFFF          mov var_15C, eax
  loc_0049C363: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049C36A: 7D23                  jge 0049C38Fh
  loc_0049C36C: 6A54                  push 00000054h
  loc_0049C36E: 68CC9C4100            push 00419CCCh
  loc_0049C373: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C379: 52                    push edx
  loc_0049C37A: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049C380: 50                    push eax
  loc_0049C381: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C387: 8985ECFDFFFF          mov var_214, eax
  loc_0049C38D: EB0A                  jmp 0049C399h
  loc_0049C38F: C785ECFDFFFF00000000  mov var_214, 00000000h
  loc_0049C399: 8B4DA4                mov ecx, var_5C
  loc_0049C39C: 898DA0FEFFFF          mov var_160, ecx
  loc_0049C3A2: 668B55D4              mov dx, var_2C
  loc_0049C3A6: 66899504FFFFFF        mov var_FC, dx
  loc_0049C3AD: C785FCFEFFFF02000000  mov var_104, 00000002h
  loc_0049C3B7: 8D45A0                lea eax, var_60
  loc_0049C3BA: 50                    push eax
  loc_0049C3BB: B810000000            mov eax, 00000010h
  loc_0049C3C0: E8CB02F7FF            call 0040C690h ; __vbaChkstk
  loc_0049C3C5: 8BCC                  mov ecx, esp
  loc_0049C3C7: 8B95FCFEFFFF          mov edx, var_104
  loc_0049C3CD: 8911                  mov [ecx], edx
  loc_0049C3CF: 8B8500FFFFFF          mov eax, var_100
  loc_0049C3D5: 894104                mov [ecx+00000004h], eax
  loc_0049C3D8: 8B9504FFFFFF          mov edx, var_FC
  loc_0049C3DE: 895108                mov [ecx+00000008h], edx
  loc_0049C3E1: 8B8508FFFFFF          mov eax, var_F8
  loc_0049C3E7: 89410C                mov [ecx+0000000Ch], eax
  loc_0049C3EA: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049C3F0: 8B11                  mov edx, [ecx]
  loc_0049C3F2: 8B85A0FEFFFF          mov eax, var_160
  loc_0049C3F8: 50                    push eax
  loc_0049C3F9: FF5228                call [edx+00000028h]
loc_0049C3FC:   DBE2 fnclex
  loc_0049C3FE: 89859CFEFFFF          mov var_164, eax
  loc_0049C404: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049C40B: 7D23                  jge 0049C430h
  loc_0049C40D: 6A28                  push 00000028h
  loc_0049C40F: 689C9D4100            push 00419D9Ch
  loc_0049C414: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049C41A: 51                    push ecx
  loc_0049C41B: 8B959CFEFFFF          mov edx, var_164
  loc_0049C421: 52                    push edx
  loc_0049C422: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C428: 8985E8FDFFFF          mov var_218, eax
  loc_0049C42E: EB0A                  jmp 0049C43Ah
  loc_0049C430: C785E8FDFFFF00000000  mov var_218, 00000000h
  loc_0049C43A: 8B45A0                mov eax, var_60
  loc_0049C43D: 898598FEFFFF          mov var_168, eax
  loc_0049C443: 8D4DC8                lea ecx, var_38
  loc_0049C446: 51                    push ecx
  loc_0049C447: 8B9598FEFFFF          mov edx, var_168
  loc_0049C44D: 8B02                  mov eax, [edx]
  loc_0049C44F: 8B8D98FEFFFF          mov ecx, var_168
  loc_0049C455: 51                    push ecx
  loc_0049C456: FF502C                call [eax+0000002Ch]
loc_0049C459:   DBE2 fnclex
  loc_0049C45B: 898594FEFFFF          mov var_16C, eax
  loc_0049C461: 83BD94FEFFFF00        cmp var_16C, 00000000h
  loc_0049C468: 7D23                  jge 0049C48Dh
  loc_0049C46A: 6A2C                  push 0000002Ch
  loc_0049C46C: 68DC9C4100            push 00419CDCh
  loc_0049C471: 8B9598FEFFFF          mov edx, var_168
  loc_0049C477: 52                    push edx
  loc_0049C478: 8B8594FEFFFF          mov eax, var_16C
  loc_0049C47E: 50                    push eax
  loc_0049C47F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C485: 8985E4FDFFFF          mov var_21C, eax
  loc_0049C48B: EB0A                  jmp 0049C497h
  loc_0049C48D: C785E4FDFFFF00000000  mov var_21C, 00000000h
  loc_0049C497: 8D4D9C                lea ecx, var_64
  loc_0049C49A: 51                    push ecx
  loc_0049C49B: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C4A1: 8B02                  mov eax, [edx]
  loc_0049C4A3: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C4A9: 51                    push ecx
  loc_0049C4AA: FF5054                call [eax+00000054h]
loc_0049C4AD:   DBE2 fnclex
  loc_0049C4AF: 898590FEFFFF          mov var_170, eax
  loc_0049C4B5: 83BD90FEFFFF00        cmp var_170, 00000000h
  loc_0049C4BC: 7D23                  jge 0049C4E1h
  loc_0049C4BE: 6A54                  push 00000054h
  loc_0049C4C0: 68CC9C4100            push 00419CCCh
  loc_0049C4C5: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C4CB: 52                    push edx
  loc_0049C4CC: 8B8590FEFFFF          mov eax, var_170
  loc_0049C4D2: 50                    push eax
  loc_0049C4D3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C4D9: 8985E0FDFFFF          mov var_220, eax
  loc_0049C4DF: EB0A                  jmp 0049C4EBh
  loc_0049C4E1: C785E0FDFFFF00000000  mov var_220, 00000000h
  loc_0049C4EB: 8B4D9C                mov ecx, var_64
  loc_0049C4EE: 898D8CFEFFFF          mov var_174, ecx
  loc_0049C4F4: 668B55D4              mov dx, var_2C
  loc_0049C4F8: 668995F4FEFFFF        mov var_10C, dx
  loc_0049C4FF: C785ECFEFFFF02000000  mov var_114, 00000002h
  loc_0049C509: 8D4598                lea eax, var_68
  loc_0049C50C: 50                    push eax
  loc_0049C50D: B810000000            mov eax, 00000010h
  loc_0049C512: E87901F7FF            call 0040C690h ; __vbaChkstk
  loc_0049C517: 8BCC                  mov ecx, esp
  loc_0049C519: 8B95ECFEFFFF          mov edx, var_114
  loc_0049C51F: 8911                  mov [ecx], edx
  loc_0049C521: 8B85F0FEFFFF          mov eax, var_110
  loc_0049C527: 894104                mov [ecx+00000004h], eax
  loc_0049C52A: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049C530: 895108                mov [ecx+00000008h], edx
  loc_0049C533: 8B85F8FEFFFF          mov eax, var_108
  loc_0049C539: 89410C                mov [ecx+0000000Ch], eax
  loc_0049C53C: 8B8D8CFEFFFF          mov ecx, var_174
  loc_0049C542: 8B11                  mov edx, [ecx]
  loc_0049C544: 8B858CFEFFFF          mov eax, var_174
  loc_0049C54A: 50                    push eax
  loc_0049C54B: FF5228                call [edx+00000028h]
loc_0049C54E:   DBE2 fnclex
  loc_0049C550: 898588FEFFFF          mov var_178, eax
  loc_0049C556: 83BD88FEFFFF00        cmp var_178, 00000000h
  loc_0049C55D: 7D23                  jge 0049C582h
  loc_0049C55F: 6A28                  push 00000028h
  loc_0049C561: 689C9D4100            push 00419D9Ch
  loc_0049C566: 8B8D8CFEFFFF          mov ecx, var_174
  loc_0049C56C: 51                    push ecx
  loc_0049C56D: 8B9588FEFFFF          mov edx, var_178
  loc_0049C573: 52                    push edx
  loc_0049C574: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C57A: 8985DCFDFFFF          mov var_224, eax
  loc_0049C580: EB0A                  jmp 0049C58Ch
  loc_0049C582: C785DCFDFFFF00000000  mov var_224, 00000000h
  loc_0049C58C: 8B4598                mov eax, var_68
  loc_0049C58F: 898584FEFFFF          mov var_17C, eax
  loc_0049C595: 8D8DB0FEFFFF          lea ecx, var_150
  loc_0049C59B: 51                    push ecx
  loc_0049C59C: 8B9584FEFFFF          mov edx, var_17C
  loc_0049C5A2: 8B02                  mov eax, [edx]
  loc_0049C5A4: 8B8D84FEFFFF          mov ecx, var_17C
  loc_0049C5AA: 51                    push ecx
  loc_0049C5AB: FF5030                call [eax+00000030h]
loc_0049C5AE:   DBE2 fnclex
  loc_0049C5B0: 898580FEFFFF          mov var_180, eax
  loc_0049C5B6: 83BD80FEFFFF00        cmp var_180, 00000000h
  loc_0049C5BD: 7D23                  jge 0049C5E2h
  loc_0049C5BF: 6A30                  push 00000030h
  loc_0049C5C1: 68DC9C4100            push 00419CDCh
  loc_0049C5C6: 8B9584FEFFFF          mov edx, var_17C
  loc_0049C5CC: 52                    push edx
  loc_0049C5CD: 8B8580FEFFFF          mov eax, var_180
  loc_0049C5D3: 50                    push eax
  loc_0049C5D4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C5DA: 8985D8FDFFFF          mov var_228, eax
  loc_0049C5E0: EB0A                  jmp 0049C5ECh
  loc_0049C5E2: C785D8FDFFFF00000000  mov var_228, 00000000h
  loc_0049C5EC: 8D4D94                lea ecx, var_6C
  loc_0049C5EF: 51                    push ecx
  loc_0049C5F0: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C5F6: 8B02                  mov eax, [edx]
  loc_0049C5F8: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C5FE: 51                    push ecx
  loc_0049C5FF: FF5054                call [eax+00000054h]
loc_0049C602:   DBE2 fnclex
  loc_0049C604: 89857CFEFFFF          mov var_184, eax
  loc_0049C60A: 83BD7CFEFFFF00        cmp var_184, 00000000h
  loc_0049C611: 7D23                  jge 0049C636h
  loc_0049C613: 6A54                  push 00000054h
  loc_0049C615: 68CC9C4100            push 00419CCCh
  loc_0049C61A: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C620: 52                    push edx
  loc_0049C621: 8B857CFEFFFF          mov eax, var_184
  loc_0049C627: 50                    push eax
  loc_0049C628: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C62E: 8985D4FDFFFF          mov var_22C, eax
  loc_0049C634: EB0A                  jmp 0049C640h
  loc_0049C636: C785D4FDFFFF00000000  mov var_22C, 00000000h
  loc_0049C640: 8B4D94                mov ecx, var_6C
  loc_0049C643: 898D78FEFFFF          mov var_188, ecx
  loc_0049C649: 668B55D4              mov dx, var_2C
  loc_0049C64D: 668995E4FEFFFF        mov var_11C, dx
  loc_0049C654: C785DCFEFFFF02000000  mov var_124, 00000002h
  loc_0049C65E: 8D4590                lea eax, var_70
  loc_0049C661: 50                    push eax
  loc_0049C662: B810000000            mov eax, 00000010h
  loc_0049C667: E82400F7FF            call 0040C690h ; __vbaChkstk
  loc_0049C66C: 8BCC                  mov ecx, esp
  loc_0049C66E: 8B95DCFEFFFF          mov edx, var_124
  loc_0049C674: 8911                  mov [ecx], edx
  loc_0049C676: 8B85E0FEFFFF          mov eax, var_120
  loc_0049C67C: 894104                mov [ecx+00000004h], eax
  loc_0049C67F: 8B95E4FEFFFF          mov edx, var_11C
  loc_0049C685: 895108                mov [ecx+00000008h], edx
  loc_0049C688: 8B85E8FEFFFF          mov eax, var_118
  loc_0049C68E: 89410C                mov [ecx+0000000Ch], eax
  loc_0049C691: 8B8D78FEFFFF          mov ecx, var_188
  loc_0049C697: 8B11                  mov edx, [ecx]
  loc_0049C699: 8B8578FEFFFF          mov eax, var_188
  loc_0049C69F: 50                    push eax
  loc_0049C6A0: FF5228                call [edx+00000028h]
loc_0049C6A3:   DBE2 fnclex
  loc_0049C6A5: 898574FEFFFF          mov var_18C, eax
  loc_0049C6AB: 83BD74FEFFFF00        cmp var_18C, 00000000h
  loc_0049C6B2: 7D23                  jge 0049C6D7h
  loc_0049C6B4: 6A28                  push 00000028h
  loc_0049C6B6: 689C9D4100            push 00419D9Ch
  loc_0049C6BB: 8B8D78FEFFFF          mov ecx, var_188
  loc_0049C6C1: 51                    push ecx
  loc_0049C6C2: 8B9574FEFFFF          mov edx, var_18C
  loc_0049C6C8: 52                    push edx
  loc_0049C6C9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C6CF: 8985D0FDFFFF          mov var_230, eax
  loc_0049C6D5: EB0A                  jmp 0049C6E1h
  loc_0049C6D7: C785D0FDFFFF00000000  mov var_230, 00000000h
  loc_0049C6E1: 8B4590                mov eax, var_70
  loc_0049C6E4: 898570FEFFFF          mov var_190, eax
  loc_0049C6EA: 8D8DACFEFFFF          lea ecx, var_154
  loc_0049C6F0: 51                    push ecx
  loc_0049C6F1: 8B9570FEFFFF          mov edx, var_190
  loc_0049C6F7: 8B02                  mov eax, [edx]
  loc_0049C6F9: 8B8D70FEFFFF          mov ecx, var_190
  loc_0049C6FF: 51                    push ecx
  loc_0049C700: FF5028                call [eax+00000028h]
loc_0049C703:   DBE2 fnclex
  loc_0049C705: 89856CFEFFFF          mov var_194, eax
  loc_0049C70B: 83BD6CFEFFFF00        cmp var_194, 00000000h
  loc_0049C712: 7D23                  jge 0049C737h
  loc_0049C714: 6A28                  push 00000028h
  loc_0049C716: 68DC9C4100            push 00419CDCh
  loc_0049C71B: 8B9570FEFFFF          mov edx, var_190
  loc_0049C721: 52                    push edx
  loc_0049C722: 8B856CFEFFFF          mov eax, var_194
  loc_0049C728: 50                    push eax
  loc_0049C729: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C72F: 8985CCFDFFFF          mov var_234, eax
  loc_0049C735: EB0A                  jmp 0049C741h
  loc_0049C737: C785CCFDFFFF00000000  mov var_234, 00000000h
  loc_0049C741: 8D4D8C                lea ecx, var_74
  loc_0049C744: 51                    push ecx
  loc_0049C745: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C74B: 8B02                  mov eax, [edx]
  loc_0049C74D: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049C753: 51                    push ecx
  loc_0049C754: FF5054                call [eax+00000054h]
loc_0049C757:   DBE2 fnclex
  loc_0049C759: 898568FEFFFF          mov var_198, eax
  loc_0049C75F: 83BD68FEFFFF00        cmp var_198, 00000000h
  loc_0049C766: 7D23                  jge 0049C78Bh
  loc_0049C768: 6A54                  push 00000054h
  loc_0049C76A: 68CC9C4100            push 00419CCCh
  loc_0049C76F: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049C775: 52                    push edx
  loc_0049C776: 8B8568FEFFFF          mov eax, var_198
  loc_0049C77C: 50                    push eax
  loc_0049C77D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C783: 8985C8FDFFFF          mov var_238, eax
  loc_0049C789: EB0A                  jmp 0049C795h
  loc_0049C78B: C785C8FDFFFF00000000  mov var_238, 00000000h
  loc_0049C795: 8B4D8C                mov ecx, var_74
  loc_0049C798: 898D64FEFFFF          mov var_19C, ecx
  loc_0049C79E: 668B55D4              mov dx, var_2C
  loc_0049C7A2: 668995D4FEFFFF        mov var_12C, dx
  loc_0049C7A9: C785CCFEFFFF02000000  mov var_134, 00000002h
  loc_0049C7B3: 8D4588                lea eax, var_78
  loc_0049C7B6: 50                    push eax
  loc_0049C7B7: B810000000            mov eax, 00000010h
  loc_0049C7BC: E8CFFEF6FF            call 0040C690h ; __vbaChkstk
  loc_0049C7C1: 8BCC                  mov ecx, esp
  loc_0049C7C3: 8B95CCFEFFFF          mov edx, var_134
  loc_0049C7C9: 8911                  mov [ecx], edx
  loc_0049C7CB: 8B85D0FEFFFF          mov eax, var_130
  loc_0049C7D1: 894104                mov [ecx+00000004h], eax
  loc_0049C7D4: 8B95D4FEFFFF          mov edx, var_12C
  loc_0049C7DA: 895108                mov [ecx+00000008h], edx
  loc_0049C7DD: 8B85D8FEFFFF          mov eax, var_128
  loc_0049C7E3: 89410C                mov [ecx+0000000Ch], eax
  loc_0049C7E6: 8B8D64FEFFFF          mov ecx, var_19C
  loc_0049C7EC: 8B11                  mov edx, [ecx]
  loc_0049C7EE: 8B8564FEFFFF          mov eax, var_19C
  loc_0049C7F4: 50                    push eax
  loc_0049C7F5: FF5228                call [edx+00000028h]
loc_0049C7F8:   DBE2 fnclex
  loc_0049C7FA: 898560FEFFFF          mov var_1A0, eax
  loc_0049C800: 83BD60FEFFFF00        cmp var_1A0, 00000000h
  loc_0049C807: 7D23                  jge 0049C82Ch
  loc_0049C809: 6A28                  push 00000028h
  loc_0049C80B: 689C9D4100            push 00419D9Ch
  loc_0049C810: 8B8D64FEFFFF          mov ecx, var_19C
  loc_0049C816: 51                    push ecx
  loc_0049C817: 8B9560FEFFFF          mov edx, var_1A0
  loc_0049C81D: 52                    push edx
  loc_0049C81E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C824: 8985C4FDFFFF          mov var_23C, eax
  loc_0049C82A: EB0A                  jmp 0049C836h
  loc_0049C82C: C785C4FDFFFF00000000  mov var_23C, 00000000h
  loc_0049C836: 8B4588                mov eax, var_78
  loc_0049C839: 89855CFEFFFF          mov var_1A4, eax
  loc_0049C83F: 8D8DA8FEFFFF          lea ecx, var_158
  loc_0049C845: 51                    push ecx
  loc_0049C846: 8B955CFEFFFF          mov edx, var_1A4
  loc_0049C84C: 8B02                  mov eax, [edx]
  loc_0049C84E: 8B8D5CFEFFFF          mov ecx, var_1A4
  loc_0049C854: 51                    push ecx
  loc_0049C855: FF5024                call [eax+00000024h]
loc_0049C858:   DBE2 fnclex
  loc_0049C85A: 898558FEFFFF          mov var_1A8, eax
  loc_0049C860: 83BD58FEFFFF00        cmp var_1A8, 00000000h
  loc_0049C867: 7D23                  jge 0049C88Ch
  loc_0049C869: 6A24                  push 00000024h
  loc_0049C86B: 68DC9C4100            push 00419CDCh
  loc_0049C870: 8B955CFEFFFF          mov edx, var_1A4
  loc_0049C876: 52                    push edx
  loc_0049C877: 8B8558FEFFFF          mov eax, var_1A8
  loc_0049C87D: 50                    push eax
  loc_0049C87E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C884: 8985C0FDFFFF          mov var_240, eax
  loc_0049C88A: EB0A                  jmp 0049C896h
  loc_0049C88C: C785C0FDFFFF00000000  mov var_240, 00000000h
  loc_0049C896: 8D4D84                lea ecx, var_7C
  loc_0049C899: 51                    push ecx
  loc_0049C89A: 8B5508                mov edx, arg_8
  loc_0049C89D: 8B4234                mov eax, [edx+00000034h]
  loc_0049C8A0: 8B4D08                mov ecx, arg_8
  loc_0049C8A3: 8B5134                mov edx, [ecx+00000034h]
  loc_0049C8A6: 8B0A                  mov ecx, [edx]
  loc_0049C8A8: 50                    push eax
  loc_0049C8A9: FF5154                call [ecx+00000054h]
loc_0049C8AC:   DBE2 fnclex
  loc_0049C8AE: 898554FEFFFF          mov var_1AC, eax
  loc_0049C8B4: 83BD54FEFFFF00        cmp var_1AC, 00000000h
  loc_0049C8BB: 7D23                  jge 0049C8E0h
  loc_0049C8BD: 6A54                  push 00000054h
  loc_0049C8BF: 68CC9C4100            push 00419CCCh
  loc_0049C8C4: 8B5508                mov edx, arg_8
  loc_0049C8C7: 8B4234                mov eax, [edx+00000034h]
  loc_0049C8CA: 50                    push eax
  loc_0049C8CB: 8B8D54FEFFFF          mov ecx, var_1AC
  loc_0049C8D1: 51                    push ecx
  loc_0049C8D2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C8D8: 8985BCFDFFFF          mov var_244, eax
  loc_0049C8DE: EB0A                  jmp 0049C8EAh
  loc_0049C8E0: C785BCFDFFFF00000000  mov var_244, 00000000h
  loc_0049C8EA: 8B5584                mov edx, var_7C
  loc_0049C8ED: 899550FEFFFF          mov var_1B0, edx
  loc_0049C8F3: C785C4FEFFFF04000280  mov var_13C, 80020004h
  loc_0049C8FD: C785BCFEFFFF0A000000  mov var_144, 0000000Ah
  loc_0049C907: B810000000            mov eax, 00000010h
  loc_0049C90C: E87FFDF6FF            call 0040C690h ; __vbaChkstk
  loc_0049C911: 8BC4                  mov eax, esp
  loc_0049C913: 8B8DBCFEFFFF          mov ecx, var_144
  loc_0049C919: 8908                  mov [eax], ecx
  loc_0049C91B: 8B95C0FEFFFF          mov edx, var_140
  loc_0049C921: 895004                mov [eax+00000004h], edx
  loc_0049C924: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_0049C92A: 894808                mov [eax+00000008h], ecx
  loc_0049C92D: 8B95C8FEFFFF          mov edx, var_138
  loc_0049C933: 89500C                mov [eax+0000000Ch], edx
  loc_0049C936: 8B85A8FEFFFF          mov eax, var_158
  loc_0049C93C: 50                    push eax
  loc_0049C93D: 8B8DACFEFFFF          mov ecx, var_154
  loc_0049C943: 51                    push ecx
  loc_0049C944: 8B95B0FEFFFF          mov edx, var_150
  loc_0049C94A: 52                    push edx
  loc_0049C94B: 8B45C8                mov eax, var_38
  loc_0049C94E: 50                    push eax
  loc_0049C94F: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_0049C955: 8B11                  mov edx, [ecx]
  loc_0049C957: 8B8550FEFFFF          mov eax, var_1B0
  loc_0049C95D: 50                    push eax
  loc_0049C95E: FF5234                call [edx+00000034h]
loc_0049C961:   DBE2 fnclex
  loc_0049C963: 89854CFEFFFF          mov var_1B4, eax
  loc_0049C969: 83BD4CFEFFFF00        cmp var_1B4, 00000000h
  loc_0049C970: 7D23                  jge 0049C995h
  loc_0049C972: 6A34                  push 00000034h
  loc_0049C974: 6818D84100            push 0041D818h
  loc_0049C979: 8B8D50FEFFFF          mov ecx, var_1B0
  loc_0049C97F: 51                    push ecx
  loc_0049C980: 8B954CFEFFFF          mov edx, var_1B4
  loc_0049C986: 52                    push edx
  loc_0049C987: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C98D: 8985B8FDFFFF          mov var_248, eax
  loc_0049C993: EB0A                  jmp 0049C99Fh
  loc_0049C995: C785B8FDFFFF00000000  mov var_248, 00000000h
  loc_0049C99F: 8D4DC8                lea ecx, var_38
  loc_0049C9A2: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_0049C9A8: 8D4584                lea eax, var_7C
  loc_0049C9AB: 50                    push eax
  loc_0049C9AC: 8D4D88                lea ecx, var_78
  loc_0049C9AF: 51                    push ecx
  loc_0049C9B0: 8D558C                lea edx, var_74
  loc_0049C9B3: 52                    push edx
  loc_0049C9B4: 8D4590                lea eax, var_70
  loc_0049C9B7: 50                    push eax
  loc_0049C9B8: 8D4D94                lea ecx, var_6C
  loc_0049C9BB: 51                    push ecx
  loc_0049C9BC: 8D5598                lea edx, var_68
  loc_0049C9BF: 52                    push edx
  loc_0049C9C0: 8D459C                lea eax, var_64
  loc_0049C9C3: 50                    push eax
  loc_0049C9C4: 8D4DA0                lea ecx, var_60
  loc_0049C9C7: 51                    push ecx
  loc_0049C9C8: 8D55A4                lea edx, var_5C
  loc_0049C9CB: 52                    push edx
  loc_0049C9CC: 6A09                  push 00000009h
  loc_0049C9CE: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049C9D4: 83C428                add esp, 00000028h
  loc_0049C9D7: C745FC29000000        mov var_4, 00000029h
  loc_0049C9DE: E935F9FFFF            jmp 0049C318h
  loc_0049C9E3: C745FC2B000000        mov var_4, 0000002Bh
  loc_0049C9EA: 8D45A4                lea eax, var_5C
  loc_0049C9ED: 50                    push eax
  loc_0049C9EE: 8B4D08                mov ecx, arg_8
  loc_0049C9F1: 8B5134                mov edx, [ecx+00000034h]
  loc_0049C9F4: 8B4508                mov eax, arg_8
  loc_0049C9F7: 8B4834                mov ecx, [eax+00000034h]
  loc_0049C9FA: 8B01                  mov eax, [ecx]
  loc_0049C9FC: 52                    push edx
  loc_0049C9FD: FF5054                call [eax+00000054h]
loc_0049CA00:   DBE2 fnclex
  loc_0049CA02: 8985A4FEFFFF          mov var_15C, eax
  loc_0049CA08: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049CA0F: 7D23                  jge 0049CA34h
  loc_0049CA11: 6A54                  push 00000054h
  loc_0049CA13: 68CC9C4100            push 00419CCCh
  loc_0049CA18: 8B4D08                mov ecx, arg_8
  loc_0049CA1B: 8B5134                mov edx, [ecx+00000034h]
  loc_0049CA1E: 52                    push edx
  loc_0049CA1F: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049CA25: 50                    push eax
  loc_0049CA26: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CA2C: 8985B4FDFFFF          mov var_24C, eax
  loc_0049CA32: EB0A                  jmp 0049CA3Eh
  loc_0049CA34: C785B4FDFFFF00000000  mov var_24C, 00000000h
  loc_0049CA3E: 8B4DA4                mov ecx, var_5C
  loc_0049CA41: 898DA0FEFFFF          mov var_160, ecx
  loc_0049CA47: C78504FFFFFF04000280  mov var_FC, 80020004h
  loc_0049CA51: C785FCFEFFFF0A000000  mov var_104, 0000000Ah
  loc_0049CA5B: B810000000            mov eax, 00000010h
  loc_0049CA60: E82BFCF6FF            call 0040C690h ; __vbaChkstk
  loc_0049CA65: 8BD4                  mov edx, esp
  loc_0049CA67: 8B85FCFEFFFF          mov eax, var_104
  loc_0049CA6D: 8902                  mov [edx], eax
  loc_0049CA6F: 8B8D00FFFFFF          mov ecx, var_100
  loc_0049CA75: 894A04                mov [edx+00000004h], ecx
  loc_0049CA78: 8B8504FFFFFF          mov eax, var_FC
  loc_0049CA7E: 894208                mov [edx+00000008h], eax
  loc_0049CA81: 8B8D08FFFFFF          mov ecx, var_F8
  loc_0049CA87: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049CA8A: 6AFF                  push FFFFFFFFh
  loc_0049CA8C: 6A00                  push 00000000h
  loc_0049CA8E: 6A0B                  push 0000000Bh
  loc_0049CA90: 68A8D14100            push 0041D1A8h ; "Fl_Inconsistente"
  loc_0049CA95: 8B95A0FEFFFF          mov edx, var_160
  loc_0049CA9B: 8B02                  mov eax, [edx]
  loc_0049CA9D: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049CAA3: 51                    push ecx
  loc_0049CAA4: FF5034                call [eax+00000034h]
loc_0049CAA7:   DBE2 fnclex
  loc_0049CAA9: 89859CFEFFFF          mov var_164, eax
  loc_0049CAAF: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049CAB6: 7D23                  jge 0049CADBh
  loc_0049CAB8: 6A34                  push 00000034h
  loc_0049CABA: 6818D84100            push 0041D818h
  loc_0049CABF: 8B95A0FEFFFF          mov edx, var_160
  loc_0049CAC5: 52                    push edx
  loc_0049CAC6: 8B859CFEFFFF          mov eax, var_164
  loc_0049CACC: 50                    push eax
  loc_0049CACD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CAD3: 8985B0FDFFFF          mov var_250, eax
  loc_0049CAD9: EB0A                  jmp 0049CAE5h
  loc_0049CADB: C785B0FDFFFF00000000  mov var_250, 00000000h
  loc_0049CAE5: 8D4DA4                lea ecx, var_5C
  loc_0049CAE8: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049CAEE: C745FC2D000000        mov var_4, 0000002Dh
  loc_0049CAF5: C785F4FEFFFF04000280  mov var_10C, 80020004h
  loc_0049CAFF: C785ECFEFFFF0A000000  mov var_114, 0000000Ah
  loc_0049CB09: C78504FFFFFF04000280  mov var_FC, 80020004h
  loc_0049CB13: C785FCFEFFFF0A000000  mov var_104, 0000000Ah
  loc_0049CB1D: 6AFF                  push FFFFFFFFh
  loc_0049CB1F: 6A04                  push 00000004h
  loc_0049CB21: 6AFF                  push FFFFFFFFh
  loc_0049CB23: B810000000            mov eax, 00000010h
  loc_0049CB28: E863FBF6FF            call 0040C690h ; __vbaChkstk
  loc_0049CB2D: 8BCC                  mov ecx, esp
  loc_0049CB2F: 8B95ECFEFFFF          mov edx, var_114
  loc_0049CB35: 8911                  mov [ecx], edx
  loc_0049CB37: 8B85F0FEFFFF          mov eax, var_110
  loc_0049CB3D: 894104                mov [ecx+00000004h], eax
  loc_0049CB40: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049CB46: 895108                mov [ecx+00000008h], edx
  loc_0049CB49: 8B85F8FEFFFF          mov eax, var_108
  loc_0049CB4F: 89410C                mov [ecx+0000000Ch], eax
  loc_0049CB52: B810000000            mov eax, 00000010h
  loc_0049CB57: E834FBF6FF            call 0040C690h ; __vbaChkstk
  loc_0049CB5C: 8BCC                  mov ecx, esp
  loc_0049CB5E: 8B95FCFEFFFF          mov edx, var_104
  loc_0049CB64: 8911                  mov [ecx], edx
  loc_0049CB66: 8B8500FFFFFF          mov eax, var_100
  loc_0049CB6C: 894104                mov [ecx+00000004h], eax
  loc_0049CB6F: 8B9504FFFFFF          mov edx, var_FC
  loc_0049CB75: 895108                mov [ecx+00000008h], edx
  loc_0049CB78: 8B8508FFFFFF          mov eax, var_F8
  loc_0049CB7E: 89410C                mov [ecx+0000000Ch], eax
  loc_0049CB81: 8B4D08                mov ecx, arg_8
  loc_0049CB84: 8B5134                mov edx, [ecx+00000034h]
  loc_0049CB87: 8B4508                mov eax, arg_8
  loc_0049CB8A: 8B4834                mov ecx, [eax+00000034h]
  loc_0049CB8D: 8B01                  mov eax, [ecx]
  loc_0049CB8F: 52                    push edx
  loc_0049CB90: FF90A0000000          call [eax+000000A0h]
loc_0049CB96:   DBE2 fnclex
  loc_0049CB98: 8985A4FEFFFF          mov var_15C, eax
  loc_0049CB9E: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049CBA5: 7D26                  jge 0049CBCDh
  loc_0049CBA7: 68A0000000            push 000000A0h
  loc_0049CBAC: 68CC9C4100            push 00419CCCh
  loc_0049CBB1: 8B4D08                mov ecx, arg_8
  loc_0049CBB4: 8B5134                mov edx, [ecx+00000034h]
  loc_0049CBB7: 52                    push edx
  loc_0049CBB8: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049CBBE: 50                    push eax
  loc_0049CBBF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CBC5: 8985ACFDFFFF          mov var_254, eax
  loc_0049CBCB: EB0A                  jmp 0049CBD7h
  loc_0049CBCD: C785ACFDFFFF00000000  mov var_254, 00000000h
  loc_0049CBD7: C745FC2F000000        mov var_4, 0000002Fh
  loc_0049CBDE: 8D8DB8FEFFFF          lea ecx, var_148
  loc_0049CBE4: 51                    push ecx
  loc_0049CBE5: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049CBEB: 8B02                  mov eax, [edx]
  loc_0049CBED: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049CBF3: 51                    push ecx
  loc_0049CBF4: FF5050                call [eax+00000050h]
loc_0049CBF7:   DBE2 fnclex
  loc_0049CBF9: 8985A4FEFFFF          mov var_15C, eax
  loc_0049CBFF: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049CC06: 7D23                  jge 0049CC2Bh
  loc_0049CC08: 6A50                  push 00000050h
  loc_0049CC0A: 68CC9C4100            push 00419CCCh
  loc_0049CC0F: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049CC15: 52                    push edx
  loc_0049CC16: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049CC1C: 50                    push eax
  loc_0049CC1D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CC23: 8985A8FDFFFF          mov var_258, eax
  loc_0049CC29: EB0A                  jmp 0049CC35h
  loc_0049CC2B: C785A8FDFFFF00000000  mov var_258, 00000000h
  loc_0049CC35: 0FBF8DB8FEFFFF        movsx ecx, var_148
  loc_0049CC3C: 85C9                  test ecx, ecx
  loc_0049CC3E: 0F854A0C0000          jnz 0049D88Eh
  loc_0049CC44: C745FC31000000        mov var_4, 00000031h
  loc_0049CC4B: C785F4FEFFFF04000280  mov var_10C, 80020004h
  loc_0049CC55: C785ECFEFFFF0A000000  mov var_114, 0000000Ah
  loc_0049CC5F: C78504FFFFFF04000280  mov var_FC, 80020004h
  loc_0049CC69: C785FCFEFFFF0A000000  mov var_104, 0000000Ah
  loc_0049CC73: B810000000            mov eax, 00000010h
  loc_0049CC78: E813FAF6FF            call 0040C690h ; __vbaChkstk
  loc_0049CC7D: 8BD4                  mov edx, esp
  loc_0049CC7F: 8B85ECFEFFFF          mov eax, var_114
  loc_0049CC85: 8902                  mov [edx], eax
  loc_0049CC87: 8B8DF0FEFFFF          mov ecx, var_110
  loc_0049CC8D: 894A04                mov [edx+00000004h], ecx
  loc_0049CC90: 8B85F4FEFFFF          mov eax, var_10C
  loc_0049CC96: 894208                mov [edx+00000008h], eax
  loc_0049CC99: 8B8DF8FEFFFF          mov ecx, var_108
  loc_0049CC9F: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049CCA2: B810000000            mov eax, 00000010h
  loc_0049CCA7: E8E4F9F6FF            call 0040C690h ; __vbaChkstk
  loc_0049CCAC: 8BD4                  mov edx, esp
  loc_0049CCAE: 8B85FCFEFFFF          mov eax, var_104
  loc_0049CCB4: 8902                  mov [edx], eax
  loc_0049CCB6: 8B8D00FFFFFF          mov ecx, var_100
  loc_0049CCBC: 894A04                mov [edx+00000004h], ecx
  loc_0049CCBF: 8B8504FFFFFF          mov eax, var_FC
  loc_0049CCC5: 894208                mov [edx+00000008h], eax
  loc_0049CCC8: 8B8D08FFFFFF          mov ecx, var_F8
  loc_0049CCCE: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049CCD1: 8B5508                mov edx, arg_8
  loc_0049CCD4: 8B4234                mov eax, [edx+00000034h]
  loc_0049CCD7: 8B4D08                mov ecx, arg_8
  loc_0049CCDA: 8B5134                mov edx, [ecx+00000034h]
  loc_0049CCDD: 8B0A                  mov ecx, [edx]
  loc_0049CCDF: 50                    push eax
  loc_0049CCE0: FF5178                call [ecx+00000078h]
loc_0049CCE3:   DBE2 fnclex
  loc_0049CCE5: 8985A4FEFFFF          mov var_15C, eax
  loc_0049CCEB: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049CCF2: 7D23                  jge 0049CD17h
  loc_0049CCF4: 6A78                  push 00000078h
  loc_0049CCF6: 68CC9C4100            push 00419CCCh
  loc_0049CCFB: 8B5508                mov edx, arg_8
  loc_0049CCFE: 8B4234                mov eax, [edx+00000034h]
  loc_0049CD01: 50                    push eax
  loc_0049CD02: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049CD08: 51                    push ecx
  loc_0049CD09: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CD0F: 8985A4FDFFFF          mov var_25C, eax
  loc_0049CD15: EB0A                  jmp 0049CD21h
  loc_0049CD17: C785A4FDFFFF00000000  mov var_25C, 00000000h
  loc_0049CD21: C745FC33000000        mov var_4, 00000033h
  loc_0049CD28: 8D55A4                lea edx, var_5C
  loc_0049CD2B: 52                    push edx
  loc_0049CD2C: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049CD32: 8B08                  mov ecx, [eax]
  loc_0049CD34: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049CD3A: 52                    push edx
  loc_0049CD3B: FF5154                call [ecx+00000054h]
loc_0049CD3E:   DBE2 fnclex
  loc_0049CD40: 8985A4FEFFFF          mov var_15C, eax
  loc_0049CD46: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049CD4D: 7D23                  jge 0049CD72h
  loc_0049CD4F: 6A54                  push 00000054h
  loc_0049CD51: 68CC9C4100            push 00419CCCh
  loc_0049CD56: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049CD5C: 50                    push eax
  loc_0049CD5D: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049CD63: 51                    push ecx
  loc_0049CD64: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CD6A: 8985A0FDFFFF          mov var_260, eax
  loc_0049CD70: EB0A                  jmp 0049CD7Ch
  loc_0049CD72: C785A0FDFFFF00000000  mov var_260, 00000000h
  loc_0049CD7C: 8B55A4                mov edx, var_5C
  loc_0049CD7F: 8995A0FEFFFF          mov var_160, edx
  loc_0049CD85: 8D85B0FEFFFF          lea eax, var_150
  loc_0049CD8B: 50                    push eax
  loc_0049CD8C: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049CD92: 8B11                  mov edx, [ecx]
  loc_0049CD94: 8B85A0FEFFFF          mov eax, var_160
  loc_0049CD9A: 50                    push eax
  loc_0049CD9B: FF521C                call [edx+0000001Ch]
loc_0049CD9E:   DBE2 fnclex
  loc_0049CDA0: 89859CFEFFFF          mov var_164, eax
  loc_0049CDA6: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049CDAD: 7D23                  jge 0049CDD2h
  loc_0049CDAF: 6A1C                  push 0000001Ch
  loc_0049CDB1: 6808D84100            push 0041D808h
  loc_0049CDB6: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049CDBC: 51                    push ecx
  loc_0049CDBD: 8B959CFEFFFF          mov edx, var_164
  loc_0049CDC3: 52                    push edx
  loc_0049CDC4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CDCA: 89859CFDFFFF          mov var_264, eax
  loc_0049CDD0: EB0A                  jmp 0049CDDCh
  loc_0049CDD2: C7859CFDFFFF00000000  mov var_264, 00000000h
  loc_0049CDDC: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0049CDE2: 83E901                sub ecx, 00000001h
  loc_0049CDE5: 0F80A0120000          jo 0049E08Bh
  loc_0049CDEB: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_0049CDF1: 66898538FEFFFF        mov var_1C8, ax
  loc_0049CDF8: 66C7853CFEFFFF0100    mov var_1C4, 0001h
  loc_0049CE01: 66C745D40000          mov var_2C, 0000h
  loc_0049CE07: 8D4DA4                lea ecx, var_5C
  loc_0049CE0A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049CE10: EB15                  jmp 0049CE27h
  loc_0049CE12: 668B45D4              mov ax, var_2C
  loc_0049CE16: 6603853CFEFFFF        add ax, var_1C4
  loc_0049CE1D: 0F8068120000          jo 0049E08Bh
  loc_0049CE23: 668945D4              mov var_2C, ax
  loc_0049CE27: 668B4DD4              mov cx, var_2C
  loc_0049CE2B: 663B8D38FEFFFF        cmp cx, var_1C8
  loc_0049CE32: 0F8F09030000          jg 0049D141h
  loc_0049CE38: C745FC35000000        mov var_4, 00000035h
  loc_0049CE3F: 8D559C                lea edx, var_64
  loc_0049CE42: 52                    push edx
  loc_0049CE43: 8B4508                mov eax, arg_8
  loc_0049CE46: 8B4834                mov ecx, [eax+00000034h]
  loc_0049CE49: 8B5508                mov edx, arg_8
  loc_0049CE4C: 8B4234                mov eax, [edx+00000034h]
  loc_0049CE4F: 8B10                  mov edx, [eax]
  loc_0049CE51: 51                    push ecx
  loc_0049CE52: FF5254                call [edx+00000054h]
loc_0049CE55:   DBE2 fnclex
  loc_0049CE57: 898590FEFFFF          mov var_170, eax
  loc_0049CE5D: 83BD90FEFFFF00        cmp var_170, 00000000h
  loc_0049CE64: 7D23                  jge 0049CE89h
  loc_0049CE66: 6A54                  push 00000054h
  loc_0049CE68: 68CC9C4100            push 00419CCCh
  loc_0049CE6D: 8B4508                mov eax, arg_8
  loc_0049CE70: 8B4834                mov ecx, [eax+00000034h]
  loc_0049CE73: 51                    push ecx
  loc_0049CE74: 8B9590FEFFFF          mov edx, var_170
  loc_0049CE7A: 52                    push edx
  loc_0049CE7B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CE81: 898598FDFFFF          mov var_268, eax
  loc_0049CE87: EB0A                  jmp 0049CE93h
  loc_0049CE89: C78598FDFFFF00000000  mov var_268, 00000000h
  loc_0049CE93: 8B459C                mov eax, var_64
  loc_0049CE96: 89858CFEFFFF          mov var_174, eax
  loc_0049CE9C: 668B4DD4              mov cx, var_2C
  loc_0049CEA0: 66898DF4FEFFFF        mov var_10C, cx
  loc_0049CEA7: C785ECFEFFFF02000000  mov var_114, 00000002h
  loc_0049CEB1: 8D5598                lea edx, var_68
  loc_0049CEB4: 52                    push edx
  loc_0049CEB5: B810000000            mov eax, 00000010h
  loc_0049CEBA: E8D1F7F6FF            call 0040C690h ; __vbaChkstk
  loc_0049CEBF: 8BC4                  mov eax, esp
  loc_0049CEC1: 8B8DECFEFFFF          mov ecx, var_114
  loc_0049CEC7: 8908                  mov [eax], ecx
  loc_0049CEC9: 8B95F0FEFFFF          mov edx, var_110
  loc_0049CECF: 895004                mov [eax+00000004h], edx
  loc_0049CED2: 8B8DF4FEFFFF          mov ecx, var_10C
  loc_0049CED8: 894808                mov [eax+00000008h], ecx
  loc_0049CEDB: 8B95F8FEFFFF          mov edx, var_108
  loc_0049CEE1: 89500C                mov [eax+0000000Ch], edx
  loc_0049CEE4: 8B858CFEFFFF          mov eax, var_174
  loc_0049CEEA: 8B08                  mov ecx, [eax]
  loc_0049CEEC: 8B958CFEFFFF          mov edx, var_174
  loc_0049CEF2: 52                    push edx
  loc_0049CEF3: FF5128                call [ecx+00000028h]
loc_0049CEF6:   DBE2 fnclex
  loc_0049CEF8: 898588FEFFFF          mov var_178, eax
  loc_0049CEFE: 83BD88FEFFFF00        cmp var_178, 00000000h
  loc_0049CF05: 7D23                  jge 0049CF2Ah
  loc_0049CF07: 6A28                  push 00000028h
  loc_0049CF09: 689C9D4100            push 00419D9Ch
  loc_0049CF0E: 8B858CFEFFFF          mov eax, var_174
  loc_0049CF14: 50                    push eax
  loc_0049CF15: 8B8D88FEFFFF          mov ecx, var_178
  loc_0049CF1B: 51                    push ecx
  loc_0049CF1C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CF22: 898594FDFFFF          mov var_26C, eax
  loc_0049CF28: EB0A                  jmp 0049CF34h
  loc_0049CF2A: C78594FDFFFF00000000  mov var_26C, 00000000h
  loc_0049CF34: 8B5598                mov edx, var_68
  loc_0049CF37: 899584FEFFFF          mov var_17C, edx
  loc_0049CF3D: 8D45A4                lea eax, var_5C
  loc_0049CF40: 50                    push eax
  loc_0049CF41: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049CF47: 8B11                  mov edx, [ecx]
  loc_0049CF49: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049CF4F: 50                    push eax
  loc_0049CF50: FF5254                call [edx+00000054h]
loc_0049CF53:   DBE2 fnclex
  loc_0049CF55: 8985A4FEFFFF          mov var_15C, eax
  loc_0049CF5B: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049CF62: 7D23                  jge 0049CF87h
  loc_0049CF64: 6A54                  push 00000054h
  loc_0049CF66: 68CC9C4100            push 00419CCCh
  loc_0049CF6B: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049CF71: 51                    push ecx
  loc_0049CF72: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049CF78: 52                    push edx
  loc_0049CF79: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CF7F: 898590FDFFFF          mov var_270, eax
  loc_0049CF85: EB0A                  jmp 0049CF91h
  loc_0049CF87: C78590FDFFFF00000000  mov var_270, 00000000h
  loc_0049CF91: 8B45A4                mov eax, var_5C
  loc_0049CF94: 8985A0FEFFFF          mov var_160, eax
  loc_0049CF9A: 668B4DD4              mov cx, var_2C
  loc_0049CF9E: 66898D04FFFFFF        mov var_FC, cx
  loc_0049CFA5: C785FCFEFFFF02000000  mov var_104, 00000002h
  loc_0049CFAF: 8D55A0                lea edx, var_60
  loc_0049CFB2: 52                    push edx
  loc_0049CFB3: B810000000            mov eax, 00000010h
  loc_0049CFB8: E8D3F6F6FF            call 0040C690h ; __vbaChkstk
  loc_0049CFBD: 8BC4                  mov eax, esp
  loc_0049CFBF: 8B8DFCFEFFFF          mov ecx, var_104
  loc_0049CFC5: 8908                  mov [eax], ecx
  loc_0049CFC7: 8B9500FFFFFF          mov edx, var_100
  loc_0049CFCD: 895004                mov [eax+00000004h], edx
  loc_0049CFD0: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0049CFD6: 894808                mov [eax+00000008h], ecx
  loc_0049CFD9: 8B9508FFFFFF          mov edx, var_F8
  loc_0049CFDF: 89500C                mov [eax+0000000Ch], edx
  loc_0049CFE2: 8B85A0FEFFFF          mov eax, var_160
  loc_0049CFE8: 8B08                  mov ecx, [eax]
  loc_0049CFEA: 8B95A0FEFFFF          mov edx, var_160
  loc_0049CFF0: 52                    push edx
  loc_0049CFF1: FF5128                call [ecx+00000028h]
loc_0049CFF4:   DBE2 fnclex
  loc_0049CFF6: 89859CFEFFFF          mov var_164, eax
  loc_0049CFFC: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049D003: 7D23                  jge 0049D028h
  loc_0049D005: 6A28                  push 00000028h
  loc_0049D007: 689C9D4100            push 00419D9Ch
  loc_0049D00C: 8B85A0FEFFFF          mov eax, var_160
  loc_0049D012: 50                    push eax
  loc_0049D013: 8B8D9CFEFFFF          mov ecx, var_164
  loc_0049D019: 51                    push ecx
  loc_0049D01A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D020: 89858CFDFFFF          mov var_274, eax
  loc_0049D026: EB0A                  jmp 0049D032h
  loc_0049D028: C7858CFDFFFF00000000  mov var_274, 00000000h
  loc_0049D032: 8B55A0                mov edx, var_60
  loc_0049D035: 899598FEFFFF          mov var_168, edx
  loc_0049D03B: 8D8574FFFFFF          lea eax, var_8C
  loc_0049D041: 50                    push eax
  loc_0049D042: 8B8D98FEFFFF          mov ecx, var_168
  loc_0049D048: 8B11                  mov edx, [ecx]
  loc_0049D04A: 8B8598FEFFFF          mov eax, var_168
  loc_0049D050: 50                    push eax
  loc_0049D051: FF5234                call [edx+00000034h]
loc_0049D054:   DBE2 fnclex
  loc_0049D056: 898594FEFFFF          mov var_16C, eax
  loc_0049D05C: 83BD94FEFFFF00        cmp var_16C, 00000000h
  loc_0049D063: 7D23                  jge 0049D088h
  loc_0049D065: 6A34                  push 00000034h
  loc_0049D067: 68DC9C4100            push 00419CDCh
  loc_0049D06C: 8B8D98FEFFFF          mov ecx, var_168
  loc_0049D072: 51                    push ecx
  loc_0049D073: 8B9594FEFFFF          mov edx, var_16C
  loc_0049D079: 52                    push edx
  loc_0049D07A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D080: 898588FDFFFF          mov var_278, eax
  loc_0049D086: EB0A                  jmp 0049D092h
  loc_0049D088: C78588FDFFFF00000000  mov var_278, 00000000h
  loc_0049D092: B810000000            mov eax, 00000010h
  loc_0049D097: E8F4F5F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D09C: 8BC4                  mov eax, esp
  loc_0049D09E: 8B8D74FFFFFF          mov ecx, var_8C
  loc_0049D0A4: 8908                  mov [eax], ecx
  loc_0049D0A6: 8B9578FFFFFF          mov edx, var_88
  loc_0049D0AC: 895004                mov [eax+00000004h], edx
  loc_0049D0AF: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0049D0B5: 894808                mov [eax+00000008h], ecx
  loc_0049D0B8: 8B5580                mov edx, var_80
  loc_0049D0BB: 89500C                mov [eax+0000000Ch], edx
  loc_0049D0BE: 8B8584FEFFFF          mov eax, var_17C
  loc_0049D0C4: 8B08                  mov ecx, [eax]
  loc_0049D0C6: 8B9584FEFFFF          mov edx, var_17C
  loc_0049D0CC: 52                    push edx
  loc_0049D0CD: FF5138                call [ecx+00000038h]
loc_0049D0D0:   DBE2 fnclex
  loc_0049D0D2: 898580FEFFFF          mov var_180, eax
  loc_0049D0D8: 83BD80FEFFFF00        cmp var_180, 00000000h
  loc_0049D0DF: 7D23                  jge 0049D104h
  loc_0049D0E1: 6A38                  push 00000038h
  loc_0049D0E3: 68DC9C4100            push 00419CDCh
  loc_0049D0E8: 8B8584FEFFFF          mov eax, var_17C
  loc_0049D0EE: 50                    push eax
  loc_0049D0EF: 8B8D80FEFFFF          mov ecx, var_180
  loc_0049D0F5: 51                    push ecx
  loc_0049D0F6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D0FC: 898584FDFFFF          mov var_27C, eax
  loc_0049D102: EB0A                  jmp 0049D10Eh
  loc_0049D104: C78584FDFFFF00000000  mov var_27C, 00000000h
  loc_0049D10E: 8D5598                lea edx, var_68
  loc_0049D111: 52                    push edx
  loc_0049D112: 8D459C                lea eax, var_64
  loc_0049D115: 50                    push eax
  loc_0049D116: 8D4DA0                lea ecx, var_60
  loc_0049D119: 51                    push ecx
  loc_0049D11A: 8D55A4                lea edx, var_5C
  loc_0049D11D: 52                    push edx
  loc_0049D11E: 6A04                  push 00000004h
  loc_0049D120: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049D126: 83C414                add esp, 00000014h
  loc_0049D129: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049D12F: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049D135: C745FC37000000        mov var_4, 00000037h
  loc_0049D13C: E9D1FCFFFF            jmp 0049CE12h
  loc_0049D141: C745FC39000000        mov var_4, 00000039h
  loc_0049D148: 6890D14100            push 0041D190h ; "00:00:00"
  loc_0049D14D: FF1538124000          call [00401238h] ; __vbaDateStr
  loc_0049D153: DC5DCC                fcomp real8 ptr var_34
  loc_0049D156: DFE0                  fnstsw ax
  loc_0049D158: F6C440                test ah, 40h
  loc_0049D15B: 0F856E030000          jnz 0049D4CFh
  loc_0049D161: C745FC3C000000        mov var_4, 0000003Ch
  loc_0049D168: 8D45A4                lea eax, var_5C
  loc_0049D16B: 50                    push eax
  loc_0049D16C: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049D172: 8B11                  mov edx, [ecx]
  loc_0049D174: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049D17A: 50                    push eax
  loc_0049D17B: FF5254                call [edx+00000054h]
loc_0049D17E:   DBE2 fnclex
  loc_0049D180: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D186: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D18D: 7D23                  jge 0049D1B2h
  loc_0049D18F: 6A54                  push 00000054h
  loc_0049D191: 68CC9C4100            push 00419CCCh
  loc_0049D196: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049D19C: 51                    push ecx
  loc_0049D19D: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049D1A3: 52                    push edx
  loc_0049D1A4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D1AA: 898580FDFFFF          mov var_280, eax
  loc_0049D1B0: EB0A                  jmp 0049D1BCh
  loc_0049D1B2: C78580FDFFFF00000000  mov var_280, 00000000h
  loc_0049D1BC: 8B45A4                mov eax, var_5C
  loc_0049D1BF: 8985A0FEFFFF          mov var_160, eax
  loc_0049D1C5: C78504FFFFFFECD04100  mov var_FC, 0041D0ECh ; "data"
  loc_0049D1CF: C785FCFEFFFF08000000  mov var_104, 00000008h
  loc_0049D1D9: 8D4DA0                lea ecx, var_60
  loc_0049D1DC: 51                    push ecx
  loc_0049D1DD: B810000000            mov eax, 00000010h
  loc_0049D1E2: E8A9F4F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D1E7: 8BD4                  mov edx, esp
  loc_0049D1E9: 8B85FCFEFFFF          mov eax, var_104
  loc_0049D1EF: 8902                  mov [edx], eax
  loc_0049D1F1: 8B8D00FFFFFF          mov ecx, var_100
  loc_0049D1F7: 894A04                mov [edx+00000004h], ecx
  loc_0049D1FA: 8B8504FFFFFF          mov eax, var_FC
  loc_0049D200: 894208                mov [edx+00000008h], eax
  loc_0049D203: 8B8D08FFFFFF          mov ecx, var_F8
  loc_0049D209: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049D20C: 8B95A0FEFFFF          mov edx, var_160
  loc_0049D212: 8B02                  mov eax, [edx]
  loc_0049D214: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049D21A: 51                    push ecx
  loc_0049D21B: FF5028                call [eax+00000028h]
loc_0049D21E:   DBE2 fnclex
  loc_0049D220: 89859CFEFFFF          mov var_164, eax
  loc_0049D226: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049D22D: 7D23                  jge 0049D252h
  loc_0049D22F: 6A28                  push 00000028h
  loc_0049D231: 689C9D4100            push 00419D9Ch
  loc_0049D236: 8B95A0FEFFFF          mov edx, var_160
  loc_0049D23C: 52                    push edx
  loc_0049D23D: 8B859CFEFFFF          mov eax, var_164
  loc_0049D243: 50                    push eax
  loc_0049D244: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D24A: 89857CFDFFFF          mov var_284, eax
  loc_0049D250: EB0A                  jmp 0049D25Ch
  loc_0049D252: C7857CFDFFFF00000000  mov var_284, 00000000h
  loc_0049D25C: 8B4DA0                mov ecx, var_60
  loc_0049D25F: 898D1CFEFFFF          mov var_1E4, ecx
  loc_0049D265: C745A000000000        mov var_60, 00000000h
  loc_0049D26C: 8B951CFEFFFF          mov edx, var_1E4
  loc_0049D272: 89957CFFFFFF          mov var_84, edx
  loc_0049D278: C78574FFFFFF09000000  mov var_8C, 00000009h
  loc_0049D282: 8D45CC                lea eax, var_34
  loc_0049D285: 8985F4FEFFFF          mov var_10C, eax
  loc_0049D28B: C785ECFEFFFF07400000  mov var_114, 00004007h
  loc_0049D295: 6A01                  push 00000001h
  loc_0049D297: 6A01                  push 00000001h
  loc_0049D299: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049D29F: 51                    push ecx
  loc_0049D2A0: 8D95ECFEFFFF          lea edx, var_114
  loc_0049D2A6: 52                    push edx
  loc_0049D2A7: 683C894100            push 0041893Ch ; "s"
  loc_0049D2AC: 8D8564FFFFFF          lea eax, var_9C
  loc_0049D2B2: 50                    push eax
  loc_0049D2B3: FF15A4104000          call [004010A4h] ; rtcDateDiff
  loc_0049D2B9: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0049D2BF: 51                    push ecx
  loc_0049D2C0: FF15E8124000          call [004012E8h] ; __vbaI4Var
  loc_0049D2C6: 8945DC                mov var_24, eax
  loc_0049D2C9: 8D4DA4                lea ecx, var_5C
  loc_0049D2CC: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049D2D2: 8D9564FFFFFF          lea edx, var_9C
  loc_0049D2D8: 52                    push edx
  loc_0049D2D9: 8D8574FFFFFF          lea eax, var_8C
  loc_0049D2DF: 50                    push eax
  loc_0049D2E0: 6A02                  push 00000002h
  loc_0049D2E2: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049D2E8: 83C40C                add esp, 0000000Ch
  loc_0049D2EB: C745FC3E000000        mov var_4, 0000003Eh
  loc_0049D2F2: 817DDCA4010000        cmp var_24, 000001A4h
  loc_0049D2F9: 0F8DE8000000          jge 0049D3E7h
  loc_0049D2FF: C745FC40000000        mov var_4, 00000040h
  loc_0049D306: C785F4FEFFFFFFFFFFFF  mov var_10C, FFFFFFFFh
  loc_0049D310: C785ECFEFFFF02000000  mov var_114, 00000002h
  loc_0049D31A: C78504FFFFFFA8D14100  mov var_FC, 0041D1A8h ; "Fl_Inconsistente"
  loc_0049D324: C785FCFEFFFF08000000  mov var_104, 00000008h
  loc_0049D32E: B810000000            mov eax, 00000010h
  loc_0049D333: E858F3F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D338: 8BCC                  mov ecx, esp
  loc_0049D33A: 8B95ECFEFFFF          mov edx, var_114
  loc_0049D340: 8911                  mov [ecx], edx
  loc_0049D342: 8B85F0FEFFFF          mov eax, var_110
  loc_0049D348: 894104                mov [ecx+00000004h], eax
  loc_0049D34B: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049D351: 895108                mov [ecx+00000008h], edx
  loc_0049D354: 8B85F8FEFFFF          mov eax, var_108
  loc_0049D35A: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D35D: B810000000            mov eax, 00000010h
  loc_0049D362: E829F3F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D367: 8BCC                  mov ecx, esp
  loc_0049D369: 8B95FCFEFFFF          mov edx, var_104
  loc_0049D36F: 8911                  mov [ecx], edx
  loc_0049D371: 8B8500FFFFFF          mov eax, var_100
  loc_0049D377: 894104                mov [ecx+00000004h], eax
  loc_0049D37A: 8B9504FFFFFF          mov edx, var_FC
  loc_0049D380: 895108                mov [ecx+00000008h], edx
  loc_0049D383: 8B8508FFFFFF          mov eax, var_F8
  loc_0049D389: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D38C: 8B4D08                mov ecx, arg_8
  loc_0049D38F: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D392: 8B4508                mov eax, arg_8
  loc_0049D395: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D398: 8B01                  mov eax, [ecx]
  loc_0049D39A: 52                    push edx
  loc_0049D39B: FF9000010000          call [eax+00000100h]
loc_0049D3A1:   DBE2 fnclex
  loc_0049D3A3: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D3A9: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D3B0: 7D26                  jge 0049D3D8h
  loc_0049D3B2: 6800010000            push 00000100h
  loc_0049D3B7: 68CC9C4100            push 00419CCCh
  loc_0049D3BC: 8B4D08                mov ecx, arg_8
  loc_0049D3BF: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D3C2: 52                    push edx
  loc_0049D3C3: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049D3C9: 50                    push eax
  loc_0049D3CA: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D3D0: 898578FDFFFF          mov var_288, eax
  loc_0049D3D6: EB0A                  jmp 0049D3E2h
  loc_0049D3D8: C78578FDFFFF00000000  mov var_288, 00000000h
  loc_0049D3E2: E9E3000000            jmp 0049D4CAh
  loc_0049D3E7: C745FC44000000        mov var_4, 00000044h
  loc_0049D3EE: C785F4FEFFFF00000000  mov var_10C, 00000000h
  loc_0049D3F8: C785ECFEFFFF02000000  mov var_114, 00000002h
  loc_0049D402: C78504FFFFFFA8D14100  mov var_FC, 0041D1A8h ; "Fl_Inconsistente"
  loc_0049D40C: C785FCFEFFFF08000000  mov var_104, 00000008h
  loc_0049D416: B810000000            mov eax, 00000010h
  loc_0049D41B: E870F2F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D420: 8BCC                  mov ecx, esp
  loc_0049D422: 8B95ECFEFFFF          mov edx, var_114
  loc_0049D428: 8911                  mov [ecx], edx
  loc_0049D42A: 8B85F0FEFFFF          mov eax, var_110
  loc_0049D430: 894104                mov [ecx+00000004h], eax
  loc_0049D433: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049D439: 895108                mov [ecx+00000008h], edx
  loc_0049D43C: 8B85F8FEFFFF          mov eax, var_108
  loc_0049D442: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D445: B810000000            mov eax, 00000010h
  loc_0049D44A: E841F2F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D44F: 8BCC                  mov ecx, esp
  loc_0049D451: 8B95FCFEFFFF          mov edx, var_104
  loc_0049D457: 8911                  mov [ecx], edx
  loc_0049D459: 8B8500FFFFFF          mov eax, var_100
  loc_0049D45F: 894104                mov [ecx+00000004h], eax
  loc_0049D462: 8B9504FFFFFF          mov edx, var_FC
  loc_0049D468: 895108                mov [ecx+00000008h], edx
  loc_0049D46B: 8B8508FFFFFF          mov eax, var_F8
  loc_0049D471: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D474: 8B4D08                mov ecx, arg_8
  loc_0049D477: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D47A: 8B4508                mov eax, arg_8
  loc_0049D47D: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D480: 8B01                  mov eax, [ecx]
  loc_0049D482: 52                    push edx
  loc_0049D483: FF9000010000          call [eax+00000100h]
loc_0049D489:   DBE2 fnclex
  loc_0049D48B: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D491: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D498: 7D26                  jge 0049D4C0h
  loc_0049D49A: 6800010000            push 00000100h
  loc_0049D49F: 68CC9C4100            push 00419CCCh
  loc_0049D4A4: 8B4D08                mov ecx, arg_8
  loc_0049D4A7: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D4AA: 52                    push edx
  loc_0049D4AB: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049D4B1: 50                    push eax
  loc_0049D4B2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D4B8: 898574FDFFFF          mov var_28C, eax
  loc_0049D4BE: EB0A                  jmp 0049D4CAh
  loc_0049D4C0: C78574FDFFFF00000000  mov var_28C, 00000000h
  loc_0049D4CA: E9E3000000            jmp 0049D5B2h
  loc_0049D4CF: C745FC4A000000        mov var_4, 0000004Ah
  loc_0049D4D6: C785F4FEFFFF00000000  mov var_10C, 00000000h
  loc_0049D4E0: C785ECFEFFFF02000000  mov var_114, 00000002h
  loc_0049D4EA: C78504FFFFFFA8D14100  mov var_FC, 0041D1A8h ; "Fl_Inconsistente"
  loc_0049D4F4: C785FCFEFFFF08000000  mov var_104, 00000008h
  loc_0049D4FE: B810000000            mov eax, 00000010h
  loc_0049D503: E888F1F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D508: 8BCC                  mov ecx, esp
  loc_0049D50A: 8B95ECFEFFFF          mov edx, var_114
  loc_0049D510: 8911                  mov [ecx], edx
  loc_0049D512: 8B85F0FEFFFF          mov eax, var_110
  loc_0049D518: 894104                mov [ecx+00000004h], eax
  loc_0049D51B: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049D521: 895108                mov [ecx+00000008h], edx
  loc_0049D524: 8B85F8FEFFFF          mov eax, var_108
  loc_0049D52A: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D52D: B810000000            mov eax, 00000010h
  loc_0049D532: E859F1F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D537: 8BCC                  mov ecx, esp
  loc_0049D539: 8B95FCFEFFFF          mov edx, var_104
  loc_0049D53F: 8911                  mov [ecx], edx
  loc_0049D541: 8B8500FFFFFF          mov eax, var_100
  loc_0049D547: 894104                mov [ecx+00000004h], eax
  loc_0049D54A: 8B9504FFFFFF          mov edx, var_FC
  loc_0049D550: 895108                mov [ecx+00000008h], edx
  loc_0049D553: 8B8508FFFFFF          mov eax, var_F8
  loc_0049D559: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D55C: 8B4D08                mov ecx, arg_8
  loc_0049D55F: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D562: 8B4508                mov eax, arg_8
  loc_0049D565: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D568: 8B01                  mov eax, [ecx]
  loc_0049D56A: 52                    push edx
  loc_0049D56B: FF9000010000          call [eax+00000100h]
loc_0049D571:   DBE2 fnclex
  loc_0049D573: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D579: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D580: 7D26                  jge 0049D5A8h
  loc_0049D582: 6800010000            push 00000100h
  loc_0049D587: 68CC9C4100            push 00419CCCh
  loc_0049D58C: 8B4D08                mov ecx, arg_8
  loc_0049D58F: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D592: 52                    push edx
  loc_0049D593: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049D599: 50                    push eax
  loc_0049D59A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D5A0: 898570FDFFFF          mov var_290, eax
  loc_0049D5A6: EB0A                  jmp 0049D5B2h
  loc_0049D5A8: C78570FDFFFF00000000  mov var_290, 00000000h
  loc_0049D5B2: C745FC4E000000        mov var_4, 0000004Eh
  loc_0049D5B9: C785F4FEFFFF04000280  mov var_10C, 80020004h
  loc_0049D5C3: C785ECFEFFFF0A000000  mov var_114, 0000000Ah
  loc_0049D5CD: C78504FFFFFF04000280  mov var_FC, 80020004h
  loc_0049D5D7: C785FCFEFFFF0A000000  mov var_104, 0000000Ah
  loc_0049D5E1: B810000000            mov eax, 00000010h
  loc_0049D5E6: E8A5F0F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D5EB: 8BCC                  mov ecx, esp
  loc_0049D5ED: 8B95ECFEFFFF          mov edx, var_114
  loc_0049D5F3: 8911                  mov [ecx], edx
  loc_0049D5F5: 8B85F0FEFFFF          mov eax, var_110
  loc_0049D5FB: 894104                mov [ecx+00000004h], eax
  loc_0049D5FE: 8B95F4FEFFFF          mov edx, var_10C
  loc_0049D604: 895108                mov [ecx+00000008h], edx
  loc_0049D607: 8B85F8FEFFFF          mov eax, var_108
  loc_0049D60D: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D610: B810000000            mov eax, 00000010h
  loc_0049D615: E876F0F6FF            call 0040C690h ; __vbaChkstk
  loc_0049D61A: 8BCC                  mov ecx, esp
  loc_0049D61C: 8B95FCFEFFFF          mov edx, var_104
  loc_0049D622: 8911                  mov [ecx], edx
  loc_0049D624: 8B8500FFFFFF          mov eax, var_100
  loc_0049D62A: 894104                mov [ecx+00000004h], eax
  loc_0049D62D: 8B9504FFFFFF          mov edx, var_FC
  loc_0049D633: 895108                mov [ecx+00000008h], edx
  loc_0049D636: 8B8508FFFFFF          mov eax, var_F8
  loc_0049D63C: 89410C                mov [ecx+0000000Ch], eax
  loc_0049D63F: 8B4D08                mov ecx, arg_8
  loc_0049D642: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D645: 8B4508                mov eax, arg_8
  loc_0049D648: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D64B: 8B01                  mov eax, [ecx]
  loc_0049D64D: 52                    push edx
  loc_0049D64E: FF90AC000000          call [eax+000000ACh]
loc_0049D654:   DBE2 fnclex
  loc_0049D656: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D65C: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D663: 7D26                  jge 0049D68Bh
  loc_0049D665: 68AC000000            push 000000ACh
  loc_0049D66A: 68CC9C4100            push 00419CCCh
  loc_0049D66F: 8B4D08                mov ecx, arg_8
  loc_0049D672: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D675: 52                    push edx
  loc_0049D676: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049D67C: 50                    push eax
  loc_0049D67D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D683: 89856CFDFFFF          mov var_294, eax
  loc_0049D689: EB0A                  jmp 0049D695h
  loc_0049D68B: C7856CFDFFFF00000000  mov var_294, 00000000h
  loc_0049D695: C745FC50000000        mov var_4, 00000050h
  loc_0049D69C: 8D4DA4                lea ecx, var_5C
  loc_0049D69F: 51                    push ecx
  loc_0049D6A0: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049D6A6: 8B02                  mov eax, [edx]
  loc_0049D6A8: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049D6AE: 51                    push ecx
  loc_0049D6AF: FF5054                call [eax+00000054h]
loc_0049D6B2:   DBE2 fnclex
  loc_0049D6B4: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D6BA: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D6C1: 7D23                  jge 0049D6E6h
  loc_0049D6C3: 6A54                  push 00000054h
  loc_0049D6C5: 68CC9C4100            push 00419CCCh
  loc_0049D6CA: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049D6D0: 52                    push edx
  loc_0049D6D1: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049D6D7: 50                    push eax
  loc_0049D6D8: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D6DE: 898568FDFFFF          mov var_298, eax
  loc_0049D6E4: EB0A                  jmp 0049D6F0h
  loc_0049D6E6: C78568FDFFFF00000000  mov var_298, 00000000h
  loc_0049D6F0: 8B4DA4                mov ecx, var_5C
  loc_0049D6F3: 898DA0FEFFFF          mov var_160, ecx
  loc_0049D6F9: C78504FFFFFFECD04100  mov var_FC, 0041D0ECh ; "data"
  loc_0049D703: C785FCFEFFFF08000000  mov var_104, 00000008h
  loc_0049D70D: 8D55A0                lea edx, var_60
  loc_0049D710: 52                    push edx
  loc_0049D711: B810000000            mov eax, 00000010h
  loc_0049D716: E875EFF6FF            call 0040C690h ; __vbaChkstk
  loc_0049D71B: 8BC4                  mov eax, esp
  loc_0049D71D: 8B8DFCFEFFFF          mov ecx, var_104
  loc_0049D723: 8908                  mov [eax], ecx
  loc_0049D725: 8B9500FFFFFF          mov edx, var_100
  loc_0049D72B: 895004                mov [eax+00000004h], edx
  loc_0049D72E: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0049D734: 894808                mov [eax+00000008h], ecx
  loc_0049D737: 8B9508FFFFFF          mov edx, var_F8
  loc_0049D73D: 89500C                mov [eax+0000000Ch], edx
  loc_0049D740: 8B85A0FEFFFF          mov eax, var_160
  loc_0049D746: 8B08                  mov ecx, [eax]
  loc_0049D748: 8B95A0FEFFFF          mov edx, var_160
  loc_0049D74E: 52                    push edx
  loc_0049D74F: FF5128                call [ecx+00000028h]
loc_0049D752:   DBE2 fnclex
  loc_0049D754: 89859CFEFFFF          mov var_164, eax
  loc_0049D75A: 83BD9CFEFFFF00        cmp var_164, 00000000h
  loc_0049D761: 7D23                  jge 0049D786h
  loc_0049D763: 6A28                  push 00000028h
  loc_0049D765: 689C9D4100            push 00419D9Ch
  loc_0049D76A: 8B85A0FEFFFF          mov eax, var_160
  loc_0049D770: 50                    push eax
  loc_0049D771: 8B8D9CFEFFFF          mov ecx, var_164
  loc_0049D777: 51                    push ecx
  loc_0049D778: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D77E: 898564FDFFFF          mov var_29C, eax
  loc_0049D784: EB0A                  jmp 0049D790h
  loc_0049D786: C78564FDFFFF00000000  mov var_29C, 00000000h
  loc_0049D790: 8B55A0                mov edx, var_60
  loc_0049D793: 899598FEFFFF          mov var_168, edx
  loc_0049D799: 8D8574FFFFFF          lea eax, var_8C
  loc_0049D79F: 50                    push eax
  loc_0049D7A0: 8B8D98FEFFFF          mov ecx, var_168
  loc_0049D7A6: 8B11                  mov edx, [ecx]
  loc_0049D7A8: 8B8598FEFFFF          mov eax, var_168
  loc_0049D7AE: 50                    push eax
  loc_0049D7AF: FF5234                call [edx+00000034h]
loc_0049D7B2:   DBE2 fnclex
  loc_0049D7B4: 898594FEFFFF          mov var_16C, eax
  loc_0049D7BA: 83BD94FEFFFF00        cmp var_16C, 00000000h
  loc_0049D7C1: 7D23                  jge 0049D7E6h
  loc_0049D7C3: 6A34                  push 00000034h
  loc_0049D7C5: 68DC9C4100            push 00419CDCh
  loc_0049D7CA: 8B8D98FEFFFF          mov ecx, var_168
  loc_0049D7D0: 51                    push ecx
  loc_0049D7D1: 8B9594FEFFFF          mov edx, var_16C
  loc_0049D7D7: 52                    push edx
  loc_0049D7D8: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D7DE: 898560FDFFFF          mov var_2A0, eax
  loc_0049D7E4: EB0A                  jmp 0049D7F0h
  loc_0049D7E6: C78560FDFFFF00000000  mov var_2A0, 00000000h
  loc_0049D7F0: 8D8574FFFFFF          lea eax, var_8C
  loc_0049D7F6: 50                    push eax
  loc_0049D7F7: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_0049D7FD: DD5DCC                fstp real8 ptr var_34
  loc_0049D800: 8D4DA0                lea ecx, var_60
  loc_0049D803: 51                    push ecx
  loc_0049D804: 8D55A4                lea edx, var_5C
  loc_0049D807: 52                    push edx
  loc_0049D808: 6A02                  push 00000002h
  loc_0049D80A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049D810: 83C40C                add esp, 0000000Ch
  loc_0049D813: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049D819: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049D81F: C745FC52000000        mov var_4, 00000052h
  loc_0049D826: FF1510114000          call [00401110h] ; rtcDoEvents
  loc_0049D82C: C745FC54000000        mov var_4, 00000054h
  loc_0049D833: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049D839: 8B08                  mov ecx, [eax]
  loc_0049D83B: 8B9548FEFFFF          mov edx, var_1B8
  loc_0049D841: 52                    push edx
  loc_0049D842: FF9190000000          call [ecx+00000090h]
loc_0049D848:   DBE2 fnclex
  loc_0049D84A: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D850: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D857: 7D26                  jge 0049D87Fh
  loc_0049D859: 6890000000            push 00000090h
  loc_0049D85E: 68CC9C4100            push 00419CCCh
  loc_0049D863: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049D869: 50                    push eax
  loc_0049D86A: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049D870: 51                    push ecx
  loc_0049D871: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D877: 89855CFDFFFF          mov var_2A4, eax
  loc_0049D87D: EB0A                  jmp 0049D889h
  loc_0049D87F: C7855CFDFFFF00000000  mov var_2A4, 00000000h
  loc_0049D889: E949F3FFFF            jmp 0049CBD7h
  loc_0049D88E: C745FC58000000        mov var_4, 00000058h
  loc_0049D895: 8D95B8FEFFFF          lea edx, var_148
  loc_0049D89B: 52                    push edx
  loc_0049D89C: 8B4508                mov eax, arg_8
  loc_0049D89F: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D8A2: 8B5508                mov edx, arg_8
  loc_0049D8A5: 8B4234                mov eax, [edx+00000034h]
  loc_0049D8A8: 8B10                  mov edx, [eax]
  loc_0049D8AA: 51                    push ecx
  loc_0049D8AB: FF5234                call [edx+00000034h]
loc_0049D8AE:   DBE2 fnclex
  loc_0049D8B0: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D8B6: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D8BD: 7D23                  jge 0049D8E2h
  loc_0049D8BF: 6A34                  push 00000034h
  loc_0049D8C1: 68CC9C4100            push 00419CCCh
  loc_0049D8C6: 8B4508                mov eax, arg_8
  loc_0049D8C9: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D8CC: 51                    push ecx
  loc_0049D8CD: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049D8D3: 52                    push edx
  loc_0049D8D4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D8DA: 898558FDFFFF          mov var_2A8, eax
  loc_0049D8E0: EB0A                  jmp 0049D8ECh
  loc_0049D8E2: C78558FDFFFF00000000  mov var_2A8, 00000000h
  loc_0049D8EC: 8D85B4FEFFFF          lea eax, var_14C
  loc_0049D8F2: 50                    push eax
  loc_0049D8F3: 8B4D08                mov ecx, arg_8
  loc_0049D8F6: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D8F9: 8B4508                mov eax, arg_8
  loc_0049D8FC: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D8FF: 8B01                  mov eax, [ecx]
  loc_0049D901: 52                    push edx
  loc_0049D902: FF5050                call [eax+00000050h]
loc_0049D905:   DBE2 fnclex
  loc_0049D907: 8985A0FEFFFF          mov var_160, eax
  loc_0049D90D: 83BDA0FEFFFF00        cmp var_160, 00000000h
  loc_0049D914: 7D23                  jge 0049D939h
  loc_0049D916: 6A50                  push 00000050h
  loc_0049D918: 68CC9C4100            push 00419CCCh
  loc_0049D91D: 8B4D08                mov ecx, arg_8
  loc_0049D920: 8B5134                mov edx, [ecx+00000034h]
  loc_0049D923: 52                    push edx
  loc_0049D924: 8B85A0FEFFFF          mov eax, var_160
  loc_0049D92A: 50                    push eax
  loc_0049D92B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D931: 898554FDFFFF          mov var_2AC, eax
  loc_0049D937: EB0A                  jmp 0049D943h
  loc_0049D939: C78554FDFFFF00000000  mov var_2AC, 00000000h
  loc_0049D943: 0FBF8DB8FEFFFF        movsx ecx, var_148
  loc_0049D94A: F7D9                  neg ecx
  loc_0049D94C: 1BC9                  sbb ecx, ecx
  loc_0049D94E: 41                    inc ecx
  loc_0049D94F: 0FBF95B4FEFFFF        movsx edx, var_14C
  loc_0049D956: F7DA                  neg edx
  loc_0049D958: 1BD2                  sbb edx, edx
  loc_0049D95A: 42                    inc edx
  loc_0049D95B: 0BCA                  or ecx, edx
  loc_0049D95D: 85C9                  test ecx, ecx
  loc_0049D95F: 745D                  jz 0049D9BEh
  loc_0049D961: C745FC59000000        mov var_4, 00000059h
  loc_0049D968: 8B4508                mov eax, arg_8
  loc_0049D96B: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D96E: 8B5508                mov edx, arg_8
  loc_0049D971: 8B4234                mov eax, [edx+00000034h]
  loc_0049D974: 8B10                  mov edx, [eax]
  loc_0049D976: 51                    push ecx
  loc_0049D977: FF9298000000          call [edx+00000098h]
loc_0049D97D:   DBE2 fnclex
  loc_0049D97F: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D985: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D98C: 7D26                  jge 0049D9B4h
  loc_0049D98E: 6898000000            push 00000098h
  loc_0049D993: 68CC9C4100            push 00419CCCh
  loc_0049D998: 8B4508                mov eax, arg_8
  loc_0049D99B: 8B4834                mov ecx, [eax+00000034h]
  loc_0049D99E: 51                    push ecx
  loc_0049D99F: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049D9A5: 52                    push edx
  loc_0049D9A6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D9AC: 898550FDFFFF          mov var_2B0, eax
  loc_0049D9B2: EB0A                  jmp 0049D9BEh
  loc_0049D9B4: C78550FDFFFF00000000  mov var_2B0, 00000000h
  loc_0049D9BE: C745FC5C000000        mov var_4, 0000005Ch
  loc_0049D9C5: 8D85B0FEFFFF          lea eax, var_150
  loc_0049D9CB: 50                    push eax
  loc_0049D9CC: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049D9D2: 8B11                  mov edx, [ecx]
  loc_0049D9D4: 8B8548FEFFFF          mov eax, var_1B8
  loc_0049D9DA: 50                    push eax
  loc_0049D9DB: FF5268                call [edx+00000068h]
loc_0049D9DE:   DBE2 fnclex
  loc_0049D9E0: 8985A4FEFFFF          mov var_15C, eax
  loc_0049D9E6: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049D9ED: 7D23                  jge 0049DA12h
  loc_0049D9EF: 6A68                  push 00000068h
  loc_0049D9F1: 68CC9C4100            push 00419CCCh
  loc_0049D9F6: 8B8D48FEFFFF          mov ecx, var_1B8
  loc_0049D9FC: 51                    push ecx
  loc_0049D9FD: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049DA03: 52                    push edx
  loc_0049DA04: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DA0A: 89854CFDFFFF          mov var_2B4, eax
  loc_0049DA10: EB0A                  jmp 0049DA1Ch
  loc_0049DA12: C7854CFDFFFF00000000  mov var_2B4, 00000000h
  loc_0049DA1C: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0049DA22: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_0049DA28: 8B4D08                mov ecx, arg_8
  loc_0049DA2B: 6689413A              mov [ecx+0000003Ah], ax
  loc_0049DA2F: C745FC5E000000        mov var_4, 0000005Eh
  loc_0049DA36: 8B5508                mov edx, arg_8
  loc_0049DA39: 8B02                  mov eax, [edx]
  loc_0049DA3B: 8B4D08                mov ecx, arg_8
  loc_0049DA3E: 51                    push ecx
  loc_0049DA3F: FF9008030000          call [eax+00000308h]
  loc_0049DA45: 50                    push eax
  loc_0049DA46: 8D55A4                lea edx, var_5C
  loc_0049DA49: 52                    push edx
  loc_0049DA4A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049DA50: 8985A4FEFFFF          mov var_15C, eax
  loc_0049DA56: 8B4508                mov eax, arg_8
  loc_0049DA59: 668B483A              mov cx, [eax+0000003Ah]
  loc_0049DA5D: 51                    push ecx
  loc_0049DA5E: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_0049DA64: 8BD0                  mov edx, eax
  loc_0049DA66: 8D4DC8                lea ecx, var_38
  loc_0049DA69: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_0049DA6F: 50                    push eax
  loc_0049DA70: 68A8D24100            push 0041D2A8h ; " Rodada"
  loc_0049DA75: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_0049DA7B: 89854CFFFFFF          mov var_B4, eax
  loc_0049DA81: C78544FFFFFF08000000  mov var_BC, 00000008h
  loc_0049DA8B: C785E4FEFFFF588F4100  mov var_11C, 00418F58h
  loc_0049DA95: C785DCFEFFFF08000000  mov var_124, 00000008h
  loc_0049DA9F: 8D95DCFEFFFF          lea edx, var_124
  loc_0049DAA5: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0049DAAB: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049DAB1: C785F4FEFFFF3C894100  mov var_10C, 0041893Ch ; "s"
  loc_0049DABB: C785ECFEFFFF08000000  mov var_114, 00000008h
  loc_0049DAC5: 8D95ECFEFFFF          lea edx, var_114
  loc_0049DACB: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049DAD1: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049DAD7: 8B5508                mov edx, arg_8
  loc_0049DADA: 33C0                  xor eax, eax
  loc_0049DADC: 66837A3A01            cmp [edx+0000003Ah], 0001h
  loc_0049DAE1: 0F9FC0                setg al
  loc_0049DAE4: F7D8                  neg eax
  loc_0049DAE6: 66898504FFFFFF        mov var_FC, ax
  loc_0049DAED: C785FCFEFFFF0B000000  mov var_104, 0000000Bh
  loc_0049DAF7: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0049DAFD: 51                    push ecx
  loc_0049DAFE: 8D9574FFFFFF          lea edx, var_8C
  loc_0049DB04: 52                    push edx
  loc_0049DB05: 8D85FCFEFFFF          lea eax, var_104
  loc_0049DB0B: 50                    push eax
  loc_0049DB0C: 8D8D54FFFFFF          lea ecx, var_AC
  loc_0049DB12: 51                    push ecx
  loc_0049DB13: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_0049DB19: C785C4FEFFFF588F4100  mov var_13C, 00418F58h
  loc_0049DB23: C785BCFEFFFF08000000  mov var_144, 00000008h
  loc_0049DB2D: 8D95BCFEFFFF          lea edx, var_144
  loc_0049DB33: 8D8D24FFFFFF          lea ecx, var_DC
  loc_0049DB39: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_0049DB3F: 8B5508                mov edx, arg_8
  loc_0049DB42: 33C0                  xor eax, eax
  loc_0049DB44: 66837A3A00            cmp [edx+0000003Ah], 0000h
  loc_0049DB49: 0F94C0                setz al
  loc_0049DB4C: F7D8                  neg eax
  loc_0049DB4E: 668985D4FEFFFF        mov var_12C, ax
  loc_0049DB55: C785CCFEFFFF0B000000  mov var_134, 0000000Bh
  loc_0049DB5F: 8D8D44FFFFFF          lea ecx, var_BC
  loc_0049DB65: 51                    push ecx
  loc_0049DB66: 8D9554FFFFFF          lea edx, var_AC
  loc_0049DB6C: 52                    push edx
  loc_0049DB6D: 8D8534FFFFFF          lea eax, var_CC
  loc_0049DB73: 50                    push eax
  loc_0049DB74: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_0049DB7A: 50                    push eax
  loc_0049DB7B: 8D8D24FFFFFF          lea ecx, var_DC
  loc_0049DB81: 51                    push ecx
  loc_0049DB82: 8D95CCFEFFFF          lea edx, var_134
  loc_0049DB88: 52                    push edx
  loc_0049DB89: 8D8514FFFFFF          lea eax, var_EC
  loc_0049DB8F: 50                    push eax
  loc_0049DB90: FF15C0124000          call [004012C0h] ; rtcImmediateIf
  loc_0049DB96: 8D8D14FFFFFF          lea ecx, var_EC
  loc_0049DB9C: 51                    push ecx
  loc_0049DB9D: 8D55C4                lea edx, var_3C
  loc_0049DBA0: 52                    push edx
  loc_0049DBA1: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_0049DBA7: 50                    push eax
  loc_0049DBA8: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049DBAE: 8B08                  mov ecx, [eax]
  loc_0049DBB0: 8B95A4FEFFFF          mov edx, var_15C
  loc_0049DBB6: 52                    push edx
  loc_0049DBB7: FF5154                call [ecx+00000054h]
loc_0049DBBA:   DBE2 fnclex
  loc_0049DBBC: 8985A0FEFFFF          mov var_160, eax
  loc_0049DBC2: 83BDA0FEFFFF00        cmp var_160, 00000000h
  loc_0049DBC9: 7D23                  jge 0049DBEEh
  loc_0049DBCB: 6A54                  push 00000054h
  loc_0049DBCD: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_0049DBD2: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049DBD8: 50                    push eax
  loc_0049DBD9: 8B8DA0FEFFFF          mov ecx, var_160
  loc_0049DBDF: 51                    push ecx
  loc_0049DBE0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DBE6: 898548FDFFFF          mov var_2B8, eax
  loc_0049DBEC: EB0A                  jmp 0049DBF8h
  loc_0049DBEE: C78548FDFFFF00000000  mov var_2B8, 00000000h
  loc_0049DBF8: 8D55C4                lea edx, var_3C
  loc_0049DBFB: 52                    push edx
  loc_0049DBFC: 8D45C8                lea eax, var_38
  loc_0049DBFF: 50                    push eax
  loc_0049DC00: 6A02                  push 00000002h
  loc_0049DC02: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049DC08: 83C40C                add esp, 0000000Ch
  loc_0049DC0B: 8D4DA4                lea ecx, var_5C
  loc_0049DC0E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049DC14: 8D8D14FFFFFF          lea ecx, var_EC
  loc_0049DC1A: 51                    push ecx
  loc_0049DC1B: 8D9534FFFFFF          lea edx, var_CC
  loc_0049DC21: 52                    push edx
  loc_0049DC22: 8D8524FFFFFF          lea eax, var_DC
  loc_0049DC28: 50                    push eax
  loc_0049DC29: 8D8DCCFEFFFF          lea ecx, var_134
  loc_0049DC2F: 51                    push ecx
  loc_0049DC30: 8D9554FFFFFF          lea edx, var_AC
  loc_0049DC36: 52                    push edx
  loc_0049DC37: 8D8544FFFFFF          lea eax, var_BC
  loc_0049DC3D: 50                    push eax
  loc_0049DC3E: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0049DC44: 51                    push ecx
  loc_0049DC45: 8D9574FFFFFF          lea edx, var_8C
  loc_0049DC4B: 52                    push edx
  loc_0049DC4C: 8D85FCFEFFFF          lea eax, var_104
  loc_0049DC52: 50                    push eax
  loc_0049DC53: 6A09                  push 00000009h
  loc_0049DC55: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049DC5B: 83C428                add esp, 00000028h
  loc_0049DC5E: C745FC60000000        mov var_4, 00000060h
  loc_0049DC65: 6A00                  push 00000000h
  loc_0049DC67: 8D8D48FEFFFF          lea ecx, var_1B8
  loc_0049DC6D: 51                    push ecx
  loc_0049DC6E: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0049DC74: C745FC62000000        mov var_4, 00000062h
  loc_0049DC7B: 8B55D8                mov edx, var_28
  loc_0049DC7E: 8B02                  mov eax, [edx]
  loc_0049DC80: 8B4DD8                mov ecx, var_28
  loc_0049DC83: 51                    push ecx
  loc_0049DC84: FF9080000000          call [eax+00000080h]
loc_0049DC8A:   DBE2 fnclex
  loc_0049DC8C: 8985A4FEFFFF          mov var_15C, eax
  loc_0049DC92: 83BDA4FEFFFF00        cmp var_15C, 00000000h
  loc_0049DC99: 7D23                  jge 0049DCBEh
  loc_0049DC9B: 6880000000            push 00000080h
  loc_0049DCA0: 68CC9C4100            push 00419CCCh
  loc_0049DCA5: 8B55D8                mov edx, var_28
  loc_0049DCA8: 52                    push edx
  loc_0049DCA9: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049DCAF: 50                    push eax
  loc_0049DCB0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DCB6: 898544FDFFFF          mov var_2BC, eax
  loc_0049DCBC: EB0A                  jmp 0049DCC8h
  loc_0049DCBE: C78544FDFFFF00000000  mov var_2BC, 00000000h
  loc_0049DCC8: C745FC64000000        mov var_4, 00000064h
  loc_0049DCCF: 68BC9C4100            push 00419CBCh
  loc_0049DCD4: 6A00                  push 00000000h
  loc_0049DCD6: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_0049DCDC: 50                    push eax
  loc_0049DCDD: 8D4DD8                lea ecx, var_28
  loc_0049DCE0: 51                    push ecx
  loc_0049DCE1: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049DCE7: C745FC66000000        mov var_4, 00000066h
  loc_0049DCEE: 8B5508                mov edx, arg_8
  loc_0049DCF1: 8B4234                mov eax, [edx+00000034h]
  loc_0049DCF4: 898504FFFFFF          mov var_FC, eax
  loc_0049DCFA: C785FCFEFFFF09000000  mov var_104, 00000009h
  loc_0049DD04: B810000000            mov eax, 00000010h
  loc_0049DD09: E882E9F6FF            call 0040C690h ; __vbaChkstk
  loc_0049DD0E: 8BCC                  mov ecx, esp
  loc_0049DD10: 8B95FCFEFFFF          mov edx, var_104
  loc_0049DD16: 8911                  mov [ecx], edx
  loc_0049DD18: 8B8500FFFFFF          mov eax, var_100
  loc_0049DD1E: 894104                mov [ecx+00000004h], eax
  loc_0049DD21: 8B9504FFFFFF          mov edx, var_FC
  loc_0049DD27: 895108                mov [ecx+00000008h], edx
  loc_0049DD2A: 8B8508FFFFFF          mov eax, var_F8
  loc_0049DD30: 89410C                mov [ecx+0000000Ch], eax
  loc_0049DD33: 6A00                  push 00000000h
  loc_0049DD35: 6A09                  push 00000009h
  loc_0049DD37: 8B4D08                mov ecx, arg_8
  loc_0049DD3A: 8B11                  mov edx, [ecx]
  loc_0049DD3C: 8B4508                mov eax, arg_8
  loc_0049DD3F: 50                    push eax
  loc_0049DD40: FF928C030000          call [edx+0000038Ch]
  loc_0049DD46: 50                    push eax
  loc_0049DD47: 8D4DA4                lea ecx, var_5C
  loc_0049DD4A: 51                    push ecx
  loc_0049DD4B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049DD51: 50                    push eax
  loc_0049DD52: FF154C124000          call [0040124Ch] ; __vbaLateIdStAd
  loc_0049DD58: 83C41C                add esp, 0000001Ch
  loc_0049DD5B: 8D4DA4                lea ecx, var_5C
  loc_0049DD5E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049DD64: E92D020000            jmp 0049DF96h
  loc_0049DD69: C745FC69000000        mov var_4, 00000069h
  loc_0049DD70: BAF0C84100            mov edx, 0041C8F0h ; "Abre_rsGrid"
  loc_0049DD75: 8D4DC4                lea ecx, var_3C
  loc_0049DD78: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049DD7E: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049DD83: 8D4DC8                lea ecx, var_38
  loc_0049DD86: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049DD8C: 8D55C4                lea edx, var_3C
  loc_0049DD8F: 52                    push edx
  loc_0049DD90: 8D45C8                lea eax, var_38
  loc_0049DD93: 50                    push eax
  loc_0049DD94: E837AC0300            call 004D89D0h
  loc_0049DD99: 898534FEFFFF          mov var_1CC, eax
  loc_0049DD9F: 8D4DC4                lea ecx, var_3C
  loc_0049DDA2: 51                    push ecx
  loc_0049DDA3: 8D55C8                lea edx, var_38
  loc_0049DDA6: 52                    push edx
  loc_0049DDA7: 6A02                  push 00000002h
  loc_0049DDA9: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049DDAF: 83C40C                add esp, 0000000Ch
  loc_0049DDB2: 8B8534FEFFFF          mov eax, var_1CC
  loc_0049DDB8: 898540FDFFFF          mov var_2C0, eax
  loc_0049DDBE: 83BD40FDFFFF03        cmp var_2C0, 00000003h
  loc_0049DDC5: 7424                  jz 0049DDEBh
  loc_0049DDC7: 83BD40FDFFFF04        cmp var_2C0, 00000004h
  loc_0049DDCE: 0F84A2010000          jz 0049DF76h
  loc_0049DDD4: 83BD40FDFFFF05        cmp var_2C0, 00000005h
  loc_0049DDDB: 0F84A6010000          jz 0049DF87h
  loc_0049DDE1: E9B0010000            jmp 0049DF96h
  loc_0049DDE6: E9AB010000            jmp 0049DF96h
  loc_0049DDEB: C745FC6B000000        mov var_4, 0000006Bh
  loc_0049DDF2: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049DDF8: 50                    push eax
  loc_0049DDF9: 8D4DA0                lea ecx, var_60
  loc_0049DDFC: 51                    push ecx
  loc_0049DDFD: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049DE03: 89859CFEFFFF          mov var_164, eax
  loc_0049DE09: C7854CFFFFFF04000280  mov var_B4, 80020004h
  loc_0049DE13: C78544FFFFFF0A000000  mov var_BC, 0000000Ah
  loc_0049DE1D: C7855CFFFFFF04000280  mov var_A4, 80020004h
  loc_0049DE27: C78554FFFFFF0A000000  mov var_AC, 0000000Ah
  loc_0049DE31: C7856CFFFFFF04000280  mov var_94, 80020004h
  loc_0049DE3B: C78564FFFFFF0A000000  mov var_9C, 0000000Ah
  loc_0049DE45: C7857CFFFFFF04000280  mov var_84, 80020004h
  loc_0049DE4F: C78574FFFFFF0A000000  mov var_8C, 0000000Ah
  loc_0049DE59: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049DE5F: 50                    push eax
  loc_0049DE60: 8D55A4                lea edx, var_5C
  loc_0049DE63: 52                    push edx
  loc_0049DE64: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049DE6A: 8985A4FEFFFF          mov var_15C, eax
  loc_0049DE70: 8D85B0FEFFFF          lea eax, var_150
  loc_0049DE76: 50                    push eax
  loc_0049DE77: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049DE7D: 8B11                  mov edx, [ecx]
  loc_0049DE7F: 8B85A4FEFFFF          mov eax, var_15C
  loc_0049DE85: 50                    push eax
  loc_0049DE86: FF521C                call [edx+0000001Ch]
loc_0049DE89:   DBE2 fnclex
  loc_0049DE8B: 8985A0FEFFFF          mov var_160, eax
  loc_0049DE91: 83BDA0FEFFFF00        cmp var_160, 00000000h
  loc_0049DE98: 7D23                  jge 0049DEBDh
  loc_0049DE9A: 6A1C                  push 0000001Ch
  loc_0049DE9C: 68D4884100            push 004188D4h
  loc_0049DEA1: 8B8DA4FEFFFF          mov ecx, var_15C
  loc_0049DEA7: 51                    push ecx
  loc_0049DEA8: 8B95A0FEFFFF          mov edx, var_160
  loc_0049DEAE: 52                    push edx
  loc_0049DEAF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DEB5: 89853CFDFFFF          mov var_2C4, eax
  loc_0049DEBB: EB0A                  jmp 0049DEC7h
  loc_0049DEBD: C7853CFDFFFF00000000  mov var_2C4, 00000000h
  loc_0049DEC7: 8D8544FFFFFF          lea eax, var_BC
  loc_0049DECD: 50                    push eax
  loc_0049DECE: 8D8D54FFFFFF          lea ecx, var_AC
  loc_0049DED4: 51                    push ecx
  loc_0049DED5: 8D9564FFFFFF          lea edx, var_9C
  loc_0049DEDB: 52                    push edx
  loc_0049DEDC: 8D8574FFFFFF          lea eax, var_8C
  loc_0049DEE2: 50                    push eax
  loc_0049DEE3: 8B8DB0FEFFFF          mov ecx, var_150
  loc_0049DEE9: 51                    push ecx
  loc_0049DEEA: 8B959CFEFFFF          mov edx, var_164
  loc_0049DEF0: 8B02                  mov eax, [edx]
  loc_0049DEF2: 8B8D9CFEFFFF          mov ecx, var_164
  loc_0049DEF8: 51                    push ecx
  loc_0049DEF9: FF5044                call [eax+00000044h]
loc_0049DEFC:   DBE2 fnclex
  loc_0049DEFE: 898598FEFFFF          mov var_168, eax
  loc_0049DF04: 83BD98FEFFFF00        cmp var_168, 00000000h
  loc_0049DF0B: 7D23                  jge 0049DF30h
  loc_0049DF0D: 6A44                  push 00000044h
  loc_0049DF0F: 68D4884100            push 004188D4h
  loc_0049DF14: 8B959CFEFFFF          mov edx, var_164
  loc_0049DF1A: 52                    push edx
  loc_0049DF1B: 8B8598FEFFFF          mov eax, var_168
  loc_0049DF21: 50                    push eax
  loc_0049DF22: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DF28: 898538FDFFFF          mov var_2C8, eax
  loc_0049DF2E: EB0A                  jmp 0049DF3Ah
  loc_0049DF30: C78538FDFFFF00000000  mov var_2C8, 00000000h
  loc_0049DF3A: 8D4DA0                lea ecx, var_60
  loc_0049DF3D: 51                    push ecx
  loc_0049DF3E: 8D55A4                lea edx, var_5C
  loc_0049DF41: 52                    push edx
  loc_0049DF42: 6A02                  push 00000002h
  loc_0049DF44: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049DF4A: 83C40C                add esp, 0000000Ch
  loc_0049DF4D: 8D8544FFFFFF          lea eax, var_BC
  loc_0049DF53: 50                    push eax
  loc_0049DF54: 8D8D54FFFFFF          lea ecx, var_AC
  loc_0049DF5A: 51                    push ecx
  loc_0049DF5B: 8D9564FFFFFF          lea edx, var_9C
  loc_0049DF61: 52                    push edx
  loc_0049DF62: 8D8574FFFFFF          lea eax, var_8C
  loc_0049DF68: 50                    push eax
  loc_0049DF69: 6A04                  push 00000004h
  loc_0049DF6B: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049DF71: 83C414                add esp, 00000014h
  loc_0049DF74: EB20                  jmp 0049DF96h
  loc_0049DF76: C745FC6D000000        mov var_4, 0000006Dh
  loc_0049DF7D: 6AFE                  push FFFFFFFEh
  loc_0049DF7F: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049DF85: EB0F                  jmp 0049DF96h
  loc_0049DF87: C745FC6F000000        mov var_4, 0000006Fh
  loc_0049DF8E: 6AFF                  push FFFFFFFFh
  loc_0049DF90: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049DF96: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049DF9C: 9B                    fwait
  loc_0049DF9D: 6876E04900            push 0049E076h ; "쀳䶋擠ඉ"
  loc_0049DFA2: E9B9000000            jmp 0049E060h
  loc_0049DFA7: 8D4DA8                lea ecx, var_58
  loc_0049DFAA: 51                    push ecx
  loc_0049DFAB: 8D55AC                lea edx, var_54
  loc_0049DFAE: 52                    push edx
  loc_0049DFAF: 8D45B0                lea eax, var_50
  loc_0049DFB2: 50                    push eax
  loc_0049DFB3: 8D4DB4                lea ecx, var_4C
  loc_0049DFB6: 51                    push ecx
  loc_0049DFB7: 8D55B8                lea edx, var_48
  loc_0049DFBA: 52                    push edx
  loc_0049DFBB: 8D45BC                lea eax, var_44
  loc_0049DFBE: 50                    push eax
  loc_0049DFBF: 8D4DC0                lea ecx, var_40
  loc_0049DFC2: 51                    push ecx
  loc_0049DFC3: 8D55C4                lea edx, var_3C
  loc_0049DFC6: 52                    push edx
  loc_0049DFC7: 8D45C8                lea eax, var_38
  loc_0049DFCA: 50                    push eax
  loc_0049DFCB: 6A09                  push 00000009h
  loc_0049DFCD: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049DFD3: 83C428                add esp, 00000028h
  loc_0049DFD6: 8D4D84                lea ecx, var_7C
  loc_0049DFD9: 51                    push ecx
  loc_0049DFDA: 8D5588                lea edx, var_78
  loc_0049DFDD: 52                    push edx
  loc_0049DFDE: 8D458C                lea eax, var_74
  loc_0049DFE1: 50                    push eax
  loc_0049DFE2: 8D4D90                lea ecx, var_70
  loc_0049DFE5: 51                    push ecx
  loc_0049DFE6: 8D5594                lea edx, var_6C
  loc_0049DFE9: 52                    push edx
  loc_0049DFEA: 8D4598                lea eax, var_68
  loc_0049DFED: 50                    push eax
  loc_0049DFEE: 8D4D9C                lea ecx, var_64
  loc_0049DFF1: 51                    push ecx
  loc_0049DFF2: 8D55A0                lea edx, var_60
  loc_0049DFF5: 52                    push edx
  loc_0049DFF6: 8D45A4                lea eax, var_5C
  loc_0049DFF9: 50                    push eax
  loc_0049DFFA: 6A09                  push 00000009h
  loc_0049DFFC: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049E002: 83C428                add esp, 00000028h
  loc_0049E005: 8D8D14FFFFFF          lea ecx, var_EC
  loc_0049E00B: 51                    push ecx
  loc_0049E00C: 8D9524FFFFFF          lea edx, var_DC
  loc_0049E012: 52                    push edx
  loc_0049E013: 8D8534FFFFFF          lea eax, var_CC
  loc_0049E019: 50                    push eax
  loc_0049E01A: 8D8D44FFFFFF          lea ecx, var_BC
  loc_0049E020: 51                    push ecx
  loc_0049E021: 8D9554FFFFFF          lea edx, var_AC
  loc_0049E027: 52                    push edx
  loc_0049E028: 8D8564FFFFFF          lea eax, var_9C
  loc_0049E02E: 50                    push eax
  loc_0049E02F: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0049E035: 51                    push ecx
  loc_0049E036: 6A07                  push 00000007h
  loc_0049E038: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049E03E: 83C420                add esp, 00000020h
  loc_0049E041: 8D9510FFFFFF          lea edx, var_F0
  loc_0049E047: 52                    push edx
  loc_0049E048: 6A00                  push 00000000h
  loc_0049E04A: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
  loc_0049E050: 8D850CFFFFFF          lea eax, var_F4
  loc_0049E056: 50                    push eax
  loc_0049E057: 6A00                  push 00000000h
  loc_0049E059: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_0049E05F:   C3 ret
  loc_0049E060: 8D8D48FEFFFF          lea ecx, var_1B8
  loc_0049E066: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E06C: 8D4DD8                lea ecx, var_28
  loc_0049E06F: FF15AC134000          call [004013ACh] ; __vbaFreeObj
loc_0049E075:   C3 ret
  loc_0049E076: 33C0                  xor eax, eax
  loc_0049E078: 8B4DE0                mov ecx, var_20
  loc_0049E07B: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049E082: 5F                    pop edi
  loc_0049E083: 5E                    pop esi
  loc_0049E084: 5B                    pop ebx
  loc_0049E085: 8BE5                  mov esp, ebp
  loc_0049E087: 5D                    pop ebp
  loc_0049E088: C20C00                retn 000Ch
End Sub

Private Sub Proc_10_17_49E0A0(arg_C) '49E0A0
  loc_0049E0A0: 55                    push ebp
  loc_0049E0A1: 8BEC                  mov ebp, esp
  loc_0049E0A3: 83EC18                sub esp, 00000018h
  loc_0049E0A6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049E0AB: 64A100000000          mov eax, fs:[00000000h]
  loc_0049E0B1: 50                    push eax
  loc_0049E0B2: 64892500000000        mov fs:[00000000h], esp
  loc_0049E0B9: B8C8000000            mov eax, 000000C8h
  loc_0049E0BE: E8CDE5F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E0C3: 53                    push ebx
  loc_0049E0C4: 56                    push esi
  loc_0049E0C5: 57                    push edi
  loc_0049E0C6: 8965E8                mov var_18, esp
  loc_0049E0C9: C745EC90534000        mov var_14, 00405390h
  loc_0049E0D0: C745F000000000        mov var_10, 00000000h
  loc_0049E0D7: C745F400000000        mov var_C, 00000000h
  loc_0049E0DE: C745FC01000000        mov var_4, 00000001h
  loc_0049E0E5: C745FC02000000        mov var_4, 00000002h
  loc_0049E0EC: 6A01                  push 00000001h
  loc_0049E0EE: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0049E0F4: C745FC04000000        mov var_4, 00000004h
  loc_0049E0FB: 8B450C                mov eax, arg_C
  loc_0049E0FE: 668B08                mov cx, [eax]
  loc_0049E101: 66F7D1                not cx
  loc_0049E104: 66894D88              mov var_78, cx
  loc_0049E108: C745800B000000        mov var_80, 0000000Bh
  loc_0049E10F: B810000000            mov eax, 00000010h
  loc_0049E114: E877E5F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E119: 8BD4                  mov edx, esp
  loc_0049E11B: 8B4580                mov eax, var_80
  loc_0049E11E: 8902                  mov [edx], eax
  loc_0049E120: 8B4D84                mov ecx, var_7C
  loc_0049E123: 894A04                mov [edx+00000004h], ecx
  loc_0049E126: 8B4588                mov eax, var_78
  loc_0049E129: 894208                mov [edx+00000008h], eax
  loc_0049E12C: 8B4D8C                mov ecx, var_74
  loc_0049E12F: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E132: 680D000180            push 8001000Dh
  loc_0049E137: 8B5508                mov edx, arg_8
  loc_0049E13A: 8B02                  mov eax, [edx]
  loc_0049E13C: 8B4D08                mov ecx, arg_8
  loc_0049E13F: 51                    push ecx
  loc_0049E140: FF904C030000          call [eax+0000034Ch]
  loc_0049E146: 50                    push eax
  loc_0049E147: 8D55D4                lea edx, var_2C
  loc_0049E14A: 52                    push edx
  loc_0049E14B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E151: 50                    push eax
  loc_0049E152: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E158: 8D4DD4                lea ecx, var_2C
  loc_0049E15B: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E161: 8D4D80                lea ecx, var_80
  loc_0049E164: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049E16A: C745FC06000000        mov var_4, 00000006h
  loc_0049E171: 8B450C                mov eax, arg_C
  loc_0049E174: 668B08                mov cx, [eax]
  loc_0049E177: 66F7D1                not cx
  loc_0049E17A: 66894D88              mov var_78, cx
  loc_0049E17E: C745800B000000        mov var_80, 0000000Bh
  loc_0049E185: B810000000            mov eax, 00000010h
  loc_0049E18A: E801E5F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E18F: 8BD4                  mov edx, esp
  loc_0049E191: 8B4580                mov eax, var_80
  loc_0049E194: 8902                  mov [edx], eax
  loc_0049E196: 8B4D84                mov ecx, var_7C
  loc_0049E199: 894A04                mov [edx+00000004h], ecx
  loc_0049E19C: 8B4588                mov eax, var_78
  loc_0049E19F: 894208                mov [edx+00000008h], eax
  loc_0049E1A2: 8B4D8C                mov ecx, var_74
  loc_0049E1A5: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E1A8: 680D000180            push 8001000Dh
  loc_0049E1AD: 8B5508                mov edx, arg_8
  loc_0049E1B0: 8B02                  mov eax, [edx]
  loc_0049E1B2: 8B4D08                mov ecx, arg_8
  loc_0049E1B5: 51                    push ecx
  loc_0049E1B6: FF9054030000          call [eax+00000354h]
  loc_0049E1BC: 50                    push eax
  loc_0049E1BD: 8D55D4                lea edx, var_2C
  loc_0049E1C0: 52                    push edx
  loc_0049E1C1: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E1C7: 50                    push eax
  loc_0049E1C8: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E1CE: 8D4DD4                lea ecx, var_2C
  loc_0049E1D1: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E1D7: 8D4D80                lea ecx, var_80
  loc_0049E1DA: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049E1E0: C745FC08000000        mov var_4, 00000008h
  loc_0049E1E7: 8B450C                mov eax, arg_C
  loc_0049E1EA: 668B08                mov cx, [eax]
  loc_0049E1ED: 66F7D1                not cx
  loc_0049E1F0: 66894D88              mov var_78, cx
  loc_0049E1F4: C745800B000000        mov var_80, 0000000Bh
  loc_0049E1FB: B810000000            mov eax, 00000010h
  loc_0049E200: E88BE4F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E205: 8BD4                  mov edx, esp
  loc_0049E207: 8B4580                mov eax, var_80
  loc_0049E20A: 8902                  mov [edx], eax
  loc_0049E20C: 8B4D84                mov ecx, var_7C
  loc_0049E20F: 894A04                mov [edx+00000004h], ecx
  loc_0049E212: 8B4588                mov eax, var_78
  loc_0049E215: 894208                mov [edx+00000008h], eax
  loc_0049E218: 8B4D8C                mov ecx, var_74
  loc_0049E21B: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E21E: 680D000180            push 8001000Dh
  loc_0049E223: 8B5508                mov edx, arg_8
  loc_0049E226: 8B02                  mov eax, [edx]
  loc_0049E228: 8B4D08                mov ecx, arg_8
  loc_0049E22B: 51                    push ecx
  loc_0049E22C: FF9098030000          call [eax+00000398h]
  loc_0049E232: 50                    push eax
  loc_0049E233: 8D55D4                lea edx, var_2C
  loc_0049E236: 52                    push edx
  loc_0049E237: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E23D: 50                    push eax
  loc_0049E23E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E244: 8D4DD4                lea ecx, var_2C
  loc_0049E247: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E24D: 8D4D80                lea ecx, var_80
  loc_0049E250: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049E256: C745FC0A000000        mov var_4, 0000000Ah
  loc_0049E25D: 8B450C                mov eax, arg_C
  loc_0049E260: 668B08                mov cx, [eax]
  loc_0049E263: 66F7D1                not cx
  loc_0049E266: 66894D88              mov var_78, cx
  loc_0049E26A: C745800B000000        mov var_80, 0000000Bh
  loc_0049E271: B810000000            mov eax, 00000010h
  loc_0049E276: E815E4F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E27B: 8BD4                  mov edx, esp
  loc_0049E27D: 8B4580                mov eax, var_80
  loc_0049E280: 8902                  mov [edx], eax
  loc_0049E282: 8B4D84                mov ecx, var_7C
  loc_0049E285: 894A04                mov [edx+00000004h], ecx
  loc_0049E288: 8B4588                mov eax, var_78
  loc_0049E28B: 894208                mov [edx+00000008h], eax
  loc_0049E28E: 8B4D8C                mov ecx, var_74
  loc_0049E291: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E294: 680D000180            push 8001000Dh
  loc_0049E299: 8B5508                mov edx, arg_8
  loc_0049E29C: 8B02                  mov eax, [edx]
  loc_0049E29E: 8B4D08                mov ecx, arg_8
  loc_0049E2A1: 51                    push ecx
  loc_0049E2A2: FF9058030000          call [eax+00000358h]
  loc_0049E2A8: 50                    push eax
  loc_0049E2A9: 8D55D4                lea edx, var_2C
  loc_0049E2AC: 52                    push edx
  loc_0049E2AD: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E2B3: 50                    push eax
  loc_0049E2B4: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E2BA: 8D4DD4                lea ecx, var_2C
  loc_0049E2BD: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E2C3: 8D4D80                lea ecx, var_80
  loc_0049E2C6: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049E2CC: C745FC0C000000        mov var_4, 0000000Ch
  loc_0049E2D3: 8B450C                mov eax, arg_C
  loc_0049E2D6: 894588                mov var_78, eax
  loc_0049E2D9: C745800B400000        mov var_80, 0000400Bh
  loc_0049E2E0: B810000000            mov eax, 00000010h
  loc_0049E2E5: E8A6E3F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E2EA: 8BCC                  mov ecx, esp
  loc_0049E2EC: 8B5580                mov edx, var_80
  loc_0049E2EF: 8911                  mov [ecx], edx
  loc_0049E2F1: 8B4584                mov eax, var_7C
  loc_0049E2F4: 894104                mov [ecx+00000004h], eax
  loc_0049E2F7: 8B5588                mov edx, var_78
  loc_0049E2FA: 895108                mov [ecx+00000008h], edx
  loc_0049E2FD: 8B458C                mov eax, var_74
  loc_0049E300: 89410C                mov [ecx+0000000Ch], eax
  loc_0049E303: 680D000180            push 8001000Dh
  loc_0049E308: 8B4D08                mov ecx, arg_8
  loc_0049E30B: 8B11                  mov edx, [ecx]
  loc_0049E30D: 8B4508                mov eax, arg_8
  loc_0049E310: 50                    push eax
  loc_0049E311: FF925C030000          call [edx+0000035Ch]
  loc_0049E317: 50                    push eax
  loc_0049E318: 8D4DD4                lea ecx, var_2C
  loc_0049E31B: 51                    push ecx
  loc_0049E31C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E322: 50                    push eax
  loc_0049E323: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E329: 8D4DD4                lea ecx, var_2C
  loc_0049E32C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E332: C745FC0E000000        mov var_4, 0000000Eh
  loc_0049E339: 8B550C                mov edx, arg_C
  loc_0049E33C: 895588                mov var_78, edx
  loc_0049E33F: C745800B400000        mov var_80, 0000400Bh
  loc_0049E346: B810000000            mov eax, 00000010h
  loc_0049E34B: E840E3F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E350: 8BC4                  mov eax, esp
  loc_0049E352: 8B4D80                mov ecx, var_80
  loc_0049E355: 8908                  mov [eax], ecx
  loc_0049E357: 8B5584                mov edx, var_7C
  loc_0049E35A: 895004                mov [eax+00000004h], edx
  loc_0049E35D: 8B4D88                mov ecx, var_78
  loc_0049E360: 894808                mov [eax+00000008h], ecx
  loc_0049E363: 8B558C                mov edx, var_74
  loc_0049E366: 89500C                mov [eax+0000000Ch], edx
  loc_0049E369: 680D000180            push 8001000Dh
  loc_0049E36E: 8B4508                mov eax, arg_8
  loc_0049E371: 8B08                  mov ecx, [eax]
  loc_0049E373: 8B5508                mov edx, arg_8
  loc_0049E376: 52                    push edx
  loc_0049E377: FF9164030000          call [ecx+00000364h]
  loc_0049E37D: 50                    push eax
  loc_0049E37E: 8D45D4                lea eax, var_2C
  loc_0049E381: 50                    push eax
  loc_0049E382: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E388: 50                    push eax
  loc_0049E389: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E38F: 8D4DD4                lea ecx, var_2C
  loc_0049E392: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E398: C745FC10000000        mov var_4, 00000010h
  loc_0049E39F: 8B4D0C                mov ecx, arg_C
  loc_0049E3A2: 894D88                mov var_78, ecx
  loc_0049E3A5: C745800B400000        mov var_80, 0000400Bh
  loc_0049E3AC: B810000000            mov eax, 00000010h
  loc_0049E3B1: E8DAE2F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E3B6: 8BD4                  mov edx, esp
  loc_0049E3B8: 8B4580                mov eax, var_80
  loc_0049E3BB: 8902                  mov [edx], eax
  loc_0049E3BD: 8B4D84                mov ecx, var_7C
  loc_0049E3C0: 894A04                mov [edx+00000004h], ecx
  loc_0049E3C3: 8B4588                mov eax, var_78
  loc_0049E3C6: 894208                mov [edx+00000008h], eax
  loc_0049E3C9: 8B4D8C                mov ecx, var_74
  loc_0049E3CC: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E3CF: 680D000180            push 8001000Dh
  loc_0049E3D4: 8B5508                mov edx, arg_8
  loc_0049E3D7: 8B02                  mov eax, [edx]
  loc_0049E3D9: 8B4D08                mov ecx, arg_8
  loc_0049E3DC: 51                    push ecx
  loc_0049E3DD: FF9068030000          call [eax+00000368h]
  loc_0049E3E3: 50                    push eax
  loc_0049E3E4: 8D55D4                lea edx, var_2C
  loc_0049E3E7: 52                    push edx
  loc_0049E3E8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E3EE: 50                    push eax
  loc_0049E3EF: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E3F5: 8D4DD4                lea ecx, var_2C
  loc_0049E3F8: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E3FE: C745FC12000000        mov var_4, 00000012h
  loc_0049E405: 8B450C                mov eax, arg_C
  loc_0049E408: 894588                mov var_78, eax
  loc_0049E40B: C745800B400000        mov var_80, 0000400Bh
  loc_0049E412: B810000000            mov eax, 00000010h
  loc_0049E417: E874E2F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E41C: 8BCC                  mov ecx, esp
  loc_0049E41E: 8B5580                mov edx, var_80
  loc_0049E421: 8911                  mov [ecx], edx
  loc_0049E423: 8B4584                mov eax, var_7C
  loc_0049E426: 894104                mov [ecx+00000004h], eax
  loc_0049E429: 8B5588                mov edx, var_78
  loc_0049E42C: 895108                mov [ecx+00000008h], edx
  loc_0049E42F: 8B458C                mov eax, var_74
  loc_0049E432: 89410C                mov [ecx+0000000Ch], eax
  loc_0049E435: 680D000180            push 8001000Dh
  loc_0049E43A: 8B4D08                mov ecx, arg_8
  loc_0049E43D: 8B11                  mov edx, [ecx]
  loc_0049E43F: 8B4508                mov eax, arg_8
  loc_0049E442: 50                    push eax
  loc_0049E443: FF9274030000          call [edx+00000374h]
  loc_0049E449: 50                    push eax
  loc_0049E44A: 8D4DD4                lea ecx, var_2C
  loc_0049E44D: 51                    push ecx
  loc_0049E44E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E454: 50                    push eax
  loc_0049E455: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E45B: 8D4DD4                lea ecx, var_2C
  loc_0049E45E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E464: C745FC14000000        mov var_4, 00000014h
  loc_0049E46B: 8B550C                mov edx, arg_C
  loc_0049E46E: 895588                mov var_78, edx
  loc_0049E471: C745800B400000        mov var_80, 0000400Bh
  loc_0049E478: B810000000            mov eax, 00000010h
  loc_0049E47D: E80EE2F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E482: 8BC4                  mov eax, esp
  loc_0049E484: 8B4D80                mov ecx, var_80
  loc_0049E487: 8908                  mov [eax], ecx
  loc_0049E489: 8B5584                mov edx, var_7C
  loc_0049E48C: 895004                mov [eax+00000004h], edx
  loc_0049E48F: 8B4D88                mov ecx, var_78
  loc_0049E492: 894808                mov [eax+00000008h], ecx
  loc_0049E495: 8B558C                mov edx, var_74
  loc_0049E498: 89500C                mov [eax+0000000Ch], edx
  loc_0049E49B: 680D000180            push 8001000Dh
  loc_0049E4A0: 8B4508                mov eax, arg_8
  loc_0049E4A3: 8B08                  mov ecx, [eax]
  loc_0049E4A5: 8B5508                mov edx, arg_8
  loc_0049E4A8: 52                    push edx
  loc_0049E4A9: FF9160030000          call [ecx+00000360h]
  loc_0049E4AF: 50                    push eax
  loc_0049E4B0: 8D45D4                lea eax, var_2C
  loc_0049E4B3: 50                    push eax
  loc_0049E4B4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E4BA: 50                    push eax
  loc_0049E4BB: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E4C1: 8D4DD4                lea ecx, var_2C
  loc_0049E4C4: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E4CA: C745FC16000000        mov var_4, 00000016h
  loc_0049E4D1: 8B4D0C                mov ecx, arg_C
  loc_0049E4D4: 894D88                mov var_78, ecx
  loc_0049E4D7: C745800B400000        mov var_80, 0000400Bh
  loc_0049E4DE: B810000000            mov eax, 00000010h
  loc_0049E4E3: E8A8E1F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E4E8: 8BD4                  mov edx, esp
  loc_0049E4EA: 8B4580                mov eax, var_80
  loc_0049E4ED: 8902                  mov [edx], eax
  loc_0049E4EF: 8B4D84                mov ecx, var_7C
  loc_0049E4F2: 894A04                mov [edx+00000004h], ecx
  loc_0049E4F5: 8B4588                mov eax, var_78
  loc_0049E4F8: 894208                mov [edx+00000008h], eax
  loc_0049E4FB: 8B4D8C                mov ecx, var_74
  loc_0049E4FE: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E501: 680D000180            push 8001000Dh
  loc_0049E506: 8B5508                mov edx, arg_8
  loc_0049E509: 8B02                  mov eax, [edx]
  loc_0049E50B: 8B4D08                mov ecx, arg_8
  loc_0049E50E: 51                    push ecx
  loc_0049E50F: FF9070030000          call [eax+00000370h]
  loc_0049E515: 50                    push eax
  loc_0049E516: 8D55D4                lea edx, var_2C
  loc_0049E519: 52                    push edx
  loc_0049E51A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E520: 50                    push eax
  loc_0049E521: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E527: 8D4DD4                lea ecx, var_2C
  loc_0049E52A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E530: C745FC18000000        mov var_4, 00000018h
  loc_0049E537: 8B450C                mov eax, arg_C
  loc_0049E53A: 894588                mov var_78, eax
  loc_0049E53D: C745800B400000        mov var_80, 0000400Bh
  loc_0049E544: B810000000            mov eax, 00000010h
  loc_0049E549: E842E1F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E54E: 8BCC                  mov ecx, esp
  loc_0049E550: 8B5580                mov edx, var_80
  loc_0049E553: 8911                  mov [ecx], edx
  loc_0049E555: 8B4584                mov eax, var_7C
  loc_0049E558: 894104                mov [ecx+00000004h], eax
  loc_0049E55B: 8B5588                mov edx, var_78
  loc_0049E55E: 895108                mov [ecx+00000008h], edx
  loc_0049E561: 8B458C                mov eax, var_74
  loc_0049E564: 89410C                mov [ecx+0000000Ch], eax
  loc_0049E567: 680D000180            push 8001000Dh
  loc_0049E56C: 8B4D08                mov ecx, arg_8
  loc_0049E56F: 8B11                  mov edx, [ecx]
  loc_0049E571: 8B4508                mov eax, arg_8
  loc_0049E574: 50                    push eax
  loc_0049E575: FF9278030000          call [edx+00000378h]
  loc_0049E57B: 50                    push eax
  loc_0049E57C: 8D4DD4                lea ecx, var_2C
  loc_0049E57F: 51                    push ecx
  loc_0049E580: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E586: 50                    push eax
  loc_0049E587: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E58D: 8D4DD4                lea ecx, var_2C
  loc_0049E590: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E596: C745FC1A000000        mov var_4, 0000001Ah
  loc_0049E59D: 8B550C                mov edx, arg_C
  loc_0049E5A0: 895588                mov var_78, edx
  loc_0049E5A3: C745800B400000        mov var_80, 0000400Bh
  loc_0049E5AA: B810000000            mov eax, 00000010h
  loc_0049E5AF: E8DCE0F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E5B4: 8BC4                  mov eax, esp
  loc_0049E5B6: 8B4D80                mov ecx, var_80
  loc_0049E5B9: 8908                  mov [eax], ecx
  loc_0049E5BB: 8B5584                mov edx, var_7C
  loc_0049E5BE: 895004                mov [eax+00000004h], edx
  loc_0049E5C1: 8B4D88                mov ecx, var_78
  loc_0049E5C4: 894808                mov [eax+00000008h], ecx
  loc_0049E5C7: 8B558C                mov edx, var_74
  loc_0049E5CA: 89500C                mov [eax+0000000Ch], edx
  loc_0049E5CD: 680D000180            push 8001000Dh
  loc_0049E5D2: 8B4508                mov eax, arg_8
  loc_0049E5D5: 8B08                  mov ecx, [eax]
  loc_0049E5D7: 8B5508                mov edx, arg_8
  loc_0049E5DA: 52                    push edx
  loc_0049E5DB: FF916C030000          call [ecx+0000036Ch]
  loc_0049E5E1: 50                    push eax
  loc_0049E5E2: 8D45D4                lea eax, var_2C
  loc_0049E5E5: 50                    push eax
  loc_0049E5E6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E5EC: 50                    push eax
  loc_0049E5ED: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E5F3: 8D4DD4                lea ecx, var_2C
  loc_0049E5F6: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E5FC: C745FC1C000000        mov var_4, 0000001Ch
  loc_0049E603: 8B4D0C                mov ecx, arg_C
  loc_0049E606: 894D88                mov var_78, ecx
  loc_0049E609: C745800B400000        mov var_80, 0000400Bh
  loc_0049E610: B810000000            mov eax, 00000010h
  loc_0049E615: E876E0F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E61A: 8BD4                  mov edx, esp
  loc_0049E61C: 8B4580                mov eax, var_80
  loc_0049E61F: 8902                  mov [edx], eax
  loc_0049E621: 8B4D84                mov ecx, var_7C
  loc_0049E624: 894A04                mov [edx+00000004h], ecx
  loc_0049E627: 8B4588                mov eax, var_78
  loc_0049E62A: 894208                mov [edx+00000008h], eax
  loc_0049E62D: 8B4D8C                mov ecx, var_74
  loc_0049E630: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E633: 680D000180            push 8001000Dh
  loc_0049E638: 8B5508                mov edx, arg_8
  loc_0049E63B: 8B02                  mov eax, [edx]
  loc_0049E63D: 8B4D08                mov ecx, arg_8
  loc_0049E640: 51                    push ecx
  loc_0049E641: FF909C030000          call [eax+0000039Ch]
  loc_0049E647: 50                    push eax
  loc_0049E648: 8D55D4                lea edx, var_2C
  loc_0049E64B: 52                    push edx
  loc_0049E64C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E652: 50                    push eax
  loc_0049E653: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E659: 8D4DD4                lea ecx, var_2C
  loc_0049E65C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E662: C745FC1E000000        mov var_4, 0000001Eh
  loc_0049E669: 8B450C                mov eax, arg_C
  loc_0049E66C: 894588                mov var_78, eax
  loc_0049E66F: C745800B400000        mov var_80, 0000400Bh
  loc_0049E676: B810000000            mov eax, 00000010h
  loc_0049E67B: E810E0F6FF            call 0040C690h ; __vbaChkstk
  loc_0049E680: 8BCC                  mov ecx, esp
  loc_0049E682: 8B5580                mov edx, var_80
  loc_0049E685: 8911                  mov [ecx], edx
  loc_0049E687: 8B4584                mov eax, var_7C
  loc_0049E68A: 894104                mov [ecx+00000004h], eax
  loc_0049E68D: 8B5588                mov edx, var_78
  loc_0049E690: 895108                mov [ecx+00000008h], edx
  loc_0049E693: 8B458C                mov eax, var_74
  loc_0049E696: 89410C                mov [ecx+0000000Ch], eax
  loc_0049E699: 680D000180            push 8001000Dh
  loc_0049E69E: 8B4D08                mov ecx, arg_8
  loc_0049E6A1: 8B11                  mov edx, [ecx]
  loc_0049E6A3: 8B4508                mov eax, arg_8
  loc_0049E6A6: 50                    push eax
  loc_0049E6A7: FF9284030000          call [edx+00000384h]
  loc_0049E6AD: 50                    push eax
  loc_0049E6AE: 8D4DD4                lea ecx, var_2C
  loc_0049E6B1: 51                    push ecx
  loc_0049E6B2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E6B8: 50                    push eax
  loc_0049E6B9: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E6BF: 8D4DD4                lea ecx, var_2C
  loc_0049E6C2: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E6C8: C745FC20000000        mov var_4, 00000020h
  loc_0049E6CF: 8B550C                mov edx, arg_C
  loc_0049E6D2: 895588                mov var_78, edx
  loc_0049E6D5: C745800B400000        mov var_80, 0000400Bh
  loc_0049E6DC: B810000000            mov eax, 00000010h
  loc_0049E6E1: E8AADFF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E6E6: 8BC4                  mov eax, esp
  loc_0049E6E8: 8B4D80                mov ecx, var_80
  loc_0049E6EB: 8908                  mov [eax], ecx
  loc_0049E6ED: 8B5584                mov edx, var_7C
  loc_0049E6F0: 895004                mov [eax+00000004h], edx
  loc_0049E6F3: 8B4D88                mov ecx, var_78
  loc_0049E6F6: 894808                mov [eax+00000008h], ecx
  loc_0049E6F9: 8B558C                mov edx, var_74
  loc_0049E6FC: 89500C                mov [eax+0000000Ch], edx
  loc_0049E6FF: 680D000180            push 8001000Dh
  loc_0049E704: 8B4508                mov eax, arg_8
  loc_0049E707: 8B08                  mov ecx, [eax]
  loc_0049E709: 8B5508                mov edx, arg_8
  loc_0049E70C: 52                    push edx
  loc_0049E70D: FF91A0030000          call [ecx+000003A0h]
  loc_0049E713: 50                    push eax
  loc_0049E714: 8D45D4                lea eax, var_2C
  loc_0049E717: 50                    push eax
  loc_0049E718: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E71E: 50                    push eax
  loc_0049E71F: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E725: 8D4DD4                lea ecx, var_2C
  loc_0049E728: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E72E: C745FC22000000        mov var_4, 00000022h
  loc_0049E735: 8B4D0C                mov ecx, arg_C
  loc_0049E738: 894D88                mov var_78, ecx
  loc_0049E73B: C745800B400000        mov var_80, 0000400Bh
  loc_0049E742: B810000000            mov eax, 00000010h
  loc_0049E747: E844DFF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E74C: 8BD4                  mov edx, esp
  loc_0049E74E: 8B4580                mov eax, var_80
  loc_0049E751: 8902                  mov [edx], eax
  loc_0049E753: 8B4D84                mov ecx, var_7C
  loc_0049E756: 894A04                mov [edx+00000004h], ecx
  loc_0049E759: 8B4588                mov eax, var_78
  loc_0049E75C: 894208                mov [edx+00000008h], eax
  loc_0049E75F: 8B4D8C                mov ecx, var_74
  loc_0049E762: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E765: 680D000180            push 8001000Dh
  loc_0049E76A: 8B5508                mov edx, arg_8
  loc_0049E76D: 8B02                  mov eax, [edx]
  loc_0049E76F: 8B4D08                mov ecx, arg_8
  loc_0049E772: 51                    push ecx
  loc_0049E773: FF9088030000          call [eax+00000388h]
  loc_0049E779: 50                    push eax
  loc_0049E77A: 8D55D4                lea edx, var_2C
  loc_0049E77D: 52                    push edx
  loc_0049E77E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E784: 50                    push eax
  loc_0049E785: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E78B: 8D4DD4                lea ecx, var_2C
  loc_0049E78E: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E794: C745FC24000000        mov var_4, 00000024h
  loc_0049E79B: 8B450C                mov eax, arg_C
  loc_0049E79E: 894588                mov var_78, eax
  loc_0049E7A1: C745800B400000        mov var_80, 0000400Bh
  loc_0049E7A8: B810000000            mov eax, 00000010h
  loc_0049E7AD: E8DEDEF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E7B2: 8BCC                  mov ecx, esp
  loc_0049E7B4: 8B5580                mov edx, var_80
  loc_0049E7B7: 8911                  mov [ecx], edx
  loc_0049E7B9: 8B4584                mov eax, var_7C
  loc_0049E7BC: 894104                mov [ecx+00000004h], eax
  loc_0049E7BF: 8B5588                mov edx, var_78
  loc_0049E7C2: 895108                mov [ecx+00000008h], edx
  loc_0049E7C5: 8B458C                mov eax, var_74
  loc_0049E7C8: 89410C                mov [ecx+0000000Ch], eax
  loc_0049E7CB: 680D000180            push 8001000Dh
  loc_0049E7D0: 8B4D08                mov ecx, arg_8
  loc_0049E7D3: 8B11                  mov edx, [ecx]
  loc_0049E7D5: 8B4508                mov eax, arg_8
  loc_0049E7D8: 50                    push eax
  loc_0049E7D9: FF9280030000          call [edx+00000380h]
  loc_0049E7DF: 50                    push eax
  loc_0049E7E0: 8D4DD4                lea ecx, var_2C
  loc_0049E7E3: 51                    push ecx
  loc_0049E7E4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E7EA: 50                    push eax
  loc_0049E7EB: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E7F1: 8D4DD4                lea ecx, var_2C
  loc_0049E7F4: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E7FA: C745FC26000000        mov var_4, 00000026h
  loc_0049E801: 8B550C                mov edx, arg_C
  loc_0049E804: 895588                mov var_78, edx
  loc_0049E807: C745800B400000        mov var_80, 0000400Bh
  loc_0049E80E: B810000000            mov eax, 00000010h
  loc_0049E813: E878DEF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E818: 8BC4                  mov eax, esp
  loc_0049E81A: 8B4D80                mov ecx, var_80
  loc_0049E81D: 8908                  mov [eax], ecx
  loc_0049E81F: 8B5584                mov edx, var_7C
  loc_0049E822: 895004                mov [eax+00000004h], edx
  loc_0049E825: 8B4D88                mov ecx, var_78
  loc_0049E828: 894808                mov [eax+00000008h], ecx
  loc_0049E82B: 8B558C                mov edx, var_74
  loc_0049E82E: 89500C                mov [eax+0000000Ch], edx
  loc_0049E831: 680D000180            push 8001000Dh
  loc_0049E836: 8B4508                mov eax, arg_8
  loc_0049E839: 8B08                  mov ecx, [eax]
  loc_0049E83B: 8B5508                mov edx, arg_8
  loc_0049E83E: 52                    push edx
  loc_0049E83F: FF91A8030000          call [ecx+000003A8h]
  loc_0049E845: 50                    push eax
  loc_0049E846: 8D45D4                lea eax, var_2C
  loc_0049E849: 50                    push eax
  loc_0049E84A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E850: 50                    push eax
  loc_0049E851: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E857: 8D4DD4                lea ecx, var_2C
  loc_0049E85A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E860: C745FC28000000        mov var_4, 00000028h
  loc_0049E867: 8B4D0C                mov ecx, arg_C
  loc_0049E86A: 894D88                mov var_78, ecx
  loc_0049E86D: C745800B400000        mov var_80, 0000400Bh
  loc_0049E874: B810000000            mov eax, 00000010h
  loc_0049E879: E812DEF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E87E: 8BD4                  mov edx, esp
  loc_0049E880: 8B4580                mov eax, var_80
  loc_0049E883: 8902                  mov [edx], eax
  loc_0049E885: 8B4D84                mov ecx, var_7C
  loc_0049E888: 894A04                mov [edx+00000004h], ecx
  loc_0049E88B: 8B4588                mov eax, var_78
  loc_0049E88E: 894208                mov [edx+00000008h], eax
  loc_0049E891: 8B4D8C                mov ecx, var_74
  loc_0049E894: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E897: 680D000180            push 8001000Dh
  loc_0049E89C: 8B5508                mov edx, arg_8
  loc_0049E89F: 8B02                  mov eax, [edx]
  loc_0049E8A1: 8B4D08                mov ecx, arg_8
  loc_0049E8A4: 51                    push ecx
  loc_0049E8A5: FF907C030000          call [eax+0000037Ch]
  loc_0049E8AB: 50                    push eax
  loc_0049E8AC: 8D55D4                lea edx, var_2C
  loc_0049E8AF: 52                    push edx
  loc_0049E8B0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E8B6: 50                    push eax
  loc_0049E8B7: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E8BD: 8D4DD4                lea ecx, var_2C
  loc_0049E8C0: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E8C6: C745FC2A000000        mov var_4, 0000002Ah
  loc_0049E8CD: 8B450C                mov eax, arg_C
  loc_0049E8D0: 894588                mov var_78, eax
  loc_0049E8D3: C745800B400000        mov var_80, 0000400Bh
  loc_0049E8DA: B810000000            mov eax, 00000010h
  loc_0049E8DF: E8ACDDF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E8E4: 8BCC                  mov ecx, esp
  loc_0049E8E6: 8B5580                mov edx, var_80
  loc_0049E8E9: 8911                  mov [ecx], edx
  loc_0049E8EB: 8B4584                mov eax, var_7C
  loc_0049E8EE: 894104                mov [ecx+00000004h], eax
  loc_0049E8F1: 8B5588                mov edx, var_78
  loc_0049E8F4: 895108                mov [ecx+00000008h], edx
  loc_0049E8F7: 8B458C                mov eax, var_74
  loc_0049E8FA: 89410C                mov [ecx+0000000Ch], eax
  loc_0049E8FD: 680D000180            push 8001000Dh
  loc_0049E902: 8B4D08                mov ecx, arg_8
  loc_0049E905: 8B11                  mov edx, [ecx]
  loc_0049E907: 8B4508                mov eax, arg_8
  loc_0049E90A: 50                    push eax
  loc_0049E90B: FF928C030000          call [edx+0000038Ch]
  loc_0049E911: 50                    push eax
  loc_0049E912: 8D4DD4                lea ecx, var_2C
  loc_0049E915: 51                    push ecx
  loc_0049E916: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E91C: 50                    push eax
  loc_0049E91D: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E923: 8D4DD4                lea ecx, var_2C
  loc_0049E926: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E92C: C745FC2C000000        mov var_4, 0000002Ch
  loc_0049E933: 8B550C                mov edx, arg_C
  loc_0049E936: 895588                mov var_78, edx
  loc_0049E939: C745800B400000        mov var_80, 0000400Bh
  loc_0049E940: B810000000            mov eax, 00000010h
  loc_0049E945: E846DDF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E94A: 8BC4                  mov eax, esp
  loc_0049E94C: 8B4D80                mov ecx, var_80
  loc_0049E94F: 8908                  mov [eax], ecx
  loc_0049E951: 8B5584                mov edx, var_7C
  loc_0049E954: 895004                mov [eax+00000004h], edx
  loc_0049E957: 8B4D88                mov ecx, var_78
  loc_0049E95A: 894808                mov [eax+00000008h], ecx
  loc_0049E95D: 8B558C                mov edx, var_74
  loc_0049E960: 89500C                mov [eax+0000000Ch], edx
  loc_0049E963: 680D000180            push 8001000Dh
  loc_0049E968: 8B4508                mov eax, arg_8
  loc_0049E96B: 8B08                  mov ecx, [eax]
  loc_0049E96D: 8B5508                mov edx, arg_8
  loc_0049E970: 52                    push edx
  loc_0049E971: FF91A4030000          call [ecx+000003A4h]
  loc_0049E977: 50                    push eax
  loc_0049E978: 8D45D4                lea eax, var_2C
  loc_0049E97B: 50                    push eax
  loc_0049E97C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E982: 50                    push eax
  loc_0049E983: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E989: 8D4DD4                lea ecx, var_2C
  loc_0049E98C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E992: C745FC2E000000        mov var_4, 0000002Eh
  loc_0049E999: 8B4D0C                mov ecx, arg_C
  loc_0049E99C: 894D88                mov var_78, ecx
  loc_0049E99F: C745800B400000        mov var_80, 0000400Bh
  loc_0049E9A6: B810000000            mov eax, 00000010h
  loc_0049E9AB: E8E0DCF6FF            call 0040C690h ; __vbaChkstk
  loc_0049E9B0: 8BD4                  mov edx, esp
  loc_0049E9B2: 8B4580                mov eax, var_80
  loc_0049E9B5: 8902                  mov [edx], eax
  loc_0049E9B7: 8B4D84                mov ecx, var_7C
  loc_0049E9BA: 894A04                mov [edx+00000004h], ecx
  loc_0049E9BD: 8B4588                mov eax, var_78
  loc_0049E9C0: 894208                mov [edx+00000008h], eax
  loc_0049E9C3: 8B4D8C                mov ecx, var_74
  loc_0049E9C6: 894A0C                mov [edx+0000000Ch], ecx
  loc_0049E9C9: 680D000180            push 8001000Dh
  loc_0049E9CE: 8B5508                mov edx, arg_8
  loc_0049E9D1: 8B02                  mov eax, [edx]
  loc_0049E9D3: 8B4D08                mov ecx, arg_8
  loc_0049E9D6: 51                    push ecx
  loc_0049E9D7: FF9094030000          call [eax+00000394h]
  loc_0049E9DD: 50                    push eax
  loc_0049E9DE: 8D55D4                lea edx, var_2C
  loc_0049E9E1: 52                    push edx
  loc_0049E9E2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049E9E8: 50                    push eax
  loc_0049E9E9: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0049E9EF: 8D4DD4                lea ecx, var_2C
  loc_0049E9F2: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0049E9F8: E9FD010000            jmp 0049EBFAh
  loc_0049E9FD: C745FC31000000        mov var_4, 00000031h
  loc_0049EA04: BA2CD84100            mov edx, 0041D82Ch ; "Habilitar"
  loc_0049EA09: 8D4DD8                lea ecx, var_28
  loc_0049EA0C: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049EA12: BA10854100            mov edx, 00418510h ; "frmProgramacao"
  loc_0049EA17: 8D4DDC                lea ecx, var_24
  loc_0049EA1A: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0049EA20: 8D45D8                lea eax, var_28
  loc_0049EA23: 50                    push eax
  loc_0049EA24: 8D4DDC                lea ecx, var_24
  loc_0049EA27: 51                    push ecx
  loc_0049EA28: E8A39F0300            call 004D89D0h
  loc_0049EA2D: 898538FFFFFF          mov var_C8, eax
  loc_0049EA33: 8D55D8                lea edx, var_28
  loc_0049EA36: 52                    push edx
  loc_0049EA37: 8D45DC                lea eax, var_24
  loc_0049EA3A: 50                    push eax
  loc_0049EA3B: 6A02                  push 00000002h
  loc_0049EA3D: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049EA43: 83C40C                add esp, 0000000Ch
  loc_0049EA46: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0049EA4C: 898D20FFFFFF          mov var_E0, ecx
  loc_0049EA52: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_0049EA59: 7424                  jz 0049EA7Fh
  loc_0049EA5B: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_0049EA62: 0F8472010000          jz 0049EBDAh
  loc_0049EA68: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_0049EA6F: 0F8476010000          jz 0049EBEBh
  loc_0049EA75: E980010000            jmp 0049EBFAh
  loc_0049EA7A: E97B010000            jmp 0049EBFAh
  loc_0049EA7F: C745FC33000000        mov var_4, 00000033h
  loc_0049EA86: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049EA8C: 50                    push eax
  loc_0049EA8D: 8D55D0                lea edx, var_30
  loc_0049EA90: 52                    push edx
  loc_0049EA91: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049EA97: 898540FFFFFF          mov var_C0, eax
  loc_0049EA9D: C7459804000280        mov var_68, 80020004h
  loc_0049EAA4: C745900A000000        mov var_70, 0000000Ah
  loc_0049EAAB: C745A804000280        mov var_58, 80020004h
  loc_0049EAB2: C745A00A000000        mov var_60, 0000000Ah
  loc_0049EAB9: C745B804000280        mov var_48, 80020004h
  loc_0049EAC0: C745B00A000000        mov var_50, 0000000Ah
  loc_0049EAC7: C745C804000280        mov var_38, 80020004h
  loc_0049EACE: C745C00A000000        mov var_40, 0000000Ah
  loc_0049EAD5: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0049EADB: 50                    push eax
  loc_0049EADC: 8D45D4                lea eax, var_2C
  loc_0049EADF: 50                    push eax
  loc_0049EAE0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049EAE6: 898548FFFFFF          mov var_B8, eax
  loc_0049EAEC: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_0049EAF2: 51                    push ecx
  loc_0049EAF3: 8B9548FFFFFF          mov edx, var_B8
  loc_0049EAF9: 8B02                  mov eax, [edx]
  loc_0049EAFB: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0049EB01: 51                    push ecx
  loc_0049EB02: FF501C                call [eax+0000001Ch]
loc_0049EB05:   DBE2 fnclex
  loc_0049EB07: 898544FFFFFF          mov var_BC, eax
  loc_0049EB0D: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0049EB14: 7D23                  jge 0049EB39h
  loc_0049EB16: 6A1C                  push 0000001Ch
  loc_0049EB18: 68D4884100            push 004188D4h
  loc_0049EB1D: 8B9548FFFFFF          mov edx, var_B8
  loc_0049EB23: 52                    push edx
  loc_0049EB24: 8B8544FFFFFF          mov eax, var_BC
  loc_0049EB2A: 50                    push eax
  loc_0049EB2B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049EB31: 89851CFFFFFF          mov var_E4, eax
  loc_0049EB37: EB0A                  jmp 0049EB43h
  loc_0049EB39: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0049EB43: 8D4D90                lea ecx, var_70
  loc_0049EB46: 51                    push ecx
  loc_0049EB47: 8D55A0                lea edx, var_60
  loc_0049EB4A: 52                    push edx
  loc_0049EB4B: 8D45B0                lea eax, var_50
  loc_0049EB4E: 50                    push eax
  loc_0049EB4F: 8D4DC0                lea ecx, var_40
  loc_0049EB52: 51                    push ecx
  loc_0049EB53: 8B954CFFFFFF          mov edx, var_B4
  loc_0049EB59: 52                    push edx
  loc_0049EB5A: 8B8540FFFFFF          mov eax, var_C0
  loc_0049EB60: 8B08                  mov ecx, [eax]
  loc_0049EB62: 8B9540FFFFFF          mov edx, var_C0
  loc_0049EB68: 52                    push edx
  loc_0049EB69: FF5144                call [ecx+00000044h]
loc_0049EB6C:   DBE2 fnclex
  loc_0049EB6E: 89853CFFFFFF          mov var_C4, eax
  loc_0049EB74: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0049EB7B: 7D23                  jge 0049EBA0h
  loc_0049EB7D: 6A44                  push 00000044h
  loc_0049EB7F: 68D4884100            push 004188D4h
  loc_0049EB84: 8B8540FFFFFF          mov eax, var_C0
  loc_0049EB8A: 50                    push eax
  loc_0049EB8B: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0049EB91: 51                    push ecx
  loc_0049EB92: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0049EB98: 898518FFFFFF          mov var_E8, eax
  loc_0049EB9E: EB0A                  jmp 0049EBAAh
  loc_0049EBA0: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0049EBAA: 8D55D0                lea edx, var_30
  loc_0049EBAD: 52                    push edx
  loc_0049EBAE: 8D45D4                lea eax, var_2C
  loc_0049EBB1: 50                    push eax
  loc_0049EBB2: 6A02                  push 00000002h
  loc_0049EBB4: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049EBBA: 83C40C                add esp, 0000000Ch
  loc_0049EBBD: 8D4D90                lea ecx, var_70
  loc_0049EBC0: 51                    push ecx
  loc_0049EBC1: 8D55A0                lea edx, var_60
  loc_0049EBC4: 52                    push edx
  loc_0049EBC5: 8D45B0                lea eax, var_50
  loc_0049EBC8: 50                    push eax
  loc_0049EBC9: 8D4DC0                lea ecx, var_40
  loc_0049EBCC: 51                    push ecx
  loc_0049EBCD: 6A04                  push 00000004h
  loc_0049EBCF: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049EBD5: 83C414                add esp, 00000014h
  loc_0049EBD8: EB20                  jmp 0049EBFAh
  loc_0049EBDA: C745FC35000000        mov var_4, 00000035h
  loc_0049EBE1: 6AFE                  push FFFFFFFEh
  loc_0049EBE3: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049EBE9: EB0F                  jmp 0049EBFAh
  loc_0049EBEB: C745FC37000000        mov var_4, 00000037h
  loc_0049EBF2: 6AFF                  push FFFFFFFFh
  loc_0049EBF4: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0049EBFA: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0049EC00: 684AEC4900            push 0049EC4Ah ; "쀳䶋擠ඉ"
  loc_0049EC05: EB42                  jmp 0049EC49h
  loc_0049EC07: 8D55D8                lea edx, var_28
  loc_0049EC0A: 52                    push edx
  loc_0049EC0B: 8D45DC                lea eax, var_24
  loc_0049EC0E: 50                    push eax
  loc_0049EC0F: 6A02                  push 00000002h
  loc_0049EC11: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0049EC17: 83C40C                add esp, 0000000Ch
  loc_0049EC1A: 8D4DD0                lea ecx, var_30
  loc_0049EC1D: 51                    push ecx
  loc_0049EC1E: 8D55D4                lea edx, var_2C
  loc_0049EC21: 52                    push edx
  loc_0049EC22: 6A02                  push 00000002h
  loc_0049EC24: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049EC2A: 83C40C                add esp, 0000000Ch
  loc_0049EC2D: 8D4590                lea eax, var_70
  loc_0049EC30: 50                    push eax
  loc_0049EC31: 8D4DA0                lea ecx, var_60
  loc_0049EC34: 51                    push ecx
  loc_0049EC35: 8D55B0                lea edx, var_50
  loc_0049EC38: 52                    push edx
  loc_0049EC39: 8D45C0                lea eax, var_40
  loc_0049EC3C: 50                    push eax
  loc_0049EC3D: 6A04                  push 00000004h
  loc_0049EC3F: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0049EC45: 83C414                add esp, 00000014h
loc_0049EC48:   C3 ret
loc_0049EC49:   C3 ret
  loc_0049EC4A: 33C0                  xor eax, eax
  loc_0049EC4C: 8B4DE0                mov ecx, var_20
  loc_0049EC4F: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049EC56: 5F                    pop edi
  loc_0049EC57: 5E                    pop esi
  loc_0049EC58: 5B                    pop ebx
  loc_0049EC59: 8BE5                  mov esp, ebp
  loc_0049EC5B: 5D                    pop ebp
  loc_0049EC5C: C20800                retn 0008h
End Sub

Private Sub Proc_10_18_49EC60() '49EC60
  loc_0049EC60: 55                    push ebp
  loc_0049EC61: 8BEC                  mov ebp, esp
  loc_0049EC63: 83EC08                sub esp, 00000008h
  loc_0049EC66: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0049EC6B: 64A100000000          mov eax, fs:[00000000h]
  loc_0049EC71: 50                    push eax
  loc_0049EC72: 64892500000000        mov fs:[00000000h], esp
  loc_0049EC79: 81ECA8000000          sub esp, 000000A8h
  loc_0049EC7F: 53                    push ebx
  loc_0049EC80: 56                    push esi
  loc_0049EC81: 57                    push edi
  loc_0049EC82: 8965F8                mov var_8, esp
  loc_0049EC85: C745FC28554000        mov var_4, 00405528h
  loc_0049EC8C: 33F6                  xor esi, esi
  loc_0049EC8E: 8D45D4                lea eax, var_2C
  loc_0049EC91: 56                    push esi
  loc_0049EC92: 6A07                  push 00000007h
  loc_0049EC94: 6A01                  push 00000001h
  loc_0049EC96: 56                    push esi
  loc_0049EC97: 50                    push eax
  loc_0049EC98: 6A10                  push 00000010h
  loc_0049EC9A: 6880080000            push 00000880h
  loc_0049EC9F: 8975EC                mov var_14, esi
  loc_0049ECA2: 8975E8                mov var_18, esi
  loc_0049ECA5: 8975D8                mov var_28, esi
  loc_0049ECA8: 8975D4                mov var_2C, esi
  loc_0049ECAB: 8975C4                mov var_3C, esi
  loc_0049ECAE: 8975B4                mov var_4C, esi
  loc_0049ECB1: 8975A4                mov var_5C, esi
  loc_0049ECB4: 897594                mov var_6C, esi
  loc_0049ECB7: 897584                mov var_7C, esi
  loc_0049ECBA: 89B574FFFFFF          mov var_8C, esi
  loc_0049ECC0: 89B564FFFFFF          mov var_9C, esi
  loc_0049ECC6: 89B554FFFFFF          mov var_AC, esi
  loc_0049ECCC: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_0049ECD2: 8B45D4                mov eax, var_2C
  loc_0049ECD5: C745CCD4C94100        mov var_34, 0041C9D4h ; "rsGrid"
  loc_0049ECDC: C745C408000000        mov var_3C, 00000008h
  loc_0049ECE3: 83C41C                add esp, 0000001Ch
  loc_0049ECE6: 8B4814                mov ecx, [eax+00000014h]
  loc_0049ECE9: 8D55C4                lea edx, var_3C
  loc_0049ECEC: C1E104                shl ecx, 04h
  loc_0049ECEF: 8BF9                  mov edi, ecx
  loc_0049ECF1: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0049ECF4: 2BCF                  sub ecx, edi
  loc_0049ECF6: 8B3D30134000          mov edi, [00401330h] ; __vbaVarCopy
  loc_0049ECFC: FFD7                  call edi
  loc_0049ECFE: 8B5D08                mov ebx, arg_8
  loc_0049ED01: 8B5334                mov edx, [ebx+00000034h]
  loc_0049ED04: 8D4334                lea eax, [ebx+00000034h]
  loc_0049ED07: 89854CFFFFFF          mov var_B4, eax
  loc_0049ED0D: 8D45EC                lea eax, var_14
  loc_0049ED10: 52                    push edx
  loc_0049ED11: 50                    push eax
  loc_0049ED12: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0049ED18: 8B45D4                mov eax, var_2C
  loc_0049ED1B: 8D4DEC                lea ecx, var_14
  loc_0049ED1E: 894DBC                mov var_44, ecx
  loc_0049ED21: C745B409400000        mov var_4C, 00004009h
  loc_0049ED28: 8B4814                mov ecx, [eax+00000014h]
  loc_0049ED2B: 8D55B4                lea edx, var_4C
  loc_0049ED2E: C1E104                shl ecx, 04h
  loc_0049ED31: 898D48FFFFFF          mov var_B8, ecx
  loc_0049ED37: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0049ED3A: 8B8548FFFFFF          mov eax, var_B8
  loc_0049ED40: 2BC8                  sub ecx, eax
  loc_0049ED42: 83C110                add ecx, 00000010h
  loc_0049ED45: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0049ED4B: 8B45D4                mov eax, var_2C
  loc_0049ED4E: B902000000            mov ecx, 00000002h
  loc_0049ED53: C745AC64D64100        mov var_54, 0041D664h ; "Fl_Definir"
  loc_0049ED5A: C745A408000000        mov var_5C, 00000008h
  loc_0049ED61: 2B4814                sub ecx, [eax+00000014h]
  loc_0049ED64: 8D55A4                lea edx, var_5C
  loc_0049ED67: C1E104                shl ecx, 04h
  loc_0049ED6A: 03480C                add ecx, [eax+0000000Ch]
  loc_0049ED6D: FFD7                  call edi
  loc_0049ED6F: 8B45D4                mov eax, var_2C
  loc_0049ED72: 8D4B38                lea ecx, [ebx+00000038h]
  loc_0049ED75: 894D9C                mov var_64, ecx
  loc_0049ED78: B903000000            mov ecx, 00000003h
  loc_0049ED7D: C745940B400000        mov var_6C, 0000400Bh
  loc_0049ED84: 2B4814                sub ecx, [eax+00000014h]
  loc_0049ED87: 8D5594                lea edx, var_6C
  loc_0049ED8A: C1E104                shl ecx, 04h
  loc_0049ED8D: 03480C                add ecx, [eax+0000000Ch]
  loc_0049ED90: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0049ED96: C7458CC4D24100        mov var_74, 0041D2C4h ; "Qt_Rodada"
  loc_0049ED9D: C7458408000000        mov var_7C, 00000008h
  loc_0049EDA4: 8B45D4                mov eax, var_2C
  loc_0049EDA7: B904000000            mov ecx, 00000004h
  loc_0049EDAC: 8D5584                lea edx, var_7C
  loc_0049EDAF: 2B4814                sub ecx, [eax+00000014h]
  loc_0049EDB2: C1E104                shl ecx, 04h
  loc_0049EDB5: 03480C                add ecx, [eax+0000000Ch]
  loc_0049EDB8: FFD7                  call edi
  loc_0049EDBA: 8B45D4                mov eax, var_2C
  loc_0049EDBD: 8D533A                lea edx, [ebx+0000003Ah]
  loc_0049EDC0: B905000000            mov ecx, 00000005h
  loc_0049EDC5: 89957CFFFFFF          mov var_84, edx
  loc_0049EDCB: C78574FFFFFF02400000  mov var_8C, 00004002h
  loc_0049EDD5: 2B4814                sub ecx, [eax+00000014h]
  loc_0049EDD8: 8D9574FFFFFF          lea edx, var_8C
  loc_0049EDDE: C1E104                shl ecx, 04h
  loc_0049EDE1: 03480C                add ecx, [eax+0000000Ch]
  loc_0049EDE4: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0049EDEA: 8B45D4                mov eax, var_2C
  loc_0049EDED: B906000000            mov ecx, 00000006h
  loc_0049EDF2: C7856CFFFFFF50D84100  mov var_94, 0041D850h ; "qryInsereProgramacao"
  loc_0049EDFC: C78564FFFFFF08000000  mov var_9C, 00000008h
  loc_0049EE06: 2B4814                sub ecx, [eax+00000014h]
  loc_0049EE09: 8D9564FFFFFF          lea edx, var_9C
  loc_0049EE0F: C1E104                shl ecx, 04h
  loc_0049EE12: 03480C                add ecx, [eax+0000000Ch]
  loc_0049EE15: FFD7                  call edi
  loc_0049EE17: 8B433C                mov eax, [ebx+0000003Ch]
  loc_0049EE1A: 83C33C                add ebx, 0000003Ch
  loc_0049EE1D: 8D4DE8                lea ecx, var_18
  loc_0049EE20: 50                    push eax
  loc_0049EE21: 51                    push ecx
  loc_0049EE22: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0049EE28: 8B45D4                mov eax, var_2C
  loc_0049EE2B: 8D55E8                lea edx, var_18
  loc_0049EE2E: 89955CFFFFFF          mov var_A4, edx
  loc_0049EE34: C78554FFFFFF09400000  mov var_AC, 00004009h
  loc_0049EE3E: 8B7814                mov edi, [eax+00000014h]
  loc_0049EE41: B907000000            mov ecx, 00000007h
  loc_0049EE46: 2BCF                  sub ecx, edi
  loc_0049EE48: 8B780C                mov edi, [eax+0000000Ch]
  loc_0049EE4B: C1E104                shl ecx, 04h
  loc_0049EE4E: 8D9554FFFFFF          lea edx, var_AC
  loc_0049EE54: 03CF                  add ecx, edi
  loc_0049EE56: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0049EE5C: 8D45D4                lea eax, var_2C
  loc_0049EE5F: 8D4DD8                lea ecx, var_28
  loc_0049EE62: 50                    push eax
  loc_0049EE63: 51                    push ecx
  loc_0049EE64: FF15F8114000          call [004011F8h] ; rtcArray
  loc_0049EE6A: 8B55EC                mov edx, var_14
  loc_0049EE6D: 8B3D5C134000          mov edi, [0040135Ch] ; __vbaCastObj
  loc_0049EE73: 68BC9C4100            push 00419CBCh
  loc_0049EE78: 52                    push edx
  loc_0049EE79: FFD7                  call edi
  loc_0049EE7B: 50                    push eax
  loc_0049EE7C: 8B854CFFFFFF          mov eax, var_B4
  loc_0049EE82: 50                    push eax
  loc_0049EE83: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049EE89: 8B4DE8                mov ecx, var_18
  loc_0049EE8C: 68D0C34100            push 0041C3D0h ; "½낄六䴂嚸핱ꇛ"
  loc_0049EE91: 51                    push ecx
  loc_0049EE92: FFD7                  call edi
  loc_0049EE94: 50                    push eax
  loc_0049EE95: 53                    push ebx
  loc_0049EE96: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0049EE9C: 8D55D4                lea edx, var_2C
  loc_0049EE9F: 52                    push edx
  loc_0049EEA0: 56                    push esi
  loc_0049EEA1: FF1554114000          call [00401154h] ; __vbaErase
  loc_0049EEA7: 8D55D8                lea edx, var_28
  loc_0049EEAA: B938C04D00            mov ecx, 004DC038h
  loc_0049EEAF: FF1528104000          call [00401028h] ; __vbaVarMove
  loc_0049EEB5: 8D45E8                lea eax, var_18
  loc_0049EEB8: 8D4DEC                lea ecx, var_14
  loc_0049EEBB: 50                    push eax
  loc_0049EEBC: 51                    push ecx
  loc_0049EEBD: 6A02                  push 00000002h
  loc_0049EEBF: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049EEC5: 83C40C                add esp, 0000000Ch
  loc_0049EEC8: 68F9EE4900            push 0049EEF9h ; "䶋忰㍞擀ඉ"
  loc_0049EECD: EB29                  jmp 0049EEF8h
  loc_0049EECF: 8D55E8                lea edx, var_18
  loc_0049EED2: 8D45EC                lea eax, var_14
  loc_0049EED5: 52                    push edx
  loc_0049EED6: 50                    push eax
  loc_0049EED7: 6A02                  push 00000002h
  loc_0049EED9: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0049EEDF: 83C40C                add esp, 0000000Ch
  loc_0049EEE2: 8D4DD8                lea ecx, var_28
  loc_0049EEE5: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0049EEEB: 8D4DD4                lea ecx, var_2C
  loc_0049EEEE: 51                    push ecx
  loc_0049EEEF: 6A00                  push 00000000h
  loc_0049EEF1: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_0049EEF7:   C3 ret
loc_0049EEF8:   C3 ret
  loc_0049EEF9: 8B4DF0                mov ecx, var_10
  loc_0049EEFC: 5F                    pop edi
  loc_0049EEFD: 5E                    pop esi
  loc_0049EEFE: 33C0                  xor eax, eax
  loc_0049EF00: 64890D00000000        mov fs:[00000000h], ecx
  loc_0049EF07: 5B                    pop ebx
  loc_0049EF08: 8BE5                  mov esp, ebp
  loc_0049EF0A: 5D                    pop ebp
  loc_0049EF0B: C20400                retn 0004h
End Sub
