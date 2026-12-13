' TypeLib MSFT embutida em Sorteio/ctrlPainel.ocx (PE32 x86).
' LIBID Painel {7B417555-4E53-480C-80E6-392698EC5235}, versao 2.0, LCID 1033.
' Interface _ctrlPainel IID {2490DFF7-10CB-4411-8094-7A394BAE4669}: dispatch, 5 funcs.
' Coclass ctrlPainel CLSID {759428A0-DF83-42C4-97B1-506EE538E17A}.
' Interface de eventos __ctrlPainel IID {0D8B5359-0764-4E9E-BA58-FA867D4E3CD4}: 0 funcs.
' O TypeLib confirma 3 TypeInfos; ctrlPainel.txt confirma os 5 membros abaixo.
' Tipos Variant sao placeholders; VARTYPE/DISPID e corpos nativos nao recuperados.
' FileVersion PE 1.00; ProductName ctrlPainel; CompanyName Meta.

' Reconstituição de assinaturas baseada em Sorteio/ctrlPainel.txt.
' NÃO É O CÓDIGO-FONTE ORIGINAL. Corpos não recuperados.
' Tipos Variant são placeholders porque os tipos originais não constam no dump.

Option Explicit

Public Property Let CorSorteada(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump: Property Let CorSorteada(pCor, pCor); endereço 0x1100B0E0.
End Property

Public Property Let CorUltimaSorteada(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump: Property Let CorUltimaSorteada(pCor, pCor); endereço 0x1100B150.
End Property

Public Property Let CorNaoSorteada(ByVal pCor As Variant, ByVal p_NumBola As Variant)
    ' Endereço 0x1100B1C0.
End Property

Public Sub Bola(ByVal p_NumBola As Variant, ByVal p_Fl_Sorteada As Variant)
    ' RECUPERADO: assinatura pública. A desmontagem testa p_Fl_Sorteada e acessa propriedades COM.
    ' A semântica visual exata ainda não foi reconstruída. Endereço 0x1100B230.
End Sub

Public Sub ZeraPainel()
    ' RECUPERADO: assinatura pública. Corpo não recuperado. Endereço 0x1100B630.
End Sub
