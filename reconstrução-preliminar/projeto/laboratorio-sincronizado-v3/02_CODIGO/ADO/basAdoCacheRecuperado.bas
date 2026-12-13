Attribute VB_Name = "basAdoCacheRecuperado"
Option Explicit

' Modelo analitico, nao representa a memoria real nem cria COM.
' Offsets em bytes relativos ao ponteiro 004DC138; -1 = nao observado.
Public Type CacheADORecuperado
    CommandOffset As Long
    RecordsetOffset As Long
    TestedOffset As Long
    VAReuso As String
    PrimeiroVA As String
    SegundoVA As String
    PreparedObservado As Boolean
    CursorLocation As Long
    CursorType As Long
    LockType As Long
End Type

Public Function ContratoCacheADO(ByVal Entrada As String, ByRef C As CacheADORecuperado) As Boolean
    C.CommandOffset = -1
    C.RecordsetOffset = -1
    C.TestedOffset = -1
    C.VAReuso = vbNullString
    C.PrimeiroVA = vbNullString
    C.SegundoVA = vbNullString
    C.PreparedObservado = False
    C.CursorLocation = -1
    C.CursorType = -1
    C.LockType = -1
    Select Case UCase$(Entrada)
        Case "0049EF10"
            C.CommandOffset = &H0&
            C.RecordsetOffset = -1
            C.TestedOffset = &H0&
            C.VAReuso = "0049FD0D"
            C.PrimeiroVA = "0049FC95"
            C.SegundoVA = "004A08EB"
            C.PreparedObservado = True
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004A11E0"
            C.CommandOffset = &H8&
            C.RecordsetOffset = -1
            C.TestedOffset = &H8&
            C.VAReuso = "004A1739"
            C.PrimeiroVA = "004A1AE8"
            C.SegundoVA = "004A1AE8"
            C.PreparedObservado = False
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004A1DE0"
            C.CommandOffset = -1
            C.RecordsetOffset = &H24&
            C.TestedOffset = &H24&
            C.VAReuso = "004A2179"
            C.PrimeiroVA = "004A211A"
            C.SegundoVA = "004A2196"
            C.PreparedObservado = False
            C.CursorLocation = 2
            C.CursorType = 0
            C.LockType = 1
        Case "004A25E0"
            C.CommandOffset = &H2C&
            C.RecordsetOffset = &H30&
            C.TestedOffset = &H30&
            C.VAReuso = "004A2CFF"
            C.PrimeiroVA = "004A2C9D"
            C.SegundoVA = "004A2EB4"
            C.PreparedObservado = False
            C.CursorLocation = 3
            C.CursorType = 0
            C.LockType = 1
        Case "004A3230"
            C.CommandOffset = &H34&
            C.RecordsetOffset = -1
            C.TestedOffset = &H34&
            C.VAReuso = "004A383B"
            C.PrimeiroVA = "004A37C3"
            C.SegundoVA = "004A3BEA"
            C.PreparedObservado = False
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004A3EE0"
            C.CommandOffset = &H38&
            C.RecordsetOffset = -1
            C.TestedOffset = &H38&
            C.VAReuso = "004A4363"
            C.PrimeiroVA = "004A42EB"
            C.SegundoVA = "004A4569"
            C.PreparedObservado = False
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004A4860"
            C.CommandOffset = &H3C&
            C.RecordsetOffset = -1
            C.TestedOffset = &H3C&
            C.VAReuso = "004A501E"
            C.PrimeiroVA = "004A4FA6"
            C.SegundoVA = "004A5591"
            C.PreparedObservado = False
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004A5D70"
            C.CommandOffset = &H40&
            C.RecordsetOffset = -1
            C.TestedOffset = &H40&
            C.VAReuso = "004A66CD"
            C.PrimeiroVA = "004A6655"
            C.SegundoVA = "004A6E5E"
            C.PreparedObservado = False
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004A7190"
            C.CommandOffset = &H50&
            C.RecordsetOffset = &H54&
            C.TestedOffset = &H54&
            C.VAReuso = "004A7860"
            C.PrimeiroVA = "004A7801"
            C.SegundoVA = "004A787E"
            C.PreparedObservado = True
            C.CursorLocation = 3
            C.CursorType = 1
            C.LockType = 1
        Case "004A7BA0"
            C.CommandOffset = &H58&
            C.RecordsetOffset = &H5C&
            C.TestedOffset = &H5C&
            C.VAReuso = "004A8318"
            C.PrimeiroVA = "004A82B6"
            C.SegundoVA = "004A84E6"
            C.PreparedObservado = True
            C.CursorLocation = 3
            C.CursorType = 1
            C.LockType = 1
        Case "004A8C20"
            C.CommandOffset = &H60&
            C.RecordsetOffset = &H64&
            C.TestedOffset = &H64&
            C.VAReuso = "004A9211"
            C.PrimeiroVA = "004A91B2"
            C.SegundoVA = "004A922E"
            C.PreparedObservado = True
            C.CursorLocation = 2
            C.CursorType = 0
            C.LockType = 1
        Case "004A9530"
            C.CommandOffset = &H68&
            C.RecordsetOffset = -1
            C.TestedOffset = &H68&
            C.VAReuso = "004A9D1C"
            C.PrimeiroVA = "004A9CA4"
            C.SegundoVA = "004AA270"
            C.PreparedObservado = True
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004AA570"
            C.CommandOffset = &H6C&
            C.RecordsetOffset = -1
            C.TestedOffset = &H6C&
            C.VAReuso = "004AAA4C"
            C.PrimeiroVA = "004AA9D4"
            C.SegundoVA = "004AAC51"
            C.PreparedObservado = True
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004AAF50"
            C.CommandOffset = &H70&
            C.RecordsetOffset = -1
            C.TestedOffset = &H70&
            C.VAReuso = "004AB42C"
            C.PrimeiroVA = "004AB3B4"
            C.SegundoVA = "004AB631"
            C.PreparedObservado = True
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004AB930"
            C.CommandOffset = &H74&
            C.RecordsetOffset = -1
            C.TestedOffset = &H74&
            C.VAReuso = "004ABE0C"
            C.PrimeiroVA = "004ABD94"
            C.SegundoVA = "004AC011"
            C.PreparedObservado = True
            C.CursorLocation = -1
            C.CursorType = -1
            C.LockType = -1
        Case "004AC310"
            C.CommandOffset = &H78&
            C.RecordsetOffset = &H7C&
            C.TestedOffset = &H7C&
            C.VAReuso = "004AC922"
            C.PrimeiroVA = "004AC8C3"
            C.SegundoVA = "004AC940"
            C.PreparedObservado = True
            C.CursorLocation = 2
            C.CursorType = 0
            C.LockType = 1
        Case Else: Exit Function
    End Select
    ContratoCacheADO = True
End Function
