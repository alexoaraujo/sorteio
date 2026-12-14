Attribute VB_Name = "basDSXRecordParserP0"
Option Explicit
' Contratos estaticos recuperados. Nao carrega DLL nem executa SQL.
Public Const DSX_COMMAND_HEADER As Long = 64
Public Const DSX_PARAMETER_HEADER As Long = 48
Public Const DSX_RUNTIME_RECORD As Long = 40
Public Const DSX_SECONDARY_RECORD As Long = 8
Public Const DSX_NAME_LENGTH As Long = &H30
Public Const DSX_TEXT2_LENGTH As Long = &H32
Public Const DSX_TEXT3_LENGTH As Long = &H34
Public Const DSX_PARAMETER_COUNT As Long = &H22
Public Const DSX_PRIMARY_DISPID As Long = &H38
Public Const DSX_ALTERNATE_DISPID As Long = &H3C
Public Const DSX_RUNTIME_NAME As Long = &HC
Public Const DSX_RUNTIME_PRIMARY As Long = &H10
Public Const DSX_RUNTIME_ALTERNATE As Long = &H14
Public Const DSX_RUNTIME_METADATA As Long = &H20
Public Const DSX_COMMAND_PARSER_VA As Long = &H572030D7
Public Const DSX_SECONDARY_PARSER_VA As Long = &H5720306C
