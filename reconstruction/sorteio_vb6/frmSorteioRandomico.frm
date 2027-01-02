VERSION 5.00
Begin VB.Form frmSorteioRandomico 
   BorderStyle     =   1  'Fixed Single
   Caption         =   "Sorteio Virtual Rand�mico"
   ClientHeight    =   5775
   ClientLeft      =   45
   ClientTop       =   330
   ClientWidth     =   8265
   LinkTopic       =   "Form1"
   MaxButton       =   0   'False
   ScaleHeight     =   5775
   ScaleWidth      =   8265
   StartUpPosition =   2  'CenterScreen
   Begin VB.Timer tmrHora 
      Enabled         =   0   'False
      Interval        =   10000
      Left            =   0
      Top             =   0
   End
   Begin VB.PictureBox CartelaOLD 
      Height          =   1500
      Left            =   2280
      ScaleHeight     =   1440
      ScaleWidth      =   3870
      TabIndex        =   1
      Top             =   3120
      Visible         =   0   'False
      Width           =   3930
   End
   Begin VB.Timer tmrIniSorteio 
      Enabled         =   0   'False
      Interval        =   1000
      Left            =   2760
      Top             =   840
   End
   Begin VB.Timer tmrSorteio 
      Enabled         =   0   'False
      Interval        =   4000
      Left            =   5880
      Top             =   2880
   End
   Begin VB.Timer tmrRelogio 
      Enabled         =   0   'False
      Interval        =   1000
      Left            =   1575
      Top             =   0
   End
   Begin VB.TextBox txtDt_Atual 
      Alignment       =   2  'Center
      Height          =   315
      Left            =   840
      TabIndex        =   9
      Text            =   "00:00:00"
      Top             =   50
      Width           =   855
   End
   Begin VB.Label lblAviso 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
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
      Left            =   105
      TabIndex        =   0
      Top             =   50
      Width           =   3945
   End
   Begin VB.Label lblQtArmado 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   435
      Left            =   2520
      TabIndex        =   7
      Top             =   120
      Width           =   2895
   End
   Begin VB.Label lblProxSorteio 
      BackColor       =   &H00C0C0C0&
      BackStyle       =   0  'Transparent
      Caption         =   "Pr�x 00/00 - 00:00:00"
      Height          =   195
      Left            =   120
      TabIndex        =   2
      Top             =   375
      Width           =   1575
   End
   Begin VB.Label Label1 
      Alignment       =   2  'Center
      BackColor       =   &H00C0C0C0&
      BackStyle       =   0  'Transparent
      Caption         =   "Hr Atual"
      Height          =   200
      Left            =   0
      TabIndex        =   10
      Top             =   90
      Width           =   855
   End
   Begin VB.Label lblOrdemBola 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   255
      Left            =   120
      TabIndex        =   13
      Top             =   120
      Width           =   1815
   End
   Begin VB.Image imgBolaSorteada 
      Height          =   1215
      Left            =   360
      Stretch         =   -1  'True
      Top             =   195
      Width           =   1260
   End
   Begin VB.Label Label3 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "Bolas Recentes"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   240
      TabIndex        =   20
      Top             =   0
      Width           =   1575
   End
   Begin VB.Label lblBolasRecentes 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   11.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   255
      Index           =   1
      Left            =   210
      TabIndex        =   19
      Top             =   360
      Width           =   255
   End
   Begin VB.Label lblBolasRecentes 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   11.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   255
      Index           =   2
      Left            =   660
      TabIndex        =   18
      Top             =   360
      Width           =   255
   End
   Begin VB.Label lblBolasRecentes 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   11.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   255
      Index           =   3
      Left            =   1110
      TabIndex        =   17
      Top             =   360
      Width           =   255
   End
   Begin VB.Label lblBolasRecentes 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   11.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   255
      Index           =   4
      Left            =   1560
      TabIndex        =   16
      Top             =   360
      Width           =   255
   End
   Begin VB.Label lblStatus 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   12
         Charset         =   0
         Weight          =   700
         Underline       =   -1  'True
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   495
      Left            =   120
      TabIndex        =   23
      Top             =   360
      Width           =   1815
   End
   Begin VB.Label Label5 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "Jogando para"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   315
      Left            =   240
      TabIndex        =   22
      Top             =   0
      Width           =   1455
   End
   Begin VB.Label Label9 
      BackStyle       =   0  'Transparent
      Caption         =   "Pre�o da Cartela"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   120
      TabIndex        =   26
      Top             =   0
      Width           =   1455
   End
   Begin VB.Label lblVl_Cartela 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "0,00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   360
      TabIndex        =   25
      Top             =   200
      Width           =   1335
   End
   Begin VB.Label Label7 
      BackStyle       =   0  'Transparent
      Caption         =   "Pr�mio da Quina"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   195
      Left            =   120
      TabIndex        =   29
      Top             =   0
      Width           =   1455
   End
   Begin VB.Label lblVl_Linha 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "0,00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   360
      TabIndex        =   28
      Top             =   180
      Width           =   1335
   End
   Begin VB.Label Label11 
      BackStyle       =   0  'Transparent
      Caption         =   "Pr�mio do Loto"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   195
      Left            =   120
      TabIndex        =   32
      Top             =   0
      Width           =   1455
   End
   Begin VB.Label lblVl_Bingo 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "0,00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   360
      TabIndex        =   31
      Top             =   180
      Width           =   1335
   End
   Begin VB.Label Label17 
      BackStyle       =   0  'Transparent
      Caption         =   "Bola M�xima:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   120
      TabIndex        =   35
      Top             =   100
      Width           =   1215
   End
   Begin VB.Label lblQt_BolaMaxima 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "40"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   14.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   375
      Left            =   1200
      TabIndex        =   34
      Top             =   50
      Width           =   495
   End
   Begin VB.Label Label16 
      BackStyle       =   0  'Transparent
      Caption         =   "Pr�mio Sup. Loto"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   195
      Left            =   120
      TabIndex        =   3
      Top             =   0
      Width           =   1695
   End
   Begin VB.Label lblVl_SuperBingo 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "0,00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   480
      TabIndex        =   4
      Top             =   180
      Width           =   1215
   End
   Begin VB.Label Label14 
      BackStyle       =   0  'Transparent
      Caption         =   "Acumulado"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   195
      Left            =   120
      TabIndex        =   5
      Top             =   0
      Width           =   1095
   End
   Begin VB.Label lblVl_Acumulado 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      Caption         =   "0,00"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   360
      TabIndex        =   6
      Top             =   180
      Width           =   1335
   End
   Begin VB.Label lblQtJogador 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   195
      Left            =   1080
      TabIndex        =   8
      Top             =   840
      Width           =   600
   End
   Begin VB.Label Label12 
      BackStyle       =   0  'Transparent
      Caption         =   "Jogadores:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   120
      TabIndex        =   11
      Top             =   840
      Width           =   975
   End
   Begin VB.Label Label8 
      BackStyle       =   0  'Transparent
      Caption         =   "De:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   120
      TabIndex        =   12
      Top             =   480
      Width           =   315
   End
   Begin VB.Label Label2 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "a"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   960
      TabIndex        =   14
      Top             =   480
      Width           =   255
   End
   Begin VB.Label lblCartelaIni 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   195
      Left            =   360
      TabIndex        =   15
      Top             =   480
      Width           =   600
   End
   Begin VB.Label lblCartelaFim 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   195
      Left            =   1140
      TabIndex        =   21
      Top             =   480
      Width           =   600
   End
   Begin VB.Label lblQtCartelas 
      Alignment       =   1  'Right Justify
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   -1  'True
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   195
      Left            =   960
      TabIndex        =   24
      Top             =   240
      Width           =   720
   End
   Begin VB.Label Label10 
      BackStyle       =   0  'Transparent
      Caption         =   "Bilhetes:"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   120
      TabIndex        =   27
      Top             =   240
      Width           =   855
   End
   Begin VB.Label Label4 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "Qt. na Rodada"
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   8.25
         Charset         =   0
         Weight          =   700
         Underline       =   -1  'True
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Height          =   255
      Left            =   240
      TabIndex        =   30
      Top             =   0
      Width           =   1215
   End
   Begin VB.Label lblRodada 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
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
      Left            =   120
      TabIndex        =   33
      Top             =   120
      Width           =   3975
   End
   Begin VB.Label lblTipoRodada 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      BeginProperty Font 
         Name            =   "Arial"
         Size            =   9
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00000000&
      Height          =   195
      Left            =   105
      TabIndex        =   36
      Top             =   105
      Width           =   1815
   End
End
Attribute VB_Name = "frmSorteioRandomico"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False


Public Fl_AguardandoInicio As Boolean
Public Fl_RodadaEmAndamento As Boolean
Public Fl_SorteioEmAndamento As Boolean


Private Sub cmdProgramacao_UnknownEvent_9() '4B3B00
  loc_004B3B00: 55                    push ebp
  loc_004B3B01: 8BEC                  mov ebp, esp
  loc_004B3B03: 83EC18                sub esp, 00000018h
  loc_004B3B06: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B3B0B: 64A100000000          mov eax, fs:[00000000h]
  loc_004B3B11: 50                    push eax
  loc_004B3B12: 64892500000000        mov fs:[00000000h], esp
  loc_004B3B19: B8F4000000            mov eax, 000000F4h
  loc_004B3B1E: E86D8BF5FF            call 0040C690h ; __vbaChkstk
  loc_004B3B23: 53                    push ebx
  loc_004B3B24: 56                    push esi
  loc_004B3B25: 57                    push edi
  loc_004B3B26: 8965E8                mov var_18, esp
  loc_004B3B29: C745EC307D4000        mov var_14, 00407D30h
  loc_004B3B30: 8B4508                mov eax, arg_8
  loc_004B3B33: 83E001                and eax, 00000001h
  loc_004B3B36: 8945F0                mov var_10, eax
  loc_004B3B39: 8B4D08                mov ecx, arg_8
  loc_004B3B3C: 83E1FE                and ecx, FFFFFFFEh
  loc_004B3B3F: 894D08                mov arg_8, ecx
  loc_004B3B42: C745F400000000        mov var_C, 00000000h
  loc_004B3B49: 8B5508                mov edx, arg_8
  loc_004B3B4C: 8B02                  mov eax, [edx]
  loc_004B3B4E: 8B4D08                mov ecx, arg_8
  loc_004B3B51: 51                    push ecx
  loc_004B3B52: FF5004                call [eax+00000004h]
  loc_004B3B55: C745FC01000000        mov var_4, 00000001h
  loc_004B3B5C: C745FC02000000        mov var_4, 00000002h
  loc_004B3B63: 6A01                  push 00000001h
  loc_004B3B65: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B3B6B: C745FC04000000        mov var_4, 00000004h
  loc_004B3B72: 8B5508                mov edx, arg_8
  loc_004B3B75: 0FBF4236              movsx eax, [edx+00000036h]
  loc_004B3B79: 85C0                  test eax, eax
  loc_004B3B7B: 740F                  jz 004B3B8Ch
  loc_004B3B7D: 8B4D08                mov ecx, arg_8
  loc_004B3B80: 0FBF5138              movsx edx, [ecx+00000038h]
  loc_004B3B84: 85D2                  test edx, edx
  loc_004B3B86: 0F84F7070000          jz 004B4383h
  loc_004B3B8C: C745FC06000000        mov var_4, 00000006h
  loc_004B3B93: E8F835FFFF            call 004A7190h
  loc_004B3B98: 50                    push eax
  loc_004B3B99: 8D45D4                lea eax, var_2C
  loc_004B3B9C: 50                    push eax
  loc_004B3B9D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3BA3: 50                    push eax
  loc_004B3BA4: 8B4D08                mov ecx, arg_8
  loc_004B3BA7: 83C168                add ecx, 00000068h
  loc_004B3BAA: 51                    push ecx
  loc_004B3BAB: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004B3BB1: 8D4DD4                lea ecx, var_2C
  loc_004B3BB4: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3BBA: C745FC08000000        mov var_4, 00000008h
  loc_004B3BC1: 8B5508                mov edx, arg_8
  loc_004B3BC4: 8B4268                mov eax, [edx+00000068h]
  loc_004B3BC7: 894588                mov var_78, eax
  loc_004B3BCA: C7458009000000        mov var_80, 00000009h
  loc_004B3BD1: B810000000            mov eax, 00000010h
  loc_004B3BD6: E8B58AF5FF            call 0040C690h ; __vbaChkstk
  loc_004B3BDB: 8BCC                  mov ecx, esp
  loc_004B3BDD: 8B5580                mov edx, var_80
  loc_004B3BE0: 8911                  mov [ecx], edx
  loc_004B3BE2: 8B4584                mov eax, var_7C
  loc_004B3BE5: 894104                mov [ecx+00000004h], eax
  loc_004B3BE8: 8B5588                mov edx, var_78
  loc_004B3BEB: 895108                mov [ecx+00000008h], edx
  loc_004B3BEE: 8B458C                mov eax, var_74
  loc_004B3BF1: 89410C                mov [ecx+0000000Ch], eax
  loc_004B3BF4: 6A00                  push 00000000h
  loc_004B3BF6: 68F1030000            push 000003F1h
  loc_004B3BFB: 8B4D08                mov ecx, arg_8
  loc_004B3BFE: 8B11                  mov edx, [ecx]
  loc_004B3C00: 8B4508                mov eax, arg_8
  loc_004B3C03: 50                    push eax
  loc_004B3C04: FF92A0030000          call [edx+000003A0h]
  loc_004B3C0A: 50                    push eax
  loc_004B3C0B: 8D4DD4                lea ecx, var_2C
  loc_004B3C0E: 51                    push ecx
  loc_004B3C0F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3C15: 50                    push eax
  loc_004B3C16: FF154C124000          call [0040124Ch] ; __vbaLateIdStAd
  loc_004B3C1C: 83C41C                add esp, 0000001Ch
  loc_004B3C1F: 8D4DD4                lea ecx, var_2C
  loc_004B3C22: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3C28: C745FC0A000000        mov var_4, 0000000Ah
  loc_004B3C2F: 8B5508                mov edx, arg_8
  loc_004B3C32: 8B425C                mov eax, [edx+0000005Ch]
  loc_004B3C35: 894588                mov var_78, eax
  loc_004B3C38: C7458003000000        mov var_80, 00000003h
  loc_004B3C3F: B810000000            mov eax, 00000010h
  loc_004B3C44: E8478AF5FF            call 0040C690h ; __vbaChkstk
  loc_004B3C49: 8BCC                  mov ecx, esp
  loc_004B3C4B: 8B5580                mov edx, var_80
  loc_004B3C4E: 8911                  mov [ecx], edx
  loc_004B3C50: 8B4584                mov eax, var_7C
  loc_004B3C53: 894104                mov [ecx+00000004h], eax
  loc_004B3C56: 8B5588                mov edx, var_78
  loc_004B3C59: 895108                mov [ecx+00000008h], edx
  loc_004B3C5C: 8B458C                mov eax, var_74
  loc_004B3C5F: 89410C                mov [ecx+0000000Ch], eax
  loc_004B3C62: 6A2E                  push 0000002Eh
  loc_004B3C64: 8B4D08                mov ecx, arg_8
  loc_004B3C67: 8B11                  mov edx, [ecx]
  loc_004B3C69: 8B4508                mov eax, arg_8
  loc_004B3C6C: 50                    push eax
  loc_004B3C6D: FF92A0030000          call [edx+000003A0h]
  loc_004B3C73: 50                    push eax
  loc_004B3C74: 8D4DD4                lea ecx, var_2C
  loc_004B3C77: 51                    push ecx
  loc_004B3C78: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3C7E: 50                    push eax
  loc_004B3C7F: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004B3C85: 8D4DD4                lea ecx, var_2C
  loc_004B3C88: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3C8E: C745FC0C000000        mov var_4, 0000000Ch
  loc_004B3C95: 6A00                  push 00000000h
  loc_004B3C97: 68FBFDFFFF            push FFFFFDFBh
  loc_004B3C9C: 8B5508                mov edx, arg_8
  loc_004B3C9F: 8B02                  mov eax, [edx]
  loc_004B3CA1: 8B4D08                mov ecx, arg_8
  loc_004B3CA4: 51                    push ecx
  loc_004B3CA5: FF90A0030000          call [eax+000003A0h]
  loc_004B3CAB: 50                    push eax
  loc_004B3CAC: 8D55D4                lea edx, var_2C
  loc_004B3CAF: 52                    push edx
  loc_004B3CB0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3CB6: 50                    push eax
  loc_004B3CB7: 8D45C0                lea eax, var_40
  loc_004B3CBA: 50                    push eax
  loc_004B3CBB: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004B3CC1: 83C410                add esp, 00000010h
  loc_004B3CC4: 50                    push eax
  loc_004B3CC5: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_004B3CCB: 8945B8                mov var_48, eax
  loc_004B3CCE: C745B008000000        mov var_50, 00000008h
  loc_004B3CD5: 8D4DB0                lea ecx, var_50
  loc_004B3CD8: 51                    push ecx
  loc_004B3CD9: 8D55A0                lea edx, var_60
  loc_004B3CDC: 52                    push edx
  loc_004B3CDD: FF151C114000          call [0040111Ch] ; rtcTrimVar
  loc_004B3CE3: C74588588F4100        mov var_78, 00418F58h
  loc_004B3CEA: C7458008800000        mov var_80, 00008008h
  loc_004B3CF1: 8D45A0                lea eax, var_60
  loc_004B3CF4: 50                    push eax
  loc_004B3CF5: 8D4D80                lea ecx, var_80
  loc_004B3CF8: 51                    push ecx
  loc_004B3CF9: FF15E4124000          call [004012E4h] ; __vbaVarTstNe
  loc_004B3CFF: 66898544FFFFFF        mov var_BC, ax
  loc_004B3D06: 8D4DD4                lea ecx, var_2C
  loc_004B3D09: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3D0F: 8D55A0                lea edx, var_60
  loc_004B3D12: 52                    push edx
  loc_004B3D13: 8D45B0                lea eax, var_50
  loc_004B3D16: 50                    push eax
  loc_004B3D17: 8D4DC0                lea ecx, var_40
  loc_004B3D1A: 51                    push ecx
  loc_004B3D1B: 6A03                  push 00000003h
  loc_004B3D1D: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B3D23: 83C410                add esp, 00000010h
  loc_004B3D26: 0FBF9544FFFFFF        movsx edx, var_BC
  loc_004B3D2D: 85D2                  test edx, edx
  loc_004B3D2F: 7472                  jz 004B3DA3h
  loc_004B3D31: C745FC0E000000        mov var_4, 0000000Eh
  loc_004B3D38: 6A00                  push 00000000h
  loc_004B3D3A: 68FBFDFFFF            push FFFFFDFBh
  loc_004B3D3F: 8B4508                mov eax, arg_8
  loc_004B3D42: 8B08                  mov ecx, [eax]
  loc_004B3D44: 8B5508                mov edx, arg_8
  loc_004B3D47: 52                    push edx
  loc_004B3D48: FF91A0030000          call [ecx+000003A0h]
  loc_004B3D4E: 50                    push eax
  loc_004B3D4F: 8D45D4                lea eax, var_2C
  loc_004B3D52: 50                    push eax
  loc_004B3D53: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3D59: 50                    push eax
  loc_004B3D5A: 8D4DC0                lea ecx, var_40
  loc_004B3D5D: 51                    push ecx
  loc_004B3D5E: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004B3D64: 83C410                add esp, 00000010h
  loc_004B3D67: 50                    push eax
  loc_004B3D68: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_004B3D6E: 8BD0                  mov edx, eax
  loc_004B3D70: 8D4DDC                lea ecx, var_24
  loc_004B3D73: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B3D79: 50                    push eax
  loc_004B3D7A: FF1538124000          call [00401238h] ; __vbaDateStr
  loc_004B3D80: 8B5508                mov edx, arg_8
  loc_004B3D83: DD5A44                fstp real8 ptr [edx+00000044h]
  loc_004B3D86: 8D4DDC                lea ecx, var_24
  loc_004B3D89: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B3D8F: 8D4DD4                lea ecx, var_2C
  loc_004B3D92: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3D98: 8D4DC0                lea ecx, var_40
  loc_004B3D9B: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B3DA1: EB1C                  jmp 004B3DBFh
  loc_004B3DA3: C745FC12000000        mov var_4, 00000012h
  loc_004B3DAA: 8B4508                mov eax, arg_8
  loc_004B3DAD: 8B0D84C24D00          mov ecx, [004DC284h]
  loc_004B3DB3: 894844                mov [eax+00000044h], ecx
  loc_004B3DB6: 8B1588C24D00          mov edx, [004DC288h]
  loc_004B3DBC: 895048                mov [eax+00000048h], edx
  loc_004B3DBF: C745FC16000000        mov var_4, 00000016h
  loc_004B3DC6: 8D854CFFFFFF          lea eax, var_B4
  loc_004B3DCC: 50                    push eax
  loc_004B3DCD: 8B4D08                mov ecx, arg_8
  loc_004B3DD0: 8B11                  mov edx, [ecx]
  loc_004B3DD2: 8B4508                mov eax, arg_8
  loc_004B3DD5: 50                    push eax
  loc_004B3DD6: FF92C0070000          call [edx+000007C0h]
  loc_004B3DDC: C745FC18000000        mov var_4, 00000018h
  loc_004B3DE3: 8B4D08                mov ecx, arg_8
  loc_004B3DE6: 8B11                  mov edx, [ecx]
  loc_004B3DE8: 8B4508                mov eax, arg_8
  loc_004B3DEB: 50                    push eax
  loc_004B3DEC: FF921C030000          call [edx+0000031Ch]
  loc_004B3DF2: 50                    push eax
  loc_004B3DF3: 8D4DD4                lea ecx, var_2C
  loc_004B3DF6: 51                    push ecx
  loc_004B3DF7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3DFD: 898544FFFFFF          mov var_BC, eax
  loc_004B3E03: C78568FFFFFFF0054200  mov var_98, 004205F0h ; "Próx "
  loc_004B3E0D: C78560FFFFFF08000000  mov var_A0, 00000008h
  loc_004B3E17: C78578FFFFFF00064200  mov var_88, 00420600h ; "dd/mm - hh:mm:ss"
  loc_004B3E21: C78570FFFFFF08000000  mov var_90, 00000008h
  loc_004B3E2B: 8D9570FFFFFF          lea edx, var_90
  loc_004B3E31: 8D4DC0                lea ecx, var_40
  loc_004B3E34: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004B3E3A: 8B5508                mov edx, arg_8
  loc_004B3E3D: 83C244                add edx, 00000044h
  loc_004B3E40: 895588                mov var_78, edx
  loc_004B3E43: C7458007400000        mov var_80, 00004007h
  loc_004B3E4A: 6A01                  push 00000001h
  loc_004B3E4C: 6A01                  push 00000001h
  loc_004B3E4E: 8D45C0                lea eax, var_40
  loc_004B3E51: 50                    push eax
  loc_004B3E52: 8D4D80                lea ecx, var_80
  loc_004B3E55: 51                    push ecx
  loc_004B3E56: 8D55B0                lea edx, var_50
  loc_004B3E59: 52                    push edx
  loc_004B3E5A: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_004B3E60: 8D8560FFFFFF          lea eax, var_A0
  loc_004B3E66: 50                    push eax
  loc_004B3E67: 8D4DB0                lea ecx, var_50
  loc_004B3E6A: 51                    push ecx
  loc_004B3E6B: 8D55A0                lea edx, var_60
  loc_004B3E6E: 52                    push edx
  loc_004B3E6F: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B3E75: 50                    push eax
  loc_004B3E76: 8D45DC                lea eax, var_24
  loc_004B3E79: 50                    push eax
  loc_004B3E7A: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004B3E80: 50                    push eax
  loc_004B3E81: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B3E87: 8B11                  mov edx, [ecx]
  loc_004B3E89: 8B8544FFFFFF          mov eax, var_BC
  loc_004B3E8F: 50                    push eax
  loc_004B3E90: FF5254                call [edx+00000054h]
loc_004B3E93:   DBE2 fnclex
  loc_004B3E95: 898540FFFFFF          mov var_C0, eax
  loc_004B3E9B: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_004B3EA2: 7D23                  jge 004B3EC7h
  loc_004B3EA4: 6A54                  push 00000054h
  loc_004B3EA6: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B3EAB: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B3EB1: 51                    push ecx
  loc_004B3EB2: 8B9540FFFFFF          mov edx, var_C0
  loc_004B3EB8: 52                    push edx
  loc_004B3EB9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B3EBF: 898518FFFFFF          mov var_E8, eax
  loc_004B3EC5: EB0A                  jmp 004B3ED1h
  loc_004B3EC7: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_004B3ED1: 8D4DDC                lea ecx, var_24
  loc_004B3ED4: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B3EDA: 8D4DD4                lea ecx, var_2C
  loc_004B3EDD: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3EE3: 8D45A0                lea eax, var_60
  loc_004B3EE6: 50                    push eax
  loc_004B3EE7: 8D4DB0                lea ecx, var_50
  loc_004B3EEA: 51                    push ecx
  loc_004B3EEB: 8D55C0                lea edx, var_40
  loc_004B3EEE: 52                    push edx
  loc_004B3EEF: 6A03                  push 00000003h
  loc_004B3EF1: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B3EF7: 83C410                add esp, 00000010h
  loc_004B3EFA: C745FC1A000000        mov var_4, 0000001Ah
  loc_004B3F01: 8B4508                mov eax, arg_8
  loc_004B3F04: 8B08                  mov ecx, [eax]
  loc_004B3F06: 8B5508                mov edx, arg_8
  loc_004B3F09: 52                    push edx
  loc_004B3F0A: FF911C030000          call [ecx+0000031Ch]
  loc_004B3F10: 50                    push eax
  loc_004B3F11: 8D45D4                lea eax, var_2C
  loc_004B3F14: 50                    push eax
  loc_004B3F15: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B3F1B: 898544FFFFFF          mov var_BC, eax
  loc_004B3F21: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B3F27: 8B11                  mov edx, [ecx]
  loc_004B3F29: 8B8544FFFFFF          mov eax, var_BC
  loc_004B3F2F: 50                    push eax
  loc_004B3F30: FF92C8010000          call [edx+000001C8h]
loc_004B3F36:   DBE2 fnclex
  loc_004B3F38: 898540FFFFFF          mov var_C0, eax
  loc_004B3F3E: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_004B3F45: 7D26                  jge 004B3F6Dh
  loc_004B3F47: 68C8010000            push 000001C8h
  loc_004B3F4C: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B3F51: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B3F57: 51                    push ecx
  loc_004B3F58: 8B9540FFFFFF          mov edx, var_C0
  loc_004B3F5E: 52                    push edx
  loc_004B3F5F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B3F65: 898514FFFFFF          mov var_EC, eax
  loc_004B3F6B: EB0A                  jmp 004B3F77h
  loc_004B3F6D: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004B3F77: 8D4DD4                lea ecx, var_2C
  loc_004B3F7A: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B3F80: C745FC1C000000        mov var_4, 0000001Ch
  loc_004B3F87: 8D45D4                lea eax, var_2C
  loc_004B3F8A: 50                    push eax
  loc_004B3F8B: 8B4D08                mov ecx, arg_8
  loc_004B3F8E: 8B91A4000000          mov edx, [ecx+000000A4h]
  loc_004B3F94: 8B4508                mov eax, arg_8
  loc_004B3F97: 8B88A4000000          mov ecx, [eax+000000A4h]
  loc_004B3F9D: 8B01                  mov eax, [ecx]
  loc_004B3F9F: 52                    push edx
  loc_004B3FA0: FF504C                call [eax+0000004Ch]
loc_004B3FA3:   DBE2 fnclex
  loc_004B3FA5: 898544FFFFFF          mov var_BC, eax
  loc_004B3FAB: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B3FB2: 7D26                  jge 004B3FDAh
  loc_004B3FB4: 6A4C                  push 0000004Ch
  loc_004B3FB6: 68F0C34100            push 0041C3F0h
  loc_004B3FBB: 8B4D08                mov ecx, arg_8
  loc_004B3FBE: 8B91A4000000          mov edx, [ecx+000000A4h]
  loc_004B3FC4: 52                    push edx
  loc_004B3FC5: 8B8544FFFFFF          mov eax, var_BC
  loc_004B3FCB: 50                    push eax
  loc_004B3FCC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B3FD2: 898510FFFFFF          mov var_F0, eax
  loc_004B3FD8: EB0A                  jmp 004B3FE4h
  loc_004B3FDA: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_004B3FE4: 8B4DD4                mov ecx, var_2C
  loc_004B3FE7: 898D40FFFFFF          mov var_C0, ecx
  loc_004B3FED: C74588B8D84100        mov var_78, 0041D8B8h ; "ID_Rodada"
  loc_004B3FF4: C7458008000000        mov var_80, 00000008h
  loc_004B3FFB: 8D55D0                lea edx, var_30
  loc_004B3FFE: 52                    push edx
  loc_004B3FFF: B810000000            mov eax, 00000010h
  loc_004B4004: E88786F5FF            call 0040C690h ; __vbaChkstk
  loc_004B4009: 8BC4                  mov eax, esp
  loc_004B400B: 8B4D80                mov ecx, var_80
  loc_004B400E: 8908                  mov [eax], ecx
  loc_004B4010: 8B5584                mov edx, var_7C
  loc_004B4013: 895004                mov [eax+00000004h], edx
  loc_004B4016: 8B4D88                mov ecx, var_78
  loc_004B4019: 894808                mov [eax+00000008h], ecx
  loc_004B401C: 8B558C                mov edx, var_74
  loc_004B401F: 89500C                mov [eax+0000000Ch], edx
  loc_004B4022: 8B8540FFFFFF          mov eax, var_C0
  loc_004B4028: 8B08                  mov ecx, [eax]
  loc_004B402A: 8B9540FFFFFF          mov edx, var_C0
  loc_004B4030: 52                    push edx
  loc_004B4031: FF5130                call [ecx+00000030h]
loc_004B4034:   DBE2 fnclex
  loc_004B4036: 89853CFFFFFF          mov var_C4, eax
  loc_004B403C: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004B4043: 7D23                  jge 004B4068h
  loc_004B4045: 6A30                  push 00000030h
  loc_004B4047: 6820C54100            push 0041C520h
  loc_004B404C: 8B8540FFFFFF          mov eax, var_C0
  loc_004B4052: 50                    push eax
  loc_004B4053: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004B4059: 51                    push ecx
  loc_004B405A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4060: 89850CFFFFFF          mov var_F4, eax
  loc_004B4066: EB0A                  jmp 004B4072h
  loc_004B4068: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_004B4072: 8B55D0                mov edx, var_30
  loc_004B4075: 899538FFFFFF          mov var_C8, edx
  loc_004B407B: 8B4508                mov eax, arg_8
  loc_004B407E: 8B4870                mov ecx, [eax+00000070h]
  loc_004B4081: 898D78FFFFFF          mov var_88, ecx
  loc_004B4087: C78570FFFFFF03000000  mov var_90, 00000003h
  loc_004B4091: B810000000            mov eax, 00000010h
  loc_004B4096: E8F585F5FF            call 0040C690h ; __vbaChkstk
  loc_004B409B: 8BD4                  mov edx, esp
  loc_004B409D: 8B8570FFFFFF          mov eax, var_90
  loc_004B40A3: 8902                  mov [edx], eax
  loc_004B40A5: 8B8D74FFFFFF          mov ecx, var_8C
  loc_004B40AB: 894A04                mov [edx+00000004h], ecx
  loc_004B40AE: 8B8578FFFFFF          mov eax, var_88
  loc_004B40B4: 894208                mov [edx+00000008h], eax
  loc_004B40B7: 8B8D7CFFFFFF          mov ecx, var_84
  loc_004B40BD: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B40C0: 8B9538FFFFFF          mov edx, var_C8
  loc_004B40C6: 8B02                  mov eax, [edx]
  loc_004B40C8: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004B40CE: 51                    push ecx
  loc_004B40CF: FF502C                call [eax+0000002Ch]
loc_004B40D2:   DBE2 fnclex
  loc_004B40D4: 898534FFFFFF          mov var_CC, eax
  loc_004B40DA: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_004B40E1: 7D23                  jge 004B4106h
  loc_004B40E3: 6A2C                  push 0000002Ch
  loc_004B40E5: 6830C54100            push 0041C530h
  loc_004B40EA: 8B9538FFFFFF          mov edx, var_C8
  loc_004B40F0: 52                    push edx
  loc_004B40F1: 8B8534FFFFFF          mov eax, var_CC
  loc_004B40F7: 50                    push eax
  loc_004B40F8: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B40FE: 898508FFFFFF          mov var_F8, eax
  loc_004B4104: EB0A                  jmp 004B4110h
  loc_004B4106: C78508FFFFFF00000000  mov var_F8, 00000000h
  loc_004B4110: 8D4DD0                lea ecx, var_30
  loc_004B4113: 51                    push ecx
  loc_004B4114: 8D55D4                lea edx, var_2C
  loc_004B4117: 52                    push edx
  loc_004B4118: 6A02                  push 00000002h
  loc_004B411A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B4120: 83C40C                add esp, 0000000Ch
  loc_004B4123: C745FC1E000000        mov var_4, 0000001Eh
  loc_004B412A: 8D45D4                lea eax, var_2C
  loc_004B412D: 50                    push eax
  loc_004B412E: 8B4D08                mov ecx, arg_8
  loc_004B4131: 8B91A4000000          mov edx, [ecx+000000A4h]
  loc_004B4137: 8B4508                mov eax, arg_8
  loc_004B413A: 8B88A4000000          mov ecx, [eax+000000A4h]
  loc_004B4140: 8B01                  mov eax, [ecx]
  loc_004B4142: 52                    push edx
  loc_004B4143: FF504C                call [eax+0000004Ch]
loc_004B4146:   DBE2 fnclex
  loc_004B4148: 898544FFFFFF          mov var_BC, eax
  loc_004B414E: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B4155: 7D26                  jge 004B417Dh
  loc_004B4157: 6A4C                  push 0000004Ch
  loc_004B4159: 68F0C34100            push 0041C3F0h
  loc_004B415E: 8B4D08                mov ecx, arg_8
  loc_004B4161: 8B91A4000000          mov edx, [ecx+000000A4h]
  loc_004B4167: 52                    push edx
  loc_004B4168: 8B8544FFFFFF          mov eax, var_BC
  loc_004B416E: 50                    push eax
  loc_004B416F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4175: 898504FFFFFF          mov var_FC, eax
  loc_004B417B: EB0A                  jmp 004B4187h
  loc_004B417D: C78504FFFFFF00000000  mov var_FC, 00000000h
  loc_004B4187: 8B4DD4                mov ecx, var_2C
  loc_004B418A: 898D40FFFFFF          mov var_C0, ecx
  loc_004B4190: C74588A8D94100        mov var_78, 0041D9A8h ; "Dt_IniSorteio"
  loc_004B4197: C7458008000000        mov var_80, 00000008h
  loc_004B419E: 8D55D0                lea edx, var_30
  loc_004B41A1: 52                    push edx
  loc_004B41A2: B810000000            mov eax, 00000010h
  loc_004B41A7: E8E484F5FF            call 0040C690h ; __vbaChkstk
  loc_004B41AC: 8BC4                  mov eax, esp
  loc_004B41AE: 8B4D80                mov ecx, var_80
  loc_004B41B1: 8908                  mov [eax], ecx
  loc_004B41B3: 8B5584                mov edx, var_7C
  loc_004B41B6: 895004                mov [eax+00000004h], edx
  loc_004B41B9: 8B4D88                mov ecx, var_78
  loc_004B41BC: 894808                mov [eax+00000008h], ecx
  loc_004B41BF: 8B558C                mov edx, var_74
  loc_004B41C2: 89500C                mov [eax+0000000Ch], edx
  loc_004B41C5: 8B8540FFFFFF          mov eax, var_C0
  loc_004B41CB: 8B08                  mov ecx, [eax]
  loc_004B41CD: 8B9540FFFFFF          mov edx, var_C0
  loc_004B41D3: 52                    push edx
  loc_004B41D4: FF5130                call [ecx+00000030h]
loc_004B41D7:   DBE2 fnclex
  loc_004B41D9: 89853CFFFFFF          mov var_C4, eax
  loc_004B41DF: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004B41E6: 7D23                  jge 004B420Bh
  loc_004B41E8: 6A30                  push 00000030h
  loc_004B41EA: 6820C54100            push 0041C520h
  loc_004B41EF: 8B8540FFFFFF          mov eax, var_C0
  loc_004B41F5: 50                    push eax
  loc_004B41F6: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004B41FC: 51                    push ecx
  loc_004B41FD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4203: 898500FFFFFF          mov var_100, eax
  loc_004B4209: EB0A                  jmp 004B4215h
  loc_004B420B: C78500FFFFFF00000000  mov var_100, 00000000h
  loc_004B4215: 8B55D0                mov edx, var_30
  loc_004B4218: 899538FFFFFF          mov var_C8, edx
  loc_004B421E: 8B4508                mov eax, arg_8
  loc_004B4221: 8B4844                mov ecx, [eax+00000044h]
  loc_004B4224: 898D78FFFFFF          mov var_88, ecx
  loc_004B422A: 8B5048                mov edx, [eax+00000048h]
  loc_004B422D: 89957CFFFFFF          mov var_84, edx
  loc_004B4233: C78570FFFFFF07000000  mov var_90, 00000007h
  loc_004B423D: B810000000            mov eax, 00000010h
  loc_004B4242: E84984F5FF            call 0040C690h ; __vbaChkstk
  loc_004B4247: 8BC4                  mov eax, esp
  loc_004B4249: 8B8D70FFFFFF          mov ecx, var_90
  loc_004B424F: 8908                  mov [eax], ecx
  loc_004B4251: 8B9574FFFFFF          mov edx, var_8C
  loc_004B4257: 895004                mov [eax+00000004h], edx
  loc_004B425A: 8B8D78FFFFFF          mov ecx, var_88
  loc_004B4260: 894808                mov [eax+00000008h], ecx
  loc_004B4263: 8B957CFFFFFF          mov edx, var_84
  loc_004B4269: 89500C                mov [eax+0000000Ch], edx
  loc_004B426C: 8B8538FFFFFF          mov eax, var_C8
  loc_004B4272: 8B08                  mov ecx, [eax]
  loc_004B4274: 8B9538FFFFFF          mov edx, var_C8
  loc_004B427A: 52                    push edx
  loc_004B427B: FF512C                call [ecx+0000002Ch]
