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
