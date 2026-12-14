Attribute VB_Name = "basMSDERunLoadInitP0"
Option Explicit
' Projecao de metadados estaticos, sem carregar DLL ou executar SQL.
Public Const DERuntimeLoadVA As Long = &H57205376
Public Const DERuntimeInitVA As Long = &H572055CF
Public Const DERuntimeStreamHelperVA As Long = &H572050CB
Public Const DERuntimeParserVA As Long = &H57204C4C
Public Const DERecordPointerOffset As Long = &H64
Public Const DERecordCountOffset As Long = &H6C
Public Const DERecordStride As Long = 40
Public Const DSXOriginalMagic As Long = &H27083417
Public Const DSXOriginalVersion As Long = &H20001
Public Function OriginalExpectedRecordCount() As Long
    OriginalExpectedRecordCount = 1 + 34
End Function
Public Function OriginalExpectedRecordBytes() As Long
    OriginalExpectedRecordBytes = OriginalExpectedRecordCount() * DERecordStride
End Function