loc_004B427E:   DBE2 fnclex
  loc_004B4280: 898534FFFFFF          mov var_CC, eax
  loc_004B4286: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_004B428D: 7D23                  jge 004B42B2h
  loc_004B428F: 6A2C                  push 0000002Ch
  loc_004B4291: 6830C54100            push 0041C530h
  loc_004B4296: 8B8538FFFFFF          mov eax, var_C8
  loc_004B429C: 50                    push eax
  loc_004B429D: 8B8D34FFFFFF          mov ecx, var_CC
  loc_004B42A3: 51                    push ecx
  loc_004B42A4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B42AA: 8985FCFEFFFF          mov var_104, eax
  loc_004B42B0: EB0A                  jmp 004B42BCh
  loc_004B42B2: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_004B42BC: 8D55D0                lea edx, var_30
  loc_004B42BF: 52                    push edx
  loc_004B42C0: 8D45D4                lea eax, var_2C
  loc_004B42C3: 50                    push eax
  loc_004B42C4: 6A02                  push 00000002h
  loc_004B42C6: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B42CC: 83C40C                add esp, 0000000Ch
  loc_004B42CF: C745FC20000000        mov var_4, 00000020h
  loc_004B42D6: C745B804000280        mov var_48, 80020004h
  loc_004B42DD: C745B00A000000        mov var_50, 0000000Ah
  loc_004B42E4: C745C804000280        mov var_38, 80020004h
  loc_004B42EB: C745C00A000000        mov var_40, 0000000Ah
  loc_004B42F2: 8D4DC0                lea ecx, var_40
  loc_004B42F5: FF1510134000          call [00401310h] ; __vbaFreeVarg
  loc_004B42FB: 8D4DD4                lea ecx, var_2C
  loc_004B42FE: 51                    push ecx
  loc_004B42FF: 6AFF                  push FFFFFFFFh
  loc_004B4301: 8D55B0                lea edx, var_50
  loc_004B4304: 52                    push edx
  loc_004B4305: 8D45C0                lea eax, var_40
  loc_004B4308: 50                    push eax
  loc_004B4309: 8B4D08                mov ecx, arg_8
  loc_004B430C: 8B91A4000000          mov edx, [ecx+000000A4h]
  loc_004B4312: 8B4508                mov eax, arg_8
  loc_004B4315: 8B88A4000000          mov ecx, [eax+000000A4h]
  loc_004B431B: 8B01                  mov eax, [ecx]
  loc_004B431D: 52                    push edx
  loc_004B431E: FF5044                call [eax+00000044h]
loc_004B4321:   DBE2 fnclex
  loc_004B4323: 898544FFFFFF          mov var_BC, eax
  loc_004B4329: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B4330: 7D26                  jge 004B4358h
  loc_004B4332: 6A44                  push 00000044h
  loc_004B4334: 68F0C34100            push 0041C3F0h
  loc_004B4339: 8B4D08                mov ecx, arg_8
  loc_004B433C: 8B91A4000000          mov edx, [ecx+000000A4h]
  loc_004B4342: 52                    push edx
  loc_004B4343: 8B8544FFFFFF          mov eax, var_BC
  loc_004B4349: 50                    push eax
  loc_004B434A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4350: 8985F8FEFFFF          mov var_108, eax
  loc_004B4356: EB0A                  jmp 004B4362h
  loc_004B4358: C785F8FEFFFF00000000  mov var_108, 00000000h
  loc_004B4362: 8D4DD4                lea ecx, var_2C
  loc_004B4365: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B436B: 8D4DB0                lea ecx, var_50
  loc_004B436E: 51                    push ecx
  loc_004B436F: 8D55C0                lea edx, var_40
  loc_004B4372: 52                    push edx
  loc_004B4373: 6A02                  push 00000002h
  loc_004B4375: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B437B: 83C40C                add esp, 0000000Ch
  loc_004B437E: E9B7000000            jmp 004B443Ah
  loc_004B4383: C745FC24000000        mov var_4, 00000024h
  loc_004B438A: FF1570124000          call [00401270h] ; rtcBeep
  loc_004B4390: C745FC26000000        mov var_4, 00000026h
  loc_004B4397: C7459804000280        mov var_68, 80020004h
  loc_004B439E: C745900A000000        mov var_70, 0000000Ah
  loc_004B43A5: C745A804000280        mov var_58, 80020004h
  loc_004B43AC: C745A00A000000        mov var_60, 0000000Ah
  loc_004B43B3: C74588D0F34100        mov var_78, 0041F3D0h ; "Sorteio Randômico"
  loc_004B43BA: C7458008000000        mov var_80, 00000008h
  loc_004B43C1: 8D5580                lea edx, var_80
  loc_004B43C4: 8D4DB0                lea ecx, var_50
  loc_004B43C7: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004B43CD: 6848084200            push 00420848h ; "Não é posível 'refazer' as programações"
  loc_004B43D2: 6894C34100            push 0041C394h ; vbCrLf
  loc_004B43D7: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B43DD: 8BD0                  mov edx, eax
  loc_004B43DF: 8D4DDC                lea ecx, var_24
  loc_004B43E2: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B43E8: 50                    push eax
  loc_004B43E9: 689C084200            push 0042089Ch ; "com a venda em andamento."
  loc_004B43EE: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B43F4: 8945C8                mov var_38, eax
  loc_004B43F7: C745C008000000        mov var_40, 00000008h
  loc_004B43FE: 8D4590                lea eax, var_70
  loc_004B4401: 50                    push eax
  loc_004B4402: 8D4DA0                lea ecx, var_60
  loc_004B4405: 51                    push ecx
  loc_004B4406: 8D55B0                lea edx, var_50
  loc_004B4409: 52                    push edx
  loc_004B440A: 6A40                  push 00000040h
  loc_004B440C: 8D45C0                lea eax, var_40
  loc_004B440F: 50                    push eax
  loc_004B4410: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_004B4416: 8D4DDC                lea ecx, var_24
  loc_004B4419: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B441F: 8D4D90                lea ecx, var_70
  loc_004B4422: 51                    push ecx
  loc_004B4423: 8D55A0                lea edx, var_60
  loc_004B4426: 52                    push edx
  loc_004B4427: 8D45B0                lea eax, var_50
  loc_004B442A: 50                    push eax
  loc_004B442B: 8D4DC0                lea ecx, var_40
  loc_004B442E: 51                    push ecx
  loc_004B442F: 6A04                  push 00000004h
  loc_004B4431: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B4437: 83C414                add esp, 00000014h
  loc_004B443A: E9FD010000            jmp 004B463Ch
  loc_004B443F: C745FC2B000000        mov var_4, 0000002Bh
  loc_004B4446: BAF0074200            mov edx, 004207F0h ; "cmdProgramacao_Click"
  loc_004B444B: 8D4DD8                lea ecx, var_28
  loc_004B444E: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B4454: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004B4459: 8D4DDC                lea ecx, var_24
  loc_004B445C: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B4462: 8D55D8                lea edx, var_28
  loc_004B4465: 52                    push edx
  loc_004B4466: 8D45DC                lea eax, var_24
  loc_004B4469: 50                    push eax
  loc_004B446A: E861450200            call 004D89D0h
  loc_004B446F: 898530FFFFFF          mov var_D0, eax
  loc_004B4475: 8D4DD8                lea ecx, var_28
  loc_004B4478: 51                    push ecx
  loc_004B4479: 8D55DC                lea edx, var_24
  loc_004B447C: 52                    push edx
  loc_004B447D: 6A02                  push 00000002h
  loc_004B447F: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B4485: 83C40C                add esp, 0000000Ch
  loc_004B4488: 8B8530FFFFFF          mov eax, var_D0
  loc_004B448E: 8985F4FEFFFF          mov var_10C, eax
  loc_004B4494: 83BDF4FEFFFF03        cmp var_10C, 00000003h
  loc_004B449B: 7424                  jz 004B44C1h
  loc_004B449D: 83BDF4FEFFFF04        cmp var_10C, 00000004h
  loc_004B44A4: 0F8472010000          jz 004B461Ch
  loc_004B44AA: 83BDF4FEFFFF05        cmp var_10C, 00000005h
  loc_004B44B1: 0F8476010000          jz 004B462Dh
  loc_004B44B7: E980010000            jmp 004B463Ch
  loc_004B44BC: E97B010000            jmp 004B463Ch
  loc_004B44C1: C745FC2D000000        mov var_4, 0000002Dh
  loc_004B44C8: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B44CE: 50                    push eax
  loc_004B44CF: 8D4DD0                lea ecx, var_30
  loc_004B44D2: 51                    push ecx
  loc_004B44D3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B44D9: 89853CFFFFFF          mov var_C4, eax
  loc_004B44DF: C7459804000280        mov var_68, 80020004h
  loc_004B44E6: C745900A000000        mov var_70, 0000000Ah
  loc_004B44ED: C745A804000280        mov var_58, 80020004h
  loc_004B44F4: C745A00A000000        mov var_60, 0000000Ah
  loc_004B44FB: C745B804000280        mov var_48, 80020004h
  loc_004B4502: C745B00A000000        mov var_50, 0000000Ah
  loc_004B4509: C745C804000280        mov var_38, 80020004h
  loc_004B4510: C745C00A000000        mov var_40, 0000000Ah
  loc_004B4517: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B451D: 50                    push eax
  loc_004B451E: 8D55D4                lea edx, var_2C
  loc_004B4521: 52                    push edx
  loc_004B4522: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B4528: 898544FFFFFF          mov var_BC, eax
  loc_004B452E: 8D8548FFFFFF          lea eax, var_B8
  loc_004B4534: 50                    push eax
  loc_004B4535: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B453B: 8B11                  mov edx, [ecx]
  loc_004B453D: 8B8544FFFFFF          mov eax, var_BC
  loc_004B4543: 50                    push eax
  loc_004B4544: FF521C                call [edx+0000001Ch]
loc_004B4547:   DBE2 fnclex
  loc_004B4549: 898540FFFFFF          mov var_C0, eax
  loc_004B454F: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_004B4556: 7D23                  jge 004B457Bh
  loc_004B4558: 6A1C                  push 0000001Ch
  loc_004B455A: 68D4884100            push 004188D4h
  loc_004B455F: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B4565: 51                    push ecx
  loc_004B4566: 8B9540FFFFFF          mov edx, var_C0
  loc_004B456C: 52                    push edx
  loc_004B456D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4573: 8985F0FEFFFF          mov var_110, eax
  loc_004B4579: EB0A                  jmp 004B4585h
  loc_004B457B: C785F0FEFFFF00000000  mov var_110, 00000000h
  loc_004B4585: 8D4590                lea eax, var_70
  loc_004B4588: 50                    push eax
  loc_004B4589: 8D4DA0                lea ecx, var_60
  loc_004B458C: 51                    push ecx
  loc_004B458D: 8D55B0                lea edx, var_50
  loc_004B4590: 52                    push edx
  loc_004B4591: 8D45C0                lea eax, var_40
  loc_004B4594: 50                    push eax
  loc_004B4595: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B459B: 51                    push ecx
  loc_004B459C: 8B953CFFFFFF          mov edx, var_C4
  loc_004B45A2: 8B02                  mov eax, [edx]
  loc_004B45A4: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004B45AA: 51                    push ecx
  loc_004B45AB: FF5044                call [eax+00000044h]
loc_004B45AE:   DBE2 fnclex
  loc_004B45B0: 898538FFFFFF          mov var_C8, eax
  loc_004B45B6: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004B45BD: 7D23                  jge 004B45E2h
  loc_004B45BF: 6A44                  push 00000044h
  loc_004B45C1: 68D4884100            push 004188D4h
  loc_004B45C6: 8B953CFFFFFF          mov edx, var_C4
  loc_004B45CC: 52                    push edx
  loc_004B45CD: 8B8538FFFFFF          mov eax, var_C8
  loc_004B45D3: 50                    push eax
  loc_004B45D4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B45DA: 8985ECFEFFFF          mov var_114, eax
  loc_004B45E0: EB0A                  jmp 004B45ECh
  loc_004B45E2: C785ECFEFFFF00000000  mov var_114, 00000000h
  loc_004B45EC: 8D4DD0                lea ecx, var_30
  loc_004B45EF: 51                    push ecx
  loc_004B45F0: 8D55D4                lea edx, var_2C
  loc_004B45F3: 52                    push edx
  loc_004B45F4: 6A02                  push 00000002h
  loc_004B45F6: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B45FC: 83C40C                add esp, 0000000Ch
  loc_004B45FF: 8D4590                lea eax, var_70
  loc_004B4602: 50                    push eax
  loc_004B4603: 8D4DA0                lea ecx, var_60
  loc_004B4606: 51                    push ecx
  loc_004B4607: 8D55B0                lea edx, var_50
  loc_004B460A: 52                    push edx
  loc_004B460B: 8D45C0                lea eax, var_40
  loc_004B460E: 50                    push eax
  loc_004B460F: 6A04                  push 00000004h
  loc_004B4611: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B4617: 83C414                add esp, 00000014h
  loc_004B461A: EB20                  jmp 004B463Ch
  loc_004B461C: C745FC2F000000        mov var_4, 0000002Fh
  loc_004B4623: 6AFE                  push FFFFFFFEh
  loc_004B4625: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B462B: EB0F                  jmp 004B463Ch
  loc_004B462D: C745FC31000000        mov var_4, 00000031h
  loc_004B4634: 6AFF                  push FFFFFFFFh
  loc_004B4636: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B463C: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B4642: 9B                    fwait
  loc_004B4643: 688D464B00            push 004B468Dh ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_004B4648: EB42                  jmp 004B468Ch
  loc_004B464A: 8D4DD8                lea ecx, var_28
  loc_004B464D: 51                    push ecx
  loc_004B464E: 8D55DC                lea edx, var_24
  loc_004B4651: 52                    push edx
  loc_004B4652: 6A02                  push 00000002h
  loc_004B4654: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B465A: 83C40C                add esp, 0000000Ch
  loc_004B465D: 8D45D0                lea eax, var_30
  loc_004B4660: 50                    push eax
  loc_004B4661: 8D4DD4                lea ecx, var_2C
  loc_004B4664: 51                    push ecx
  loc_004B4665: 6A02                  push 00000002h
  loc_004B4667: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B466D: 83C40C                add esp, 0000000Ch
  loc_004B4670: 8D5590                lea edx, var_70
  loc_004B4673: 52                    push edx
  loc_004B4674: 8D45A0                lea eax, var_60
  loc_004B4677: 50                    push eax
  loc_004B4678: 8D4DB0                lea ecx, var_50
  loc_004B467B: 51                    push ecx
  loc_004B467C: 8D55C0                lea edx, var_40
  loc_004B467F: 52                    push edx
  loc_004B4680: 6A04                  push 00000004h
  loc_004B4682: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B4688: 83C414                add esp, 00000014h
loc_004B468B:   C3 ret
loc_004B468C:   C3 ret
  loc_004B468D: 8B4508                mov eax, arg_8
  loc_004B4690: 8B08                  mov ecx, [eax]
  loc_004B4692: 8B5508                mov edx, arg_8
  loc_004B4695: 52                    push edx
  loc_004B4696: FF5108                call [ecx+00000008h]
  loc_004B4699: 8B45F0                mov eax, var_10
  loc_004B469C: 8B4DE0                mov ecx, var_20
  loc_004B469F: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B46A6: 5F                    pop edi
  loc_004B46A7: 5E                    pop esi
  loc_004B46A8: 5B                    pop ebx
  loc_004B46A9: 8BE5                  mov esp, ebp
  loc_004B46AB: 5D                    pop ebp
  loc_004B46AC: C20400                retn 0004h
End Sub

Private Sub cmdProgramaDia_UnknownEvent_9() '4B46B0
  loc_004B46B0: 55                    push ebp
  loc_004B46B1: 8BEC                  mov ebp, esp
  loc_004B46B3: 83EC18                sub esp, 00000018h
  loc_004B46B6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B46BB: 64A100000000          mov eax, fs:[00000000h]
  loc_004B46C1: 50                    push eax
  loc_004B46C2: 64892500000000        mov fs:[00000000h], esp
  loc_004B46C9: B8D0000000            mov eax, 000000D0h
  loc_004B46CE: E8BD7FF5FF            call 0040C690h ; __vbaChkstk
  loc_004B46D3: 53                    push ebx
  loc_004B46D4: 56                    push esi
  loc_004B46D5: 57                    push edi
  loc_004B46D6: 8965E8                mov var_18, esp
  loc_004B46D9: C745ECA87E4000        mov var_14, 00407EA8h
  loc_004B46E0: 8B4508                mov eax, arg_8
  loc_004B46E3: 83E001                and eax, 00000001h
  loc_004B46E6: 8945F0                mov var_10, eax
  loc_004B46E9: 8B4D08                mov ecx, arg_8
  loc_004B46EC: 83E1FE                and ecx, FFFFFFFEh
  loc_004B46EF: 894D08                mov arg_8, ecx
  loc_004B46F2: C745F400000000        mov var_C, 00000000h
  loc_004B46F9: 8B5508                mov edx, arg_8
  loc_004B46FC: 8B02                  mov eax, [edx]
  loc_004B46FE: 8B4D08                mov ecx, arg_8
  loc_004B4701: 51                    push ecx
  loc_004B4702: FF5004                call [eax+00000004h]
  loc_004B4705: C745FC01000000        mov var_4, 00000001h
  loc_004B470C: C745FC02000000        mov var_4, 00000002h
  loc_004B4713: 6A01                  push 00000001h
  loc_004B4715: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B471B: C745FC04000000        mov var_4, 00000004h
  loc_004B4722: 833DB0C14D0000        cmp [004DC1B0h], 00000000h
  loc_004B4729: 751C                  jnz 004B4747h
  loc_004B472B: 68B0C14D00            push 004DC1B0h
  loc_004B4730: 6888124100            push 00411288h
  loc_004B4735: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B473B: C78520FFFFFFB0C14D00  mov var_E0, 004DC1B0h
  loc_004B4745: EB0A                  jmp 004B4751h
  loc_004B4747: C78520FFFFFFB0C14D00  mov var_E0, 004DC1B0h
  loc_004B4751: 8B9520FFFFFF          mov edx, var_E0
  loc_004B4757: 8B02                  mov eax, [edx]
  loc_004B4759: 898548FFFFFF          mov var_B8, eax
  loc_004B475F: C78578FFFFFF04000280  mov var_88, 80020004h
  loc_004B4769: C78570FFFFFF0A000000  mov var_90, 0000000Ah
  loc_004B4773: C7458801000000        mov var_78, 00000001h
  loc_004B477A: C7458002000000        mov var_80, 00000002h
  loc_004B4781: B810000000            mov eax, 00000010h
  loc_004B4786: E8057FF5FF            call 0040C690h ; __vbaChkstk
  loc_004B478B: 8BCC                  mov ecx, esp
  loc_004B478D: 8B9570FFFFFF          mov edx, var_90
  loc_004B4793: 8911                  mov [ecx], edx
  loc_004B4795: 8B8574FFFFFF          mov eax, var_8C
  loc_004B479B: 894104                mov [ecx+00000004h], eax
  loc_004B479E: 8B9578FFFFFF          mov edx, var_88
  loc_004B47A4: 895108                mov [ecx+00000008h], edx
  loc_004B47A7: 8B857CFFFFFF          mov eax, var_84
  loc_004B47AD: 89410C                mov [ecx+0000000Ch], eax
  loc_004B47B0: B810000000            mov eax, 00000010h
  loc_004B47B5: E8D67EF5FF            call 0040C690h ; __vbaChkstk
  loc_004B47BA: 8BCC                  mov ecx, esp
  loc_004B47BC: 8B5580                mov edx, var_80
  loc_004B47BF: 8911                  mov [ecx], edx
  loc_004B47C1: 8B4584                mov eax, var_7C
  loc_004B47C4: 894104                mov [ecx+00000004h], eax
  loc_004B47C7: 8B5588                mov edx, var_78
  loc_004B47CA: 895108                mov [ecx+00000008h], edx
  loc_004B47CD: 8B458C                mov eax, var_74
  loc_004B47D0: 89410C                mov [ecx+0000000Ch], eax
  loc_004B47D3: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B47D9: 8B11                  mov edx, [ecx]
  loc_004B47DB: 8B8548FFFFFF          mov eax, var_B8
  loc_004B47E1: 50                    push eax
  loc_004B47E2: FF92B0020000          call [edx+000002B0h]
loc_004B47E8:   DBE2 fnclex
  loc_004B47EA: 898544FFFFFF          mov var_BC, eax
  loc_004B47F0: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B47F7: 7D26                  jge 004B481Fh
  loc_004B47F9: 68B0020000            push 000002B0h
  loc_004B47FE: 681CCE4100            push 0041CE1Ch ; "⫡⣹팻䍺炶➹쇳럍霻鴂䷜犙盪绶몑ᦗ䡚㖧ᤁᅖエ蓇駳锧䃂貱ᤞ䒦婤浣䅤慰慧r"
  loc_004B4803: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B4809: 51                    push ecx
  loc_004B480A: 8B9544FFFFFF          mov edx, var_BC
  loc_004B4810: 52                    push edx
  loc_004B4811: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4817: 89851CFFFFFF          mov var_E4, eax
  loc_004B481D: EB0A                  jmp 004B4829h
  loc_004B481F: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_004B4829: E9FD010000            jmp 004B4A2Bh
  loc_004B482E: C745FC07000000        mov var_4, 00000007h
  loc_004B4835: BAD4084200            mov edx, 004208D4h ; "cmdProgramaDia_Click"
  loc_004B483A: 8D4DD8                lea ecx, var_28
  loc_004B483D: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B4843: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004B4848: 8D4DDC                lea ecx, var_24
  loc_004B484B: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B4851: 8D45D8                lea eax, var_28
  loc_004B4854: 50                    push eax
  loc_004B4855: 8D4DDC                lea ecx, var_24
  loc_004B4858: 51                    push ecx
  loc_004B4859: E872410200            call 004D89D0h
  loc_004B485E: 898538FFFFFF          mov var_C8, eax
  loc_004B4864: 8D55D8                lea edx, var_28
  loc_004B4867: 52                    push edx
  loc_004B4868: 8D45DC                lea eax, var_24
  loc_004B486B: 50                    push eax
  loc_004B486C: 6A02                  push 00000002h
  loc_004B486E: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B4874: 83C40C                add esp, 0000000Ch
  loc_004B4877: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004B487D: 898D18FFFFFF          mov var_E8, ecx
  loc_004B4883: 83BD18FFFFFF03        cmp var_E8, 00000003h
  loc_004B488A: 7424                  jz 004B48B0h
  loc_004B488C: 83BD18FFFFFF04        cmp var_E8, 00000004h
  loc_004B4893: 0F8472010000          jz 004B4A0Bh
  loc_004B4899: 83BD18FFFFFF05        cmp var_E8, 00000005h
  loc_004B48A0: 0F8476010000          jz 004B4A1Ch
  loc_004B48A6: E980010000            jmp 004B4A2Bh
  loc_004B48AB: E97B010000            jmp 004B4A2Bh
  loc_004B48B0: C745FC09000000        mov var_4, 00000009h
  loc_004B48B7: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B48BD: 50                    push eax
  loc_004B48BE: 8D55D0                lea edx, var_30
  loc_004B48C1: 52                    push edx
  loc_004B48C2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B48C8: 898540FFFFFF          mov var_C0, eax
  loc_004B48CE: C7459804000280        mov var_68, 80020004h
  loc_004B48D5: C745900A000000        mov var_70, 0000000Ah
  loc_004B48DC: C745A804000280        mov var_58, 80020004h
  loc_004B48E3: C745A00A000000        mov var_60, 0000000Ah
  loc_004B48EA: C745B804000280        mov var_48, 80020004h
  loc_004B48F1: C745B00A000000        mov var_50, 0000000Ah
  loc_004B48F8: C745C804000280        mov var_38, 80020004h
  loc_004B48FF: C745C00A000000        mov var_40, 0000000Ah
  loc_004B4906: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B490C: 50                    push eax
  loc_004B490D: 8D45D4                lea eax, var_2C
  loc_004B4910: 50                    push eax
  loc_004B4911: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B4917: 898548FFFFFF          mov var_B8, eax
  loc_004B491D: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_004B4923: 51                    push ecx
  loc_004B4924: 8B9548FFFFFF          mov edx, var_B8
  loc_004B492A: 8B02                  mov eax, [edx]
  loc_004B492C: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B4932: 51                    push ecx
  loc_004B4933: FF501C                call [eax+0000001Ch]
loc_004B4936:   DBE2 fnclex
  loc_004B4938: 898544FFFFFF          mov var_BC, eax
  loc_004B493E: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B4945: 7D23                  jge 004B496Ah
  loc_004B4947: 6A1C                  push 0000001Ch
  loc_004B4949: 68D4884100            push 004188D4h
  loc_004B494E: 8B9548FFFFFF          mov edx, var_B8
  loc_004B4954: 52                    push edx
  loc_004B4955: 8B8544FFFFFF          mov eax, var_BC
  loc_004B495B: 50                    push eax
  loc_004B495C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B4962: 898514FFFFFF          mov var_EC, eax
  loc_004B4968: EB0A                  jmp 004B4974h
  loc_004B496A: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004B4974: 8D4D90                lea ecx, var_70
  loc_004B4977: 51                    push ecx
  loc_004B4978: 8D55A0                lea edx, var_60
  loc_004B497B: 52                    push edx
  loc_004B497C: 8D45B0                lea eax, var_50
  loc_004B497F: 50                    push eax
  loc_004B4980: 8D4DC0                lea ecx, var_40
  loc_004B4983: 51                    push ecx
  loc_004B4984: 8B954CFFFFFF          mov edx, var_B4
  loc_004B498A: 52                    push edx
  loc_004B498B: 8B8540FFFFFF          mov eax, var_C0
  loc_004B4991: 8B08                  mov ecx, [eax]
  loc_004B4993: 8B9540FFFFFF          mov edx, var_C0
  loc_004B4999: 52                    push edx
  loc_004B499A: FF5144                call [ecx+00000044h]
loc_004B499D:   DBE2 fnclex
  loc_004B499F: 89853CFFFFFF          mov var_C4, eax
  loc_004B49A5: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004B49AC: 7D23                  jge 004B49D1h
  loc_004B49AE: 6A44                  push 00000044h
  loc_004B49B0: 68D4884100            push 004188D4h
  loc_004B49B5: 8B8540FFFFFF          mov eax, var_C0
  loc_004B49BB: 50                    push eax
  loc_004B49BC: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004B49C2: 51                    push ecx
  loc_004B49C3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B49C9: 898510FFFFFF          mov var_F0, eax
  loc_004B49CF: EB0A                  jmp 004B49DBh
  loc_004B49D1: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_004B49DB: 8D55D0                lea edx, var_30
  loc_004B49DE: 52                    push edx
  loc_004B49DF: 8D45D4                lea eax, var_2C
  loc_004B49E2: 50                    push eax
  loc_004B49E3: 6A02                  push 00000002h
  loc_004B49E5: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B49EB: 83C40C                add esp, 0000000Ch
  loc_004B49EE: 8D4D90                lea ecx, var_70
  loc_004B49F1: 51                    push ecx
  loc_004B49F2: 8D55A0                lea edx, var_60
  loc_004B49F5: 52                    push edx
  loc_004B49F6: 8D45B0                lea eax, var_50
  loc_004B49F9: 50                    push eax
  loc_004B49FA: 8D4DC0                lea ecx, var_40
  loc_004B49FD: 51                    push ecx
  loc_004B49FE: 6A04                  push 00000004h
  loc_004B4A00: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B4A06: 83C414                add esp, 00000014h
  loc_004B4A09: EB20                  jmp 004B4A2Bh
  loc_004B4A0B: C745FC0B000000        mov var_4, 0000000Bh
  loc_004B4A12: 6AFE                  push FFFFFFFEh
  loc_004B4A14: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B4A1A: EB0F                  jmp 004B4A2Bh
  loc_004B4A1C: C745FC0D000000        mov var_4, 0000000Dh
  loc_004B4A23: 6AFF                  push FFFFFFFFh
  loc_004B4A25: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B4A2B: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B4A31: 687B4A4B00            push 004B4A7Bh ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_004B4A36: EB42                  jmp 004B4A7Ah
  loc_004B4A38: 8D55D8                lea edx, var_28
  loc_004B4A3B: 52                    push edx
  loc_004B4A3C: 8D45DC                lea eax, var_24
  loc_004B4A3F: 50                    push eax
  loc_004B4A40: 6A02                  push 00000002h
  loc_004B4A42: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B4A48: 83C40C                add esp, 0000000Ch
  loc_004B4A4B: 8D4DD0                lea ecx, var_30
  loc_004B4A4E: 51                    push ecx
  loc_004B4A4F: 8D55D4                lea edx, var_2C
  loc_004B4A52: 52                    push edx
  loc_004B4A53: 6A02                  push 00000002h
  loc_004B4A55: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B4A5B: 83C40C                add esp, 0000000Ch
  loc_004B4A5E: 8D4590                lea eax, var_70
  loc_004B4A61: 50                    push eax
  loc_004B4A62: 8D4DA0                lea ecx, var_60
  loc_004B4A65: 51                    push ecx
  loc_004B4A66: 8D55B0                lea edx, var_50
  loc_004B4A69: 52                    push edx
  loc_004B4A6A: 8D45C0                lea eax, var_40
  loc_004B4A6D: 50                    push eax
  loc_004B4A6E: 6A04                  push 00000004h
  loc_004B4A70: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B4A76: 83C414                add esp, 00000014h
loc_004B4A79:   C3 ret
loc_004B4A7A:   C3 ret
  loc_004B4A7B: 8B4D08                mov ecx, arg_8
  loc_004B4A7E: 8B11                  mov edx, [ecx]
  loc_004B4A80: 8B4508                mov eax, arg_8
  loc_004B4A83: 50                    push eax
  loc_004B4A84: FF5208                call [edx+00000008h]
  loc_004B4A87: 8B45F0                mov eax, var_10
  loc_004B4A8A: 8B4DE0                mov ecx, var_20
  loc_004B4A8D: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B4A94: 5F                    pop edi
  loc_004B4A95: 5E                    pop esi
  loc_004B4A96: 5B                    pop ebx
  loc_004B4A97: 8BE5                  mov esp, ebp
  loc_004B4A99: 5D                    pop ebp
  loc_004B4A9A: C20400                retn 0004h
End Sub

Private Sub tmrHora_Timer() '4B7C50
  loc_004B7C50: 55                    push ebp
  loc_004B7C51: 8BEC                  mov ebp, esp
  loc_004B7C53: 83EC18                sub esp, 00000018h
  loc_004B7C56: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B7C5B: 64A100000000          mov eax, fs:[00000000h]
  loc_004B7C61: 50                    push eax
  loc_004B7C62: 64892500000000        mov fs:[00000000h], esp
  loc_004B7C69: B850010000            mov eax, 00000150h
  loc_004B7C6E: E81D4AF5FF            call 0040C690h ; __vbaChkstk
  loc_004B7C73: 53                    push ebx
  loc_004B7C74: 56                    push esi
  loc_004B7C75: 57                    push edi
  loc_004B7C76: 8965E8                mov var_18, esp
  loc_004B7C79: C745EC40854000        mov var_14, 00408540h
  loc_004B7C80: 8B4508                mov eax, arg_8
  loc_004B7C83: 83E001                and eax, 00000001h
  loc_004B7C86: 8945F0                mov var_10, eax
  loc_004B7C89: 8B4D08                mov ecx, arg_8
  loc_004B7C8C: 83E1FE                and ecx, FFFFFFFEh
  loc_004B7C8F: 894D08                mov arg_8, ecx
  loc_004B7C92: C745F400000000        mov var_C, 00000000h
  loc_004B7C99: 8B5508                mov edx, arg_8
  loc_004B7C9C: 8B02                  mov eax, [edx]
  loc_004B7C9E: 8B4D08                mov ecx, arg_8
  loc_004B7CA1: 51                    push ecx
  loc_004B7CA2: FF5004                call [eax+00000004h]
  loc_004B7CA5: C745FC01000000        mov var_4, 00000001h
  loc_004B7CAC: C745FC02000000        mov var_4, 00000002h
  loc_004B7CB3: 6A01                  push 00000001h
  loc_004B7CB5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B7CBB: C745FC04000000        mov var_4, 00000004h
  loc_004B7CC2: 8B5508                mov edx, arg_8
  loc_004B7CC5: 8B02                  mov eax, [edx]
  loc_004B7CC7: 8B4D08                mov ecx, arg_8
  loc_004B7CCA: 51                    push ecx
  loc_004B7CCB: FF90FC020000          call [eax+000002FCh]
  loc_004B7CD1: 50                    push eax
  loc_004B7CD2: 8D55BC                lea edx, var_44
  loc_004B7CD5: 52                    push edx
  loc_004B7CD6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B7CDC: 89850CFFFFFF          mov var_F4, eax
  loc_004B7CE2: 6A00                  push 00000000h
  loc_004B7CE4: 8B850CFFFFFF          mov eax, var_F4
  loc_004B7CEA: 8B08                  mov ecx, [eax]
  loc_004B7CEC: 8B950CFFFFFF          mov edx, var_F4
  loc_004B7CF2: 52                    push edx
  loc_004B7CF3: FF515C                call [ecx+0000005Ch]
