Attribute VB_Name = "basMethodLinksRecuperados"
Option Explicit

' Static contract of method links, no object dispatch or SQL.
' Base 6F8 anchored by FuncTypeDesc +710/+714 on main form.
Public Function DestinoSlotSorteio(ByVal Slot As Long) As Long
    Select Case Slot
        Case &H00000710: DestinoSlotSorteio = &H004CE2B0
        Case &H00000714: DestinoSlotSorteio = &H004D4E40
        Case &H00000718: DestinoSlotSorteio = &H004AFC20
        Case &H0000071C: DestinoSlotSorteio = &H004B00D0
        Case &H00000720: DestinoSlotSorteio = &H004B0420
        Case &H00000724: DestinoSlotSorteio = &H004B0730
        Case &H00000728: DestinoSlotSorteio = &H004B12A0
        Case &H0000072C: DestinoSlotSorteio = &H004B1690
        Case &H00000730: DestinoSlotSorteio = &H004B2140
        Case &H00000734: DestinoSlotSorteio = &H004B2610
        Case &H00000738: DestinoSlotSorteio = &H004B3B00
        Case &H0000073C: DestinoSlotSorteio = &H004B46B0
        Case &H00000740: DestinoSlotSorteio = &H004B4AA0
        Case &H00000744: DestinoSlotSorteio = &H004B4F50
        Case &H00000748: DestinoSlotSorteio = &H004B6F90
        Case &H0000074C: DestinoSlotSorteio = &H004B7730
        Case &H00000750: DestinoSlotSorteio = &H004B7C50
        Case &H00000754: DestinoSlotSorteio = &H004B8C80
        Case &H00000758: DestinoSlotSorteio = &H004B9E10
        Case &H0000075C: DestinoSlotSorteio = &H004BA3C0
        Case &H00000760: DestinoSlotSorteio = &H004BC830
        Case &H00000764: DestinoSlotSorteio = &H004BCDF0
        Case &H00000768: DestinoSlotSorteio = &H004BE0F0
        Case &H0000076C: DestinoSlotSorteio = &H004BF5E0
        Case &H00000770: DestinoSlotSorteio = &H004C1220
        Case &H00000774: DestinoSlotSorteio = &H004C1600
        Case &H00000778: DestinoSlotSorteio = &H004C18C0
        Case &H0000077C: DestinoSlotSorteio = &H004C1B80
        Case &H00000780: DestinoSlotSorteio = &H004C31C0
        Case &H00000784: DestinoSlotSorteio = &H004C4800
        Case &H00000788: DestinoSlotSorteio = &H004C5E40
        Case &H0000078C: DestinoSlotSorteio = &H004C7480
        Case &H00000790: DestinoSlotSorteio = &H004C8C10
        Case &H00000794: DestinoSlotSorteio = &H004CA3A0
        Case &H00000798: DestinoSlotSorteio = &H004CBB30
        Case &H0000079C: DestinoSlotSorteio = &H004CD2C0
        Case &H000007A0: DestinoSlotSorteio = &H004CDC20
        Case &H000007A4: DestinoSlotSorteio = &H004CFD50
        Case &H000007A8: DestinoSlotSorteio = &H004D0750
        Case &H000007AC: DestinoSlotSorteio = &H004D1A90
        Case &H000007B0: DestinoSlotSorteio = &H004D1D50
        Case &H000007B4: DestinoSlotSorteio = &H004D38A0
        Case &H000007B8: DestinoSlotSorteio = &H004D3F70
        Case &H000007BC: DestinoSlotSorteio = &H004D4230
        Case &H000007C0: DestinoSlotSorteio = &H004D5EC0
        Case &H000007C4: DestinoSlotSorteio = &H004D64C0
        Case &H000007C8: DestinoSlotSorteio = &H004D6DA0
        Case &H000007CC: DestinoSlotSorteio = &H004D7AB0
        Case &H000007D0: DestinoSlotSorteio = &H004D7D70
    End Select
End Function

Public Function DestinoChamadaPrioritaria(ByVal CallVA As Long) As Long
    Select Case CallVA
        Case &H004B35C3: DestinoChamadaPrioritaria = &H004BA3C0
        Case &H004B959A: DestinoChamadaPrioritaria = &H004BA3C0
        Case &H004B95BB: DestinoChamadaPrioritaria = &H004BE0F0
        Case &H004B9F7B: DestinoChamadaPrioritaria = &H004BA3C0
        Case &H004D17E5: DestinoChamadaPrioritaria = &H004D1D50
        Case &H004D348C: DestinoChamadaPrioritaria = &H004BA3C0
    End Select
End Function

' 004BA9F2 initializes success before early exit 004BABD8.
' 004BAE20 clears it in the explicit initialization-failure branch.
' Only the direct normal projections, not exception Resume.
Public Function SaidaIniciaRodadaObservada(ByVal Falha148 As Boolean) As Boolean
    SaidaIniciaRodadaObservada = Not Falha148
End Function

' 004B95A9 / 004D349B consume the output; 004B9F7B does not.
Public Function ProssegueAposInicia(ByVal CallVA As Long, ByVal Resultado As Boolean) As Boolean
    Select Case CallVA
        Case &H4B9F7B: ProssegueAposInicia = True
        Case &H4B35C3, &H4B959A, &H4D348C: ProssegueAposInicia = Resultado
    End Select
End Function