loc_004B7CF6:   DBE2 fnclex
  loc_004B7CF8: 898508FFFFFF          mov var_F8, eax
  loc_004B7CFE: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B7D05: 7D23                  jge 004B7D2Ah
  loc_004B7D07: 6A5C                  push 0000005Ch
  loc_004B7D09: 680C054200            push 0042050Ch
  loc_004B7D0E: 8B850CFFFFFF          mov eax, var_F4
  loc_004B7D14: 50                    push eax
  loc_004B7D15: 8B8D08FFFFFF          mov ecx, var_F8
  loc_004B7D1B: 51                    push ecx
  loc_004B7D1C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B7D22: 8985E0FEFFFF          mov var_120, eax
  loc_004B7D28: EB0A                  jmp 004B7D34h
  loc_004B7D2A: C785E0FEFFFF00000000  mov var_120, 00000000h
  loc_004B7D34: 8D4DBC                lea ecx, var_44
  loc_004B7D37: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B7D3D: C745FC06000000        mov var_4, 00000006h
  loc_004B7D44: 8B5508                mov edx, arg_8
  loc_004B7D47: 0FBF4234              movsx eax, [edx+00000034h]
  loc_004B7D4B: 85C0                  test eax, eax
  loc_004B7D4D: 750B                  jnz 004B7D5Ah
  loc_004B7D4F: 8B4D08                mov ecx, arg_8
  loc_004B7D52: 0FBF5138              movsx edx, [ecx+00000038h]
  loc_004B7D56: 85D2                  test edx, edx
  loc_004B7D58: 7412                  jz 004B7D6Ch
  loc_004B7D5A: C745FC08000000        mov var_4, 00000008h
  loc_004B7D61: E87AA0FEFF            call 004A1DE0h
  loc_004B7D66: DD1D84C24D00          fstp real8 ptr [004DC284h]
  loc_004B7D6C: C745FC0C000000        mov var_4, 0000000Ch
  loc_004B7D73: 8B4508                mov eax, arg_8
  loc_004B7D76: 0FBF4836              movsx ecx, [eax+00000036h]
  loc_004B7D7A: 85C9                  test ecx, ecx
  loc_004B7D7C: 7462                  jz 004B7DE0h
  loc_004B7D7E: 8B5508                mov edx, arg_8
  loc_004B7D81: 0FBF4238              movsx eax, [edx+00000038h]
  loc_004B7D85: 85C0                  test eax, eax
  loc_004B7D87: 7557                  jnz 004B7DE0h
  loc_004B7D89: C745FC0E000000        mov var_4, 0000000Eh
  loc_004B7D90: 8B4D08                mov ecx, arg_8
  loc_004B7D93: 8B11                  mov edx, [ecx]
  loc_004B7D95: 8B4508                mov eax, arg_8
  loc_004B7D98: 50                    push eax
  loc_004B7D99: FF9240070000          call [edx+00000740h]
  loc_004B7D9F: 89850CFFFFFF          mov var_F4, eax
  loc_004B7DA5: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B7DAC: 7D23                  jge 004B7DD1h
  loc_004B7DAE: 6840070000            push 00000740h
  loc_004B7DB3: 680C974100            push 0041970Ch ; "絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_004B7DB8: 8B4D08                mov ecx, arg_8
  loc_004B7DBB: 51                    push ecx
  loc_004B7DBC: 8B950CFFFFFF          mov edx, var_F4
  loc_004B7DC2: 52                    push edx
  loc_004B7DC3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B7DC9: 8985DCFEFFFF          mov var_124, eax
  loc_004B7DCF: EB0A                  jmp 004B7DDBh
  loc_004B7DD1: C785DCFEFFFF00000000  mov var_124, 00000000h
  loc_004B7DDB: E907030000            jmp 004B80E7h
  loc_004B7DE0: C745FC10000000        mov var_4, 00000010h
  loc_004B7DE7: 8B4508                mov eax, arg_8
  loc_004B7DEA: 0FBF4838              movsx ecx, [eax+00000038h]
  loc_004B7DEE: 85C9                  test ecx, ecx
  loc_004B7DF0: 0F84F1020000          jz 004B80E7h
  loc_004B7DF6: C745FC12000000        mov var_4, 00000012h
  loc_004B7DFD: C7855CFFFFFF84C24D00  mov var_A4, 004DC284h
  loc_004B7E07: C78554FFFFFF07400000  mov var_AC, 00004007h
  loc_004B7E11: 8D9554FFFFFF          lea edx, var_AC
  loc_004B7E17: 52                    push edx
  loc_004B7E18: 8D45A8                lea eax, var_58
  loc_004B7E1B: 50                    push eax
  loc_004B7E1C: FF1590134000          call [00401390h] ; rtcGetSecondOfMinute
  loc_004B7E22: C7854CFFFFFF00000000  mov var_B4, 00000000h
  loc_004B7E2C: C78544FFFFFF02800000  mov var_BC, 00008002h
  loc_004B7E36: C7853CFFFFFF84C24D00  mov var_C4, 004DC284h
  loc_004B7E40: C78534FFFFFF07400000  mov var_CC, 00004007h
  loc_004B7E4A: 8D8D34FFFFFF          lea ecx, var_CC
  loc_004B7E50: 51                    push ecx
  loc_004B7E51: 8D5588                lea edx, var_78
  loc_004B7E54: 52                    push edx
  loc_004B7E55: FF1590134000          call [00401390h] ; rtcGetSecondOfMinute
  loc_004B7E5B: C7852CFFFFFF1E000000  mov var_D4, 0000001Eh
  loc_004B7E65: C78524FFFFFF02800000  mov var_DC, 00008002h
  loc_004B7E6F: 8D45A8                lea eax, var_58
  loc_004B7E72: 50                    push eax
  loc_004B7E73: 8D8D44FFFFFF          lea ecx, var_BC
  loc_004B7E79: 51                    push ecx
  loc_004B7E7A: 8D5598                lea edx, var_68
  loc_004B7E7D: 52                    push edx
  loc_004B7E7E: FF15F0124000          call [004012F0h] ; __vbaVarCmpEq
  loc_004B7E84: 50                    push eax
  loc_004B7E85: 8D4588                lea eax, var_78
  loc_004B7E88: 50                    push eax
  loc_004B7E89: 8D8D24FFFFFF          lea ecx, var_DC
  loc_004B7E8F: 51                    push ecx
  loc_004B7E90: 8D9578FFFFFF          lea edx, var_88
  loc_004B7E96: 52                    push edx
  loc_004B7E97: FF15F0124000          call [004012F0h] ; __vbaVarCmpEq
  loc_004B7E9D: 50                    push eax
  loc_004B7E9E: 8D8568FFFFFF          lea eax, var_98
  loc_004B7EA4: 50                    push eax
  loc_004B7EA5: FF15B4114000          call [004011B4h] ; __vbaVarOr
  loc_004B7EAB: 50                    push eax
  loc_004B7EAC: FF153C114000          call [0040113Ch] ; __vbaBoolVarNull
  loc_004B7EB2: 6689850CFFFFFF        mov var_F4, ax
  loc_004B7EB9: 8D4D88                lea ecx, var_78
  loc_004B7EBC: 51                    push ecx
  loc_004B7EBD: 8D55A8                lea edx, var_58
  loc_004B7EC0: 52                    push edx
  loc_004B7EC1: 6A02                  push 00000002h
  loc_004B7EC3: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B7EC9: 83C40C                add esp, 0000000Ch
  loc_004B7ECC: 0FBF850CFFFFFF        movsx eax, var_F4
  loc_004B7ED3: 85C0                  test eax, eax
  loc_004B7ED5: 0F840C020000          jz 004B80E7h
  loc_004B7EDB: C745FC15000000        mov var_4, 00000015h
  loc_004B7EE2: 8D4DD4                lea ecx, var_2C
  loc_004B7EE5: 51                    push ecx
  loc_004B7EE6: 8D55C8                lea edx, var_38
  loc_004B7EE9: 52                    push edx
  loc_004B7EEA: 8B4508                mov eax, arg_8
  loc_004B7EED: 83C070                add eax, 00000070h
  loc_004B7EF0: 50                    push eax
  loc_004B7EF1: E85AF7FCFF            call 00487650h
  loc_004B7EF6: 0FBFC8                movsx ecx, ax
  loc_004B7EF9: 85C9                  test ecx, ecx
  loc_004B7EFB: 0F84E6010000          jz 004B80E7h
  loc_004B7F01: C745FC17000000        mov var_4, 00000017h
  loc_004B7F08: 8B5508                mov edx, arg_8
  loc_004B7F0B: 8B02                  mov eax, [edx]
  loc_004B7F0D: 8B4D08                mov ecx, arg_8
  loc_004B7F10: 51                    push ecx
  loc_004B7F11: FF9090030000          call [eax+00000390h]
  loc_004B7F17: 50                    push eax
  loc_004B7F18: 8D55BC                lea edx, var_44
  loc_004B7F1B: 52                    push edx
  loc_004B7F1C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B7F22: 89850CFFFFFF          mov var_F4, eax
  loc_004B7F28: C7854CFFFFFF20054200  mov var_B4, 00420520h ; "Rodada Nº "
  loc_004B7F32: C78544FFFFFF08000000  mov var_BC, 00000008h
  loc_004B7F3C: 66C78520FFFFFF0300    mov var_E0, 0003h
  loc_004B7F45: 8B4508                mov eax, arg_8
  loc_004B7F48: 83C074                add eax, 00000074h
  loc_004B7F4B: 89855CFFFFFF          mov var_A4, eax
  loc_004B7F51: C78554FFFFFF02400000  mov var_AC, 00004002h
  loc_004B7F5B: 8D8D20FFFFFF          lea ecx, var_E0
  loc_004B7F61: 51                    push ecx
  loc_004B7F62: 8D9554FFFFFF          lea edx, var_AC
  loc_004B7F68: 52                    push edx
  loc_004B7F69: 8D45A8                lea eax, var_58
  loc_004B7F6C: 50                    push eax
  loc_004B7F6D: E89E5DFFFF            call 004ADD10h
  loc_004B7F72: C7853CFFFFFFA4044200  mov var_C4, 004204A4h ; " - PAUSADA por "
  loc_004B7F7C: C78534FFFFFF08000000  mov var_CC, 00000008h
  loc_004B7F86: 8B4DC8                mov ecx, var_38
  loc_004B7F89: 898D2CFFFFFF          mov var_D4, ecx
  loc_004B7F8F: C78524FFFFFF08000000  mov var_DC, 00000008h
  loc_004B7F99: 8D9544FFFFFF          lea edx, var_BC
  loc_004B7F9F: 52                    push edx
  loc_004B7FA0: 8D45A8                lea eax, var_58
  loc_004B7FA3: 50                    push eax
  loc_004B7FA4: 8D4D98                lea ecx, var_68
  loc_004B7FA7: 51                    push ecx
  loc_004B7FA8: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B7FAE: 50                    push eax
  loc_004B7FAF: 8D9534FFFFFF          lea edx, var_CC
  loc_004B7FB5: 52                    push edx
  loc_004B7FB6: 8D4588                lea eax, var_78
  loc_004B7FB9: 50                    push eax
  loc_004B7FBA: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B7FC0: 50                    push eax
  loc_004B7FC1: 8D8D24FFFFFF          lea ecx, var_DC
  loc_004B7FC7: 51                    push ecx
  loc_004B7FC8: 8D9578FFFFFF          lea edx, var_88
  loc_004B7FCE: 52                    push edx
  loc_004B7FCF: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B7FD5: 50                    push eax
  loc_004B7FD6: 8D45C4                lea eax, var_3C
  loc_004B7FD9: 50                    push eax
  loc_004B7FDA: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004B7FE0: 50                    push eax
  loc_004B7FE1: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B7FE7: 8B11                  mov edx, [ecx]
  loc_004B7FE9: 8B850CFFFFFF          mov eax, var_F4
  loc_004B7FEF: 50                    push eax
  loc_004B7FF0: FF5254                call [edx+00000054h]
loc_004B7FF3:   DBE2 fnclex
  loc_004B7FF5: 898508FFFFFF          mov var_F8, eax
  loc_004B7FFB: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B8002: 7D23                  jge 004B8027h
  loc_004B8004: 6A54                  push 00000054h
  loc_004B8006: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B800B: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B8011: 51                    push ecx
  loc_004B8012: 8B9508FFFFFF          mov edx, var_F8
  loc_004B8018: 52                    push edx
  loc_004B8019: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B801F: 8985D8FEFFFF          mov var_128, eax
  loc_004B8025: EB0A                  jmp 004B8031h
  loc_004B8027: C785D8FEFFFF00000000  mov var_128, 00000000h
  loc_004B8031: 8D4DC4                lea ecx, var_3C
  loc_004B8034: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B803A: 8D4DBC                lea ecx, var_44
  loc_004B803D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B8043: 8D8578FFFFFF          lea eax, var_88
  loc_004B8049: 50                    push eax
  loc_004B804A: 8D4D88                lea ecx, var_78
  loc_004B804D: 51                    push ecx
  loc_004B804E: 8D5598                lea edx, var_68
  loc_004B8051: 52                    push edx
  loc_004B8052: 8D45A8                lea eax, var_58
  loc_004B8055: 50                    push eax
  loc_004B8056: 6A04                  push 00000004h
  loc_004B8058: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B805E: 83C414                add esp, 00000014h
  loc_004B8061: C745FC19000000        mov var_4, 00000019h
  loc_004B8068: 8B4D08                mov ecx, arg_8
  loc_004B806B: 8B11                  mov edx, [ecx]
  loc_004B806D: 8B4508                mov eax, arg_8
  loc_004B8070: 50                    push eax
  loc_004B8071: FF9290030000          call [edx+00000390h]
  loc_004B8077: 50                    push eax
  loc_004B8078: 8D4DBC                lea ecx, var_44
  loc_004B807B: 51                    push ecx
  loc_004B807C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B8082: 89850CFFFFFF          mov var_F4, eax
  loc_004B8088: 8B950CFFFFFF          mov edx, var_F4
  loc_004B808E: 8B02                  mov eax, [edx]
  loc_004B8090: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B8096: 51                    push ecx
  loc_004B8097: FF90C8010000          call [eax+000001C8h]
loc_004B809D:   DBE2 fnclex
  loc_004B809F: 898508FFFFFF          mov var_F8, eax
  loc_004B80A5: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B80AC: 7D26                  jge 004B80D4h
  loc_004B80AE: 68C8010000            push 000001C8h
  loc_004B80B3: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B80B8: 8B950CFFFFFF          mov edx, var_F4
  loc_004B80BE: 52                    push edx
  loc_004B80BF: 8B8508FFFFFF          mov eax, var_F8
  loc_004B80C5: 50                    push eax
  loc_004B80C6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B80CC: 8985D4FEFFFF          mov var_12C, eax
  loc_004B80D2: EB0A                  jmp 004B80DEh
  loc_004B80D4: C785D4FEFFFF00000000  mov var_12C, 00000000h
  loc_004B80DE: 8D4DBC                lea ecx, var_44
  loc_004B80E1: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B80E7: C745FC23000000        mov var_4, 00000023h
  loc_004B80EE: 6A00                  push 00000000h
  loc_004B80F0: 8B4D08                mov ecx, arg_8
  loc_004B80F3: 8B5168                mov edx, [ecx+00000068h]
  loc_004B80F6: 52                    push edx
  loc_004B80F7: FF1500124000          call [00401200h] ; __vbaObjIs
  loc_004B80FD: 0FBFC0                movsx eax, ax
  loc_004B8100: 85C0                  test eax, eax
  loc_004B8102: 0F8546040000          jnz 004B854Eh
  loc_004B8108: C745FC25000000        mov var_4, 00000025h
  loc_004B810F: 8D4DBC                lea ecx, var_44
  loc_004B8112: 51                    push ecx
  loc_004B8113: 6AFF                  push FFFFFFFFh
  loc_004B8115: 8B5508                mov edx, arg_8
  loc_004B8118: 8B4268                mov eax, [edx+00000068h]
  loc_004B811B: 8B4D08                mov ecx, arg_8
  loc_004B811E: 8B5168                mov edx, [ecx+00000068h]
  loc_004B8121: 8B0A                  mov ecx, [edx]
  loc_004B8123: 50                    push eax
  loc_004B8124: FF913C010000          call [ecx+0000013Ch]
loc_004B812A:   DBE2 fnclex
  loc_004B812C: 89850CFFFFFF          mov var_F4, eax
  loc_004B8132: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B8139: 7D26                  jge 004B8161h
  loc_004B813B: 683C010000            push 0000013Ch
  loc_004B8140: 68D8D04100            push 0041D0D8h
  loc_004B8145: 8B5508                mov edx, arg_8
  loc_004B8148: 8B4268                mov eax, [edx+00000068h]
  loc_004B814B: 50                    push eax
  loc_004B814C: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B8152: 51                    push ecx
  loc_004B8153: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B8159: 8985D0FEFFFF          mov var_130, eax
  loc_004B815F: EB0A                  jmp 004B816Bh
  loc_004B8161: C785D0FEFFFF00000000  mov var_130, 00000000h
  loc_004B816B: 68BC9C4100            push 00419CBCh
  loc_004B8170: 8B55BC                mov edx, var_44
  loc_004B8173: 52                    push edx
  loc_004B8174: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_004B817A: 50                    push eax
  loc_004B817B: 8D45DC                lea eax, var_24
  loc_004B817E: 50                    push eax
  loc_004B817F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B8185: 8D4DBC                lea ecx, var_44
  loc_004B8188: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B818E: C745FC27000000        mov var_4, 00000027h
  loc_004B8195: 8D8D20FFFFFF          lea ecx, var_E0
  loc_004B819B: 51                    push ecx
  loc_004B819C: 8B55DC                mov edx, var_24
  loc_004B819F: 8B02                  mov eax, [edx]
  loc_004B81A1: 8B4DDC                mov ecx, var_24
  loc_004B81A4: 51                    push ecx
  loc_004B81A5: FF5034                call [eax+00000034h]
loc_004B81A8:   DBE2 fnclex
  loc_004B81AA: 89850CFFFFFF          mov var_F4, eax
  loc_004B81B0: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B81B7: 7D20                  jge 004B81D9h
  loc_004B81B9: 6A34                  push 00000034h
  loc_004B81BB: 68CC9C4100            push 00419CCCh
  loc_004B81C0: 8B55DC                mov edx, var_24
  loc_004B81C3: 52                    push edx
  loc_004B81C4: 8B850CFFFFFF          mov eax, var_F4
  loc_004B81CA: 50                    push eax
  loc_004B81CB: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B81D1: 8985CCFEFFFF          mov var_134, eax
  loc_004B81D7: EB0A                  jmp 004B81E3h
  loc_004B81D9: C785CCFEFFFF00000000  mov var_134, 00000000h
  loc_004B81E3: 8D8D1CFFFFFF          lea ecx, var_E4
  loc_004B81E9: 51                    push ecx
  loc_004B81EA: 8B55DC                mov edx, var_24
  loc_004B81ED: 8B02                  mov eax, [edx]
  loc_004B81EF: 8B4DDC                mov ecx, var_24
  loc_004B81F2: 51                    push ecx
  loc_004B81F3: FF5050                call [eax+00000050h]
loc_004B81F6:   DBE2 fnclex
  loc_004B81F8: 898508FFFFFF          mov var_F8, eax
  loc_004B81FE: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B8205: 7D20                  jge 004B8227h
  loc_004B8207: 6A50                  push 00000050h
  loc_004B8209: 68CC9C4100            push 00419CCCh
  loc_004B820E: 8B55DC                mov edx, var_24
  loc_004B8211: 52                    push edx
  loc_004B8212: 8B8508FFFFFF          mov eax, var_F8
  loc_004B8218: 50                    push eax
  loc_004B8219: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B821F: 8985C8FEFFFF          mov var_138, eax
  loc_004B8225: EB0A                  jmp 004B8231h
  loc_004B8227: C785C8FEFFFF00000000  mov var_138, 00000000h
  loc_004B8231: 0FBF8D20FFFFFF        movsx ecx, var_E0
  loc_004B8238: F7D9                  neg ecx
  loc_004B823A: 1BC9                  sbb ecx, ecx
  loc_004B823C: 41                    inc ecx
  loc_004B823D: 0FBF951CFFFFFF        movsx edx, var_E4
  loc_004B8244: F7DA                  neg edx
  loc_004B8246: 1BD2                  sbb edx, edx
  loc_004B8248: 42                    inc edx
  loc_004B8249: 0BCA                  or ecx, edx
  loc_004B824B: 85C9                  test ecx, ecx
  loc_004B824D: 7454                  jz 004B82A3h
  loc_004B824F: C745FC28000000        mov var_4, 00000028h
  loc_004B8256: 8B45DC                mov eax, var_24
  loc_004B8259: 8B08                  mov ecx, [eax]
  loc_004B825B: 8B55DC                mov edx, var_24
  loc_004B825E: 52                    push edx
  loc_004B825F: FF9198000000          call [ecx+00000098h]
loc_004B8265:   DBE2 fnclex
  loc_004B8267: 89850CFFFFFF          mov var_F4, eax
  loc_004B826D: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B8274: 7D23                  jge 004B8299h
  loc_004B8276: 6898000000            push 00000098h
  loc_004B827B: 68CC9C4100            push 00419CCCh
  loc_004B8280: 8B45DC                mov eax, var_24
  loc_004B8283: 50                    push eax
  loc_004B8284: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B828A: 51                    push ecx
  loc_004B828B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B8291: 8985C4FEFFFF          mov var_13C, eax
  loc_004B8297: EB0A                  jmp 004B82A3h
  loc_004B8299: C785C4FEFFFF00000000  mov var_13C, 00000000h
  loc_004B82A3: C745FC2B000000        mov var_4, 0000002Bh
  loc_004B82AA: 8D9520FFFFFF          lea edx, var_E0
  loc_004B82B0: 52                    push edx
  loc_004B82B1: 8B45DC                mov eax, var_24
  loc_004B82B4: 8B08                  mov ecx, [eax]
  loc_004B82B6: 8B55DC                mov edx, var_24
  loc_004B82B9: 52                    push edx
  loc_004B82BA: FF5134                call [ecx+00000034h]
loc_004B82BD:   DBE2 fnclex
  loc_004B82BF: 89850CFFFFFF          mov var_F4, eax
  loc_004B82C5: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B82CC: 7D20                  jge 004B82EEh
  loc_004B82CE: 6A34                  push 00000034h
  loc_004B82D0: 68CC9C4100            push 00419CCCh
  loc_004B82D5: 8B45DC                mov eax, var_24
  loc_004B82D8: 50                    push eax
  loc_004B82D9: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B82DF: 51                    push ecx
  loc_004B82E0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B82E6: 8985C0FEFFFF          mov var_140, eax
  loc_004B82EC: EB0A                  jmp 004B82F8h
  loc_004B82EE: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_004B82F8: 8D951CFFFFFF          lea edx, var_E4
  loc_004B82FE: 52                    push edx
  loc_004B82FF: 8B45DC                mov eax, var_24
  loc_004B8302: 8B08                  mov ecx, [eax]
  loc_004B8304: 8B55DC                mov edx, var_24
  loc_004B8307: 52                    push edx
  loc_004B8308: FF5150                call [ecx+00000050h]
loc_004B830B:   DBE2 fnclex
  loc_004B830D: 898508FFFFFF          mov var_F8, eax
  loc_004B8313: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B831A: 7D20                  jge 004B833Ch
  loc_004B831C: 6A50                  push 00000050h
  loc_004B831E: 68CC9C4100            push 00419CCCh
  loc_004B8323: 8B45DC                mov eax, var_24
  loc_004B8326: 50                    push eax
  loc_004B8327: 8B8D08FFFFFF          mov ecx, var_F8
  loc_004B832D: 51                    push ecx
  loc_004B832E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B8334: 8985BCFEFFFF          mov var_144, eax
  loc_004B833A: EB0A                  jmp 004B8346h
  loc_004B833C: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_004B8346: 0FBF9520FFFFFF        movsx edx, var_E0
  loc_004B834D: F7DA                  neg edx
  loc_004B834F: 1BD2                  sbb edx, edx
  loc_004B8351: 42                    inc edx
  loc_004B8352: 0FBF851CFFFFFF        movsx eax, var_E4
  loc_004B8359: F7D8                  neg eax
  loc_004B835B: 1BC0                  sbb eax, eax
  loc_004B835D: 40                    inc eax
  loc_004B835E: 0BD0                  or edx, eax
  loc_004B8360: 85D2                  test edx, edx
  loc_004B8362: 0F84CE010000          jz 004B8536h
  loc_004B8368: C745FC2D000000        mov var_4, 0000002Dh
  loc_004B836F: 8B4DDC                mov ecx, var_24
  loc_004B8372: 8B11                  mov edx, [ecx]
  loc_004B8374: 8B45DC                mov eax, var_24
  loc_004B8377: 50                    push eax
  loc_004B8378: FF9298000000          call [edx+00000098h]
loc_004B837E:   DBE2 fnclex
  loc_004B8380: 89850CFFFFFF          mov var_F4, eax
  loc_004B8386: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B838D: 7D23                  jge 004B83B2h
  loc_004B838F: 6898000000            push 00000098h
  loc_004B8394: 68CC9C4100            push 00419CCCh
  loc_004B8399: 8B4DDC                mov ecx, var_24
  loc_004B839C: 51                    push ecx
  loc_004B839D: 8B950CFFFFFF          mov edx, var_F4
  loc_004B83A3: 52                    push edx
  loc_004B83A4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B83AA: 8985B8FEFFFF          mov var_148, eax
  loc_004B83B0: EB0A                  jmp 004B83BCh
  loc_004B83B2: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_004B83BC: C745FC2F000000        mov var_4, 0000002Fh
  loc_004B83C3: 8D45BC                lea eax, var_44
  loc_004B83C6: 50                    push eax
  loc_004B83C7: 8B4DDC                mov ecx, var_24
  loc_004B83CA: 8B11                  mov edx, [ecx]
  loc_004B83CC: 8B45DC                mov eax, var_24
  loc_004B83CF: 50                    push eax
  loc_004B83D0: FF5254                call [edx+00000054h]
loc_004B83D3:   DBE2 fnclex
  loc_004B83D5: 89850CFFFFFF          mov var_F4, eax
  loc_004B83DB: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B83E2: 7D20                  jge 004B8404h
  loc_004B83E4: 6A54                  push 00000054h
  loc_004B83E6: 68CC9C4100            push 00419CCCh
  loc_004B83EB: 8B4DDC                mov ecx, var_24
  loc_004B83EE: 51                    push ecx
  loc_004B83EF: 8B950CFFFFFF          mov edx, var_F4
  loc_004B83F5: 52                    push edx
  loc_004B83F6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B83FC: 8985B4FEFFFF          mov var_14C, eax
  loc_004B8402: EB0A                  jmp 004B840Eh
  loc_004B8404: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_004B840E: 8B45BC                mov eax, var_44
  loc_004B8411: 898508FFFFFF          mov var_F8, eax
  loc_004B8417: C7855CFFFFFF04CA4100  mov var_A4, 0041CA04h ; "Dt"
  loc_004B8421: C78554FFFFFF08000000  mov var_AC, 00000008h
  loc_004B842B: 8D4DB8                lea ecx, var_48
  loc_004B842E: 51                    push ecx
  loc_004B842F: B810000000            mov eax, 00000010h
  loc_004B8434: E85742F5FF            call 0040C690h ; __vbaChkstk
  loc_004B8439: 8BD4                  mov edx, esp
  loc_004B843B: 8B8554FFFFFF          mov eax, var_AC
  loc_004B8441: 8902                  mov [edx], eax
  loc_004B8443: 8B8D58FFFFFF          mov ecx, var_A8
  loc_004B8449: 894A04                mov [edx+00000004h], ecx
  loc_004B844C: 8B855CFFFFFF          mov eax, var_A4
  loc_004B8452: 894208                mov [edx+00000008h], eax
  loc_004B8455: 8B8D60FFFFFF          mov ecx, var_A0
  loc_004B845B: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B845E: 8B9508FFFFFF          mov edx, var_F8
  loc_004B8464: 8B02                  mov eax, [edx]
  loc_004B8466: 8B8D08FFFFFF          mov ecx, var_F8
  loc_004B846C: 51                    push ecx
  loc_004B846D: FF5028                call [eax+00000028h]
loc_004B8470:   DBE2 fnclex
  loc_004B8472: 898504FFFFFF          mov var_FC, eax
  loc_004B8478: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_004B847F: 7D23                  jge 004B84A4h
  loc_004B8481: 6A28                  push 00000028h
  loc_004B8483: 689C9D4100            push 00419D9Ch
  loc_004B8488: 8B9508FFFFFF          mov edx, var_F8
  loc_004B848E: 52                    push edx
  loc_004B848F: 8B8504FFFFFF          mov eax, var_FC
  loc_004B8495: 50                    push eax
  loc_004B8496: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B849C: 8985B0FEFFFF          mov var_150, eax
  loc_004B84A2: EB0A                  jmp 004B84AEh
  loc_004B84A4: C785B0FEFFFF00000000  mov var_150, 00000000h
  loc_004B84AE: 8B4DB8                mov ecx, var_48
  loc_004B84B1: 898D00FFFFFF          mov var_100, ecx
  loc_004B84B7: 8D55A8                lea edx, var_58
  loc_004B84BA: 52                    push edx
  loc_004B84BB: 8B8500FFFFFF          mov eax, var_100
  loc_004B84C1: 8B08                  mov ecx, [eax]
  loc_004B84C3: 8B9500FFFFFF          mov edx, var_100
  loc_004B84C9: 52                    push edx
  loc_004B84CA: FF5134                call [ecx+00000034h]
loc_004B84CD:   DBE2 fnclex
  loc_004B84CF: 8985FCFEFFFF          mov var_104, eax
  loc_004B84D5: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B84DC: 7D23                  jge 004B8501h
  loc_004B84DE: 6A34                  push 00000034h
  loc_004B84E0: 68DC9C4100            push 00419CDCh
  loc_004B84E5: 8B8500FFFFFF          mov eax, var_100
  loc_004B84EB: 50                    push eax
  loc_004B84EC: 8B8DFCFEFFFF          mov ecx, var_104
  loc_004B84F2: 51                    push ecx
  loc_004B84F3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B84F9: 8985ACFEFFFF          mov var_154, eax
  loc_004B84FF: EB0A                  jmp 004B850Bh
  loc_004B8501: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_004B850B: 8D55A8                lea edx, var_58
  loc_004B850E: 52                    push edx
  loc_004B850F: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_004B8515: DD5DCC                fstp real8 ptr var_34
  loc_004B8518: 8D45B8                lea eax, var_48
  loc_004B851B: 50                    push eax
  loc_004B851C: 8D4DBC                lea ecx, var_44
  loc_004B851F: 51                    push ecx
  loc_004B8520: 6A02                  push 00000002h
  loc_004B8522: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B8528: 83C40C                add esp, 0000000Ch
  loc_004B852B: 8D4DA8                lea ecx, var_58
  loc_004B852E: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B8534: EB18                  jmp 004B854Eh
  loc_004B8536: C745FC33000000        mov var_4, 00000033h
  loc_004B853D: 8B1584C24D00          mov edx, [004DC284h]
  loc_004B8543: 8955CC                mov var_34, edx
  loc_004B8546: A188C24D00            mov eax, [004DC288h]
  loc_004B854B: 8945D0                mov var_30, eax
  loc_004B854E: C745FC39000000        mov var_4, 00000039h
  loc_004B8555: 8B4D08                mov ecx, arg_8
  loc_004B8558: 0FBF5134              movsx edx, [ecx+00000034h]
  loc_004B855C: 85D2                  test edx, edx
  loc_004B855E: 7410                  jz 004B8570h
  loc_004B8560: DD45CC                fld real8 ptr var_34
  loc_004B8563: DC1D84C24D00          fcomp real8 ptr [004DC284h]
  loc_004B8569: DFE0                  fnstsw ax
  loc_004B856B: F6C401                test ah, 01h
  loc_004B856E: 7535                  jnz 004B85A5h
  loc_004B8570: 8B4508                mov eax, arg_8
  loc_004B8573: 0FBF4836              movsx ecx, [eax+00000036h]
  loc_004B8577: 85C9                  test ecx, ecx
  loc_004B8579: 0F84D4030000          jz 004B8953h
  loc_004B857F: 8B5508                mov edx, arg_8
  loc_004B8582: 0FBF4238              movsx eax, [edx+00000038h]
  loc_004B8586: 85C0                  test eax, eax
  loc_004B8588: 0F84C5030000          jz 004B8953h
  loc_004B858E: 8B4D08                mov ecx, arg_8
  loc_004B8591: DD4144                fld real8 ptr [ecx+00000044h]
  loc_004B8594: DC1D84C24D00          fcomp real8 ptr [004DC284h]
  loc_004B859A: DFE0                  fnstsw ax
  loc_004B859C: F6C401                test ah, 01h
  loc_004B859F: 0F84AE030000          jz 004B8953h
  loc_004B85A5: C745FC3B000000        mov var_4, 0000003Bh
  loc_004B85AC: 8B5508                mov edx, arg_8
  loc_004B85AF: 0FBF4234              movsx eax, [edx+00000034h]
  loc_004B85B3: 85C0                  test eax, eax
  loc_004B85B5: 752C                  jnz 004B85E3h
  loc_004B85B7: C745FC3C000000        mov var_4, 0000003Ch
  loc_004B85BE: B902000000            mov ecx, 00000002h
  loc_004B85C3: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_004B85C9: 66898520FFFFFF        mov var_E0, ax
  loc_004B85D0: 8D8D20FFFFFF          lea ecx, var_E0
  loc_004B85D6: 51                    push ecx
  loc_004B85D7: 8B5508                mov edx, arg_8
  loc_004B85DA: 83C244                add edx, 00000044h
  loc_004B85DD: 52                    push edx
  loc_004B85DE: E84DACFEFF            call 004A3230h
  loc_004B85E3: C745FC3F000000        mov var_4, 0000003Fh
  loc_004B85EA: 8B4508                mov eax, arg_8
  loc_004B85ED: 8B08                  mov ecx, [eax]
  loc_004B85EF: 8B5508                mov edx, arg_8
  loc_004B85F2: 52                    push edx
  loc_004B85F3: FF91C8070000          call [ecx+000007C8h]
  loc_004B85F9: C745FC41000000        mov var_4, 00000041h
  loc_004B8600: 8B4508                mov eax, arg_8
  loc_004B8603: 83C044                add eax, 00000044h
  loc_004B8606: 89854CFFFFFF          mov var_B4, eax
  loc_004B860C: C78544FFFFFF07400000  mov var_BC, 00004007h
  loc_004B8616: C7855CFFFFFF84C24D00  mov var_A4, 004DC284h
  loc_004B8620: C78554FFFFFF07400000  mov var_AC, 00004007h
  loc_004B862A: 6A01                  push 00000001h
  loc_004B862C: 6A01                  push 00000001h
  loc_004B862E: 8D8D44FFFFFF          lea ecx, var_BC
  loc_004B8634: 51                    push ecx
  loc_004B8635: 8D9554FFFFFF          lea edx, var_AC
  loc_004B863B: 52                    push edx
  loc_004B863C: 68BCD24100            push 0041D2BCh ; "n"
  loc_004B8641: 8D45A8                lea eax, var_58
  loc_004B8644: 50                    push eax
  loc_004B8645: FF15A4104000          call [004010A4h] ; rtcDateDiff
  loc_004B864B: C7853CFFFFFF1E000000  mov var_C4, 0000001Eh
  loc_004B8655: C78534FFFFFF02800000  mov var_CC, 00008002h
  loc_004B865F: 8D4DA8                lea ecx, var_58
  loc_004B8662: 51                    push ecx
  loc_004B8663: 8D9534FFFFFF          lea edx, var_CC
  loc_004B8669: 52                    push edx
  loc_004B866A: FF1504104000          call [00401004h] ; __vbaVarTstGt
  loc_004B8670: 6689850CFFFFFF        mov var_F4, ax
  loc_004B8677: 8D4DA8                lea ecx, var_58
  loc_004B867A: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B8680: 0FBF850CFFFFFF        movsx eax, var_F4
  loc_004B8687: 85C0                  test eax, eax
  loc_004B8689: 0F8486020000          jz 004B8915h
  loc_004B868F: C745FC43000000        mov var_4, 00000043h
  loc_004B8696: 8B4D08                mov ecx, arg_8
  loc_004B8699: 8B11                  mov edx, [ecx]
  loc_004B869B: 8B4508                mov eax, arg_8
  loc_004B869E: 50                    push eax
  loc_004B869F: FF9230070000          call [edx+00000730h]
  loc_004B86A5: 89850CFFFFFF          mov var_F4, eax
  loc_004B86AB: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B86B2: 7D23                  jge 004B86D7h
  loc_004B86B4: 6830070000            push 00000730h
  loc_004B86B9: 680C974100            push 0041970Ch ; "絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_004B86BE: 8B4D08                mov ecx, arg_8
  loc_004B86C1: 51                    push ecx
  loc_004B86C2: 8B950CFFFFFF          mov edx, var_F4
  loc_004B86C8: 52                    push edx
  loc_004B86C9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B86CF: 8985A8FEFFFF          mov var_158, eax
  loc_004B86D5: EB0A                  jmp 004B86E1h
  loc_004B86D7: C785A8FEFFFF00000000  mov var_158, 00000000h
  loc_004B86E1: C745FC45000000        mov var_4, 00000045h
  loc_004B86E8: E8F396FEFF            call 004A1DE0h
  loc_004B86ED: DD9D10FFFFFF          fstp real8 ptr var_F0
  loc_004B86F3: 8B4508                mov eax, arg_8
  loc_004B86F6: 83C044                add eax, 00000044h
  loc_004B86F9: 89854CFFFFFF          mov var_B4, eax
  loc_004B86FF: C78544FFFFFF07400000  mov var_BC, 00004007h
  loc_004B8709: 8B8D10FFFFFF          mov ecx, var_F0
  loc_004B870F: 894DB0                mov var_50, ecx
  loc_004B8712: 8B9514FFFFFF          mov edx, var_EC
  loc_004B8718: 8955B4                mov var_4C, edx
  loc_004B871B: C745A807000000        mov var_58, 00000007h
  loc_004B8722: 6A01                  push 00000001h
  loc_004B8724: 6A01                  push 00000001h
  loc_004B8726: 8D8544FFFFFF          lea eax, var_BC
  loc_004B872C: 50                    push eax
  loc_004B872D: 8D4DA8                lea ecx, var_58
  loc_004B8730: 51                    push ecx
  loc_004B8731: 68BCD24100            push 0041D2BCh ; "n"
  loc_004B8736: 8D5598                lea edx, var_68
  loc_004B8739: 52                    push edx
  loc_004B873A: FF15A4104000          call [004010A4h] ; rtcDateDiff
  loc_004B8740: C7853CFFFFFF14000000  mov var_C4, 00000014h
  loc_004B874A: C78534FFFFFF02800000  mov var_CC, 00008002h
  loc_004B8754: 8D4598                lea eax, var_68
  loc_004B8757: 50                    push eax
  loc_004B8758: 8D8D34FFFFFF          lea ecx, var_CC
  loc_004B875E: 51                    push ecx
  loc_004B875F: FF1504104000          call [00401004h] ; __vbaVarTstGt
  loc_004B8765: 6689850CFFFFFF        mov var_F4, ax
  loc_004B876C: 8D5598                lea edx, var_68
  loc_004B876F: 52                    push edx
  loc_004B8770: 8D45A8                lea eax, var_58
  loc_004B8773: 50                    push eax
  loc_004B8774: 6A02                  push 00000002h
  loc_004B8776: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B877C: 83C40C                add esp, 0000000Ch
  loc_004B877F: 0FBF8D0CFFFFFF        movsx ecx, var_F4
  loc_004B8786: 85C9                  test ecx, ecx
  loc_004B8788: 0F8475010000          jz 004B8903h
  loc_004B878E: C745FC47000000        mov var_4, 00000047h
  loc_004B8795: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_004B879C: 751C                  jnz 004B87BAh
  loc_004B879E: 68A8C04D00            push 004DC0A8h
  loc_004B87A3: 6854964100            push 00419654h
  loc_004B87A8: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B87AE: C785A4FEFFFFA8C04D00  mov var_15C, 004DC0A8h
  loc_004B87B8: EB0A                  jmp 004B87C4h
  loc_004B87BA: C785A4FEFFFFA8C04D00  mov var_15C, 004DC0A8h
  loc_004B87C4: 8B95A4FEFFFF          mov edx, var_15C
  loc_004B87CA: 8B02                  mov eax, [edx]
  loc_004B87CC: 89850CFFFFFF          mov var_F4, eax
  loc_004B87D2: C745B004000280        mov var_50, 80020004h
  loc_004B87D9: C745A80A000000        mov var_58, 0000000Ah
  loc_004B87E0: 8D4DA8                lea ecx, var_58
  loc_004B87E3: FF1510134000          call [00401310h] ; __vbaFreeVarg
  loc_004B87E9: 6A00                  push 00000000h
  loc_004B87EB: 6A00                  push 00000000h
  loc_004B87ED: 6A01                  push 00000001h
  loc_004B87EF: 6A00                  push 00000000h
  loc_004B87F1: 8D8D64FFFFFF          lea ecx, var_9C
  loc_004B87F7: 51                    push ecx
  loc_004B87F8: 6A10                  push 00000010h
  loc_004B87FA: 6880080000            push 00000880h
  loc_004B87FF: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_004B8805: 83C41C                add esp, 0000001Ch
  loc_004B8808: 8B5508                mov edx, arg_8
  loc_004B880B: 83C244                add edx, 00000044h
  loc_004B880E: 89955CFFFFFF          mov var_A4, edx
  loc_004B8814: C78554FFFFFF07400000  mov var_AC, 00004007h
  loc_004B881E: 8D9554FFFFFF          lea edx, var_AC
  loc_004B8824: 8B8564FFFFFF          mov eax, var_9C
  loc_004B882A: 33C9                  xor ecx, ecx
  loc_004B882C: 2B4814                sub ecx, [eax+00000014h]
  loc_004B882F: C1E104                shl ecx, 04h
  loc_004B8832: 8B8564FFFFFF          mov eax, var_9C
  loc_004B8838: 8B400C                mov eax, [eax+0000000Ch]
  loc_004B883B: 03C8                  add ecx, eax
  loc_004B883D: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_004B8843: 8D8D64FFFFFF          lea ecx, var_9C
  loc_004B8849: 51                    push ecx
  loc_004B884A: E84161FFFF            call 004AE990h
  loc_004B884F: 8BD0                  mov edx, eax
  loc_004B8851: 8D4DC4                lea ecx, var_3C
  loc_004B8854: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B885A: 8D9564FFFFFF          lea edx, var_9C
  loc_004B8860: 52                    push edx
  loc_004B8861: 6A00                  push 00000000h
  loc_004B8863: FF1554114000          call [00401154h] ; __vbaErase
  loc_004B8869: 8D45BC                lea eax, var_44
  loc_004B886C: 50                    push eax
  loc_004B886D: 6AFF                  push FFFFFFFFh
  loc_004B886F: 8D4DA8                lea ecx, var_58
  loc_004B8872: 51                    push ecx
  loc_004B8873: 68F80B4200            push 00420BF8h ; "UPDATE Rodada_Config SET Dt_ProxTurno = "
  loc_004B8878: 8B55C4                mov edx, var_3C
  loc_004B887B: 52                    push edx
  loc_004B887C: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B8882: 8BD0                  mov edx, eax
  loc_004B8884: 8D4DC0                lea ecx, var_40
  loc_004B8887: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B888D: 50                    push eax
  loc_004B888E: 8B850CFFFFFF          mov eax, var_F4
  loc_004B8894: 8B08                  mov ecx, [eax]
  loc_004B8896: 8B950CFFFFFF          mov edx, var_F4
  loc_004B889C: 52                    push edx
  loc_004B889D: FF5140                call [ecx+00000040h]
loc_004B88A0:   DBE2 fnclex
  loc_004B88A2: 898508FFFFFF          mov var_F8, eax
  loc_004B88A8: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B88AF: 7D23                  jge 004B88D4h
  loc_004B88B1: 6A40                  push 00000040h
  loc_004B88B3: 68448F4100            push 00418F44h
  loc_004B88B8: 8B850CFFFFFF          mov eax, var_F4
  loc_004B88BE: 50                    push eax
  loc_004B88BF: 8B8D08FFFFFF          mov ecx, var_F8
  loc_004B88C5: 51                    push ecx
  loc_004B88C6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B88CC: 8985A0FEFFFF          mov var_160, eax
  loc_004B88D2: EB0A                  jmp 004B88DEh
  loc_004B88D4: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_004B88DE: 8D55C0                lea edx, var_40
  loc_004B88E1: 52                    push edx
  loc_004B88E2: 8D45C4                lea eax, var_3C
  loc_004B88E5: 50                    push eax
  loc_004B88E6: 6A02                  push 00000002h
  loc_004B88E8: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B88EE: 83C40C                add esp, 0000000Ch
  loc_004B88F1: 8D4DBC                lea ecx, var_44
  loc_004B88F4: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B88FA: 8D4DA8                lea ecx, var_58
  loc_004B88FD: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B8903: C745FC4B000000        mov var_4, 0000004Bh
  loc_004B890A: 8B4D08                mov ecx, arg_8
  loc_004B890D: 66C74134FFFF          mov [ecx+00000034h], FFFFFFh
  loc_004B8913: EB3E                  jmp 004B8953h
  loc_004B8915: C745FC4D000000        mov var_4, 0000004Dh
  loc_004B891C: 8B5508                mov edx, arg_8
  loc_004B891F: 0FBF4234              movsx eax, [edx+00000034h]
  loc_004B8923: 85C0                  test eax, eax
  loc_004B8925: 752C                  jnz 004B8953h
  loc_004B8927: C745FC4F000000        mov var_4, 0000004Fh
  loc_004B892E: B905000000            mov ecx, 00000005h
  loc_004B8933: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_004B8939: 66898520FFFFFF        mov var_E0, ax
  loc_004B8940: 8D8D20FFFFFF          lea ecx, var_E0
  loc_004B8946: 51                    push ecx
  loc_004B8947: 8B5508                mov edx, arg_8
  loc_004B894A: 83C244                add edx, 00000044h
  loc_004B894D: 52                    push edx
  loc_004B894E: E8DDA8FEFF            call 004A3230h
  loc_004B8953: C745FC55000000        mov var_4, 00000055h
  loc_004B895A: 8B4508                mov eax, arg_8
  loc_004B895D: 8B08                  mov ecx, [eax]
  loc_004B895F: 8B5508                mov edx, arg_8
  loc_004B8962: 52                    push edx
  loc_004B8963: FF91FC020000          call [ecx+000002FCh]
  loc_004B8969: 50                    push eax
  loc_004B896A: 8D45BC                lea eax, var_44
  loc_004B896D: 50                    push eax
  loc_004B896E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B8974: 89850CFFFFFF          mov var_F4, eax
  loc_004B897A: 6AFF                  push FFFFFFFFh
  loc_004B897C: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B8982: 8B11                  mov edx, [ecx]
  loc_004B8984: 8B850CFFFFFF          mov eax, var_F4
  loc_004B898A: 50                    push eax
  loc_004B898B: FF525C                call [edx+0000005Ch]
loc_004B898E:   DBE2 fnclex
  loc_004B8990: 898508FFFFFF          mov var_F8, eax
  loc_004B8996: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B899D: 7D23                  jge 004B89C2h
  loc_004B899F: 6A5C                  push 0000005Ch
  loc_004B89A1: 680C054200            push 0042050Ch
  loc_004B89A6: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B89AC: 51                    push ecx
  loc_004B89AD: 8B9508FFFFFF          mov edx, var_F8
  loc_004B89B3: 52                    push edx
  loc_004B89B4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B89BA: 89859CFEFFFF          mov var_164, eax
  loc_004B89C0: EB0A                  jmp 004B89CCh
  loc_004B89C2: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_004B89CC: 8D4DBC                lea ecx, var_44
  loc_004B89CF: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B89D5: E906020000            jmp 004B8BE0h
  loc_004B89DA: C745FC58000000        mov var_4, 00000058h
  loc_004B89E1: BA000A4200            mov edx, 00420A00h ; "tmrHora_Timer"
  loc_004B89E6: 8D4DC0                lea ecx, var_40
  loc_004B89E9: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B89EF: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004B89F4: 8D4DC4                lea ecx, var_3C
  loc_004B89F7: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B89FD: 8D45C0                lea eax, var_40
  loc_004B8A00: 50                    push eax
  loc_004B8A01: 8D4DC4                lea ecx, var_3C
  loc_004B8A04: 51                    push ecx
  loc_004B8A05: E8C6FF0100            call 004D89D0h
  loc_004B8A0A: 8985F8FEFFFF          mov var_108, eax
  loc_004B8A10: 8D55C0                lea edx, var_40
  loc_004B8A13: 52                    push edx
  loc_004B8A14: 8D45C4                lea eax, var_3C
  loc_004B8A17: 50                    push eax
  loc_004B8A18: 6A02                  push 00000002h
  loc_004B8A1A: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B8A20: 83C40C                add esp, 0000000Ch
  loc_004B8A23: 8B8DF8FEFFFF          mov ecx, var_108
  loc_004B8A29: 898D98FEFFFF          mov var_168, ecx
  loc_004B8A2F: 83BD98FEFFFF03        cmp var_168, 00000003h
  loc_004B8A36: 7424                  jz 004B8A5Ch
  loc_004B8A38: 83BD98FEFFFF04        cmp var_168, 00000004h
  loc_004B8A3F: 0F847B010000          jz 004B8BC0h
  loc_004B8A45: 83BD98FEFFFF05        cmp var_168, 00000005h
  loc_004B8A4C: 0F847F010000          jz 004B8BD1h
  loc_004B8A52: E989010000            jmp 004B8BE0h
  loc_004B8A57: E984010000            jmp 004B8BE0h
  loc_004B8A5C: C745FC5A000000        mov var_4, 0000005Ah
  loc_004B8A63: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B8A69: 50                    push eax
  loc_004B8A6A: 8D55B8                lea edx, var_48
  loc_004B8A6D: 52                    push edx
  loc_004B8A6E: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B8A74: 898504FFFFFF          mov var_FC, eax
  loc_004B8A7A: C7458004000280        mov var_80, 80020004h
  loc_004B8A81: C78578FFFFFF0A000000  mov var_88, 0000000Ah
  loc_004B8A8B: C7459004000280        mov var_70, 80020004h
  loc_004B8A92: C745880A000000        mov var_78, 0000000Ah
  loc_004B8A99: C745A004000280        mov var_60, 80020004h
  loc_004B8AA0: C745980A000000        mov var_68, 0000000Ah
  loc_004B8AA7: C745B004000280        mov var_50, 80020004h
  loc_004B8AAE: C745A80A000000        mov var_58, 0000000Ah
  loc_004B8AB5: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B8ABB: 50                    push eax
  loc_004B8ABC: 8D45BC                lea eax, var_44
  loc_004B8ABF: 50                    push eax
  loc_004B8AC0: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B8AC6: 89850CFFFFFF          mov var_F4, eax
  loc_004B8ACC: 8D8D18FFFFFF          lea ecx, var_E8
  loc_004B8AD2: 51                    push ecx
  loc_004B8AD3: 8B950CFFFFFF          mov edx, var_F4
  loc_004B8AD9: 8B02                  mov eax, [edx]
  loc_004B8ADB: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004B8AE1: 51                    push ecx
  loc_004B8AE2: FF501C                call [eax+0000001Ch]
loc_004B8AE5:   DBE2 fnclex
  loc_004B8AE7: 898508FFFFFF          mov var_F8, eax
  loc_004B8AED: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B8AF4: 7D23                  jge 004B8B19h
  loc_004B8AF6: 6A1C                  push 0000001Ch
  loc_004B8AF8: 68D4884100            push 004188D4h
  loc_004B8AFD: 8B950CFFFFFF          mov edx, var_F4
  loc_004B8B03: 52                    push edx
  loc_004B8B04: 8B8508FFFFFF          mov eax, var_F8
  loc_004B8B0A: 50                    push eax
  loc_004B8B0B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B8B11: 898594FEFFFF          mov var_16C, eax
  loc_004B8B17: EB0A                  jmp 004B8B23h
  loc_004B8B19: C78594FEFFFF00000000  mov var_16C, 00000000h
  loc_004B8B23: 8D8D78FFFFFF          lea ecx, var_88
  loc_004B8B29: 51                    push ecx
  loc_004B8B2A: 8D5588                lea edx, var_78
  loc_004B8B2D: 52                    push edx
  loc_004B8B2E: 8D4598                lea eax, var_68
  loc_004B8B31: 50                    push eax
  loc_004B8B32: 8D4DA8                lea ecx, var_58
  loc_004B8B35: 51                    push ecx
  loc_004B8B36: 8B9518FFFFFF          mov edx, var_E8
  loc_004B8B3C: 52                    push edx
  loc_004B8B3D: 8B8504FFFFFF          mov eax, var_FC
  loc_004B8B43: 8B08                  mov ecx, [eax]
  loc_004B8B45: 8B9504FFFFFF          mov edx, var_FC
  loc_004B8B4B: 52                    push edx
  loc_004B8B4C: FF5144                call [ecx+00000044h]
loc_004B8B4F:   DBE2 fnclex
  loc_004B8B51: 898500FFFFFF          mov var_100, eax
  loc_004B8B57: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_004B8B5E: 7D23                  jge 004B8B83h
  loc_004B8B60: 6A44                  push 00000044h
  loc_004B8B62: 68D4884100            push 004188D4h
  loc_004B8B67: 8B8504FFFFFF          mov eax, var_FC
  loc_004B8B6D: 50                    push eax
  loc_004B8B6E: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B8B74: 51                    push ecx
  loc_004B8B75: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B8B7B: 898590FEFFFF          mov var_170, eax
  loc_004B8B81: EB0A                  jmp 004B8B8Dh
  loc_004B8B83: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_004B8B8D: 8D55B8                lea edx, var_48
  loc_004B8B90: 52                    push edx
  loc_004B8B91: 8D45BC                lea eax, var_44
  loc_004B8B94: 50                    push eax
  loc_004B8B95: 6A02                  push 00000002h
  loc_004B8B97: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B8B9D: 83C40C                add esp, 0000000Ch
  loc_004B8BA0: 8D8D78FFFFFF          lea ecx, var_88
  loc_004B8BA6: 51                    push ecx
  loc_004B8BA7: 8D5588                lea edx, var_78
  loc_004B8BAA: 52                    push edx
  loc_004B8BAB: 8D4598                lea eax, var_68
  loc_004B8BAE: 50                    push eax
  loc_004B8BAF: 8D4DA8                lea ecx, var_58
  loc_004B8BB2: 51                    push ecx
  loc_004B8BB3: 6A04                  push 00000004h
  loc_004B8BB5: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B8BBB: 83C414                add esp, 00000014h
  loc_004B8BBE: EB20                  jmp 004B8BE0h
  loc_004B8BC0: C745FC5C000000        mov var_4, 0000005Ch
  loc_004B8BC7: 6AFE                  push FFFFFFFEh
  loc_004B8BC9: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B8BCF: EB0F                  jmp 004B8BE0h
  loc_004B8BD1: C745FC5E000000        mov var_4, 0000005Eh
  loc_004B8BD8: 6AFF                  push FFFFFFFFh
  loc_004B8BDA: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B8BE0: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B8BE6: 9B                    fwait
  loc_004B8BE7: 685C8C4B00            push 004B8C5Ch ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_004B8BEC: EB5B                  jmp 004B8C49h
  loc_004B8BEE: 8D55C0                lea edx, var_40
  loc_004B8BF1: 52                    push edx
  loc_004B8BF2: 8D45C4                lea eax, var_3C
  loc_004B8BF5: 50                    push eax
  loc_004B8BF6: 6A02                  push 00000002h
  loc_004B8BF8: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B8BFE: 83C40C                add esp, 0000000Ch
  loc_004B8C01: 8D4DB8                lea ecx, var_48
  loc_004B8C04: 51                    push ecx
  loc_004B8C05: 8D55BC                lea edx, var_44
  loc_004B8C08: 52                    push edx
  loc_004B8C09: 6A02                  push 00000002h
  loc_004B8C0B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B8C11: 83C40C                add esp, 0000000Ch
  loc_004B8C14: 8D8568FFFFFF          lea eax, var_98
  loc_004B8C1A: 50                    push eax
  loc_004B8C1B: 8D8D78FFFFFF          lea ecx, var_88
  loc_004B8C21: 51                    push ecx
  loc_004B8C22: 8D5588                lea edx, var_78
  loc_004B8C25: 52                    push edx
  loc_004B8C26: 8D4598                lea eax, var_68
  loc_004B8C29: 50                    push eax
  loc_004B8C2A: 8D4DA8                lea ecx, var_58
  loc_004B8C2D: 51                    push ecx
  loc_004B8C2E: 6A05                  push 00000005h
  loc_004B8C30: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B8C36: 83C418                add esp, 00000018h
  loc_004B8C39: 8D9564FFFFFF          lea edx, var_9C
  loc_004B8C3F: 52                    push edx
  loc_004B8C40: 6A00                  push 00000000h
  loc_004B8C42: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_004B8C48:   C3 ret
  loc_004B8C49: 8D4DDC                lea ecx, var_24
  loc_004B8C4C: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B8C52: 8D4DC8                lea ecx, var_38
  loc_004B8C55: FF15A8134000          call [004013A8h] ; __vbaFreeStr
loc_004B8C5B:   C3 ret
  loc_004B8C5C: 8B4508                mov eax, arg_8
  loc_004B8C5F: 8B08                  mov ecx, [eax]
  loc_004B8C61: 8B5508                mov edx, arg_8
  loc_004B8C64: 52                    push edx
  loc_004B8C65: FF5108                call [ecx+00000008h]
  loc_004B8C68: 8B45F0                mov eax, var_10
  loc_004B8C6B: 8B4DE0                mov ecx, var_20
  loc_004B8C6E: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B8C75: 5F                    pop edi
  loc_004B8C76: 5E                    pop esi
  loc_004B8C77: 5B                    pop ebx
  loc_004B8C78: 8BE5                  mov esp, ebp
  loc_004B8C7A: 5D                    pop ebp
  loc_004B8C7B: C20400                retn 0004h
End Sub

Private Sub tmrRelogio_Timer() '4B7730
  loc_004B7730: 55                    push ebp
  loc_004B7731: 8BEC                  mov ebp, esp
  loc_004B7733: 83EC18                sub esp, 00000018h
  loc_004B7736: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B773B: 64A100000000          mov eax, fs:[00000000h]
  loc_004B7741: 50                    push eax
  loc_004B7742: 64892500000000        mov fs:[00000000h], esp
  loc_004B7749: B8D4000000            mov eax, 000000D4h
  loc_004B774E: E83D4FF5FF            call 0040C690h ; __vbaChkstk
  loc_004B7753: 53                    push ebx
  loc_004B7754: 56                    push esi
  loc_004B7755: 57                    push edi
  loc_004B7756: 8965E8                mov var_18, esp
  loc_004B7759: C745EC80844000        mov var_14, 00408480h
  loc_004B7760: 8B4508                mov eax, arg_8
  loc_004B7763: 83E001                and eax, 00000001h
  loc_004B7766: 8945F0                mov var_10, eax
  loc_004B7769: 8B4D08                mov ecx, arg_8
  loc_004B776C: 83E1FE                and ecx, FFFFFFFEh
  loc_004B776F: 894D08                mov arg_8, ecx
  loc_004B7772: C745F400000000        mov var_C, 00000000h
  loc_004B7779: 8B5508                mov edx, arg_8
  loc_004B777C: 8B02                  mov eax, [edx]
  loc_004B777E: 8B4D08                mov ecx, arg_8
  loc_004B7781: 51                    push ecx
  loc_004B7782: FF5004                call [eax+00000004h]
  loc_004B7785: C745FC01000000        mov var_4, 00000001h
  loc_004B778C: C745FC02000000        mov var_4, 00000002h
  loc_004B7793: 6A01                  push 00000001h
  loc_004B7795: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B779B: C745FC04000000        mov var_4, 00000004h
  loc_004B77A2: 8B5508                mov edx, arg_8
  loc_004B77A5: 8B02                  mov eax, [edx]
  loc_004B77A7: 8B4D08                mov ecx, arg_8
  loc_004B77AA: 51                    push ecx
  loc_004B77AB: FF9014030000          call [eax+00000314h]
  loc_004B77B1: 50                    push eax
  loc_004B77B2: 8D55D4                lea edx, var_2C
  loc_004B77B5: 52                    push edx
  loc_004B77B6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B77BC: 898548FFFFFF          mov var_B8, eax
  loc_004B77C2: 6A00                  push 00000000h
  loc_004B77C4: 8B8548FFFFFF          mov eax, var_B8
  loc_004B77CA: 8B08                  mov ecx, [eax]
  loc_004B77CC: 8B9548FFFFFF          mov edx, var_B8
  loc_004B77D2: 52                    push edx
  loc_004B77D3: FF515C                call [ecx+0000005Ch]
loc_004B77D6:   DBE2 fnclex
  loc_004B77D8: 898544FFFFFF          mov var_BC, eax
  loc_004B77DE: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B77E5: 7D23                  jge 004B780Ah
  loc_004B77E7: 6A5C                  push 0000005Ch
  loc_004B77E9: 680C054200            push 0042050Ch
  loc_004B77EE: 8B8548FFFFFF          mov eax, var_B8
  loc_004B77F4: 50                    push eax
  loc_004B77F5: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B77FB: 51                    push ecx
  loc_004B77FC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B7802: 898520FFFFFF          mov var_E0, eax
  loc_004B7808: EB0A                  jmp 004B7814h
  loc_004B780A: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_004B7814: 8D4DD4                lea ecx, var_2C
  loc_004B7817: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B781D: C745FC06000000        mov var_4, 00000006h
  loc_004B7824: C7458884C24D00        mov var_78, 004DC284h
  loc_004B782B: C7458007400000        mov var_80, 00004007h
  loc_004B7832: 8D5580                lea edx, var_80
  loc_004B7835: 52                    push edx
  loc_004B7836: 680000F03F            push 3FF00000h
  loc_004B783B: 6A00                  push 00000000h
  loc_004B783D: 683C894100            push 0041893Ch ; "s"
  loc_004B7842: 8D45C0                lea eax, var_40
  loc_004B7845: 50                    push eax
  loc_004B7846: FF15A0104000          call [004010A0h] ; rtcDateAdd
  loc_004B784C: 8D4DC0                lea ecx, var_40
  loc_004B784F: 51                    push ecx
  loc_004B7850: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_004B7856: DD1D84C24D00          fstp real8 ptr [004DC284h]
  loc_004B785C: 8D4DC0                lea ecx, var_40
  loc_004B785F: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B7865: C745FC08000000        mov var_4, 00000008h
  loc_004B786C: 8B5508                mov edx, arg_8
  loc_004B786F: 8B02                  mov eax, [edx]
  loc_004B7871: 8B4D08                mov ecx, arg_8
  loc_004B7874: 51                    push ecx
  loc_004B7875: FF9018030000          call [eax+00000318h]
  loc_004B787B: 50                    push eax
  loc_004B787C: 8D55D4                lea edx, var_2C
  loc_004B787F: 52                    push edx
  loc_004B7880: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B7886: 898548FFFFFF          mov var_B8, eax
  loc_004B788C: C78578FFFFFF58D34100  mov var_88, 0041D358h ; "HH:MM:SS"
  loc_004B7896: C78570FFFFFF08000000  mov var_90, 00000008h
  loc_004B78A0: 8D9570FFFFFF          lea edx, var_90
  loc_004B78A6: 8D4DC0                lea ecx, var_40
  loc_004B78A9: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004B78AF: C7458884C24D00        mov var_78, 004DC284h
  loc_004B78B6: C7458007400000        mov var_80, 00004007h
  loc_004B78BD: 6A01                  push 00000001h
  loc_004B78BF: 6A01                  push 00000001h
  loc_004B78C1: 8D45C0                lea eax, var_40
  loc_004B78C4: 50                    push eax
  loc_004B78C5: 8D4D80                lea ecx, var_80
  loc_004B78C8: 51                    push ecx
  loc_004B78C9: FF1574134000          call [00401374h] ; rtcBstrFromFormatVar
  loc_004B78CF: 8BD0                  mov edx, eax
  loc_004B78D1: 8D4DDC                lea ecx, var_24
  loc_004B78D4: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B78DA: 50                    push eax
  loc_004B78DB: 8B9548FFFFFF          mov edx, var_B8
  loc_004B78E1: 8B02                  mov eax, [edx]
  loc_004B78E3: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B78E9: 51                    push ecx
  loc_004B78EA: FF90A4000000          call [eax+000000A4h]
loc_004B78F0:   DBE2 fnclex
  loc_004B78F2: 898544FFFFFF          mov var_BC, eax
  loc_004B78F8: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B78FF: 7D26                  jge 004B7927h
  loc_004B7901: 68A4000000            push 000000A4h
  loc_004B7906: 68B0CD4100            push 0041CDB0h
  loc_004B790B: 8B9548FFFFFF          mov edx, var_B8
  loc_004B7911: 52                    push edx
  loc_004B7912: 8B8544FFFFFF          mov eax, var_BC
  loc_004B7918: 50                    push eax
  loc_004B7919: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B791F: 89851CFFFFFF          mov var_E4, eax
  loc_004B7925: EB0A                  jmp 004B7931h
  loc_004B7927: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_004B7931: 8D4DDC                lea ecx, var_24
  loc_004B7934: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B793A: 8D4DD4                lea ecx, var_2C
  loc_004B793D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B7943: 8D4DC0                lea ecx, var_40
  loc_004B7946: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B794C: C745FC0A000000        mov var_4, 0000000Ah
  loc_004B7953: 8B4D08                mov ecx, arg_8
  loc_004B7956: 8B11                  mov edx, [ecx]
  loc_004B7958: 8B4508                mov eax, arg_8
  loc_004B795B: 50                    push eax
  loc_004B795C: FF9214030000          call [edx+00000314h]
  loc_004B7962: 50                    push eax
  loc_004B7963: 8D4DD4                lea ecx, var_2C
  loc_004B7966: 51                    push ecx
  loc_004B7967: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B796D: 898548FFFFFF          mov var_B8, eax
  loc_004B7973: 6AFF                  push FFFFFFFFh
  loc_004B7975: 8B9548FFFFFF          mov edx, var_B8
  loc_004B797B: 8B02                  mov eax, [edx]
  loc_004B797D: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B7983: 51                    push ecx
  loc_004B7984: FF505C                call [eax+0000005Ch]
loc_004B7987:   DBE2 fnclex
  loc_004B7989: 898544FFFFFF          mov var_BC, eax
  loc_004B798F: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B7996: 7D23                  jge 004B79BBh
  loc_004B7998: 6A5C                  push 0000005Ch
  loc_004B799A: 680C054200            push 0042050Ch
  loc_004B799F: 8B9548FFFFFF          mov edx, var_B8
  loc_004B79A5: 52                    push edx
  loc_004B79A6: 8B8544FFFFFF          mov eax, var_BC
  loc_004B79AC: 50                    push eax
  loc_004B79AD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B79B3: 898518FFFFFF          mov var_E8, eax
  loc_004B79B9: EB0A                  jmp 004B79C5h
  loc_004B79BB: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_004B79C5: 8D4DD4                lea ecx, var_2C
  loc_004B79C8: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B79CE: E9FD010000            jmp 004B7BD0h
  loc_004B79D3: C745FC0D000000        mov var_4, 0000000Dh
  loc_004B79DA: BA20084200            mov edx, 00420820h ; "tmrRelogio_Timer"
  loc_004B79DF: 8D4DD8                lea ecx, var_28
  loc_004B79E2: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B79E8: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004B79ED: 8D4DDC                lea ecx, var_24
  loc_004B79F0: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B79F6: 8D4DD8                lea ecx, var_28
  loc_004B79F9: 51                    push ecx
  loc_004B79FA: 8D55DC                lea edx, var_24
  loc_004B79FD: 52                    push edx
  loc_004B79FE: E8CD0F0200            call 004D89D0h
  loc_004B7A03: 898538FFFFFF          mov var_C8, eax
  loc_004B7A09: 8D45D8                lea eax, var_28
  loc_004B7A0C: 50                    push eax
  loc_004B7A0D: 8D4DDC                lea ecx, var_24
  loc_004B7A10: 51                    push ecx
  loc_004B7A11: 6A02                  push 00000002h
  loc_004B7A13: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B7A19: 83C40C                add esp, 0000000Ch
  loc_004B7A1C: 8B9538FFFFFF          mov edx, var_C8
  loc_004B7A22: 899514FFFFFF          mov var_EC, edx
  loc_004B7A28: 83BD14FFFFFF03        cmp var_EC, 00000003h
  loc_004B7A2F: 7424                  jz 004B7A55h
  loc_004B7A31: 83BD14FFFFFF04        cmp var_EC, 00000004h
  loc_004B7A38: 0F8472010000          jz 004B7BB0h
  loc_004B7A3E: 83BD14FFFFFF05        cmp var_EC, 00000005h
  loc_004B7A45: 0F8476010000          jz 004B7BC1h
  loc_004B7A4B: E980010000            jmp 004B7BD0h
  loc_004B7A50: E97B010000            jmp 004B7BD0h
  loc_004B7A55: C745FC0F000000        mov var_4, 0000000Fh
  loc_004B7A5C: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B7A62: 50                    push eax
  loc_004B7A63: 8D45D0                lea eax, var_30
  loc_004B7A66: 50                    push eax
  loc_004B7A67: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B7A6D: 898540FFFFFF          mov var_C0, eax
  loc_004B7A73: C7459804000280        mov var_68, 80020004h
  loc_004B7A7A: C745900A000000        mov var_70, 0000000Ah
  loc_004B7A81: C745A804000280        mov var_58, 80020004h
  loc_004B7A88: C745A00A000000        mov var_60, 0000000Ah
  loc_004B7A8F: C745B804000280        mov var_48, 80020004h
  loc_004B7A96: C745B00A000000        mov var_50, 0000000Ah
  loc_004B7A9D: C745C804000280        mov var_38, 80020004h
  loc_004B7AA4: C745C00A000000        mov var_40, 0000000Ah
  loc_004B7AAB: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B7AB1: 50                    push eax
  loc_004B7AB2: 8D4DD4                lea ecx, var_2C
  loc_004B7AB5: 51                    push ecx
  loc_004B7AB6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B7ABC: 898548FFFFFF          mov var_B8, eax
  loc_004B7AC2: 8D954CFFFFFF          lea edx, var_B4
  loc_004B7AC8: 52                    push edx
  loc_004B7AC9: 8B8548FFFFFF          mov eax, var_B8
  loc_004B7ACF: 8B08                  mov ecx, [eax]
  loc_004B7AD1: 8B9548FFFFFF          mov edx, var_B8
  loc_004B7AD7: 52                    push edx
  loc_004B7AD8: FF511C                call [ecx+0000001Ch]
loc_004B7ADB:   DBE2 fnclex
  loc_004B7ADD: 898544FFFFFF          mov var_BC, eax
  loc_004B7AE3: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B7AEA: 7D23                  jge 004B7B0Fh
  loc_004B7AEC: 6A1C                  push 0000001Ch
  loc_004B7AEE: 68D4884100            push 004188D4h
  loc_004B7AF3: 8B8548FFFFFF          mov eax, var_B8
  loc_004B7AF9: 50                    push eax
  loc_004B7AFA: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004B7B00: 51                    push ecx
  loc_004B7B01: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B7B07: 898510FFFFFF          mov var_F0, eax
  loc_004B7B0D: EB0A                  jmp 004B7B19h
  loc_004B7B0F: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_004B7B19: 8D5590                lea edx, var_70
  loc_004B7B1C: 52                    push edx
  loc_004B7B1D: 8D45A0                lea eax, var_60
  loc_004B7B20: 50                    push eax
  loc_004B7B21: 8D4DB0                lea ecx, var_50
  loc_004B7B24: 51                    push ecx
  loc_004B7B25: 8D55C0                lea edx, var_40
  loc_004B7B28: 52                    push edx
  loc_004B7B29: 8B854CFFFFFF          mov eax, var_B4
  loc_004B7B2F: 50                    push eax
  loc_004B7B30: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004B7B36: 8B11                  mov edx, [ecx]
  loc_004B7B38: 8B8540FFFFFF          mov eax, var_C0
  loc_004B7B3E: 50                    push eax
  loc_004B7B3F: FF5244                call [edx+00000044h]
loc_004B7B42:   DBE2 fnclex
  loc_004B7B44: 89853CFFFFFF          mov var_C4, eax
  loc_004B7B4A: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004B7B51: 7D23                  jge 004B7B76h
  loc_004B7B53: 6A44                  push 00000044h
  loc_004B7B55: 68D4884100            push 004188D4h
  loc_004B7B5A: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004B7B60: 51                    push ecx
  loc_004B7B61: 8B953CFFFFFF          mov edx, var_C4
  loc_004B7B67: 52                    push edx
  loc_004B7B68: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B7B6E: 89850CFFFFFF          mov var_F4, eax
  loc_004B7B74: EB0A                  jmp 004B7B80h
  loc_004B7B76: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_004B7B80: 8D45D0                lea eax, var_30
  loc_004B7B83: 50                    push eax
  loc_004B7B84: 8D4DD4                lea ecx, var_2C
  loc_004B7B87: 51                    push ecx
  loc_004B7B88: 6A02                  push 00000002h
  loc_004B7B8A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B7B90: 83C40C                add esp, 0000000Ch
  loc_004B7B93: 8D5590                lea edx, var_70
  loc_004B7B96: 52                    push edx
  loc_004B7B97: 8D45A0                lea eax, var_60
  loc_004B7B9A: 50                    push eax
  loc_004B7B9B: 8D4DB0                lea ecx, var_50
  loc_004B7B9E: 51                    push ecx
  loc_004B7B9F: 8D55C0                lea edx, var_40
  loc_004B7BA2: 52                    push edx
  loc_004B7BA3: 6A04                  push 00000004h
  loc_004B7BA5: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B7BAB: 83C414                add esp, 00000014h
  loc_004B7BAE: EB20                  jmp 004B7BD0h
  loc_004B7BB0: C745FC11000000        mov var_4, 00000011h
  loc_004B7BB7: 6AFE                  push FFFFFFFEh
  loc_004B7BB9: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B7BBF: EB0F                  jmp 004B7BD0h
  loc_004B7BC1: C745FC13000000        mov var_4, 00000013h
  loc_004B7BC8: 6AFF                  push FFFFFFFFh
  loc_004B7BCA: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B7BD0: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B7BD6: 9B                    fwait
  loc_004B7BD7: 68217C4B00            push 004B7C21h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_004B7BDC: EB42                  jmp 004B7C20h
  loc_004B7BDE: 8D45D8                lea eax, var_28
  loc_004B7BE1: 50                    push eax
  loc_004B7BE2: 8D4DDC                lea ecx, var_24
  loc_004B7BE5: 51                    push ecx
  loc_004B7BE6: 6A02                  push 00000002h
  loc_004B7BE8: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B7BEE: 83C40C                add esp, 0000000Ch
  loc_004B7BF1: 8D55D0                lea edx, var_30
  loc_004B7BF4: 52                    push edx
  loc_004B7BF5: 8D45D4                lea eax, var_2C
  loc_004B7BF8: 50                    push eax
  loc_004B7BF9: 6A02                  push 00000002h
  loc_004B7BFB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B7C01: 83C40C                add esp, 0000000Ch
  loc_004B7C04: 8D4D90                lea ecx, var_70
  loc_004B7C07: 51                    push ecx
  loc_004B7C08: 8D55A0                lea edx, var_60
  loc_004B7C0B: 52                    push edx
  loc_004B7C0C: 8D45B0                lea eax, var_50
  loc_004B7C0F: 50                    push eax
  loc_004B7C10: 8D4DC0                lea ecx, var_40
  loc_004B7C13: 51                    push ecx
  loc_004B7C14: 6A04                  push 00000004h
  loc_004B7C16: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B7C1C: 83C414                add esp, 00000014h
loc_004B7C1F:   C3 ret
loc_004B7C20:   C3 ret
  loc_004B7C21: 8B5508                mov edx, arg_8
  loc_004B7C24: 8B02                  mov eax, [edx]
  loc_004B7C26: 8B4D08                mov ecx, arg_8
  loc_004B7C29: 51                    push ecx
  loc_004B7C2A: FF5008                call [eax+00000008h]
  loc_004B7C2D: 8B45F0                mov eax, var_10
  loc_004B7C30: 8B4DE0                mov ecx, var_20
  loc_004B7C33: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B7C3A: 5F                    pop edi
  loc_004B7C3B: 5E                    pop esi
  loc_004B7C3C: 5B                    pop ebx
  loc_004B7C3D: 8BE5                  mov esp, ebp
  loc_004B7C3F: 5D                    pop ebp
  loc_004B7C40: C20400                retn 0004h
End Sub

Private Sub tmrSorteio_Timer() '4B9E10
  loc_004B9E10: 55                    push ebp
  loc_004B9E11: 8BEC                  mov ebp, esp
  loc_004B9E13: 83EC18                sub esp, 00000018h
  loc_004B9E16: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B9E1B: 64A100000000          mov eax, fs:[00000000h]
  loc_004B9E21: 50                    push eax
  loc_004B9E22: 64892500000000        mov fs:[00000000h], esp
  loc_004B9E29: B8EC000000            mov eax, 000000ECh
  loc_004B9E2E: E85D28F5FF            call 0040C690h ; __vbaChkstk
  loc_004B9E33: 53                    push ebx
  loc_004B9E34: 56                    push esi
  loc_004B9E35: 57                    push edi
  loc_004B9E36: 8965E8                mov var_18, esp
  loc_004B9E39: C745EC608A4000        mov var_14, 00408A60h
  loc_004B9E40: 8B4508                mov eax, arg_8
  loc_004B9E43: 83E001                and eax, 00000001h
  loc_004B9E46: 8945F0                mov var_10, eax
  loc_004B9E49: 8B4D08                mov ecx, arg_8
  loc_004B9E4C: 83E1FE                and ecx, FFFFFFFEh
  loc_004B9E4F: 894D08                mov arg_8, ecx
  loc_004B9E52: C745F400000000        mov var_C, 00000000h
  loc_004B9E59: 8B5508                mov edx, arg_8
  loc_004B9E5C: 8B02                  mov eax, [edx]
  loc_004B9E5E: 8B4D08                mov ecx, arg_8
  loc_004B9E61: 51                    push ecx
  loc_004B9E62: FF5004                call [eax+00000004h]
  loc_004B9E65: C745FC01000000        mov var_4, 00000001h
  loc_004B9E6C: C745FC02000000        mov var_4, 00000002h
  loc_004B9E73: 6A01                  push 00000001h
  loc_004B9E75: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B9E7B: C745FC05000000        mov var_4, 00000005h
  loc_004B9E82: 8B1584C24D00          mov edx, [004DC284h]
  loc_004B9E88: 8955D4                mov var_2C, edx
  loc_004B9E8B: A188C24D00            mov eax, [004DC288h]
  loc_004B9E90: 8945D8                mov var_28, eax
  loc_004B9E93: C745FC07000000        mov var_4, 00000007h
  loc_004B9E9A: 8B4D08                mov ecx, arg_8
  loc_004B9E9D: 6683B99C0000005A      cmp [ecx+0000009Ch], 005Ah
  loc_004B9EA5: 0F8C5D010000          jl 004BA008h
  loc_004B9EAB: C745FC09000000        mov var_4, 00000009h
  loc_004B9EB2: 8B5508                mov edx, arg_8
  loc_004B9EB5: 8B02                  mov eax, [edx]
  loc_004B9EB7: 8B4D08                mov ecx, arg_8
  loc_004B9EBA: 51                    push ecx
  loc_004B9EBB: FF900C030000          call [eax+0000030Ch]
  loc_004B9EC1: 50                    push eax
  loc_004B9EC2: 8D55C8                lea edx, var_38
  loc_004B9EC5: 52                    push edx
  loc_004B9EC6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9ECC: 898534FFFFFF          mov var_CC, eax
  loc_004B9ED2: 6A00                  push 00000000h
  loc_004B9ED4: 8B8534FFFFFF          mov eax, var_CC
  loc_004B9EDA: 8B08                  mov ecx, [eax]
  loc_004B9EDC: 8B9534FFFFFF          mov edx, var_CC
  loc_004B9EE2: 52                    push edx
  loc_004B9EE3: FF515C                call [ecx+0000005Ch]
loc_004B9EE6:   DBE2 fnclex
  loc_004B9EE8: 898530FFFFFF          mov var_D0, eax
  loc_004B9EEE: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004B9EF5: 7D23                  jge 004B9F1Ah
  loc_004B9EF7: 6A5C                  push 0000005Ch
  loc_004B9EF9: 680C054200            push 0042050Ch
  loc_004B9EFE: 8B8534FFFFFF          mov eax, var_CC
  loc_004B9F04: 50                    push eax
  loc_004B9F05: 8B8D30FFFFFF          mov ecx, var_D0
  loc_004B9F0B: 51                    push ecx
  loc_004B9F0C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9F12: 89850CFFFFFF          mov var_F4, eax
  loc_004B9F18: EB0A                  jmp 004B9F24h
  loc_004B9F1A: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_004B9F24: 8D4DC8                lea ecx, var_38
  loc_004B9F27: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B9F2D: C745FC0B000000        mov var_4, 0000000Bh
  loc_004B9F34: 8B5508                mov edx, arg_8
  loc_004B9F37: 66C742360000          mov [edx+00000036h], 0000h
  loc_004B9F3D: C745FC0D000000        mov var_4, 0000000Dh
  loc_004B9F44: 8B4508                mov eax, arg_8
  loc_004B9F47: 0FBF486C              movsx ecx, [eax+0000006Ch]
  loc_004B9F4B: 85C9                  test ecx, ecx
  loc_004B9F4D: 7405                  jz 004B9F54h
  loc_004B9F4F: E9F0010000            jmp 004BA144h
  loc_004B9F54: C745FC13000000        mov var_4, 00000013h
  loc_004B9F5B: 66C78540FFFFFF0000    mov var_C0, 0000h
  loc_004B9F64: 8D953CFFFFFF          lea edx, var_C4
  loc_004B9F6A: 52                    push edx
  loc_004B9F6B: 8D8540FFFFFF          lea eax, var_C0
  loc_004B9F71: 50                    push eax
  loc_004B9F72: 8B4D08                mov ecx, arg_8
  loc_004B9F75: 8B11                  mov edx, [ecx]
  loc_004B9F77: 8B4508                mov eax, arg_8
  loc_004B9F7A: 50                    push eax
  loc_004B9F7B: FF925C070000          call [edx+0000075Ch]
  loc_004B9F81: C745FC15000000        mov var_4, 00000015h
  loc_004B9F88: 8B4D08                mov ecx, arg_8
  loc_004B9F8B: 8B11                  mov edx, [ecx]
  loc_004B9F8D: 8B4508                mov eax, arg_8
  loc_004B9F90: 50                    push eax
  loc_004B9F91: FF9208030000          call [edx+00000308h]
  loc_004B9F97: 50                    push eax
  loc_004B9F98: 8D4DC8                lea ecx, var_38
  loc_004B9F9B: 51                    push ecx
  loc_004B9F9C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9FA2: 898534FFFFFF          mov var_CC, eax
  loc_004B9FA8: 6AFF                  push FFFFFFFFh
  loc_004B9FAA: 8B9534FFFFFF          mov edx, var_CC
  loc_004B9FB0: 8B02                  mov eax, [edx]
  loc_004B9FB2: 8B8D34FFFFFF          mov ecx, var_CC
  loc_004B9FB8: 51                    push ecx
  loc_004B9FB9: FF505C                call [eax+0000005Ch]
loc_004B9FBC:   DBE2 fnclex
  loc_004B9FBE: 898530FFFFFF          mov var_D0, eax
  loc_004B9FC4: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004B9FCB: 7D23                  jge 004B9FF0h
  loc_004B9FCD: 6A5C                  push 0000005Ch
  loc_004B9FCF: 680C054200            push 0042050Ch
  loc_004B9FD4: 8B9534FFFFFF          mov edx, var_CC
  loc_004B9FDA: 52                    push edx
  loc_004B9FDB: 8B8530FFFFFF          mov eax, var_D0
  loc_004B9FE1: 50                    push eax
  loc_004B9FE2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9FE8: 898508FFFFFF          mov var_F8, eax
  loc_004B9FEE: EB0A                  jmp 004B9FFAh
  loc_004B9FF0: C78508FFFFFF00000000  mov var_F8, 00000000h
  loc_004B9FFA: 8D4DC8                lea ecx, var_38
  loc_004B9FFD: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004BA003: E921010000            jmp 004BA129h
  loc_004BA008: C745FC19000000        mov var_4, 00000019h
  loc_004BA00F: 8B4D08                mov ecx, arg_8
  loc_004BA012: 8B11                  mov edx, [ecx]
  loc_004BA014: 8B4508                mov eax, arg_8
  loc_004BA017: 50                    push eax
  loc_004BA018: FF9204030000          call [edx+00000304h]
  loc_004BA01E: 50                    push eax
  loc_004BA01F: 8D4DC8                lea ecx, var_38
  loc_004BA022: 51                    push ecx
  loc_004BA023: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004BA029: 898534FFFFFF          mov var_CC, eax
  loc_004BA02F: 68CC0D4200            push 00420DCCh ; "Aguarde...Sorteando Bola"
  loc_004BA034: 8B9534FFFFFF          mov edx, var_CC
  loc_004BA03A: 8B02                  mov eax, [edx]
  loc_004BA03C: 8B8D34FFFFFF          mov ecx, var_CC
  loc_004BA042: 51                    push ecx
  loc_004BA043: FF5054                call [eax+00000054h]
loc_004BA046:   DBE2 fnclex
  loc_004BA048: 898530FFFFFF          mov var_D0, eax
  loc_004BA04E: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004BA055: 7D23                  jge 004BA07Ah
  loc_004BA057: 6A54                  push 00000054h
  loc_004BA059: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004BA05E: 8B9534FFFFFF          mov edx, var_CC
  loc_004BA064: 52                    push edx
  loc_004BA065: 8B8530FFFFFF          mov eax, var_D0
  loc_004BA06B: 50                    push eax
  loc_004BA06C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004BA072: 898504FFFFFF          mov var_FC, eax
  loc_004BA078: EB0A                  jmp 004BA084h
  loc_004BA07A: C78504FFFFFF00000000  mov var_FC, 00000000h
  loc_004BA084: 8D4DC8                lea ecx, var_38
  loc_004BA087: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004BA08D: C745FC1B000000        mov var_4, 0000001Bh
  loc_004BA094: 8B4D08                mov ecx, arg_8
  loc_004BA097: 8B11                  mov edx, [ecx]
  loc_004BA099: 8B4508                mov eax, arg_8
  loc_004BA09C: 50                    push eax
  loc_004BA09D: FF9204030000          call [edx+00000304h]
  loc_004BA0A3: 50                    push eax
  loc_004BA0A4: 8D4DC8                lea ecx, var_38
  loc_004BA0A7: 51                    push ecx
  loc_004BA0A8: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004BA0AE: 898534FFFFFF          mov var_CC, eax
  loc_004BA0B4: 8B9534FFFFFF          mov edx, var_CC
  loc_004BA0BA: 8B02                  mov eax, [edx]
  loc_004BA0BC: 8B8D34FFFFFF          mov ecx, var_CC
  loc_004BA0C2: 51                    push ecx
  loc_004BA0C3: FF90C8010000          call [eax+000001C8h]
loc_004BA0C9:   DBE2 fnclex
  loc_004BA0CB: 898530FFFFFF          mov var_D0, eax
  loc_004BA0D1: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004BA0D8: 7D26                  jge 004BA100h
  loc_004BA0DA: 68C8010000            push 000001C8h
  loc_004BA0DF: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004BA0E4: 8B9534FFFFFF          mov edx, var_CC
  loc_004BA0EA: 52                    push edx
  loc_004BA0EB: 8B8530FFFFFF          mov eax, var_D0
  loc_004BA0F1: 50                    push eax
  loc_004BA0F2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004BA0F8: 898500FFFFFF          mov var_100, eax
  loc_004BA0FE: EB0A                  jmp 004BA10Ah
  loc_004BA100: C78500FFFFFF00000000  mov var_100, 00000000h
  loc_004BA10A: 8D4DC8                lea ecx, var_38
  loc_004BA10D: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004BA113: C745FC1D000000        mov var_4, 0000001Dh
  loc_004BA11A: 8B4D08                mov ecx, arg_8
  loc_004BA11D: 8B11                  mov edx, [ecx]
  loc_004BA11F: 8B4508                mov eax, arg_8
  loc_004BA122: 50                    push eax
  loc_004BA123: FF92A8070000          call [edx+000007A8h]
  loc_004BA129: C745FC21000000        mov var_4, 00000021h
  loc_004BA130: 8B4D08                mov ecx, arg_8
  loc_004BA133: 8B1584C24D00          mov edx, [004DC284h]
  loc_004BA139: 895154                mov [ecx+00000054h], edx
  loc_004BA13C: A188C24D00            mov eax, [004DC288h]
  loc_004BA141: 894158                mov [ecx+00000058h], eax
  loc_004BA144: E9FD010000            jmp 004BA346h
  loc_004BA149: C745FC26000000        mov var_4, 00000026h
  loc_004BA150: BAA40D4200            mov edx, 00420DA4h ; "tmrSorteio_Timer"
  loc_004BA155: 8D4DCC                lea ecx, var_34
  loc_004BA158: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004BA15E: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004BA163: 8D4DD0                lea ecx, var_30
  loc_004BA166: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004BA16C: 8D4DCC                lea ecx, var_34
  loc_004BA16F: 51                    push ecx
  loc_004BA170: 8D55D0                lea edx, var_30
  loc_004BA173: 52                    push edx
  loc_004BA174: E857E80100            call 004D89D0h
  loc_004BA179: 898524FFFFFF          mov var_DC, eax
  loc_004BA17F: 8D45CC                lea eax, var_34
  loc_004BA182: 50                    push eax
  loc_004BA183: 8D4DD0                lea ecx, var_30
  loc_004BA186: 51                    push ecx
  loc_004BA187: 6A02                  push 00000002h
  loc_004BA189: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004BA18F: 83C40C                add esp, 0000000Ch
  loc_004BA192: 8B9524FFFFFF          mov edx, var_DC
  loc_004BA198: 8995FCFEFFFF          mov var_104, edx
  loc_004BA19E: 83BDFCFEFFFF03        cmp var_104, 00000003h
  loc_004BA1A5: 7424                  jz 004BA1CBh
  loc_004BA1A7: 83BDFCFEFFFF04        cmp var_104, 00000004h
  loc_004BA1AE: 0F8472010000          jz 004BA326h
  loc_004BA1B4: 83BDFCFEFFFF05        cmp var_104, 00000005h
  loc_004BA1BB: 0F8476010000          jz 004BA337h
  loc_004BA1C1: E980010000            jmp 004BA346h
  loc_004BA1C6: E97B010000            jmp 004BA346h
  loc_004BA1CB: C745FC28000000        mov var_4, 00000028h
  loc_004BA1D2: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004BA1D8: 50                    push eax
  loc_004BA1D9: 8D45C4                lea eax, var_3C
  loc_004BA1DC: 50                    push eax
  loc_004BA1DD: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004BA1E3: 89852CFFFFFF          mov var_D4, eax
  loc_004BA1E9: C7458C04000280        mov var_74, 80020004h
  loc_004BA1F0: C745840A000000        mov var_7C, 0000000Ah
  loc_004BA1F7: C7459C04000280        mov var_64, 80020004h
  loc_004BA1FE: C745940A000000        mov var_6C, 0000000Ah
  loc_004BA205: C745AC04000280        mov var_54, 80020004h
  loc_004BA20C: C745A40A000000        mov var_5C, 0000000Ah
  loc_004BA213: C745BC04000280        mov var_44, 80020004h
  loc_004BA21A: C745B40A000000        mov var_4C, 0000000Ah
  loc_004BA221: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004BA227: 50                    push eax
  loc_004BA228: 8D4DC8                lea ecx, var_38
  loc_004BA22B: 51                    push ecx
  loc_004BA22C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004BA232: 898534FFFFFF          mov var_CC, eax
  loc_004BA238: 8D9538FFFFFF          lea edx, var_C8
  loc_004BA23E: 52                    push edx
  loc_004BA23F: 8B8534FFFFFF          mov eax, var_CC
  loc_004BA245: 8B08                  mov ecx, [eax]
  loc_004BA247: 8B9534FFFFFF          mov edx, var_CC
  loc_004BA24D: 52                    push edx
  loc_004BA24E: FF511C                call [ecx+0000001Ch]
loc_004BA251:   DBE2 fnclex
  loc_004BA253: 898530FFFFFF          mov var_D0, eax
  loc_004BA259: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_004BA260: 7D23                  jge 004BA285h
  loc_004BA262: 6A1C                  push 0000001Ch
  loc_004BA264: 68D4884100            push 004188D4h
  loc_004BA269: 8B8534FFFFFF          mov eax, var_CC
  loc_004BA26F: 50                    push eax
  loc_004BA270: 8B8D30FFFFFF          mov ecx, var_D0
  loc_004BA276: 51                    push ecx
  loc_004BA277: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004BA27D: 8985F8FEFFFF          mov var_108, eax
  loc_004BA283: EB0A                  jmp 004BA28Fh
  loc_004BA285: C785F8FEFFFF00000000  mov var_108, 00000000h
  loc_004BA28F: 8D5584                lea edx, var_7C
  loc_004BA292: 52                    push edx
  loc_004BA293: 8D4594                lea eax, var_6C
  loc_004BA296: 50                    push eax
  loc_004BA297: 8D4DA4                lea ecx, var_5C
  loc_004BA29A: 51                    push ecx
  loc_004BA29B: 8D55B4                lea edx, var_4C
  loc_004BA29E: 52                    push edx
  loc_004BA29F: 8B8538FFFFFF          mov eax, var_C8
  loc_004BA2A5: 50                    push eax
  loc_004BA2A6: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_004BA2AC: 8B11                  mov edx, [ecx]
  loc_004BA2AE: 8B852CFFFFFF          mov eax, var_D4
  loc_004BA2B4: 50                    push eax
  loc_004BA2B5: FF5244                call [edx+00000044h]
loc_004BA2B8:   DBE2 fnclex
  loc_004BA2BA: 898528FFFFFF          mov var_D8, eax
  loc_004BA2C0: 83BD28FFFFFF00        cmp var_D8, 00000000h
  loc_004BA2C7: 7D23                  jge 004BA2ECh
  loc_004BA2C9: 6A44                  push 00000044h
  loc_004BA2CB: 68D4884100            push 004188D4h
  loc_004BA2D0: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_004BA2D6: 51                    push ecx
  loc_004BA2D7: 8B9528FFFFFF          mov edx, var_D8
  loc_004BA2DD: 52                    push edx
  loc_004BA2DE: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004BA2E4: 8985F4FEFFFF          mov var_10C, eax
  loc_004BA2EA: EB0A                  jmp 004BA2F6h
  loc_004BA2EC: C785F4FEFFFF00000000  mov var_10C, 00000000h
  loc_004BA2F6: 8D45C4                lea eax, var_3C
  loc_004BA2F9: 50                    push eax
  loc_004BA2FA: 8D4DC8                lea ecx, var_38
  loc_004BA2FD: 51                    push ecx
  loc_004BA2FE: 6A02                  push 00000002h
  loc_004BA300: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004BA306: 83C40C                add esp, 0000000Ch
  loc_004BA309: 8D5584                lea edx, var_7C
  loc_004BA30C: 52                    push edx
  loc_004BA30D: 8D4594                lea eax, var_6C
  loc_004BA310: 50                    push eax
  loc_004BA311: 8D4DA4                lea ecx, var_5C
  loc_004BA314: 51                    push ecx
  loc_004BA315: 8D55B4                lea edx, var_4C
  loc_004BA318: 52                    push edx
  loc_004BA319: 6A04                  push 00000004h
  loc_004BA31B: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004BA321: 83C414                add esp, 00000014h
  loc_004BA324: EB20                  jmp 004BA346h
  loc_004BA326: C745FC2A000000        mov var_4, 0000002Ah
  loc_004BA32D: 6AFE                  push FFFFFFFEh
  loc_004BA32F: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004BA335: EB0F                  jmp 004BA346h
  loc_004BA337: C745FC2C000000        mov var_4, 0000002Ch
  loc_004BA33E: 6AFF                  push FFFFFFFFh
  loc_004BA340: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004BA346: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004BA34C: 9B                    fwait
  loc_004BA34D: 6897A34B00            push 004BA397h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_004BA352: EB42                  jmp 004BA396h
  loc_004BA354: 8D45CC                lea eax, var_34
  loc_004BA357: 50                    push eax
  loc_004BA358: 8D4DD0                lea ecx, var_30
  loc_004BA35B: 51                    push ecx
  loc_004BA35C: 6A02                  push 00000002h
  loc_004BA35E: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004BA364: 83C40C                add esp, 0000000Ch
  loc_004BA367: 8D55C4                lea edx, var_3C
  loc_004BA36A: 52                    push edx
  loc_004BA36B: 8D45C8                lea eax, var_38
  loc_004BA36E: 50                    push eax
  loc_004BA36F: 6A02                  push 00000002h
  loc_004BA371: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004BA377: 83C40C                add esp, 0000000Ch
  loc_004BA37A: 8D4D84                lea ecx, var_7C
  loc_004BA37D: 51                    push ecx
  loc_004BA37E: 8D5594                lea edx, var_6C
  loc_004BA381: 52                    push edx
  loc_004BA382: 8D45A4                lea eax, var_5C
  loc_004BA385: 50                    push eax
  loc_004BA386: 8D4DB4                lea ecx, var_4C
  loc_004BA389: 51                    push ecx
  loc_004BA38A: 6A04                  push 00000004h
  loc_004BA38C: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004BA392: 83C414                add esp, 00000014h
loc_004BA395:   C3 ret
loc_004BA396:   C3 ret
  loc_004BA397: 8B5508                mov edx, arg_8
  loc_004BA39A: 8B02                  mov eax, [edx]
  loc_004BA39C: 8B4D08                mov ecx, arg_8
  loc_004BA39F: 51                    push ecx
  loc_004BA3A0: FF5008                call [eax+00000008h]
  loc_004BA3A3: 8B45F0                mov eax, var_10
  loc_004BA3A6: 8B4DE0                mov ecx, var_20
  loc_004BA3A9: 64890D00000000        mov fs:[00000000h], ecx
  loc_004BA3B0: 5F                    pop edi
  loc_004BA3B1: 5E                    pop esi
  loc_004BA3B2: 5B                    pop ebx
  loc_004BA3B3: 8BE5                  mov esp, ebp
  loc_004BA3B5: 5D                    pop ebp
  loc_004BA3B6: C20400                retn 0004h
End Sub

Private Sub tmrIniSorteio_Timer() '4B8C80
  loc_004B8C80: 55                    push ebp
  loc_004B8C81: 8BEC                  mov ebp, esp
  loc_004B8C83: 83EC18                sub esp, 00000018h
  loc_004B8C86: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B8C8B: 64A100000000          mov eax, fs:[00000000h]
  loc_004B8C91: 50                    push eax
  loc_004B8C92: 64892500000000        mov fs:[00000000h], esp
  loc_004B8C99: B854010000            mov eax, 00000154h
  loc_004B8C9E: E8ED39F5FF            call 0040C690h ; __vbaChkstk
  loc_004B8CA3: 53                    push ebx
  loc_004B8CA4: 56                    push esi
  loc_004B8CA5: 57                    push edi
  loc_004B8CA6: 8965E8                mov var_18, esp
  loc_004B8CA9: C745ECC0874000        mov var_14, 004087C0h
  loc_004B8CB0: 8B4508                mov eax, arg_8
  loc_004B8CB3: 83E001                and eax, 00000001h
  loc_004B8CB6: 8945F0                mov var_10, eax
  loc_004B8CB9: 8B4D08                mov ecx, arg_8
  loc_004B8CBC: 83E1FE                and ecx, FFFFFFFEh
  loc_004B8CBF: 894D08                mov arg_8, ecx
  loc_004B8CC2: C745F400000000        mov var_C, 00000000h
  loc_004B8CC9: 8B5508                mov edx, arg_8
  loc_004B8CCC: 8B02                  mov eax, [edx]
  loc_004B8CCE: 8B4D08                mov ecx, arg_8
  loc_004B8CD1: 51                    push ecx
  loc_004B8CD2: FF5004                call [eax+00000004h]
  loc_004B8CD5: C745FC01000000        mov var_4, 00000001h
  loc_004B8CDC: C745FC02000000        mov var_4, 00000002h
  loc_004B8CE3: 6A01                  push 00000001h
  loc_004B8CE5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B8CEB: C745FC04000000        mov var_4, 00000004h
  loc_004B8CF2: 8B5508                mov edx, arg_8
  loc_004B8CF5: 8B02                  mov eax, [edx]
  loc_004B8CF7: 8B4D08                mov ecx, arg_8
  loc_004B8CFA: 51                    push ecx
  loc_004B8CFB: FF9008030000          call [eax+00000308h]
  loc_004B8D01: 50                    push eax
  loc_004B8D02: 8D55B8                lea edx, var_48
  loc_004B8D05: 52                    push edx
  loc_004B8D06: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B8D0C: 898500FFFFFF          mov var_100, eax
  loc_004B8D12: 6A00                  push 00000000h
  loc_004B8D14: 8B8500FFFFFF          mov eax, var_100
  loc_004B8D1A: 8B08                  mov ecx, [eax]
  loc_004B8D1C: 8B9500FFFFFF          mov edx, var_100
  loc_004B8D22: 52                    push edx
  loc_004B8D23: FF515C                call [ecx+0000005Ch]
loc_004B8D26:   DBE2 fnclex
  loc_004B8D28: 8985FCFEFFFF          mov var_104, eax
  loc_004B8D2E: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B8D35: 7D23                  jge 004B8D5Ah
  loc_004B8D37: 6A5C                  push 0000005Ch
  loc_004B8D39: 680C054200            push 0042050Ch
  loc_004B8D3E: 8B8500FFFFFF          mov eax, var_100
  loc_004B8D44: 50                    push eax
  loc_004B8D45: 8B8DFCFEFFFF          mov ecx, var_104
  loc_004B8D4B: 51                    push ecx
  loc_004B8D4C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B8D52: 8985CCFEFFFF          mov var_134, eax
  loc_004B8D58: EB0A                  jmp 004B8D64h
  loc_004B8D5A: C785CCFEFFFF00000000  mov var_134, 00000000h
  loc_004B8D64: 8D4DB8                lea ecx, var_48
  loc_004B8D67: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B8D6D: C745FC06000000        mov var_4, 00000006h
  loc_004B8D74: 8B5508                mov edx, arg_8
  loc_004B8D77: 0FBF4236              movsx eax, [edx+00000036h]
  loc_004B8D7B: 85C0                  test eax, eax
  loc_004B8D7D: 7505                  jnz 004B8D84h
  loc_004B8D7F: E9E70D0000            jmp 004B9B6Bh
  loc_004B8D84: C745FC0D000000        mov var_4, 0000000Dh
  loc_004B8D8B: 8B4D08                mov ecx, arg_8
  loc_004B8D8E: 83C144                add ecx, 00000044h
  loc_004B8D91: 898D48FFFFFF          mov var_B8, ecx
  loc_004B8D97: C78540FFFFFF07400000  mov var_C0, 00004007h
  loc_004B8DA1: C78558FFFFFF84C24D00  mov var_A8, 004DC284h
  loc_004B8DAB: C78550FFFFFF07400000  mov var_B0, 00004007h
  loc_004B8DB5: 6A01                  push 00000001h
  loc_004B8DB7: 6A01                  push 00000001h
  loc_004B8DB9: 8D9540FFFFFF          lea edx, var_C0
  loc_004B8DBF: 52                    push edx
  loc_004B8DC0: 8D8550FFFFFF          lea eax, var_B0
  loc_004B8DC6: 50                    push eax
  loc_004B8DC7: 683C894100            push 0041893Ch ; "s"
  loc_004B8DCC: 8D4DA0                lea ecx, var_60
  loc_004B8DCF: 51                    push ecx
  loc_004B8DD0: FF15A4104000          call [004010A4h] ; rtcDateDiff
  loc_004B8DD6: 8D55A0                lea edx, var_60
  loc_004B8DD9: 52                    push edx
  loc_004B8DDA: FF15E8124000          call [004012E8h] ; __vbaI4Var
  loc_004B8DE0: 8945D4                mov var_2C, eax
  loc_004B8DE3: 8D4DA0                lea ecx, var_60
  loc_004B8DE6: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B8DEC: C745FC10000000        mov var_4, 00000010h
  loc_004B8DF3: 8B45D4                mov eax, var_2C
  loc_004B8DF6: 99                    cdq
  loc_004B8DF7: B93C000000            mov ecx, 0000003Ch
  loc_004B8DFC: F7F9                  idiv ecx
  loc_004B8DFE: 8BC8                  mov ecx, eax
  loc_004B8E00: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_004B8E06: 668945D0              mov var_30, ax
  loc_004B8E0A: C745FC12000000        mov var_4, 00000012h
  loc_004B8E11: 8B45D4                mov eax, var_2C
  loc_004B8E14: 99                    cdq
  loc_004B8E15: B93C000000            mov ecx, 0000003Ch
  loc_004B8E1A: F7F9                  idiv ecx
  loc_004B8E1C: 8BCA                  mov ecx, edx
  loc_004B8E1E: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_004B8E24: 668945D8              mov var_28, ax
  loc_004B8E28: C745FC14000000        mov var_4, 00000014h
  loc_004B8E2F: 66C7850CFFFFFF0200    mov var_F4, 0002h
  loc_004B8E38: 8D55D0                lea edx, var_30
  loc_004B8E3B: 899558FFFFFF          mov var_A8, edx
  loc_004B8E41: C78550FFFFFF02400000  mov var_B0, 00004002h
  loc_004B8E4B: 8D850CFFFFFF          lea eax, var_F4
  loc_004B8E51: 50                    push eax
  loc_004B8E52: 8D8D50FFFFFF          lea ecx, var_B0
  loc_004B8E58: 51                    push ecx
  loc_004B8E59: 8D55A0                lea edx, var_60
  loc_004B8E5C: 52                    push edx
  loc_004B8E5D: E8AE4EFFFF            call 004ADD10h
  loc_004B8E62: C78548FFFFFF7C0C4200  mov var_B8, 00420C7Ch ; ":"
  loc_004B8E6C: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004B8E76: 66C78508FFFFFF0200    mov var_F8, 0002h
  loc_004B8E7F: 8D45D8                lea eax, var_28
  loc_004B8E82: 898538FFFFFF          mov var_C8, eax
  loc_004B8E88: C78530FFFFFF02400000  mov var_D0, 00004002h
  loc_004B8E92: 8D8D08FFFFFF          lea ecx, var_F8
  loc_004B8E98: 51                    push ecx
  loc_004B8E99: 8D9530FFFFFF          lea edx, var_D0
  loc_004B8E9F: 52                    push edx
  loc_004B8EA0: 8D4580                lea eax, var_80
  loc_004B8EA3: 50                    push eax
  loc_004B8EA4: E8674EFFFF            call 004ADD10h
  loc_004B8EA9: 8D4DA0                lea ecx, var_60
  loc_004B8EAC: 51                    push ecx
  loc_004B8EAD: 8D9540FFFFFF          lea edx, var_C0
  loc_004B8EB3: 52                    push edx
  loc_004B8EB4: 8D4590                lea eax, var_70
  loc_004B8EB7: 50                    push eax
  loc_004B8EB8: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B8EBE: 50                    push eax
  loc_004B8EBF: 8D4D80                lea ecx, var_80
  loc_004B8EC2: 51                    push ecx
  loc_004B8EC3: 8D9570FFFFFF          lea edx, var_90
  loc_004B8EC9: 52                    push edx
  loc_004B8ECA: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B8ED0: 50                    push eax
  loc_004B8ED1: FF1540104000          call [00401040h] ; __vbaStrVarMove
  loc_004B8ED7: 8BD0                  mov edx, eax
  loc_004B8ED9: 8D4DC4                lea ecx, var_3C
  loc_004B8EDC: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B8EE2: 8D8570FFFFFF          lea eax, var_90
  loc_004B8EE8: 50                    push eax
  loc_004B8EE9: 8D4D80                lea ecx, var_80
  loc_004B8EEC: 51                    push ecx
  loc_004B8EED: 8D5590                lea edx, var_70
  loc_004B8EF0: 52                    push edx
  loc_004B8EF1: 8D45A0                lea eax, var_60
  loc_004B8EF4: 50                    push eax
  loc_004B8EF5: 6A04                  push 00000004h
  loc_004B8EF7: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B8EFD: 83C414                add esp, 00000014h
  loc_004B8F00: C745FC17000000        mov var_4, 00000017h
  loc_004B8F07: 8B0D84C24D00          mov ecx, [004DC284h]
  loc_004B8F0D: 894DC8                mov var_38, ecx
  loc_004B8F10: 8B1588C24D00          mov edx, [004DC288h]
  loc_004B8F16: 8955CC                mov var_34, edx
  loc_004B8F19: C745FC19000000        mov var_4, 00000019h
  loc_004B8F20: 8B4508                mov eax, arg_8
  loc_004B8F23: 83C044                add eax, 00000044h
  loc_004B8F26: 898548FFFFFF          mov var_B8, eax
  loc_004B8F2C: C78540FFFFFF07400000  mov var_C0, 00004007h
  loc_004B8F36: 8D4DC8                lea ecx, var_38
  loc_004B8F39: 898D58FFFFFF          mov var_A8, ecx
  loc_004B8F3F: C78550FFFFFF07400000  mov var_B0, 00004007h
  loc_004B8F49: 6A01                  push 00000001h
  loc_004B8F4B: 6A01                  push 00000001h
  loc_004B8F4D: 8D9540FFFFFF          lea edx, var_C0
  loc_004B8F53: 52                    push edx
  loc_004B8F54: 8D8550FFFFFF          lea eax, var_B0
  loc_004B8F5A: 50                    push eax
  loc_004B8F5B: 683C894100            push 0041893Ch ; "s"
  loc_004B8F60: 8D4DA0                lea ecx, var_60
  loc_004B8F63: 51                    push ecx
  loc_004B8F64: FF15A4104000          call [004010A4h] ; rtcDateDiff
  loc_004B8F6A: C78538FFFFFF01000000  mov var_C8, 00000001h
  loc_004B8F74: C78530FFFFFF02800000  mov var_D0, 00008002h
  loc_004B8F7E: 8D55A0                lea edx, var_60
  loc_004B8F81: 52                    push edx
  loc_004B8F82: 8D8530FFFFFF          lea eax, var_D0
  loc_004B8F88: 50                    push eax
  loc_004B8F89: FF1538114000          call [00401138h] ; __vbaVarTstLt
  loc_004B8F8F: 66898500FFFFFF        mov var_100, ax
  loc_004B8F96: 8D4DA0                lea ecx, var_60
  loc_004B8F99: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B8F9F: 0FBF8D00FFFFFF        movsx ecx, var_100
  loc_004B8FA6: 85C9                  test ecx, ecx
  loc_004B8FA8: 0F8498090000          jz 004B9946h
  loc_004B8FAE: C745FC1B000000        mov var_4, 0000001Bh
  loc_004B8FB5: 8B5508                mov edx, arg_8
  loc_004B8FB8: 0FBF423A              movsx eax, [edx+0000003Ah]
  loc_004B8FBC: 85C0                  test eax, eax
  loc_004B8FBE: 7410                  jz 004B8FD0h
  loc_004B8FC0: C745FC1C000000        mov var_4, 0000001Ch
  loc_004B8FC7: 8B4D08                mov ecx, arg_8
  loc_004B8FCA: 66C7413A0000          mov [ecx+0000003Ah], 0000h
  loc_004B8FD0: C745FC1F000000        mov var_4, 0000001Fh
  loc_004B8FD7: 8B5508                mov edx, arg_8
  loc_004B8FDA: 8B4508                mov eax, arg_8
  loc_004B8FDD: 8B4A44                mov ecx, [edx+00000044h]
  loc_004B8FE0: 89484C                mov [eax+0000004Ch], ecx
  loc_004B8FE3: 8B5248                mov edx, [edx+00000048h]
  loc_004B8FE6: 895050                mov [eax+00000050h], edx
  loc_004B8FE9: C745FC21000000        mov var_4, 00000021h
  loc_004B8FF0: 8D45C8                lea eax, var_38
  loc_004B8FF3: 898558FFFFFF          mov var_A8, eax
  loc_004B8FF9: C78550FFFFFF07400000  mov var_B0, 00004007h
  loc_004B9003: 8D8D50FFFFFF          lea ecx, var_B0
  loc_004B9009: 51                    push ecx
  loc_004B900A: 6800003E40            push 403E0000h
  loc_004B900F: 6A00                  push 00000000h
  loc_004B9011: 683C894100            push 0041893Ch ; "s"
  loc_004B9016: 8D55A0                lea edx, var_60
  loc_004B9019: 52                    push edx
  loc_004B901A: FF15A0104000          call [004010A0h] ; rtcDateAdd
  loc_004B9020: 8D45A0                lea eax, var_60
  loc_004B9023: 50                    push eax
  loc_004B9024: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_004B902A: 8B4D08                mov ecx, arg_8
  loc_004B902D: DD5944                fstp real8 ptr [ecx+00000044h]
  loc_004B9030: 8D4DA0                lea ecx, var_60
  loc_004B9033: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B9039: C745FC23000000        mov var_4, 00000023h
  loc_004B9040: E8DBFBFEFF            call 004A8C20h
  loc_004B9045: 50                    push eax
  loc_004B9046: 8D55B8                lea edx, var_48
  loc_004B9049: 52                    push edx
  loc_004B904A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9050: 898500FFFFFF          mov var_100, eax
  loc_004B9056: 8D45B4                lea eax, var_4C
  loc_004B9059: 50                    push eax
  loc_004B905A: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9060: 8B11                  mov edx, [ecx]
  loc_004B9062: 8B8500FFFFFF          mov eax, var_100
  loc_004B9068: 50                    push eax
  loc_004B9069: FF5254                call [edx+00000054h]
loc_004B906C:   DBE2 fnclex
  loc_004B906E: 8985FCFEFFFF          mov var_104, eax
  loc_004B9074: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B907B: 7D23                  jge 004B90A0h
  loc_004B907D: 6A54                  push 00000054h
  loc_004B907F: 68CC9C4100            push 00419CCCh
  loc_004B9084: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B908A: 51                    push ecx
  loc_004B908B: 8B95FCFEFFFF          mov edx, var_104
  loc_004B9091: 52                    push edx
  loc_004B9092: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9098: 8985C8FEFFFF          mov var_138, eax
  loc_004B909E: EB0A                  jmp 004B90AAh
  loc_004B90A0: C785C8FEFFFF00000000  mov var_138, 00000000h
  loc_004B90AA: 8B45B4                mov eax, var_4C
  loc_004B90AD: 8985F8FEFFFF          mov var_108, eax
  loc_004B90B3: C78558FFFFFF58E04100  mov var_A8, 0041E058h ; "Qt"
  loc_004B90BD: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_004B90C7: 8D4DB0                lea ecx, var_50
  loc_004B90CA: 51                    push ecx
  loc_004B90CB: B810000000            mov eax, 00000010h
  loc_004B90D0: E8BB35F5FF            call 0040C690h ; __vbaChkstk
  loc_004B90D5: 8BD4                  mov edx, esp
  loc_004B90D7: 8B8550FFFFFF          mov eax, var_B0
  loc_004B90DD: 8902                  mov [edx], eax
  loc_004B90DF: 8B8D54FFFFFF          mov ecx, var_AC
  loc_004B90E5: 894A04                mov [edx+00000004h], ecx
  loc_004B90E8: 8B8558FFFFFF          mov eax, var_A8
  loc_004B90EE: 894208                mov [edx+00000008h], eax
  loc_004B90F1: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_004B90F7: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B90FA: 8B95F8FEFFFF          mov edx, var_108
  loc_004B9100: 8B02                  mov eax, [edx]
  loc_004B9102: 8B8DF8FEFFFF          mov ecx, var_108
  loc_004B9108: 51                    push ecx
  loc_004B9109: FF5028                call [eax+00000028h]
loc_004B910C:   DBE2 fnclex
  loc_004B910E: 8985F4FEFFFF          mov var_10C, eax
  loc_004B9114: 83BDF4FEFFFF00        cmp var_10C, 00000000h
  loc_004B911B: 7D23                  jge 004B9140h
  loc_004B911D: 6A28                  push 00000028h
  loc_004B911F: 689C9D4100            push 00419D9Ch
  loc_004B9124: 8B95F8FEFFFF          mov edx, var_108
  loc_004B912A: 52                    push edx
  loc_004B912B: 8B85F4FEFFFF          mov eax, var_10C
  loc_004B9131: 50                    push eax
  loc_004B9132: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9138: 8985C4FEFFFF          mov var_13C, eax
  loc_004B913E: EB0A                  jmp 004B914Ah
  loc_004B9140: C785C4FEFFFF00000000  mov var_13C, 00000000h
  loc_004B914A: 8B4DB0                mov ecx, var_50
  loc_004B914D: 898DF0FEFFFF          mov var_110, ecx
  loc_004B9153: 8D55A0                lea edx, var_60
  loc_004B9156: 52                    push edx
  loc_004B9157: 8B85F0FEFFFF          mov eax, var_110
  loc_004B915D: 8B08                  mov ecx, [eax]
  loc_004B915F: 8B95F0FEFFFF          mov edx, var_110
  loc_004B9165: 52                    push edx
  loc_004B9166: FF5134                call [ecx+00000034h]
loc_004B9169:   DBE2 fnclex
  loc_004B916B: 8985ECFEFFFF          mov var_114, eax
  loc_004B9171: 83BDECFEFFFF00        cmp var_114, 00000000h
  loc_004B9178: 7D23                  jge 004B919Dh
  loc_004B917A: 6A34                  push 00000034h
  loc_004B917C: 68DC9C4100            push 00419CDCh
  loc_004B9181: 8B85F0FEFFFF          mov eax, var_110
  loc_004B9187: 50                    push eax
  loc_004B9188: 8B8DECFEFFFF          mov ecx, var_114
  loc_004B918E: 51                    push ecx
  loc_004B918F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9195: 8985C0FEFFFF          mov var_140, eax
  loc_004B919B: EB0A                  jmp 004B91A7h
  loc_004B919D: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_004B91A7: C78548FFFFFF02000000  mov var_B8, 00000002h
  loc_004B91B1: C78540FFFFFF02800000  mov var_C0, 00008002h
  loc_004B91BB: 8D55A0                lea edx, var_60
  loc_004B91BE: 52                    push edx
  loc_004B91BF: 8D8540FFFFFF          lea eax, var_C0
  loc_004B91C5: 50                    push eax
  loc_004B91C6: FF1538114000          call [00401138h] ; __vbaVarTstLt
  loc_004B91CC: 668985E8FEFFFF        mov var_118, ax
  loc_004B91D3: 8D4DB0                lea ecx, var_50
  loc_004B91D6: 51                    push ecx
  loc_004B91D7: 8D55B4                lea edx, var_4C
  loc_004B91DA: 52                    push edx
  loc_004B91DB: 8D45B8                lea eax, var_48
  loc_004B91DE: 50                    push eax
  loc_004B91DF: 6A03                  push 00000003h
  loc_004B91E1: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B91E7: 83C410                add esp, 00000010h
  loc_004B91EA: 8D4DA0                lea ecx, var_60
  loc_004B91ED: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B91F3: 0FBF8DE8FEFFFF        movsx ecx, var_118
  loc_004B91FA: 85C9                  test ecx, ecx
  loc_004B91FC: 0F84C4030000          jz 004B95C6h
  loc_004B9202: C745FC25000000        mov var_4, 00000025h
  loc_004B9209: 8B5508                mov edx, arg_8
  loc_004B920C: 8B02                  mov eax, [edx]
  loc_004B920E: 8B4D08                mov ecx, arg_8
  loc_004B9211: 51                    push ecx
  loc_004B9212: FF9014070000          call [eax+00000714h]
  loc_004B9218: 898500FFFFFF          mov var_100, eax
  loc_004B921E: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_004B9225: 7D23                  jge 004B924Ah
  loc_004B9227: 6814070000            push 00000714h
  loc_004B922C: 680C974100            push 0041970Ch ; "絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_004B9231: 8B5508                mov edx, arg_8
  loc_004B9234: 52                    push edx
  loc_004B9235: 8B8500FFFFFF          mov eax, var_100
  loc_004B923B: 50                    push eax
  loc_004B923C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9242: 8985BCFEFFFF          mov var_144, eax
  loc_004B9248: EB0A                  jmp 004B9254h
  loc_004B924A: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_004B9254: C745FC27000000        mov var_4, 00000027h
  loc_004B925B: 8B4D08                mov ecx, arg_8
  loc_004B925E: 8B11                  mov edx, [ecx]
  loc_004B9260: 8B4508                mov eax, arg_8
  loc_004B9263: 50                    push eax
  loc_004B9264: FF9210030000          call [edx+00000310h]
  loc_004B926A: 50                    push eax
  loc_004B926B: 8D4DB8                lea ecx, var_48
  loc_004B926E: 51                    push ecx
  loc_004B926F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9275: 898500FFFFFF          mov var_100, eax
  loc_004B927B: C78538FFFFFF840C4200  mov var_C8, 00420C84h ; "O sorteio previsto para "
  loc_004B9285: C78530FFFFFF08000000  mov var_D0, 00000008h
  loc_004B928F: C78548FFFFFF24964100  mov var_B8, 00419624h ; "hh:mm:ss"
  loc_004B9299: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004B92A3: 8D9540FFFFFF          lea edx, var_C0
  loc_004B92A9: 8D4DA0                lea ecx, var_60
  loc_004B92AC: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004B92B2: 8D55C8                lea edx, var_38
  loc_004B92B5: 899558FFFFFF          mov var_A8, edx
  loc_004B92BB: C78550FFFFFF07400000  mov var_B0, 00004007h
  loc_004B92C5: 6A01                  push 00000001h
  loc_004B92C7: 6A01                  push 00000001h
  loc_004B92C9: 8D45A0                lea eax, var_60
  loc_004B92CC: 50                    push eax
  loc_004B92CD: 8D8D50FFFFFF          lea ecx, var_B0
  loc_004B92D3: 51                    push ecx
  loc_004B92D4: 8D5590                lea edx, var_70
  loc_004B92D7: 52                    push edx
  loc_004B92D8: FF1594104000          call [00401094h] ; rtcVarFromFormatVar
  loc_004B92DE: C78528FFFFFFBC0C4200  mov var_D8, 00420CBCh ; " não foi realizado."
  loc_004B92E8: C78520FFFFFF08000000  mov var_E0, 00000008h
  loc_004B92F2: 8D8530FFFFFF          lea eax, var_D0
  loc_004B92F8: 50                    push eax
  loc_004B92F9: 8D4D90                lea ecx, var_70
  loc_004B92FC: 51                    push ecx
  loc_004B92FD: 8D5580                lea edx, var_80
  loc_004B9300: 52                    push edx
  loc_004B9301: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B9307: 50                    push eax
  loc_004B9308: 8D8520FFFFFF          lea eax, var_E0
  loc_004B930E: 50                    push eax
  loc_004B930F: 8D8D70FFFFFF          lea ecx, var_90
  loc_004B9315: 51                    push ecx
  loc_004B9316: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B931C: 50                    push eax
  loc_004B931D: 8D55C0                lea edx, var_40
  loc_004B9320: 52                    push edx
  loc_004B9321: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004B9327: 50                    push eax
  loc_004B9328: 8B8500FFFFFF          mov eax, var_100
  loc_004B932E: 8B08                  mov ecx, [eax]
  loc_004B9330: 8B9500FFFFFF          mov edx, var_100
  loc_004B9336: 52                    push edx
  loc_004B9337: FF5154                call [ecx+00000054h]
loc_004B933A:   DBE2 fnclex
  loc_004B933C: 8985FCFEFFFF          mov var_104, eax
  loc_004B9342: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B9349: 7D23                  jge 004B936Eh
  loc_004B934B: 6A54                  push 00000054h
  loc_004B934D: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B9352: 8B8500FFFFFF          mov eax, var_100
  loc_004B9358: 50                    push eax
  loc_004B9359: 8B8DFCFEFFFF          mov ecx, var_104
  loc_004B935F: 51                    push ecx
  loc_004B9360: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9366: 8985B8FEFFFF          mov var_148, eax
  loc_004B936C: EB0A                  jmp 004B9378h
  loc_004B936E: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_004B9378: 8D4DC0                lea ecx, var_40
  loc_004B937B: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B9381: 8D4DB8                lea ecx, var_48
  loc_004B9384: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B938A: 8D9570FFFFFF          lea edx, var_90
  loc_004B9390: 52                    push edx
  loc_004B9391: 8D4580                lea eax, var_80
  loc_004B9394: 50                    push eax
  loc_004B9395: 8D4D90                lea ecx, var_70
  loc_004B9398: 51                    push ecx
  loc_004B9399: 8D55A0                lea edx, var_60
  loc_004B939C: 52                    push edx
  loc_004B939D: 6A04                  push 00000004h
  loc_004B939F: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B93A5: 83C414                add esp, 00000014h
  loc_004B93A8: C745FC29000000        mov var_4, 00000029h
  loc_004B93AF: 8B4508                mov eax, arg_8
  loc_004B93B2: 8B08                  mov ecx, [eax]
  loc_004B93B4: 8B5508                mov edx, arg_8
  loc_004B93B7: 52                    push edx
  loc_004B93B8: FF9108030000          call [ecx+00000308h]
  loc_004B93BE: 50                    push eax
  loc_004B93BF: 8D45B8                lea eax, var_48
  loc_004B93C2: 50                    push eax
  loc_004B93C3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B93C9: 898500FFFFFF          mov var_100, eax
  loc_004B93CF: 6AFF                  push FFFFFFFFh
  loc_004B93D1: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B93D7: 8B11                  mov edx, [ecx]
  loc_004B93D9: 8B8500FFFFFF          mov eax, var_100
  loc_004B93DF: 50                    push eax
  loc_004B93E0: FF525C                call [edx+0000005Ch]
loc_004B93E3:   DBE2 fnclex
  loc_004B93E5: 8985FCFEFFFF          mov var_104, eax
  loc_004B93EB: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B93F2: 7D23                  jge 004B9417h
  loc_004B93F4: 6A5C                  push 0000005Ch
  loc_004B93F6: 680C054200            push 0042050Ch
  loc_004B93FB: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9401: 51                    push ecx
  loc_004B9402: 8B95FCFEFFFF          mov edx, var_104
  loc_004B9408: 52                    push edx
  loc_004B9409: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B940F: 8985B4FEFFFF          mov var_14C, eax
  loc_004B9415: EB0A                  jmp 004B9421h
  loc_004B9417: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_004B9421: 8D4DB8                lea ecx, var_48
  loc_004B9424: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B942A: C745FC2B000000        mov var_4, 0000002Bh
  loc_004B9431: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_004B9438: 751C                  jnz 004B9456h
  loc_004B943A: 68A8C04D00            push 004DC0A8h
  loc_004B943F: 6854964100            push 00419654h
  loc_004B9444: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B944A: C785B0FEFFFFA8C04D00  mov var_150, 004DC0A8h
  loc_004B9454: EB0A                  jmp 004B9460h
  loc_004B9456: C785B0FEFFFFA8C04D00  mov var_150, 004DC0A8h
  loc_004B9460: 8B85B0FEFFFF          mov eax, var_150
  loc_004B9466: 8B08                  mov ecx, [eax]
  loc_004B9468: 898D00FFFFFF          mov var_100, ecx
  loc_004B946E: C745A804000280        mov var_58, 80020004h
  loc_004B9475: C745A00A000000        mov var_60, 0000000Ah
  loc_004B947C: 8D4DA0                lea ecx, var_60
  loc_004B947F: FF1510134000          call [00401310h] ; __vbaFreeVarg
  loc_004B9485: 8D55B8                lea edx, var_48
  loc_004B9488: 52                    push edx
  loc_004B9489: 6AFF                  push FFFFFFFFh
  loc_004B948B: 8D45A0                lea eax, var_60
  loc_004B948E: 50                    push eax
  loc_004B948F: 68E80C4200            push 00420CE8h ; "UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = "
  loc_004B9494: 8B4D08                mov ecx, arg_8
  loc_004B9497: 8B5170                mov edx, [ecx+00000070h]
  loc_004B949A: 52                    push edx
  loc_004B949B: FF1524104000          call [00401024h] ; __vbaStrI4
  loc_004B94A1: 8BD0                  mov edx, eax
  loc_004B94A3: 8D4DC0                lea ecx, var_40
  loc_004B94A6: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B94AC: 50                    push eax
  loc_004B94AD: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B94B3: 8BD0                  mov edx, eax
  loc_004B94B5: 8D4DBC                lea ecx, var_44
  loc_004B94B8: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B94BE: 50                    push eax
  loc_004B94BF: 8B8500FFFFFF          mov eax, var_100
  loc_004B94C5: 8B08                  mov ecx, [eax]
  loc_004B94C7: 8B9500FFFFFF          mov edx, var_100
  loc_004B94CD: 52                    push edx
  loc_004B94CE: FF5140                call [ecx+00000040h]
loc_004B94D1:   DBE2 fnclex
  loc_004B94D3: 8985FCFEFFFF          mov var_104, eax
  loc_004B94D9: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B94E0: 7D23                  jge 004B9505h
  loc_004B94E2: 6A40                  push 00000040h
  loc_004B94E4: 68448F4100            push 00418F44h
  loc_004B94E9: 8B8500FFFFFF          mov eax, var_100
  loc_004B94EF: 50                    push eax
  loc_004B94F0: 8B8DFCFEFFFF          mov ecx, var_104
  loc_004B94F6: 51                    push ecx
  loc_004B94F7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B94FD: 8985ACFEFFFF          mov var_154, eax
  loc_004B9503: EB0A                  jmp 004B950Fh
  loc_004B9505: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_004B950F: 8D55BC                lea edx, var_44
  loc_004B9512: 52                    push edx
  loc_004B9513: 8D45C0                lea eax, var_40
  loc_004B9516: 50                    push eax
  loc_004B9517: 6A02                  push 00000002h
  loc_004B9519: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B951F: 83C40C                add esp, 0000000Ch
  loc_004B9522: 8D4DB8                lea ecx, var_48
  loc_004B9525: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B952B: 8D4DA0                lea ecx, var_60
  loc_004B952E: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004B9534: C745FC2D000000        mov var_4, 0000002Dh
  loc_004B953B: B902000000            mov ecx, 00000002h
  loc_004B9540: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_004B9546: 6689850CFFFFFF        mov var_F4, ax
  loc_004B954D: 8D8D0CFFFFFF          lea ecx, var_F4
  loc_004B9553: 51                    push ecx
  loc_004B9554: 8D55C8                lea edx, var_38
  loc_004B9557: 52                    push edx
  loc_004B9558: E8D39CFEFF            call 004A3230h
  loc_004B955D: C745FC2F000000        mov var_4, 0000002Fh
  loc_004B9564: 8B4508                mov eax, arg_8
  loc_004B9567: 8B08                  mov ecx, [eax]
  loc_004B9569: 8B5508                mov edx, arg_8
  loc_004B956C: 52                    push edx
  loc_004B956D: FF91C8070000          call [ecx+000007C8h]
  loc_004B9573: C745FC31000000        mov var_4, 00000031h
  loc_004B957A: 66C7850CFFFFFF0000    mov var_F4, 0000h
  loc_004B9583: 8D8508FFFFFF          lea eax, var_F8
  loc_004B9589: 50                    push eax
  loc_004B958A: 8D8D0CFFFFFF          lea ecx, var_F4
  loc_004B9590: 51                    push ecx
  loc_004B9591: 8B5508                mov edx, arg_8
  loc_004B9594: 8B02                  mov eax, [edx]
  loc_004B9596: 8B4D08                mov ecx, arg_8
  loc_004B9599: 51                    push ecx
  loc_004B959A: FF905C070000          call [eax+0000075Ch]
  loc_004B95A0: 0FBF9508FFFFFF        movsx edx, var_F8
  loc_004B95A7: 85D2                  test edx, edx
  loc_004B95A9: 7416                  jz 004B95C1h
  loc_004B95AB: C745FC33000000        mov var_4, 00000033h
  loc_004B95B2: 8B4508                mov eax, arg_8
  loc_004B95B5: 8B08                  mov ecx, [eax]
  loc_004B95B7: 8B5508                mov edx, arg_8
  loc_004B95BA: 52                    push edx
  loc_004B95BB: FF9168070000          call [ecx+00000768h]
  loc_004B95C1: E9A5050000            jmp 004B9B6Bh
  loc_004B95C6: C745FC3B000000        mov var_4, 0000003Bh
  loc_004B95CD: 8B4508                mov eax, arg_8
  loc_004B95D0: 8B08                  mov ecx, [eax]
  loc_004B95D2: 8B5508                mov edx, arg_8
  loc_004B95D5: 52                    push edx
  loc_004B95D6: FF9108030000          call [ecx+00000308h]
  loc_004B95DC: 50                    push eax
  loc_004B95DD: 8D45B8                lea eax, var_48
  loc_004B95E0: 50                    push eax
  loc_004B95E1: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B95E7: 898500FFFFFF          mov var_100, eax
  loc_004B95ED: 6A00                  push 00000000h
  loc_004B95EF: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B95F5: 8B11                  mov edx, [ecx]
  loc_004B95F7: 8B8500FFFFFF          mov eax, var_100
  loc_004B95FD: 50                    push eax
  loc_004B95FE: FF525C                call [edx+0000005Ch]
loc_004B9601:   DBE2 fnclex
  loc_004B9603: 8985FCFEFFFF          mov var_104, eax
  loc_004B9609: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B9610: 7D23                  jge 004B9635h
  loc_004B9612: 6A5C                  push 0000005Ch
  loc_004B9614: 680C054200            push 0042050Ch
  loc_004B9619: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B961F: 51                    push ecx
  loc_004B9620: 8B95FCFEFFFF          mov edx, var_104
  loc_004B9626: 52                    push edx
  loc_004B9627: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B962D: 8985A8FEFFFF          mov var_158, eax
  loc_004B9633: EB0A                  jmp 004B963Fh
  loc_004B9635: C785A8FEFFFF00000000  mov var_158, 00000000h
  loc_004B963F: 8D4DB8                lea ecx, var_48
  loc_004B9642: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B9648: C745FC3D000000        mov var_4, 0000003Dh
  loc_004B964F: 8B4508                mov eax, arg_8
  loc_004B9652: 66C74038FFFF          mov [eax+00000038h], FFFFFFh
  loc_004B9658: C745FC3F000000        mov var_4, 0000003Fh
  loc_004B965F: C78558FFFFFFFFFFFFFF  mov var_A8, FFFFFFFFh
  loc_004B9669: C78550FFFFFF0B000000  mov var_B0, 0000000Bh
  loc_004B9673: B810000000            mov eax, 00000010h
  loc_004B9678: E81330F5FF            call 0040C690h ; __vbaChkstk
  loc_004B967D: 8BCC                  mov ecx, esp
  loc_004B967F: 8B9550FFFFFF          mov edx, var_B0
  loc_004B9685: 8911                  mov [ecx], edx
  loc_004B9687: 8B8554FFFFFF          mov eax, var_AC
  loc_004B968D: 894104                mov [ecx+00000004h], eax
  loc_004B9690: 8B9558FFFFFF          mov edx, var_A8
  loc_004B9696: 895108                mov [ecx+00000008h], edx
  loc_004B9699: 8B855CFFFFFF          mov eax, var_A4
  loc_004B969F: 89410C                mov [ecx+0000000Ch], eax
  loc_004B96A2: 680D000180            push 8001000Dh
  loc_004B96A7: 8B4D08                mov ecx, arg_8
  loc_004B96AA: 8B11                  mov edx, [ecx]
  loc_004B96AC: 8B4508                mov eax, arg_8
  loc_004B96AF: 50                    push eax
  loc_004B96B0: FF9208040000          call [edx+00000408h]
  loc_004B96B6: 50                    push eax
  loc_004B96B7: 8D4DB8                lea ecx, var_48
  loc_004B96BA: 51                    push ecx
  loc_004B96BB: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B96C1: 50                    push eax
  loc_004B96C2: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004B96C8: 8D4DB8                lea ecx, var_48
  loc_004B96CB: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B96D1: C745FC41000000        mov var_4, 00000041h
  loc_004B96D8: C78558FFFFFFFFFFFFFF  mov var_A8, FFFFFFFFh
  loc_004B96E2: C78550FFFFFF0B000000  mov var_B0, 0000000Bh
  loc_004B96EC: B810000000            mov eax, 00000010h
  loc_004B96F1: E89A2FF5FF            call 0040C690h ; __vbaChkstk
  loc_004B96F6: 8BD4                  mov edx, esp
  loc_004B96F8: 8B8550FFFFFF          mov eax, var_B0
  loc_004B96FE: 8902                  mov [edx], eax
  loc_004B9700: 8B8D54FFFFFF          mov ecx, var_AC
  loc_004B9706: 894A04                mov [edx+00000004h], ecx
  loc_004B9709: 8B8558FFFFFF          mov eax, var_A8
  loc_004B970F: 894208                mov [edx+00000008h], eax
  loc_004B9712: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_004B9718: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B971B: 680D000180            push 8001000Dh
  loc_004B9720: 8B5508                mov edx, arg_8
  loc_004B9723: 8B02                  mov eax, [edx]
  loc_004B9725: 8B4D08                mov ecx, arg_8
  loc_004B9728: 51                    push ecx
  loc_004B9729: FF90C8030000          call [eax+000003C8h]
  loc_004B972F: 50                    push eax
  loc_004B9730: 8D55B8                lea edx, var_48
  loc_004B9733: 52                    push edx
  loc_004B9734: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B973A: 50                    push eax
  loc_004B973B: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004B9741: 8D4DB8                lea ecx, var_48
  loc_004B9744: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B974A: C745FC43000000        mov var_4, 00000043h
  loc_004B9751: B903000000            mov ecx, 00000003h
  loc_004B9756: FF15A8114000          call [004011A8h] ; __vbaI2I4
  loc_004B975C: 6689850CFFFFFF        mov var_F4, ax
  loc_004B9763: 8D850CFFFFFF          lea eax, var_F4
  loc_004B9769: 50                    push eax
  loc_004B976A: 8B4D08                mov ecx, arg_8
  loc_004B976D: 83C14C                add ecx, 0000004Ch
  loc_004B9770: 51                    push ecx
  loc_004B9771: E8BA9AFEFF            call 004A3230h
  loc_004B9776: C745FC45000000        mov var_4, 00000045h
  loc_004B977D: 8B5508                mov edx, arg_8
  loc_004B9780: 8B02                  mov eax, [edx]
  loc_004B9782: 8B4D08                mov ecx, arg_8
  loc_004B9785: 51                    push ecx
  loc_004B9786: FF909C070000          call [eax+0000079Ch]
  loc_004B978C: C745FC47000000        mov var_4, 00000047h
  loc_004B9793: 8B5508                mov edx, arg_8
  loc_004B9796: 8B02                  mov eax, [edx]
  loc_004B9798: 8B4D08                mov ecx, arg_8
  loc_004B979B: 51                    push ecx
  loc_004B979C: FF90C4070000          call [eax+000007C4h]
  loc_004B97A2: C745FC49000000        mov var_4, 00000049h
  loc_004B97A9: 8B5508                mov edx, arg_8
  loc_004B97AC: 8B02                  mov eax, [edx]
  loc_004B97AE: 8B4D08                mov ecx, arg_8
  loc_004B97B1: 51                    push ecx
  loc_004B97B2: FF90A0070000          call [eax+000007A0h]
  loc_004B97B8: C745FC4B000000        mov var_4, 0000004Bh
  loc_004B97BF: 8B5508                mov edx, arg_8
  loc_004B97C2: 8B02                  mov eax, [edx]
  loc_004B97C4: 8B4D08                mov ecx, arg_8
  loc_004B97C7: 51                    push ecx
  loc_004B97C8: FF900C030000          call [eax+0000030Ch]
  loc_004B97CE: 50                    push eax
  loc_004B97CF: 8D55B8                lea edx, var_48
  loc_004B97D2: 52                    push edx
  loc_004B97D3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B97D9: 898500FFFFFF          mov var_100, eax
  loc_004B97DF: 6AFF                  push FFFFFFFFh
  loc_004B97E1: 8B8500FFFFFF          mov eax, var_100
  loc_004B97E7: 8B08                  mov ecx, [eax]
  loc_004B97E9: 8B9500FFFFFF          mov edx, var_100
  loc_004B97EF: 52                    push edx
  loc_004B97F0: FF515C                call [ecx+0000005Ch]
loc_004B97F3:   DBE2 fnclex
  loc_004B97F5: 8985FCFEFFFF          mov var_104, eax
  loc_004B97FB: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B9802: 7D23                  jge 004B9827h
  loc_004B9804: 6A5C                  push 0000005Ch
  loc_004B9806: 680C054200            push 0042050Ch
  loc_004B980B: 8B8500FFFFFF          mov eax, var_100
  loc_004B9811: 50                    push eax
  loc_004B9812: 8B8DFCFEFFFF          mov ecx, var_104
  loc_004B9818: 51                    push ecx
  loc_004B9819: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B981F: 8985A4FEFFFF          mov var_15C, eax
  loc_004B9825: EB0A                  jmp 004B9831h
  loc_004B9827: C785A4FEFFFF00000000  mov var_15C, 00000000h
  loc_004B9831: 8D4DB8                lea ecx, var_48
  loc_004B9834: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B983A: C745FC4D000000        mov var_4, 0000004Dh
  loc_004B9841: 8B5508                mov edx, arg_8
  loc_004B9844: 8B02                  mov eax, [edx]
  loc_004B9846: 8B4D08                mov ecx, arg_8
  loc_004B9849: 51                    push ecx
  loc_004B984A: FF9090030000          call [eax+00000390h]
  loc_004B9850: 50                    push eax
  loc_004B9851: 8D55B8                lea edx, var_48
  loc_004B9854: 52                    push edx
  loc_004B9855: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B985B: 898500FFFFFF          mov var_100, eax
  loc_004B9861: C78548FFFFFF20054200  mov var_B8, 00420520h ; "Rodada Nº "
  loc_004B986B: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004B9875: 66C7850CFFFFFF0300    mov var_F4, 0003h
  loc_004B987E: 8B4508                mov eax, arg_8
  loc_004B9881: 83C074                add eax, 00000074h
  loc_004B9884: 898558FFFFFF          mov var_A8, eax
  loc_004B988A: C78550FFFFFF02400000  mov var_B0, 00004002h
  loc_004B9894: 8D8D0CFFFFFF          lea ecx, var_F4
  loc_004B989A: 51                    push ecx
  loc_004B989B: 8D9550FFFFFF          lea edx, var_B0
  loc_004B98A1: 52                    push edx
  loc_004B98A2: 8D45A0                lea eax, var_60
  loc_004B98A5: 50                    push eax
  loc_004B98A6: E86544FFFF            call 004ADD10h
  loc_004B98AB: 8D8D40FFFFFF          lea ecx, var_C0
  loc_004B98B1: 51                    push ecx
  loc_004B98B2: 8D55A0                lea edx, var_60
  loc_004B98B5: 52                    push edx
  loc_004B98B6: 8D4590                lea eax, var_70
  loc_004B98B9: 50                    push eax
  loc_004B98BA: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B98C0: 50                    push eax
  loc_004B98C1: 8D4DC0                lea ecx, var_40
  loc_004B98C4: 51                    push ecx
  loc_004B98C5: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004B98CB: 50                    push eax
  loc_004B98CC: 8B9500FFFFFF          mov edx, var_100
  loc_004B98D2: 8B02                  mov eax, [edx]
  loc_004B98D4: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B98DA: 51                    push ecx
  loc_004B98DB: FF5054                call [eax+00000054h]
loc_004B98DE:   DBE2 fnclex
  loc_004B98E0: 8985FCFEFFFF          mov var_104, eax
  loc_004B98E6: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B98ED: 7D23                  jge 004B9912h
  loc_004B98EF: 6A54                  push 00000054h
  loc_004B98F1: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B98F6: 8B9500FFFFFF          mov edx, var_100
  loc_004B98FC: 52                    push edx
  loc_004B98FD: 8B85FCFEFFFF          mov eax, var_104
  loc_004B9903: 50                    push eax
  loc_004B9904: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B990A: 8985A0FEFFFF          mov var_160, eax
  loc_004B9910: EB0A                  jmp 004B991Ch
  loc_004B9912: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_004B991C: 8D4DC0                lea ecx, var_40
  loc_004B991F: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B9925: 8D4DB8                lea ecx, var_48
  loc_004B9928: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B992E: 8D4D90                lea ecx, var_70
  loc_004B9931: 51                    push ecx
  loc_004B9932: 8D55A0                lea edx, var_60
  loc_004B9935: 52                    push edx
  loc_004B9936: 6A02                  push 00000002h
  loc_004B9938: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B993E: 83C40C                add esp, 0000000Ch
  loc_004B9941: E925020000            jmp 004B9B6Bh
  loc_004B9946: C745FC51000000        mov var_4, 00000051h
  loc_004B994D: 8B4508                mov eax, arg_8
  loc_004B9950: 8B08                  mov ecx, [eax]
  loc_004B9952: 8B5508                mov edx, arg_8
  loc_004B9955: 52                    push edx
  loc_004B9956: FF9190030000          call [ecx+00000390h]
  loc_004B995C: 50                    push eax
  loc_004B995D: 8D45B8                lea eax, var_48
  loc_004B9960: 50                    push eax
  loc_004B9961: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9967: 898500FFFFFF          mov var_100, eax
  loc_004B996D: C78548FFFFFF20054200  mov var_B8, 00420520h ; "Rodada Nº "
  loc_004B9977: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004B9981: 66C7850CFFFFFF0300    mov var_F4, 0003h
  loc_004B998A: 8B4D08                mov ecx, arg_8
  loc_004B998D: 83C174                add ecx, 00000074h
  loc_004B9990: 898D58FFFFFF          mov var_A8, ecx
  loc_004B9996: C78550FFFFFF02400000  mov var_B0, 00004002h
  loc_004B99A0: 8D950CFFFFFF          lea edx, var_F4
  loc_004B99A6: 52                    push edx
  loc_004B99A7: 8D8550FFFFFF          lea eax, var_B0
  loc_004B99AD: 50                    push eax
  loc_004B99AE: 8D4DA0                lea ecx, var_60
  loc_004B99B1: 51                    push ecx
  loc_004B99B2: E85943FFFF            call 004ADD10h
  loc_004B99B7: C78538FFFFFF640D4200  mov var_C8, 00420D64h ; " - "
  loc_004B99C1: C78530FFFFFF08000000  mov var_D0, 00000008h
  loc_004B99CB: 8B55C4                mov edx, var_3C
  loc_004B99CE: 899528FFFFFF          mov var_D8, edx
  loc_004B99D4: C78520FFFFFF08000000  mov var_E0, 00000008h
  loc_004B99DE: C78518FFFFFF700D4200  mov var_E8, 00420D70h ; " p/o início do sorteio"
  loc_004B99E8: C78510FFFFFF08000000  mov var_F0, 00000008h
  loc_004B99F2: 8D8540FFFFFF          lea eax, var_C0
  loc_004B99F8: 50                    push eax
  loc_004B99F9: 8D4DA0                lea ecx, var_60
  loc_004B99FC: 51                    push ecx
  loc_004B99FD: 8D5590                lea edx, var_70
  loc_004B9A00: 52                    push edx
  loc_004B9A01: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B9A07: 50                    push eax
  loc_004B9A08: 8D8530FFFFFF          lea eax, var_D0
  loc_004B9A0E: 50                    push eax
  loc_004B9A0F: 8D4D80                lea ecx, var_80
  loc_004B9A12: 51                    push ecx
  loc_004B9A13: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B9A19: 50                    push eax
  loc_004B9A1A: 8D9520FFFFFF          lea edx, var_E0
  loc_004B9A20: 52                    push edx
  loc_004B9A21: 8D8570FFFFFF          lea eax, var_90
  loc_004B9A27: 50                    push eax
  loc_004B9A28: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B9A2E: 50                    push eax
  loc_004B9A2F: 8D8D10FFFFFF          lea ecx, var_F0
  loc_004B9A35: 51                    push ecx
  loc_004B9A36: 8D9560FFFFFF          lea edx, var_A0
  loc_004B9A3C: 52                    push edx
  loc_004B9A3D: FF156C124000          call [0040126Ch] ; __vbaVarCat
  loc_004B9A43: 50                    push eax
  loc_004B9A44: 8D45C0                lea eax, var_40
  loc_004B9A47: 50                    push eax
  loc_004B9A48: FF1568124000          call [00401268h] ; __vbaStrVarVal
  loc_004B9A4E: 50                    push eax
  loc_004B9A4F: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9A55: 8B11                  mov edx, [ecx]
  loc_004B9A57: 8B8500FFFFFF          mov eax, var_100
  loc_004B9A5D: 50                    push eax
  loc_004B9A5E: FF5254                call [edx+00000054h]
loc_004B9A61:   DBE2 fnclex
  loc_004B9A63: 8985FCFEFFFF          mov var_104, eax
  loc_004B9A69: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B9A70: 7D23                  jge 004B9A95h
  loc_004B9A72: 6A54                  push 00000054h
  loc_004B9A74: 686C9F4100            push 00419F6Ch ; "仙㎭暙ᇏಷꨀ怀鏓0"
  loc_004B9A79: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9A7F: 51                    push ecx
  loc_004B9A80: 8B95FCFEFFFF          mov edx, var_104
  loc_004B9A86: 52                    push edx
  loc_004B9A87: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9A8D: 89859CFEFFFF          mov var_164, eax
  loc_004B9A93: EB0A                  jmp 004B9A9Fh
  loc_004B9A95: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_004B9A9F: 8D4DC0                lea ecx, var_40
  loc_004B9AA2: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B9AA8: 8D4DB8                lea ecx, var_48
  loc_004B9AAB: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B9AB1: 8D8560FFFFFF          lea eax, var_A0
  loc_004B9AB7: 50                    push eax
  loc_004B9AB8: 8D8D70FFFFFF          lea ecx, var_90
  loc_004B9ABE: 51                    push ecx
  loc_004B9ABF: 8D5580                lea edx, var_80
  loc_004B9AC2: 52                    push edx
  loc_004B9AC3: 8D4590                lea eax, var_70
  loc_004B9AC6: 50                    push eax
  loc_004B9AC7: 8D4DA0                lea ecx, var_60
  loc_004B9ACA: 51                    push ecx
  loc_004B9ACB: 6A05                  push 00000005h
  loc_004B9ACD: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B9AD3: 83C418                add esp, 00000018h
  loc_004B9AD6: C745FC53000000        mov var_4, 00000053h
  loc_004B9ADD: 8B5508                mov edx, arg_8
  loc_004B9AE0: 83C270                add edx, 00000070h
  loc_004B9AE3: 52                    push edx
  loc_004B9AE4: E8471EFFFF            call 004AB930h
  loc_004B9AE9: C745FC56000000        mov var_4, 00000056h
  loc_004B9AF0: 8B4508                mov eax, arg_8
  loc_004B9AF3: 8B08                  mov ecx, [eax]
  loc_004B9AF5: 8B5508                mov edx, arg_8
  loc_004B9AF8: 52                    push edx
  loc_004B9AF9: FF9108030000          call [ecx+00000308h]
  loc_004B9AFF: 50                    push eax
  loc_004B9B00: 8D45B8                lea eax, var_48
  loc_004B9B03: 50                    push eax
  loc_004B9B04: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9B0A: 898500FFFFFF          mov var_100, eax
  loc_004B9B10: 6AFF                  push FFFFFFFFh
  loc_004B9B12: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9B18: 8B11                  mov edx, [ecx]
  loc_004B9B1A: 8B8500FFFFFF          mov eax, var_100
  loc_004B9B20: 50                    push eax
  loc_004B9B21: FF525C                call [edx+0000005Ch]
loc_004B9B24:   DBE2 fnclex
  loc_004B9B26: 8985FCFEFFFF          mov var_104, eax
  loc_004B9B2C: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B9B33: 7D23                  jge 004B9B58h
  loc_004B9B35: 6A5C                  push 0000005Ch
  loc_004B9B37: 680C054200            push 0042050Ch
  loc_004B9B3C: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9B42: 51                    push ecx
  loc_004B9B43: 8B95FCFEFFFF          mov edx, var_104
  loc_004B9B49: 52                    push edx
  loc_004B9B4A: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9B50: 898598FEFFFF          mov var_168, eax
  loc_004B9B56: EB0A                  jmp 004B9B62h
  loc_004B9B58: C78598FEFFFF00000000  mov var_168, 00000000h
  loc_004B9B62: 8D4DB8                lea ecx, var_48
  loc_004B9B65: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B9B6B: E909020000            jmp 004B9D79h
  loc_004B9B70: C745FC5D000000        mov var_4, 0000005Dh
  loc_004B9B77: BA500C4200            mov edx, 00420C50h ; "tmrIniSorteio_Timer"
  loc_004B9B7C: 8D4DBC                lea ecx, var_44
  loc_004B9B7F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B9B85: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004B9B8A: 8D4DC0                lea ecx, var_40
  loc_004B9B8D: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B9B93: 8D45BC                lea eax, var_44
  loc_004B9B96: 50                    push eax
  loc_004B9B97: 8D4DC0                lea ecx, var_40
  loc_004B9B9A: 51                    push ecx
  loc_004B9B9B: E830EE0100            call 004D89D0h
  loc_004B9BA0: 8985E4FEFFFF          mov var_11C, eax
  loc_004B9BA6: 8D55BC                lea edx, var_44
  loc_004B9BA9: 52                    push edx
  loc_004B9BAA: 8D45C0                lea eax, var_40
  loc_004B9BAD: 50                    push eax
  loc_004B9BAE: 6A02                  push 00000002h
  loc_004B9BB0: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B9BB6: 83C40C                add esp, 0000000Ch
  loc_004B9BB9: 8B8DE4FEFFFF          mov ecx, var_11C
  loc_004B9BBF: 898D94FEFFFF          mov var_16C, ecx
  loc_004B9BC5: 83BD94FEFFFF03        cmp var_16C, 00000003h
  loc_004B9BCC: 7424                  jz 004B9BF2h
  loc_004B9BCE: 83BD94FEFFFF04        cmp var_16C, 00000004h
  loc_004B9BD5: 0F847E010000          jz 004B9D59h
  loc_004B9BDB: 83BD94FEFFFF05        cmp var_16C, 00000005h
  loc_004B9BE2: 0F8482010000          jz 004B9D6Ah
  loc_004B9BE8: E98C010000            jmp 004B9D79h
  loc_004B9BED: E987010000            jmp 004B9D79h
  loc_004B9BF2: C745FC5F000000        mov var_4, 0000005Fh
  loc_004B9BF9: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B9BFF: 50                    push eax
  loc_004B9C00: 8D55B4                lea edx, var_4C
  loc_004B9C03: 52                    push edx
  loc_004B9C04: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9C0A: 8985F8FEFFFF          mov var_108, eax
  loc_004B9C10: C78578FFFFFF04000280  mov var_88, 80020004h
  loc_004B9C1A: C78570FFFFFF0A000000  mov var_90, 0000000Ah
  loc_004B9C24: C7458804000280        mov var_78, 80020004h
  loc_004B9C2B: C745800A000000        mov var_80, 0000000Ah
  loc_004B9C32: C7459804000280        mov var_68, 80020004h
  loc_004B9C39: C745900A000000        mov var_70, 0000000Ah
  loc_004B9C40: C745A804000280        mov var_58, 80020004h
  loc_004B9C47: C745A00A000000        mov var_60, 0000000Ah
  loc_004B9C4E: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B9C54: 50                    push eax
  loc_004B9C55: 8D45B8                lea eax, var_48
  loc_004B9C58: 50                    push eax
  loc_004B9C59: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B9C5F: 898500FFFFFF          mov var_100, eax
  loc_004B9C65: 8D8D04FFFFFF          lea ecx, var_FC
  loc_004B9C6B: 51                    push ecx
  loc_004B9C6C: 8B9500FFFFFF          mov edx, var_100
  loc_004B9C72: 8B02                  mov eax, [edx]
  loc_004B9C74: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B9C7A: 51                    push ecx
  loc_004B9C7B: FF501C                call [eax+0000001Ch]
loc_004B9C7E:   DBE2 fnclex
  loc_004B9C80: 8985FCFEFFFF          mov var_104, eax
  loc_004B9C86: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B9C8D: 7D23                  jge 004B9CB2h
  loc_004B9C8F: 6A1C                  push 0000001Ch
  loc_004B9C91: 68D4884100            push 004188D4h
  loc_004B9C96: 8B9500FFFFFF          mov edx, var_100
  loc_004B9C9C: 52                    push edx
  loc_004B9C9D: 8B85FCFEFFFF          mov eax, var_104
  loc_004B9CA3: 50                    push eax
  loc_004B9CA4: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9CAA: 898590FEFFFF          mov var_170, eax
  loc_004B9CB0: EB0A                  jmp 004B9CBCh
  loc_004B9CB2: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_004B9CBC: 8D8D70FFFFFF          lea ecx, var_90
  loc_004B9CC2: 51                    push ecx
  loc_004B9CC3: 8D5580                lea edx, var_80
  loc_004B9CC6: 52                    push edx
  loc_004B9CC7: 8D4590                lea eax, var_70
  loc_004B9CCA: 50                    push eax
  loc_004B9CCB: 8D4DA0                lea ecx, var_60
  loc_004B9CCE: 51                    push ecx
  loc_004B9CCF: 8B9504FFFFFF          mov edx, var_FC
  loc_004B9CD5: 52                    push edx
  loc_004B9CD6: 8B85F8FEFFFF          mov eax, var_108
  loc_004B9CDC: 8B08                  mov ecx, [eax]
  loc_004B9CDE: 8B95F8FEFFFF          mov edx, var_108
  loc_004B9CE4: 52                    push edx
  loc_004B9CE5: FF5144                call [ecx+00000044h]
loc_004B9CE8:   DBE2 fnclex
  loc_004B9CEA: 8985F4FEFFFF          mov var_10C, eax
  loc_004B9CF0: 83BDF4FEFFFF00        cmp var_10C, 00000000h
  loc_004B9CF7: 7D23                  jge 004B9D1Ch
  loc_004B9CF9: 6A44                  push 00000044h
  loc_004B9CFB: 68D4884100            push 004188D4h
  loc_004B9D00: 8B85F8FEFFFF          mov eax, var_108
  loc_004B9D06: 50                    push eax
  loc_004B9D07: 8B8DF4FEFFFF          mov ecx, var_10C
  loc_004B9D0D: 51                    push ecx
  loc_004B9D0E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B9D14: 89858CFEFFFF          mov var_174, eax
  loc_004B9D1A: EB0A                  jmp 004B9D26h
  loc_004B9D1C: C7858CFEFFFF00000000  mov var_174, 00000000h
  loc_004B9D26: 8D55B4                lea edx, var_4C
  loc_004B9D29: 52                    push edx
  loc_004B9D2A: 8D45B8                lea eax, var_48
  loc_004B9D2D: 50                    push eax
  loc_004B9D2E: 6A02                  push 00000002h
  loc_004B9D30: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B9D36: 83C40C                add esp, 0000000Ch
  loc_004B9D39: 8D8D70FFFFFF          lea ecx, var_90
  loc_004B9D3F: 51                    push ecx
  loc_004B9D40: 8D5580                lea edx, var_80
  loc_004B9D43: 52                    push edx
  loc_004B9D44: 8D4590                lea eax, var_70
  loc_004B9D47: 50                    push eax
  loc_004B9D48: 8D4DA0                lea ecx, var_60
  loc_004B9D4B: 51                    push ecx
  loc_004B9D4C: 6A04                  push 00000004h
  loc_004B9D4E: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B9D54: 83C414                add esp, 00000014h
  loc_004B9D57: EB20                  jmp 004B9D79h
  loc_004B9D59: C745FC61000000        mov var_4, 00000061h
  loc_004B9D60: 6AFE                  push FFFFFFFEh
  loc_004B9D62: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B9D68: EB0F                  jmp 004B9D79h
  loc_004B9D6A: C745FC63000000        mov var_4, 00000063h
  loc_004B9D71: 6AFF                  push FFFFFFFFh
  loc_004B9D73: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B9D79: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B9D7F: 9B                    fwait
  loc_004B9D80: 68EA9D4B00            push 004B9DEAh ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_004B9D85: EB50                  jmp 004B9DD7h
  loc_004B9D87: 8D55BC                lea edx, var_44
  loc_004B9D8A: 52                    push edx
  loc_004B9D8B: 8D45C0                lea eax, var_40
  loc_004B9D8E: 50                    push eax
  loc_004B9D8F: 6A02                  push 00000002h
  loc_004B9D91: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B9D97: 83C40C                add esp, 0000000Ch
  loc_004B9D9A: 8D4DB0                lea ecx, var_50
  loc_004B9D9D: 51                    push ecx
  loc_004B9D9E: 8D55B4                lea edx, var_4C
  loc_004B9DA1: 52                    push edx
  loc_004B9DA2: 8D45B8                lea eax, var_48
  loc_004B9DA5: 50                    push eax
  loc_004B9DA6: 6A03                  push 00000003h
  loc_004B9DA8: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B9DAE: 83C410                add esp, 00000010h
  loc_004B9DB1: 8D8D60FFFFFF          lea ecx, var_A0
  loc_004B9DB7: 51                    push ecx
  loc_004B9DB8: 8D9570FFFFFF          lea edx, var_90
  loc_004B9DBE: 52                    push edx
  loc_004B9DBF: 8D4580                lea eax, var_80
  loc_004B9DC2: 50                    push eax
  loc_004B9DC3: 8D4D90                lea ecx, var_70
  loc_004B9DC6: 51                    push ecx
  loc_004B9DC7: 8D55A0                lea edx, var_60
  loc_004B9DCA: 52                    push edx
  loc_004B9DCB: 6A05                  push 00000005h
  loc_004B9DCD: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B9DD3: 83C418                add esp, 00000018h
loc_004B9DD6:   C3 ret
  loc_004B9DD7: 8D4DDC                lea ecx, var_24
  loc_004B9DDA: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004B9DE0: 8D4DC4                lea ecx, var_3C
  loc_004B9DE3: FF15A8134000          call [004013A8h] ; __vbaFreeStr
loc_004B9DE9:   C3 ret
  loc_004B9DEA: 8B4508                mov eax, arg_8
  loc_004B9DED: 8B08                  mov ecx, [eax]
  loc_004B9DEF: 8B5508                mov edx, arg_8
  loc_004B9DF2: 52                    push edx
  loc_004B9DF3: FF5108                call [ecx+00000008h]
  loc_004B9DF6: 8B45F0                mov eax, var_10
  loc_004B9DF9: 8B4DE0                mov ecx, var_20
  loc_004B9DFC: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B9E03: 5F                    pop edi
  loc_004B9E04: 5E                    pop esi
  loc_004B9E05: 5B                    pop ebx
  loc_004B9E06: 8BE5                  mov esp, ebp
  loc_004B9E08: 5D                    pop ebp
  loc_004B9E09: C20400                retn 0004h
End Sub

Private Sub cboProgramacao_UnknownEvent_C() '4AFC20
  loc_004AFC20: 55                    push ebp
  loc_004AFC21: 8BEC                  mov ebp, esp
  loc_004AFC23: 83EC18                sub esp, 00000018h
  loc_004AFC26: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004AFC2B: 64A100000000          mov eax, fs:[00000000h]
  loc_004AFC31: 50                    push eax
  loc_004AFC32: 64892500000000        mov fs:[00000000h], esp
  loc_004AFC39: B8E0000000            mov eax, 000000E0h
  loc_004AFC3E: E84DCAF5FF            call 0040C690h ; __vbaChkstk
  loc_004AFC43: 53                    push ebx
  loc_004AFC44: 56                    push esi
  loc_004AFC45: 57                    push edi
  loc_004AFC46: 8965E8                mov var_18, esp
  loc_004AFC49: C745EC78744000        mov var_14, 00407478h
  loc_004AFC50: 8B4508                mov eax, arg_8
  loc_004AFC53: 83E001                and eax, 00000001h
  loc_004AFC56: 8945F0                mov var_10, eax
  loc_004AFC59: 8B4D08                mov ecx, arg_8
  loc_004AFC5C: 83E1FE                and ecx, FFFFFFFEh
  loc_004AFC5F: 894D08                mov arg_8, ecx
  loc_004AFC62: C745F400000000        mov var_C, 00000000h
  loc_004AFC69: 8B5508                mov edx, arg_8
  loc_004AFC6C: 8B02                  mov eax, [edx]
  loc_004AFC6E: 8B4D08                mov ecx, arg_8
  loc_004AFC71: 51                    push ecx
  loc_004AFC72: FF5004                call [eax+00000004h]
  loc_004AFC75: C745FC01000000        mov var_4, 00000001h
  loc_004AFC7C: C745FC02000000        mov var_4, 00000002h
  loc_004AFC83: 6A01                  push 00000001h
  loc_004AFC85: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004AFC8B: C745FC04000000        mov var_4, 00000004h
  loc_004AFC92: 8B5508                mov edx, arg_8
  loc_004AFC95: 8B4268                mov eax, [edx+00000068h]
  loc_004AFC98: 50                    push eax
  loc_004AFC99: 8D8D30FFFFFF          lea ecx, var_D0
  loc_004AFC9F: 51                    push ecx
  loc_004AFCA0: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004AFCA6: C745FC06000000        mov var_4, 00000006h
  loc_004AFCAD: 8D954CFFFFFF          lea edx, var_B4
  loc_004AFCB3: 52                    push edx
  loc_004AFCB4: 8B8530FFFFFF          mov eax, var_D0
  loc_004AFCBA: 8B08                  mov ecx, [eax]
  loc_004AFCBC: 8B9530FFFFFF          mov edx, var_D0
  loc_004AFCC2: 52                    push edx
  loc_004AFCC3: FF5150                call [ecx+00000050h]
loc_004AFCC6:   DBE2 fnclex
  loc_004AFCC8: 898540FFFFFF          mov var_C0, eax
  loc_004AFCCE: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_004AFCD5: 7D23                  jge 004AFCFAh
  loc_004AFCD7: 6A50                  push 00000050h
  loc_004AFCD9: 68CC9C4100            push 00419CCCh
  loc_004AFCDE: 8B8530FFFFFF          mov eax, var_D0
  loc_004AFCE4: 50                    push eax
  loc_004AFCE5: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004AFCEB: 51                    push ecx
  loc_004AFCEC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFCF2: 898514FFFFFF          mov var_EC, eax
  loc_004AFCF8: EB0A                  jmp 004AFD04h
  loc_004AFCFA: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004AFD04: 8D9548FFFFFF          lea edx, var_B8
  loc_004AFD0A: 52                    push edx
  loc_004AFD0B: 8B8530FFFFFF          mov eax, var_D0
  loc_004AFD11: 8B08                  mov ecx, [eax]
  loc_004AFD13: 8B9530FFFFFF          mov edx, var_D0
  loc_004AFD19: 52                    push edx
  loc_004AFD1A: FF5134                call [ecx+00000034h]
loc_004AFD1D:   DBE2 fnclex
  loc_004AFD1F: 89853CFFFFFF          mov var_C4, eax
  loc_004AFD25: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004AFD2C: 7D23                  jge 004AFD51h
  loc_004AFD2E: 6A34                  push 00000034h
  loc_004AFD30: 68CC9C4100            push 00419CCCh
  loc_004AFD35: 8B8530FFFFFF          mov eax, var_D0
  loc_004AFD3B: 50                    push eax
  loc_004AFD3C: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004AFD42: 51                    push ecx
  loc_004AFD43: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFD49: 898510FFFFFF          mov var_F0, eax
  loc_004AFD4F: EB0A                  jmp 004AFD5Bh
  loc_004AFD51: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_004AFD5B: 0FBF954CFFFFFF        movsx edx, var_B4
  loc_004AFD62: F7DA                  neg edx
  loc_004AFD64: 1BD2                  sbb edx, edx
  loc_004AFD66: 42                    inc edx
  loc_004AFD67: 0FBF8548FFFFFF        movsx eax, var_B8
  loc_004AFD6E: F7D8                  neg eax
  loc_004AFD70: 1BC0                  sbb eax, eax
  loc_004AFD72: 40                    inc eax
  loc_004AFD73: 0BD0                  or edx, eax
  loc_004AFD75: 85D2                  test edx, edx
  loc_004AFD77: 0F84B9000000          jz 004AFE36h
  loc_004AFD7D: C745FC08000000        mov var_4, 00000008h
  loc_004AFD84: 6A00                  push 00000000h
  loc_004AFD86: 6A09                  push 00000009h
  loc_004AFD88: 8B4D08                mov ecx, arg_8
  loc_004AFD8B: 8B11                  mov edx, [ecx]
  loc_004AFD8D: 8B4508                mov eax, arg_8
  loc_004AFD90: 50                    push eax
  loc_004AFD91: FF92A0030000          call [edx+000003A0h]
  loc_004AFD97: 50                    push eax
  loc_004AFD98: 8D4DD4                lea ecx, var_2C
  loc_004AFD9B: 51                    push ecx
  loc_004AFD9C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004AFDA2: 50                    push eax
  loc_004AFDA3: 8D55C0                lea edx, var_40
  loc_004AFDA6: 52                    push edx
  loc_004AFDA7: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004AFDAD: 83C410                add esp, 00000010h
  loc_004AFDB0: 8BC8                  mov ecx, eax
  loc_004AFDB2: B810000000            mov eax, 00000010h
  loc_004AFDB7: E8D4C8F5FF            call 0040C690h ; __vbaChkstk
  loc_004AFDBC: 8BD4                  mov edx, esp
  loc_004AFDBE: 8B01                  mov eax, [ecx]
  loc_004AFDC0: 8902                  mov [edx], eax
  loc_004AFDC2: 8B4104                mov eax, [ecx+00000004h]
  loc_004AFDC5: 894204                mov [edx+00000004h], eax
  loc_004AFDC8: 8B4108                mov eax, [ecx+00000008h]
  loc_004AFDCB: 894208                mov [edx+00000008h], eax
  loc_004AFDCE: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_004AFDD1: 894A0C                mov [edx+0000000Ch], ecx
  loc_004AFDD4: 8B9530FFFFFF          mov edx, var_D0
  loc_004AFDDA: 8B02                  mov eax, [edx]
  loc_004AFDDC: 8B8D30FFFFFF          mov ecx, var_D0
  loc_004AFDE2: 51                    push ecx
  loc_004AFDE3: FF503C                call [eax+0000003Ch]
loc_004AFDE6:   DBE2 fnclex
  loc_004AFDE8: 898540FFFFFF          mov var_C0, eax
  loc_004AFDEE: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_004AFDF5: 7D23                  jge 004AFE1Ah
  loc_004AFDF7: 6A3C                  push 0000003Ch
  loc_004AFDF9: 68CC9C4100            push 00419CCCh
  loc_004AFDFE: 8B9530FFFFFF          mov edx, var_D0
  loc_004AFE04: 52                    push edx
  loc_004AFE05: 8B8540FFFFFF          mov eax, var_C0
  loc_004AFE0B: 50                    push eax
  loc_004AFE0C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFE12: 89850CFFFFFF          mov var_F4, eax
  loc_004AFE18: EB0A                  jmp 004AFE24h
  loc_004AFE1A: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_004AFE24: 8D4DD4                lea ecx, var_2C
  loc_004AFE27: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004AFE2D: 8D4DC0                lea ecx, var_40
  loc_004AFE30: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004AFE36: C745FC0C000000        mov var_4, 0000000Ch
  loc_004AFE3D: 6A00                  push 00000000h
  loc_004AFE3F: 8D8D30FFFFFF          lea ecx, var_D0
  loc_004AFE45: 51                    push ecx
  loc_004AFE46: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004AFE4C: E9FD010000            jmp 004B004Eh
  loc_004AFE51: C745FC0F000000        mov var_4, 0000000Fh
  loc_004AFE58: BA18044200            mov edx, 00420418h ; "cboProgramacao_CloseUp"
  loc_004AFE5D: 8D4DD8                lea ecx, var_28
  loc_004AFE60: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004AFE66: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004AFE6B: 8D4DDC                lea ecx, var_24
  loc_004AFE6E: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004AFE74: 8D55D8                lea edx, var_28
  loc_004AFE77: 52                    push edx
  loc_004AFE78: 8D45DC                lea eax, var_24
  loc_004AFE7B: 50                    push eax
  loc_004AFE7C: E84F8B0200            call 004D89D0h
  loc_004AFE81: 89852CFFFFFF          mov var_D4, eax
  loc_004AFE87: 8D4DD8                lea ecx, var_28
  loc_004AFE8A: 51                    push ecx
  loc_004AFE8B: 8D55DC                lea edx, var_24
  loc_004AFE8E: 52                    push edx
  loc_004AFE8F: 6A02                  push 00000002h
  loc_004AFE91: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004AFE97: 83C40C                add esp, 0000000Ch
  loc_004AFE9A: 8B852CFFFFFF          mov eax, var_D4
  loc_004AFEA0: 898508FFFFFF          mov var_F8, eax
  loc_004AFEA6: 83BD08FFFFFF03        cmp var_F8, 00000003h
  loc_004AFEAD: 7424                  jz 004AFED3h
  loc_004AFEAF: 83BD08FFFFFF04        cmp var_F8, 00000004h
  loc_004AFEB6: 0F8472010000          jz 004B002Eh
  loc_004AFEBC: 83BD08FFFFFF05        cmp var_F8, 00000005h
  loc_004AFEC3: 0F8476010000          jz 004B003Fh
  loc_004AFEC9: E980010000            jmp 004B004Eh
  loc_004AFECE: E97B010000            jmp 004B004Eh
  loc_004AFED3: C745FC11000000        mov var_4, 00000011h
  loc_004AFEDA: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004AFEE0: 50                    push eax
  loc_004AFEE1: 8D4DD0                lea ecx, var_30
  loc_004AFEE4: 51                    push ecx
  loc_004AFEE5: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004AFEEB: 898538FFFFFF          mov var_C8, eax
  loc_004AFEF1: C7459804000280        mov var_68, 80020004h
  loc_004AFEF8: C745900A000000        mov var_70, 0000000Ah
  loc_004AFEFF: C745A804000280        mov var_58, 80020004h
  loc_004AFF06: C745A00A000000        mov var_60, 0000000Ah
  loc_004AFF0D: C745B804000280        mov var_48, 80020004h
  loc_004AFF14: C745B00A000000        mov var_50, 0000000Ah
  loc_004AFF1B: C745C804000280        mov var_38, 80020004h
  loc_004AFF22: C745C00A000000        mov var_40, 0000000Ah
  loc_004AFF29: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004AFF2F: 50                    push eax
  loc_004AFF30: 8D55D4                lea edx, var_2C
  loc_004AFF33: 52                    push edx
  loc_004AFF34: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004AFF3A: 898540FFFFFF          mov var_C0, eax
  loc_004AFF40: 8D8544FFFFFF          lea eax, var_BC
  loc_004AFF46: 50                    push eax
  loc_004AFF47: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004AFF4D: 8B11                  mov edx, [ecx]
  loc_004AFF4F: 8B8540FFFFFF          mov eax, var_C0
  loc_004AFF55: 50                    push eax
  loc_004AFF56: FF521C                call [edx+0000001Ch]
loc_004AFF59:   DBE2 fnclex
  loc_004AFF5B: 89853CFFFFFF          mov var_C4, eax
  loc_004AFF61: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004AFF68: 7D23                  jge 004AFF8Dh
  loc_004AFF6A: 6A1C                  push 0000001Ch
  loc_004AFF6C: 68D4884100            push 004188D4h
  loc_004AFF71: 8B8D40FFFFFF          mov ecx, var_C0
  loc_004AFF77: 51                    push ecx
  loc_004AFF78: 8B953CFFFFFF          mov edx, var_C4
  loc_004AFF7E: 52                    push edx
  loc_004AFF7F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFF85: 898504FFFFFF          mov var_FC, eax
  loc_004AFF8B: EB0A                  jmp 004AFF97h
  loc_004AFF8D: C78504FFFFFF00000000  mov var_FC, 00000000h
  loc_004AFF97: 8D4590                lea eax, var_70
  loc_004AFF9A: 50                    push eax
  loc_004AFF9B: 8D4DA0                lea ecx, var_60
  loc_004AFF9E: 51                    push ecx
  loc_004AFF9F: 8D55B0                lea edx, var_50
  loc_004AFFA2: 52                    push edx
  loc_004AFFA3: 8D45C0                lea eax, var_40
  loc_004AFFA6: 50                    push eax
  loc_004AFFA7: 8B8D44FFFFFF          mov ecx, var_BC
  loc_004AFFAD: 51                    push ecx
  loc_004AFFAE: 8B9538FFFFFF          mov edx, var_C8
  loc_004AFFB4: 8B02                  mov eax, [edx]
  loc_004AFFB6: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004AFFBC: 51                    push ecx
  loc_004AFFBD: FF5044                call [eax+00000044h]
loc_004AFFC0:   DBE2 fnclex
  loc_004AFFC2: 898534FFFFFF          mov var_CC, eax
  loc_004AFFC8: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_004AFFCF: 7D23                  jge 004AFFF4h
  loc_004AFFD1: 6A44                  push 00000044h
  loc_004AFFD3: 68D4884100            push 004188D4h
  loc_004AFFD8: 8B9538FFFFFF          mov edx, var_C8
  loc_004AFFDE: 52                    push edx
  loc_004AFFDF: 8B8534FFFFFF          mov eax, var_CC
  loc_004AFFE5: 50                    push eax
  loc_004AFFE6: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFFEC: 898500FFFFFF          mov var_100, eax
  loc_004AFFF2: EB0A                  jmp 004AFFFEh
  loc_004AFFF4: C78500FFFFFF00000000  mov var_100, 00000000h
  loc_004AFFFE: 8D4DD0                lea ecx, var_30
  loc_004B0001: 51                    push ecx
  loc_004B0002: 8D55D4                lea edx, var_2C
  loc_004B0005: 52                    push edx
  loc_004B0006: 6A02                  push 00000002h
  loc_004B0008: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B000E: 83C40C                add esp, 0000000Ch
  loc_004B0011: 8D4590                lea eax, var_70
  loc_004B0014: 50                    push eax
  loc_004B0015: 8D4DA0                lea ecx, var_60
  loc_004B0018: 51                    push ecx
  loc_004B0019: 8D55B0                lea edx, var_50
  loc_004B001C: 52                    push edx
  loc_004B001D: 8D45C0                lea eax, var_40
  loc_004B0020: 50                    push eax
  loc_004B0021: 6A04                  push 00000004h
  loc_004B0023: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B0029: 83C414                add esp, 00000014h
  loc_004B002C: EB20                  jmp 004B004Eh
  loc_004B002E: C745FC13000000        mov var_4, 00000013h
  loc_004B0035: 6AFE                  push FFFFFFFEh
  loc_004B0037: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B003D: EB0F                  jmp 004B004Eh
  loc_004B003F: C745FC15000000        mov var_4, 00000015h
  loc_004B0046: 6AFF                  push FFFFFFFFh
  loc_004B0048: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B004E: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B0054: 68AA004B00            push 004B00AAh ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_004B0059: EB42                  jmp 004B009Dh
  loc_004B005B: 8D4DD8                lea ecx, var_28
  loc_004B005E: 51                    push ecx
  loc_004B005F: 8D55DC                lea edx, var_24
  loc_004B0062: 52                    push edx
  loc_004B0063: 6A02                  push 00000002h
  loc_004B0065: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B006B: 83C40C                add esp, 0000000Ch
  loc_004B006E: 8D45D0                lea eax, var_30
  loc_004B0071: 50                    push eax
  loc_004B0072: 8D4DD4                lea ecx, var_2C
  loc_004B0075: 51                    push ecx
  loc_004B0076: 6A02                  push 00000002h
  loc_004B0078: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B007E: 83C40C                add esp, 0000000Ch
  loc_004B0081: 8D5590                lea edx, var_70
  loc_004B0084: 52                    push edx
  loc_004B0085: 8D45A0                lea eax, var_60
  loc_004B0088: 50                    push eax
  loc_004B0089: 8D4DB0                lea ecx, var_50
  loc_004B008C: 51                    push ecx
  loc_004B008D: 8D55C0                lea edx, var_40
  loc_004B0090: 52                    push edx
  loc_004B0091: 6A04                  push 00000004h
  loc_004B0093: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B0099: 83C414                add esp, 00000014h
loc_004B009C:   C3 ret
  loc_004B009D: 8D8D30FFFFFF          lea ecx, var_D0
  loc_004B00A3: FF15AC134000          call [004013ACh] ; __vbaFreeObj
loc_004B00A9:   C3 ret
  loc_004B00AA: 8B4508                mov eax, arg_8
  loc_004B00AD: 8B08                  mov ecx, [eax]
  loc_004B00AF: 8B5508                mov edx, arg_8
  loc_004B00B2: 52                    push edx
  loc_004B00B3: FF5108                call [ecx+00000008h]
  loc_004B00B6: 8B45F0                mov eax, var_10
  loc_004B00B9: 8B4DE0                mov ecx, var_20
  loc_004B00BC: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B00C3: 5F                    pop edi
  loc_004B00C4: 5E                    pop esi
  loc_004B00C5: 5B                    pop ebx
  loc_004B00C6: 8BE5                  mov esp, ebp
  loc_004B00C8: 5D                    pop ebp
  loc_004B00C9: C20400                retn 0004h
End Sub

Private Sub cboProgramacao_UnknownEvent_10() '4B00D0
  loc_004B00D0: 55                    push ebp
  loc_004B00D1: 8BEC                  mov ebp, esp
  loc_004B00D3: 83EC18                sub esp, 00000018h
  loc_004B00D6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B00DB: 64A100000000          mov eax, fs:[00000000h]
  loc_004B00E1: 50                    push eax
  loc_004B00E2: 64892500000000        mov fs:[00000000h], esp
  loc_004B00E9: B8C8000000            mov eax, 000000C8h
  loc_004B00EE: E89DC5F5FF            call 0040C690h ; __vbaChkstk
  loc_004B00F3: 53                    push ebx
  loc_004B00F4: 56                    push esi
  loc_004B00F5: 57                    push edi
  loc_004B00F6: 8965E8                mov var_18, esp
  loc_004B00F9: C745EC48754000        mov var_14, 00407548h
  loc_004B0100: 8B4508                mov eax, arg_8
  loc_004B0103: 83E001                and eax, 00000001h
  loc_004B0106: 8945F0                mov var_10, eax
  loc_004B0109: 8B4D08                mov ecx, arg_8
  loc_004B010C: 83E1FE                and ecx, FFFFFFFEh
  loc_004B010F: 894D08                mov arg_8, ecx
  loc_004B0112: C745F400000000        mov var_C, 00000000h
  loc_004B0119: 8B5508                mov edx, arg_8
  loc_004B011C: 8B02                  mov eax, [edx]
  loc_004B011E: 8B4D08                mov ecx, arg_8
  loc_004B0121: 51                    push ecx
  loc_004B0122: FF5004                call [eax+00000004h]
  loc_004B0125: C745FC01000000        mov var_4, 00000001h
  loc_004B012C: C745FC02000000        mov var_4, 00000002h
  loc_004B0133: 6A01                  push 00000001h
  loc_004B0135: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B013B: C745FC04000000        mov var_4, 00000004h
  loc_004B0142: C74588FFFFFFFF        mov var_78, FFFFFFFFh
  loc_004B0149: C745800B000000        mov var_80, 0000000Bh
  loc_004B0150: B810000000            mov eax, 00000010h
  loc_004B0155: E836C5F5FF            call 0040C690h ; __vbaChkstk
  loc_004B015A: 8BD4                  mov edx, esp
  loc_004B015C: 8B4580                mov eax, var_80
  loc_004B015F: 8902                  mov [edx], eax
  loc_004B0161: 8B4D84                mov ecx, var_7C
  loc_004B0164: 894A04                mov [edx+00000004h], ecx
  loc_004B0167: 8B4588                mov eax, var_78
  loc_004B016A: 894208                mov [edx+00000008h], eax
  loc_004B016D: 8B4D8C                mov ecx, var_74
  loc_004B0170: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B0173: 6A0F                  push 0000000Fh
  loc_004B0175: 8B5508                mov edx, arg_8
  loc_004B0178: 8B02                  mov eax, [edx]
  loc_004B017A: 8B4D08                mov ecx, arg_8
  loc_004B017D: 51                    push ecx
  loc_004B017E: FF90A0030000          call [eax+000003A0h]
  loc_004B0184: 50                    push eax
  loc_004B0185: 8D55D4                lea edx, var_2C
  loc_004B0188: 52                    push edx
  loc_004B0189: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B018F: 50                    push eax
  loc_004B0190: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_004B0196: 8D4DD4                lea ecx, var_2C
  loc_004B0199: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B019F: E9FD010000            jmp 004B03A1h
  loc_004B01A4: C745FC07000000        mov var_4, 00000007h
  loc_004B01AB: BA4C044200            mov edx, 0042044Ch ; "cboProgramacao_KeyPress"
  loc_004B01B0: 8D4DD8                lea ecx, var_28
  loc_004B01B3: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B01B9: BA7C854100            mov edx, 0041857Ch ; "frmSorteioRandomico"
  loc_004B01BE: 8D4DDC                lea ecx, var_24
  loc_004B01C1: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_004B01C7: 8D45D8                lea eax, var_28
  loc_004B01CA: 50                    push eax
  loc_004B01CB: 8D4DDC                lea ecx, var_24
  loc_004B01CE: 51                    push ecx
  loc_004B01CF: E8FC870200            call 004D89D0h
  loc_004B01D4: 898538FFFFFF          mov var_C8, eax
  loc_004B01DA: 8D55D8                lea edx, var_28
  loc_004B01DD: 52                    push edx
  loc_004B01DE: 8D45DC                lea eax, var_24
  loc_004B01E1: 50                    push eax
  loc_004B01E2: 6A02                  push 00000002h
  loc_004B01E4: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B01EA: 83C40C                add esp, 0000000Ch
  loc_004B01ED: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004B01F3: 898D20FFFFFF          mov var_E0, ecx
  loc_004B01F9: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_004B0200: 7424                  jz 004B0226h
  loc_004B0202: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_004B0209: 0F8472010000          jz 004B0381h
  loc_004B020F: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_004B0216: 0F8476010000          jz 004B0392h
  loc_004B021C: E980010000            jmp 004B03A1h
  loc_004B0221: E97B010000            jmp 004B03A1h
  loc_004B0226: C745FC09000000        mov var_4, 00000009h
  loc_004B022D: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B0233: 50                    push eax
  loc_004B0234: 8D55D0                lea edx, var_30
  loc_004B0237: 52                    push edx
  loc_004B0238: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B023E: 898540FFFFFF          mov var_C0, eax
  loc_004B0244: C7459804000280        mov var_68, 80020004h
  loc_004B024B: C745900A000000        mov var_70, 0000000Ah
  loc_004B0252: C745A804000280        mov var_58, 80020004h
  loc_004B0259: C745A00A000000        mov var_60, 0000000Ah
  loc_004B0260: C745B804000280        mov var_48, 80020004h
  loc_004B0267: C745B00A000000        mov var_50, 0000000Ah
  loc_004B026E: C745C804000280        mov var_38, 80020004h
  loc_004B0275: C745C00A000000        mov var_40, 0000000Ah
  loc_004B027C: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004B0282: 50                    push eax
  loc_004B0283: 8D45D4                lea eax, var_2C
  loc_004B0286: 50                    push eax
  loc_004B0287: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B028D: 898548FFFFFF          mov var_B8, eax
  loc_004B0293: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_004B0299: 51                    push ecx
  loc_004B029A: 8B9548FFFFFF          mov edx, var_B8
  loc_004B02A0: 8B02                  mov eax, [edx]
  loc_004B02A2: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004B02A8: 51                    push ecx
  loc_004B02A9: FF501C                call [eax+0000001Ch]
loc_004B02AC:   DBE2 fnclex
  loc_004B02AE: 898544FFFFFF          mov var_BC, eax
  loc_004B02B4: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_004B02BB: 7D23                  jge 004B02E0h
  loc_004B02BD: 6A1C                  push 0000001Ch
  loc_004B02BF: 68D4884100            push 004188D4h
  loc_004B02C4: 8B9548FFFFFF          mov edx, var_B8
  loc_004B02CA: 52                    push edx
  loc_004B02CB: 8B8544FFFFFF          mov eax, var_BC
  loc_004B02D1: 50                    push eax
  loc_004B02D2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B02D8: 89851CFFFFFF          mov var_E4, eax
  loc_004B02DE: EB0A                  jmp 004B02EAh
  loc_004B02E0: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_004B02EA: 8D4D90                lea ecx, var_70
  loc_004B02ED: 51                    push ecx
  loc_004B02EE: 8D55A0                lea edx, var_60
  loc_004B02F1: 52                    push edx
  loc_004B02F2: 8D45B0                lea eax, var_50
  loc_004B02F5: 50                    push eax
  loc_004B02F6: 8D4DC0                lea ecx, var_40
  loc_004B02F9: 51                    push ecx
  loc_004B02FA: 8B954CFFFFFF          mov edx, var_B4
  loc_004B0300: 52                    push edx
  loc_004B0301: 8B8540FFFFFF          mov eax, var_C0
  loc_004B0307: 8B08                  mov ecx, [eax]
  loc_004B0309: 8B9540FFFFFF          mov edx, var_C0
  loc_004B030F: 52                    push edx
  loc_004B0310: FF5144                call [ecx+00000044h]
loc_004B0313:   DBE2 fnclex
  loc_004B0315: 89853CFFFFFF          mov var_C4, eax
  loc_004B031B: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004B0322: 7D23                  jge 004B0347h
  loc_004B0324: 6A44                  push 00000044h
  loc_004B0326: 68D4884100            push 004188D4h
  loc_004B032B: 8B8540FFFFFF          mov eax, var_C0
  loc_004B0331: 50                    push eax
  loc_004B0332: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004B0338: 51                    push ecx
  loc_004B0339: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B033F: 898518FFFFFF          mov var_E8, eax
  loc_004B0345: EB0A                  jmp 004B0351h
  loc_004B0347: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_004B0351: 8D55D0                lea edx, var_30
  loc_004B0354: 52                    push edx
  loc_004B0355: 8D45D4                lea eax, var_2C
  loc_004B0358: 50                    push eax
  loc_004B0359: 6A02                  push 00000002h
  loc_004B035B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B0361: 83C40C                add esp, 0000000Ch
  loc_004B0364: 8D4D90                lea ecx, var_70
  loc_004B0367: 51                    push ecx
  loc_004B0368: 8D55A0                lea edx, var_60
  loc_004B036B: 52                    push edx
  loc_004B036C: 8D45B0                lea eax, var_50
  loc_004B036F: 50                    push eax
  loc_004B0370: 8D4DC0                lea ecx, var_40
  loc_004B0373: 51                    push ecx
  loc_004B0374: 6A04                  push 00000004h
  loc_004B0376: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B037C: 83C414                add esp, 00000014h
  loc_004B037F: EB20                  jmp 004B03A1h
  loc_004B0381: C745FC0B000000        mov var_4, 0000000Bh
  loc_004B0388: 6AFE                  push FFFFFFFEh
  loc_004B038A: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B0390: EB0F                  jmp 004B03A1h
  loc_004B0392: C745FC0D000000        mov var_4, 0000000Dh
  loc_004B0399: 6AFF                  push FFFFFFFFh
  loc_004B039B: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_004B03A1: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_004B03A7: 68F1034B00            push 004B03F1h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_004B03AC: EB42                  jmp 004B03F0h
  loc_004B03AE: 8D55D8                lea edx, var_28
  loc_004B03B1: 52                    push edx
  loc_004B03B2: 8D45DC                lea eax, var_24
  loc_004B03B5: 50                    push eax
  loc_004B03B6: 6A02                  push 00000002h
  loc_004B03B8: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B03BE: 83C40C                add esp, 0000000Ch
  loc_004B03C1: 8D4DD0                lea ecx, var_30
  loc_004B03C4: 51                    push ecx
  loc_004B03C5: 8D55D4                lea edx, var_2C
  loc_004B03C8: 52                    push edx
  loc_004B03C9: 6A02                  push 00000002h
  loc_004B03CB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B03D1: 83C40C                add esp, 0000000Ch
  loc_004B03D4: 8D4590                lea eax, var_70
  loc_004B03D7: 50                    push eax
  loc_004B03D8: 8D4DA0                lea ecx, var_60
  loc_004B03DB: 51                    push ecx
  loc_004B03DC: 8D55B0                lea edx, var_50
  loc_004B03DF: 52                    push edx
  loc_004B03E0: 8D45C0                lea eax, var_40
  loc_004B03E3: 50                    push eax
  loc_004B03E4: 6A04                  push 00000004h
  loc_004B03E6: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004B03EC: 83C414                add esp, 00000014h
loc_004B03EF:   C3 ret
loc_004B03F0:   C3 ret
  loc_004B03F1: 8B4D08                mov ecx, arg_8
  loc_004B03F4: 8B11                  mov edx, [ecx]
  loc_004B03F6: 8B4508                mov eax, arg_8
  loc_004B03F9: 50                    push eax
  loc_004B03FA: FF5208                call [edx+00000008h]
  loc_004B03FD: 8B45F0                mov eax, var_10
  loc_004B0400: 8B4DE0                mov ecx, var_20
  loc_004B0403: 64890D00000000        mov fs:[00000000h], ecx
  loc_004B040A: 5F                    pop edi
  loc_004B040B: 5E                    pop esi
  loc_004B040C: 5B                    pop ebx
  loc_004B040D: 8BE5                  mov esp, ebp
  loc_004B040F: 5D                    pop ebp
  loc_004B0410: C20800                retn 0008h
End Sub

Private Sub Form_Load() '4B4F50
  loc_004B4F50: 55                    push ebp
  loc_004B4F51: 8BEC                  mov ebp, esp
  loc_004B4F53: 83EC18                sub esp, 00000018h
  loc_004B4F56: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004B4F5B: 64A100000000          mov eax, fs:[00000000h]
  loc_004B4F61: 50                    push eax
  loc_004B4F62: 64892500000000        mov fs:[00000000h], esp
  loc_004B4F69: B840020000            mov eax, 00000240h
  loc_004B4F6E: E81D77F5FF            call 0040C690h ; __vbaChkstk
  loc_004B4F73: 53                    push ebx
  loc_004B4F74: 56                    push esi
  loc_004B4F75: 57                    push edi
  loc_004B4F76: 8965E8                mov var_18, esp
  loc_004B4F79: C745EC98804000        mov var_14, 00408098h
  loc_004B4F80: 8B4508                mov eax, arg_8
  loc_004B4F83: 83E001                and eax, 00000001h
  loc_004B4F86: 8945F0                mov var_10, eax
  loc_004B4F89: 8B4D08                mov ecx, arg_8
  loc_004B4F8C: 83E1FE                and ecx, FFFFFFFEh
  loc_004B4F8F: 894D08                mov arg_8, ecx
  loc_004B4F92: C745F400000000        mov var_C, 00000000h
  loc_004B4F99: 8B5508                mov edx, arg_8
  loc_004B4F9C: 8B02                  mov eax, [edx]
  loc_004B4F9E: 8B4D08                mov ecx, arg_8
  loc_004B4FA1: 51                    push ecx
  loc_004B4FA2: FF5004                call [eax+00000004h]
  loc_004B4FA5: C745FC01000000        mov var_4, 00000001h
  loc_004B4FAC: C745FC02000000        mov var_4, 00000002h
  loc_004B4FB3: 6A01                  push 00000001h
  loc_004B4FB5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_004B4FBB: C745FC04000000        mov var_4, 00000004h
  loc_004B4FC2: 6828894100            push 00418928h
  loc_004B4FC7: 8B5508                mov edx, arg_8
  loc_004B4FCA: 52                    push edx
  loc_004B4FCB: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_004B4FD1: 50                    push eax
  loc_004B4FD2: 8D45B0                lea eax, var_50
  loc_004B4FD5: 50                    push eax
  loc_004B4FD6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B4FDC: 8D4DB0                lea ecx, var_50
  loc_004B4FDF: 51                    push ecx
  loc_004B4FE0: E8ABCAFCFF            call 00481A90h
  loc_004B4FE5: 8D4DB0                lea ecx, var_50
  loc_004B4FE8: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B4FEE: C745FC06000000        mov var_4, 00000006h
  loc_004B4FF5: 8D55DC                lea edx, var_24
  loc_004B4FF8: 52                    push edx
  loc_004B4FF9: 8B4508                mov eax, arg_8
  loc_004B4FFC: 8B08                  mov ecx, [eax]
  loc_004B4FFE: 8B5508                mov edx, arg_8
  loc_004B5001: 52                    push edx
  loc_004B5002: FF5150                call [ecx+00000050h]
loc_004B5005:   DBE2 fnclex
  loc_004B5007: 898514FFFFFF          mov var_EC, eax
  loc_004B500D: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B5014: 7D20                  jge 004B5036h
  loc_004B5016: 6A50                  push 00000050h
  loc_004B5018: 68DC964100            push 004196DCh ; "뫒Ą骴䈇鎐龉㹇ʋ⬇阬藟䏃龭Kך㖾洧렧筲䫁䞰ᢜ鷫簝絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_004B501D: 8B4508                mov eax, arg_8
  loc_004B5020: 50                    push eax
  loc_004B5021: 8B8D14FFFFFF          mov ecx, var_EC
  loc_004B5027: 51                    push ecx
  loc_004B5028: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B502E: 898594FEFFFF          mov var_16C, eax
  loc_004B5034: EB0A                  jmp 004B5040h
  loc_004B5036: C78594FEFFFF00000000  mov var_16C, 00000000h
  loc_004B5040: 833D20CB4D0000        cmp [004DCB20h], 00000000h
  loc_004B5047: 751C                  jnz 004B5065h
  loc_004B5049: 6820CB4D00            push 004DCB20h
  loc_004B504E: 688C9C4100            push 00419C8Ch
  loc_004B5053: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B5059: C78590FEFFFF20CB4D00  mov var_170, 004DCB20h
  loc_004B5063: EB0A                  jmp 004B506Fh
  loc_004B5065: C78590FEFFFF20CB4D00  mov var_170, 004DCB20h
  loc_004B506F: 8B9590FEFFFF          mov edx, var_170
  loc_004B5075: 8B02                  mov eax, [edx]
  loc_004B5077: 898510FFFFFF          mov var_F0, eax
  loc_004B507D: 8D4DB0                lea ecx, var_50
  loc_004B5080: 51                    push ecx
  loc_004B5081: 8B9510FFFFFF          mov edx, var_F0
  loc_004B5087: 8B02                  mov eax, [edx]
  loc_004B5089: 8B8D10FFFFFF          mov ecx, var_F0
  loc_004B508F: 51                    push ecx
  loc_004B5090: FF5014                call [eax+00000014h]
loc_004B5093:   DBE2 fnclex
  loc_004B5095: 89850CFFFFFF          mov var_F4, eax
  loc_004B509B: 83BD0CFFFFFF00        cmp var_F4, 00000000h
  loc_004B50A2: 7D23                  jge 004B50C7h
  loc_004B50A4: 6A14                  push 00000014h
  loc_004B50A6: 687C9C4100            push 00419C7Ch
  loc_004B50AB: 8B9510FFFFFF          mov edx, var_F0
  loc_004B50B1: 52                    push edx
  loc_004B50B2: 8B850CFFFFFF          mov eax, var_F4
  loc_004B50B8: 50                    push eax
  loc_004B50B9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B50BF: 89858CFEFFFF          mov var_174, eax
  loc_004B50C5: EB0A                  jmp 004B50D1h
  loc_004B50C7: C7858CFEFFFF00000000  mov var_174, 00000000h
  loc_004B50D1: 8B4DB0                mov ecx, var_50
  loc_004B50D4: 898D08FFFFFF          mov var_F8, ecx
  loc_004B50DA: 8D9524FFFFFF          lea edx, var_DC
  loc_004B50E0: 52                    push edx
  loc_004B50E1: 8B8508FFFFFF          mov eax, var_F8
  loc_004B50E7: 8B08                  mov ecx, [eax]
  loc_004B50E9: 8B9508FFFFFF          mov edx, var_F8
  loc_004B50EF: 52                    push edx
  loc_004B50F0: FF91B8000000          call [ecx+000000B8h]
loc_004B50F6:   DBE2 fnclex
  loc_004B50F8: 898504FFFFFF          mov var_FC, eax
  loc_004B50FE: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_004B5105: 7D26                  jge 004B512Dh
  loc_004B5107: 68B8000000            push 000000B8h
  loc_004B510C: 68A0A74100            push 0041A7A0h ; "佹㎭暙ᇏಷꨀ怀鏓$"
  loc_004B5111: 8B8508FFFFFF          mov eax, var_F8
  loc_004B5117: 50                    push eax
  loc_004B5118: 8B8D04FFFFFF          mov ecx, var_FC
  loc_004B511E: 51                    push ecx
  loc_004B511F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B5125: 898588FEFFFF          mov var_178, eax
  loc_004B512B: EB0A                  jmp 004B5137h
  loc_004B512D: C78588FEFFFF00000000  mov var_178, 00000000h
  loc_004B5137: 833D20CB4D0000        cmp [004DCB20h], 00000000h
  loc_004B513E: 751C                  jnz 004B515Ch
  loc_004B5140: 6820CB4D00            push 004DCB20h
  loc_004B5145: 688C9C4100            push 00419C8Ch
  loc_004B514A: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B5150: C78584FEFFFF20CB4D00  mov var_17C, 004DCB20h
  loc_004B515A: EB0A                  jmp 004B5166h
  loc_004B515C: C78584FEFFFF20CB4D00  mov var_17C, 004DCB20h
  loc_004B5166: 8B9584FEFFFF          mov edx, var_17C
  loc_004B516C: 8B02                  mov eax, [edx]
  loc_004B516E: 898500FFFFFF          mov var_100, eax
  loc_004B5174: 8D4DAC                lea ecx, var_54
  loc_004B5177: 51                    push ecx
  loc_004B5178: 8B9500FFFFFF          mov edx, var_100
  loc_004B517E: 8B02                  mov eax, [edx]
  loc_004B5180: 8B8D00FFFFFF          mov ecx, var_100
  loc_004B5186: 51                    push ecx
  loc_004B5187: FF5014                call [eax+00000014h]
loc_004B518A:   DBE2 fnclex
  loc_004B518C: 8985FCFEFFFF          mov var_104, eax
  loc_004B5192: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_004B5199: 7D23                  jge 004B51BEh
  loc_004B519B: 6A14                  push 00000014h
  loc_004B519D: 687C9C4100            push 00419C7Ch
  loc_004B51A2: 8B9500FFFFFF          mov edx, var_100
  loc_004B51A8: 52                    push edx
  loc_004B51A9: 8B85FCFEFFFF          mov eax, var_104
  loc_004B51AF: 50                    push eax
  loc_004B51B0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B51B6: 898580FEFFFF          mov var_180, eax
  loc_004B51BC: EB0A                  jmp 004B51C8h
  loc_004B51BE: C78580FEFFFF00000000  mov var_180, 00000000h
  loc_004B51C8: 8B4DAC                mov ecx, var_54
  loc_004B51CB: 898DF8FEFFFF          mov var_108, ecx
  loc_004B51D1: 8D9520FFFFFF          lea edx, var_E0
  loc_004B51D7: 52                    push edx
  loc_004B51D8: 8B85F8FEFFFF          mov eax, var_108
  loc_004B51DE: 8B08                  mov ecx, [eax]
  loc_004B51E0: 8B95F8FEFFFF          mov edx, var_108
  loc_004B51E6: 52                    push edx
  loc_004B51E7: FF91C0000000          call [ecx+000000C0h]
loc_004B51ED:   DBE2 fnclex
  loc_004B51EF: 8985F4FEFFFF          mov var_10C, eax
  loc_004B51F5: 83BDF4FEFFFF00        cmp var_10C, 00000000h
  loc_004B51FC: 7D26                  jge 004B5224h
  loc_004B51FE: 68C0000000            push 000000C0h
  loc_004B5203: 68A0A74100            push 0041A7A0h ; "佹㎭暙ᇏಷꨀ怀鏓$"
  loc_004B5208: 8B85F8FEFFFF          mov eax, var_108
  loc_004B520E: 50                    push eax
  loc_004B520F: 8B8DF4FEFFFF          mov ecx, var_10C
  loc_004B5215: 51                    push ecx
  loc_004B5216: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B521C: 89857CFEFFFF          mov var_184, eax
  loc_004B5222: EB0A                  jmp 004B522Eh
  loc_004B5224: C7857CFEFFFF00000000  mov var_184, 00000000h
  loc_004B522E: 833D20CB4D0000        cmp [004DCB20h], 00000000h
  loc_004B5235: 751C                  jnz 004B5253h
  loc_004B5237: 6820CB4D00            push 004DCB20h
  loc_004B523C: 688C9C4100            push 00419C8Ch
  loc_004B5241: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B5247: C78578FEFFFF20CB4D00  mov var_188, 004DCB20h
  loc_004B5251: EB0A                  jmp 004B525Dh
  loc_004B5253: C78578FEFFFF20CB4D00  mov var_188, 004DCB20h
  loc_004B525D: 8B9578FEFFFF          mov edx, var_188
  loc_004B5263: 8B02                  mov eax, [edx]
  loc_004B5265: 8985F0FEFFFF          mov var_110, eax
  loc_004B526B: 8D4DA8                lea ecx, var_58
  loc_004B526E: 51                    push ecx
  loc_004B526F: 8B95F0FEFFFF          mov edx, var_110
  loc_004B5275: 8B02                  mov eax, [edx]
  loc_004B5277: 8B8DF0FEFFFF          mov ecx, var_110
  loc_004B527D: 51                    push ecx
  loc_004B527E: FF5014                call [eax+00000014h]
loc_004B5281:   DBE2 fnclex
  loc_004B5283: 8985ECFEFFFF          mov var_114, eax
  loc_004B5289: 83BDECFEFFFF00        cmp var_114, 00000000h
  loc_004B5290: 7D23                  jge 004B52B5h
  loc_004B5292: 6A14                  push 00000014h
  loc_004B5294: 687C9C4100            push 00419C7Ch
  loc_004B5299: 8B95F0FEFFFF          mov edx, var_110
  loc_004B529F: 52                    push edx
  loc_004B52A0: 8B85ECFEFFFF          mov eax, var_114
  loc_004B52A6: 50                    push eax
  loc_004B52A7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B52AD: 898574FEFFFF          mov var_18C, eax
  loc_004B52B3: EB0A                  jmp 004B52BFh
  loc_004B52B5: C78574FEFFFF00000000  mov var_18C, 00000000h
  loc_004B52BF: 8B4DA8                mov ecx, var_58
  loc_004B52C2: 898DE8FEFFFF          mov var_118, ecx
  loc_004B52C8: 8D951CFFFFFF          lea edx, var_E4
  loc_004B52CE: 52                    push edx
  loc_004B52CF: 8B85E8FEFFFF          mov eax, var_118
  loc_004B52D5: 8B08                  mov ecx, [eax]
  loc_004B52D7: 8B95E8FEFFFF          mov edx, var_118
  loc_004B52DD: 52                    push edx
  loc_004B52DE: FF91C8000000          call [ecx+000000C8h]
loc_004B52E4:   DBE2 fnclex
  loc_004B52E6: 8985E4FEFFFF          mov var_11C, eax
  loc_004B52EC: 83BDE4FEFFFF00        cmp var_11C, 00000000h
  loc_004B52F3: 7D26                  jge 004B531Bh
  loc_004B52F5: 68C8000000            push 000000C8h
  loc_004B52FA: 68A0A74100            push 0041A7A0h ; "佹㎭暙ᇏಷꨀ怀鏓$"
  loc_004B52FF: 8B85E8FEFFFF          mov eax, var_118
  loc_004B5305: 50                    push eax
  loc_004B5306: 8B8DE4FEFFFF          mov ecx, var_11C
  loc_004B530C: 51                    push ecx
  loc_004B530D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B5313: 898570FEFFFF          mov var_190, eax
  loc_004B5319: EB0A                  jmp 004B5325h
  loc_004B531B: C78570FEFFFF00000000  mov var_190, 00000000h
  loc_004B5325: 8B55DC                mov edx, var_24
  loc_004B5328: 52                    push edx
  loc_004B5329: 68E0A74100            push 0041A7E0h ; " ("
  loc_004B532E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B5334: 8BD0                  mov edx, eax
  loc_004B5336: 8D4DD8                lea ecx, var_28
  loc_004B5339: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B533F: 50                    push eax
  loc_004B5340: 668B8524FFFFFF        mov ax, var_DC
  loc_004B5347: 50                    push eax
  loc_004B5348: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_004B534E: 8BD0                  mov edx, eax
  loc_004B5350: 8D4DD4                lea ecx, var_2C
  loc_004B5353: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B5359: 50                    push eax
  loc_004B535A: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B5360: 8BD0                  mov edx, eax
  loc_004B5362: 8D4DD0                lea ecx, var_30
  loc_004B5365: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B536B: 50                    push eax
  loc_004B536C: 68D0934100            push 004193D0h ; "."
  loc_004B5371: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B5377: 8BD0                  mov edx, eax
  loc_004B5379: 8D4DCC                lea ecx, var_34
  loc_004B537C: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B5382: 50                    push eax
  loc_004B5383: 668B8D20FFFFFF        mov cx, var_E0
  loc_004B538A: 51                    push ecx
  loc_004B538B: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_004B5391: 8BD0                  mov edx, eax
  loc_004B5393: 8D4DC8                lea ecx, var_38
  loc_004B5396: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B539C: 50                    push eax
  loc_004B539D: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B53A3: 8BD0                  mov edx, eax
  loc_004B53A5: 8D4DC4                lea ecx, var_3C
  loc_004B53A8: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B53AE: 50                    push eax
  loc_004B53AF: 68D0934100            push 004193D0h ; "."
  loc_004B53B4: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B53BA: 8BD0                  mov edx, eax
  loc_004B53BC: 8D4DC0                lea ecx, var_40
  loc_004B53BF: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B53C5: 50                    push eax
  loc_004B53C6: 668B951CFFFFFF        mov dx, var_E4
  loc_004B53CD: 52                    push edx
  loc_004B53CE: FF150C104000          call [0040100Ch] ; __vbaStrI2
  loc_004B53D4: 8BD0                  mov edx, eax
  loc_004B53D6: 8D4DBC                lea ecx, var_44
  loc_004B53D9: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B53DF: 50                    push eax
  loc_004B53E0: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B53E6: 8BD0                  mov edx, eax
  loc_004B53E8: 8D4DB8                lea ecx, var_48
  loc_004B53EB: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B53F1: 50                    push eax
  loc_004B53F2: 68ECA74100            push 0041A7ECh
  loc_004B53F7: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_004B53FD: 8BD0                  mov edx, eax
  loc_004B53FF: 8D4DB4                lea ecx, var_4C
  loc_004B5402: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_004B5408: 50                    push eax
  loc_004B5409: 8B4508                mov eax, arg_8
  loc_004B540C: 8B08                  mov ecx, [eax]
  loc_004B540E: 8B5508                mov edx, arg_8
  loc_004B5411: 52                    push edx
  loc_004B5412: FF5154                call [ecx+00000054h]
loc_004B5415:   DBE2 fnclex
  loc_004B5417: 8985E0FEFFFF          mov var_120, eax
  loc_004B541D: 83BDE0FEFFFF00        cmp var_120, 00000000h
  loc_004B5424: 7D20                  jge 004B5446h
  loc_004B5426: 6A54                  push 00000054h
  loc_004B5428: 68DC964100            push 004196DCh ; "뫒Ą骴䈇鎐龉㹇ʋ⬇阬藟䏃龭Kך㖾洧렧筲䫁䞰ᢜ鷫簝絷ں癃䆰낽꿕槿�慌敢ㅬ6湰呬汥a卓慐敮㑬"
  loc_004B542D: 8B4508                mov eax, arg_8
  loc_004B5430: 50                    push eax
  loc_004B5431: 8B8DE0FEFFFF          mov ecx, var_120
  loc_004B5437: 51                    push ecx
  loc_004B5438: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B543E: 89856CFEFFFF          mov var_194, eax
  loc_004B5444: EB0A                  jmp 004B5450h
  loc_004B5446: C7856CFEFFFF00000000  mov var_194, 00000000h
  loc_004B5450: 8D55B4                lea edx, var_4C
  loc_004B5453: 52                    push edx
  loc_004B5454: 8D45B8                lea eax, var_48
  loc_004B5457: 50                    push eax
  loc_004B5458: 8D4DBC                lea ecx, var_44
  loc_004B545B: 51                    push ecx
  loc_004B545C: 8D55C0                lea edx, var_40
  loc_004B545F: 52                    push edx
  loc_004B5460: 8D45C4                lea eax, var_3C
  loc_004B5463: 50                    push eax
  loc_004B5464: 8D4DC8                lea ecx, var_38
  loc_004B5467: 51                    push ecx
  loc_004B5468: 8D55CC                lea edx, var_34
  loc_004B546B: 52                    push edx
  loc_004B546C: 8D45D0                lea eax, var_30
  loc_004B546F: 50                    push eax
  loc_004B5470: 8D4DD4                lea ecx, var_2C
  loc_004B5473: 51                    push ecx
  loc_004B5474: 8D55D8                lea edx, var_28
  loc_004B5477: 52                    push edx
  loc_004B5478: 8D45DC                lea eax, var_24
  loc_004B547B: 50                    push eax
  loc_004B547C: 6A0B                  push 0000000Bh
  loc_004B547E: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004B5484: 83C430                add esp, 00000030h
  loc_004B5487: 8D4DA8                lea ecx, var_58
  loc_004B548A: 51                    push ecx
  loc_004B548B: 8D55AC                lea edx, var_54
  loc_004B548E: 52                    push edx
  loc_004B548F: 8D45B0                lea eax, var_50
  loc_004B5492: 50                    push eax
  loc_004B5493: 6A03                  push 00000003h
  loc_004B5495: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B549B: 83C410                add esp, 00000010h
  loc_004B549E: C745FC08000000        mov var_4, 00000008h
  loc_004B54A5: 8B4D08                mov ecx, arg_8
  loc_004B54A8: 66C74134FFFF          mov [ecx+00000034h], FFFFFFh
  loc_004B54AE: C745FC0A000000        mov var_4, 0000000Ah
  loc_004B54B5: 8B5508                mov edx, arg_8
  loc_004B54B8: 66C7423AFFFF          mov [edx+0000003Ah], FFFFFFh
  loc_004B54BE: C745FC0C000000        mov var_4, 0000000Ch
  loc_004B54C5: 8B4508                mov eax, arg_8
  loc_004B54C8: 66C740360000          mov [eax+00000036h], 0000h
  loc_004B54CE: C745FC0E000000        mov var_4, 0000000Eh
  loc_004B54D5: 8B4D08                mov ecx, arg_8
  loc_004B54D8: 66C741380000          mov [ecx+00000038h], 0000h
  loc_004B54DE: C745FC10000000        mov var_4, 00000010h
  loc_004B54E5: 8B5508                mov edx, arg_8
  loc_004B54E8: 66C7426C0000          mov [edx+0000006Ch], 0000h
  loc_004B54EE: C745FC12000000        mov var_4, 00000012h
  loc_004B54F5: 8B4508                mov eax, arg_8
  loc_004B54F8: 66C740740000          mov [eax+00000074h], 0000h
  loc_004B54FE: C745FC14000000        mov var_4, 00000014h
  loc_004B5505: 8B4D08                mov ecx, arg_8
  loc_004B5508: 8B11                  mov edx, [ecx]
  loc_004B550A: 8B4508                mov eax, arg_8
  loc_004B550D: 50                    push eax
  loc_004B550E: FF9264070000          call [edx+00000764h]
  loc_004B5514: C745FC16000000        mov var_4, 00000016h
  loc_004B551B: 68E0C34100            push 0041C3E0h
  loc_004B5520: FF15EC114000          call [004011ECh] ; __vbaNew
  loc_004B5526: 50                    push eax
  loc_004B5527: 8D4DB0                lea ecx, var_50
  loc_004B552A: 51                    push ecx
  loc_004B552B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B5531: 50                    push eax
  loc_004B5532: 8B5508                mov edx, arg_8
  loc_004B5535: 81C2B4000000          add edx, 000000B4h
  loc_004B553B: 52                    push edx
  loc_004B553C: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004B5542: 8D4DB0                lea ecx, var_50
  loc_004B5545: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B554B: C745FC18000000        mov var_4, 00000018h
  loc_004B5552: 8B4508                mov eax, arg_8
  loc_004B5555: 8B88B4000000          mov ecx, [eax+000000B4h]
  loc_004B555B: 51                    push ecx
  loc_004B555C: 8D95DCFEFFFF          lea edx, var_124
  loc_004B5562: 52                    push edx
  loc_004B5563: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004B5569: C745FC1A000000        mov var_4, 0000001Ah
  loc_004B5570: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_004B5577: 751C                  jnz 004B5595h
  loc_004B5579: 68A8C04D00            push 004DC0A8h
  loc_004B557E: 6854964100            push 00419654h
  loc_004B5583: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B5589: C78568FEFFFFA8C04D00  mov var_198, 004DC0A8h
  loc_004B5593: EB0A                  jmp 004B559Fh
  loc_004B5595: C78568FEFFFFA8C04D00  mov var_198, 004DC0A8h
  loc_004B559F: 8B8568FEFFFF          mov eax, var_198
  loc_004B55A5: 8B08                  mov ecx, [eax]
  loc_004B55A7: 898D60FFFFFF          mov var_A0, ecx
  loc_004B55AD: C78558FFFFFF09000000  mov var_A8, 00000009h
  loc_004B55B7: B810000000            mov eax, 00000010h
  loc_004B55BC: E8CF70F5FF            call 0040C690h ; __vbaChkstk
  loc_004B55C1: 8BD4                  mov edx, esp
  loc_004B55C3: 8B8558FFFFFF          mov eax, var_A8
  loc_004B55C9: 8902                  mov [edx], eax
  loc_004B55CB: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_004B55D1: 894A04                mov [edx+00000004h], ecx
  loc_004B55D4: 8B8560FFFFFF          mov eax, var_A0
  loc_004B55DA: 894208                mov [edx+00000008h], eax
  loc_004B55DD: 8B8D64FFFFFF          mov ecx, var_9C
  loc_004B55E3: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B55E6: 8B95DCFEFFFF          mov edx, var_124
  loc_004B55EC: 8B02                  mov eax, [edx]
  loc_004B55EE: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B55F4: 51                    push ecx
  loc_004B55F5: FF5028                call [eax+00000028h]
loc_004B55F8:   DBE2 fnclex
  loc_004B55FA: 898514FFFFFF          mov var_EC, eax
  loc_004B5600: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B5607: 7D23                  jge 004B562Ch
  loc_004B5609: 6A28                  push 00000028h
  loc_004B560B: 68F0C34100            push 0041C3F0h
  loc_004B5610: 8B95DCFEFFFF          mov edx, var_124
  loc_004B5616: 52                    push edx
  loc_004B5617: 8B8514FFFFFF          mov eax, var_EC
  loc_004B561D: 50                    push eax
  loc_004B561E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B5624: 898564FEFFFF          mov var_19C, eax
  loc_004B562A: EB0A                  jmp 004B5636h
  loc_004B562C: C78564FEFFFF00000000  mov var_19C, 00000000h
  loc_004B5636: C745FC1C000000        mov var_4, 0000001Ch
  loc_004B563D: 6A01                  push 00000001h
  loc_004B563F: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B5645: 8B11                  mov edx, [ecx]
  loc_004B5647: 8B85DCFEFFFF          mov eax, var_124
  loc_004B564D: 50                    push eax
  loc_004B564E: FF5250                call [edx+00000050h]
loc_004B5651:   DBE2 fnclex
  loc_004B5653: 898514FFFFFF          mov var_EC, eax
  loc_004B5659: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B5660: 7D23                  jge 004B5685h
  loc_004B5662: 6A50                  push 00000050h
  loc_004B5664: 68F0C34100            push 0041C3F0h
  loc_004B5669: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B566F: 51                    push ecx
  loc_004B5670: 8B9514FFFFFF          mov edx, var_EC
  loc_004B5676: 52                    push edx
  loc_004B5677: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B567D: 898560FEFFFF          mov var_1A0, eax
  loc_004B5683: EB0A                  jmp 004B568Fh
  loc_004B5685: C78560FEFFFF00000000  mov var_1A0, 00000000h
  loc_004B568F: C745FC1E000000        mov var_4, 0000001Eh
  loc_004B5696: 68240A4200            push 00420A24h ; "INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)"
  loc_004B569B: 8B85DCFEFFFF          mov eax, var_124
  loc_004B56A1: 8B08                  mov ecx, [eax]
  loc_004B56A3: 8B95DCFEFFFF          mov edx, var_124
  loc_004B56A9: 52                    push edx
  loc_004B56AA: FF5130                call [ecx+00000030h]
loc_004B56AD:   DBE2 fnclex
  loc_004B56AF: 898514FFFFFF          mov var_EC, eax
  loc_004B56B5: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B56BC: 7D23                  jge 004B56E1h
  loc_004B56BE: 6A30                  push 00000030h
  loc_004B56C0: 68F0C34100            push 0041C3F0h
  loc_004B56C5: 8B85DCFEFFFF          mov eax, var_124
  loc_004B56CB: 50                    push eax
  loc_004B56CC: 8B8D14FFFFFF          mov ecx, var_EC
  loc_004B56D2: 51                    push ecx
  loc_004B56D3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B56D9: 89855CFEFFFF          mov var_1A4, eax
  loc_004B56DF: EB0A                  jmp 004B56EBh
  loc_004B56E1: C7855CFEFFFF00000000  mov var_1A4, 00000000h
  loc_004B56EB: C745FC20000000        mov var_4, 00000020h
  loc_004B56F2: 8D55AC                lea edx, var_54
  loc_004B56F5: 52                    push edx
  loc_004B56F6: 8B85DCFEFFFF          mov eax, var_124
  loc_004B56FC: 8B08                  mov ecx, [eax]
  loc_004B56FE: 8B95DCFEFFFF          mov edx, var_124
  loc_004B5704: 52                    push edx
  loc_004B5705: FF514C                call [ecx+0000004Ch]
loc_004B5708:   DBE2 fnclex
  loc_004B570A: 898510FFFFFF          mov var_F0, eax
  loc_004B5710: 83BD10FFFFFF00        cmp var_F0, 00000000h
  loc_004B5717: 7D23                  jge 004B573Ch
  loc_004B5719: 6A4C                  push 0000004Ch
  loc_004B571B: 68F0C34100            push 0041C3F0h
  loc_004B5720: 8B85DCFEFFFF          mov eax, var_124
  loc_004B5726: 50                    push eax
  loc_004B5727: 8B8D10FFFFFF          mov ecx, var_F0
  loc_004B572D: 51                    push ecx
  loc_004B572E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B5734: 898558FEFFFF          mov var_1A8, eax
  loc_004B573A: EB0A                  jmp 004B5746h
  loc_004B573C: C78558FEFFFF00000000  mov var_1A8, 00000000h
  loc_004B5746: 8B55AC                mov edx, var_54
  loc_004B5749: 89950CFFFFFF          mov var_F4, edx
  loc_004B574F: C78560FFFFFF04000280  mov var_A0, 80020004h
  loc_004B5759: C78558FFFFFF0A000000  mov var_A8, 0000000Ah
  loc_004B5763: 8D45B0                lea eax, var_50
  loc_004B5766: 50                    push eax
  loc_004B5767: B810000000            mov eax, 00000010h
  loc_004B576C: E81F6FF5FF            call 0040C690h ; __vbaChkstk
  loc_004B5771: 8BCC                  mov ecx, esp
  loc_004B5773: 8B9558FFFFFF          mov edx, var_A8
  loc_004B5779: 8911                  mov [ecx], edx
  loc_004B577B: 8B855CFFFFFF          mov eax, var_A4
  loc_004B5781: 894104                mov [ecx+00000004h], eax
  loc_004B5784: 8B9560FFFFFF          mov edx, var_A0
  loc_004B578A: 895108                mov [ecx+00000008h], edx
  loc_004B578D: 8B8564FFFFFF          mov eax, var_9C
  loc_004B5793: 89410C                mov [ecx+0000000Ch], eax
  loc_004B5796: 6A00                  push 00000000h
  loc_004B5798: 6A01                  push 00000001h
  loc_004B579A: 6A03                  push 00000003h
  loc_004B579C: 68B8D84100            push 0041D8B8h ; "ID_Rodada"
  loc_004B57A1: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B57A7: 8B11                  mov edx, [ecx]
  loc_004B57A9: 8B85DCFEFFFF          mov eax, var_124
  loc_004B57AF: 50                    push eax
  loc_004B57B0: FF5248                call [edx+00000048h]
loc_004B57B3:   DBE2 fnclex
  loc_004B57B5: 898514FFFFFF          mov var_EC, eax
  loc_004B57BB: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B57C2: 7D23                  jge 004B57E7h
  loc_004B57C4: 6A48                  push 00000048h
  loc_004B57C6: 68F0C34100            push 0041C3F0h
  loc_004B57CB: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B57D1: 51                    push ecx
  loc_004B57D2: 8B9514FFFFFF          mov edx, var_EC
  loc_004B57D8: 52                    push edx
  loc_004B57D9: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B57DF: 898554FEFFFF          mov var_1AC, eax
  loc_004B57E5: EB0A                  jmp 004B57F1h
  loc_004B57E7: C78554FEFFFF00000000  mov var_1AC, 00000000h
  loc_004B57F1: 8B45B0                mov eax, var_50
  loc_004B57F4: 8985B8FEFFFF          mov var_148, eax
  loc_004B57FA: C745B000000000        mov var_50, 00000000h
  loc_004B5801: 8B8DB8FEFFFF          mov ecx, var_148
  loc_004B5807: 51                    push ecx
  loc_004B5808: 8D55A8                lea edx, var_58
  loc_004B580B: 52                    push edx
  loc_004B580C: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B5812: 50                    push eax
  loc_004B5813: 8B850CFFFFFF          mov eax, var_F4
  loc_004B5819: 8B08                  mov ecx, [eax]
  loc_004B581B: 8B950CFFFFFF          mov edx, var_F4
  loc_004B5821: 52                    push edx
  loc_004B5822: FF5128                call [ecx+00000028h]
loc_004B5825:   DBE2 fnclex
  loc_004B5827: 898508FFFFFF          mov var_F8, eax
  loc_004B582D: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004B5834: 7D23                  jge 004B5859h
  loc_004B5836: 6A28                  push 00000028h
  loc_004B5838: 6810C54100            push 0041C510h
  loc_004B583D: 8B850CFFFFFF          mov eax, var_F4
  loc_004B5843: 50                    push eax
  loc_004B5844: 8B8D08FFFFFF          mov ecx, var_F8
  loc_004B584A: 51                    push ecx
  loc_004B584B: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B5851: 898550FEFFFF          mov var_1B0, eax
  loc_004B5857: EB0A                  jmp 004B5863h
  loc_004B5859: C78550FEFFFF00000000  mov var_1B0, 00000000h
  loc_004B5863: 8D55AC                lea edx, var_54
  loc_004B5866: 52                    push edx
  loc_004B5867: 8D45A8                lea eax, var_58
  loc_004B586A: 50                    push eax
  loc_004B586B: 6A02                  push 00000002h
  loc_004B586D: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004B5873: 83C40C                add esp, 0000000Ch
  loc_004B5876: C745FC22000000        mov var_4, 00000022h
  loc_004B587D: 6AFF                  push FFFFFFFFh
  loc_004B587F: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B5885: 8B11                  mov edx, [ecx]
  loc_004B5887: 8B85DCFEFFFF          mov eax, var_124
  loc_004B588D: 50                    push eax
  loc_004B588E: FF5240                call [edx+00000040h]
loc_004B5891:   DBE2 fnclex
  loc_004B5893: 898514FFFFFF          mov var_EC, eax
  loc_004B5899: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B58A0: 7D23                  jge 004B58C5h
  loc_004B58A2: 6A40                  push 00000040h
  loc_004B58A4: 68F0C34100            push 0041C3F0h
  loc_004B58A9: 8B8DDCFEFFFF          mov ecx, var_124
  loc_004B58AF: 51                    push ecx
  loc_004B58B0: 8B9514FFFFFF          mov edx, var_EC
  loc_004B58B6: 52                    push edx
  loc_004B58B7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B58BD: 89854CFEFFFF          mov var_1B4, eax
  loc_004B58C3: EB0A                  jmp 004B58CFh
  loc_004B58C5: C7854CFEFFFF00000000  mov var_1B4, 00000000h
  loc_004B58CF: C745FC24000000        mov var_4, 00000024h
  loc_004B58D6: 6A00                  push 00000000h
  loc_004B58D8: 8D85DCFEFFFF          lea eax, var_124
  loc_004B58DE: 50                    push eax
  loc_004B58DF: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004B58E5: C745FC26000000        mov var_4, 00000026h
  loc_004B58EC: 68E0C34100            push 0041C3E0h
  loc_004B58F1: FF15EC114000          call [004011ECh] ; __vbaNew
  loc_004B58F7: 50                    push eax
  loc_004B58F8: 8D4DB0                lea ecx, var_50
  loc_004B58FB: 51                    push ecx
  loc_004B58FC: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004B5902: 50                    push eax
  loc_004B5903: 8B5508                mov edx, arg_8
  loc_004B5906: 81C2A8000000          add edx, 000000A8h
  loc_004B590C: 52                    push edx
  loc_004B590D: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004B5913: 8D4DB0                lea ecx, var_50
  loc_004B5916: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_004B591C: C745FC28000000        mov var_4, 00000028h
  loc_004B5923: 8B4508                mov eax, arg_8
  loc_004B5926: 8B88A8000000          mov ecx, [eax+000000A8h]
  loc_004B592C: 51                    push ecx
  loc_004B592D: 8D95D8FEFFFF          lea edx, var_128
  loc_004B5933: 52                    push edx
  loc_004B5934: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_004B593A: C745FC2A000000        mov var_4, 0000002Ah
  loc_004B5941: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_004B5948: 751C                  jnz 004B5966h
  loc_004B594A: 68A8C04D00            push 004DC0A8h
  loc_004B594F: 6854964100            push 00419654h
  loc_004B5954: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_004B595A: C78548FEFFFFA8C04D00  mov var_1B8, 004DC0A8h
  loc_004B5964: EB0A                  jmp 004B5970h
  loc_004B5966: C78548FEFFFFA8C04D00  mov var_1B8, 004DC0A8h
  loc_004B5970: 8B8548FEFFFF          mov eax, var_1B8
  loc_004B5976: 8B08                  mov ecx, [eax]
  loc_004B5978: 898D60FFFFFF          mov var_A0, ecx
  loc_004B597E: C78558FFFFFF09000000  mov var_A8, 00000009h
  loc_004B5988: B810000000            mov eax, 00000010h
  loc_004B598D: E8FE6CF5FF            call 0040C690h ; __vbaChkstk
  loc_004B5992: 8BD4                  mov edx, esp
  loc_004B5994: 8B8558FFFFFF          mov eax, var_A8
  loc_004B599A: 8902                  mov [edx], eax
  loc_004B599C: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_004B59A2: 894A04                mov [edx+00000004h], ecx
  loc_004B59A5: 8B8560FFFFFF          mov eax, var_A0
  loc_004B59AB: 894208                mov [edx+00000008h], eax
  loc_004B59AE: 8B8D64FFFFFF          mov ecx, var_9C
  loc_004B59B4: 894A0C                mov [edx+0000000Ch], ecx
  loc_004B59B7: 8B95D8FEFFFF          mov edx, var_128
  loc_004B59BD: 8B02                  mov eax, [edx]
  loc_004B59BF: 8B8DD8FEFFFF          mov ecx, var_128
  loc_004B59C5: 51                    push ecx
  loc_004B59C6: FF5028                call [eax+00000028h]
loc_004B59C9:   DBE2 fnclex
  loc_004B59CB: 898514FFFFFF          mov var_EC, eax
  loc_004B59D1: 83BD14FFFFFF00        cmp var_EC, 00000000h
  loc_004B59D8: 7D23                  jge 004B59FDh
  loc_004B59DA: 6A28                  push 00000028h
  loc_004B59DC: 68F0C34100            push 0041C3F0h
  loc_004B59E1: 8B95D8FEFFFF          mov edx, var_128
  loc_004B59E7: 52                    push edx
  loc_004B59E8: 8B8514FFFFFF          mov eax, var_EC
  loc_004B59EE: 50                    push eax
  loc_004B59EF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004B59F5: 898544FEFFFF          mov var_1BC, eax
