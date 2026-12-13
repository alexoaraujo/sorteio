' TypeLib MSFT embutida em Sorteio/ctrlCartela15.ocx (PE32 x86).
' LIBID Cartela15 {F58E820D-BB1C-40E4-8223-6BC5DDE1E398}, versao 5.0, LCID 1033.
' Interface _ctrlCartela15 IID {0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E}: dispatch, 20 funcs.
' Coclass ctrlCartela15 CLSID {A727D19C-D32F-49BD-B7AB-F66430D7DAFA}.
' Interface de eventos __ctrlCartela15 IID {E4049465-83C2-45B3-B5D5-6C440FDBBD6A}: 0 funcs.
' Quatro metodos + oito pares Property Get/Let = 20 funcoes, conforme TypeLib.
' Tipos Variant sao placeholders; DISPIDs e corpos nativos nao recuperados.
' FileVersion PE 1.01; ProductName ctrlCartela15; CompanyName Meta.

' Reconstituição de assinaturas baseada em ctrlCartela15.txt.
' NÃO É O CÓDIGO-FONTE ORIGINAL: os corpos foram compilados em código nativo e não foram recuperados.
' Tipos dos parâmetros não aparecem no dump; Variant é apenas placeholder documental.
' Os nomes duplicados pCor em Property Let foram preservados como observação; o segundo argumento foi renomeado abaixo apenas para evitar colisão em um stub compilável.

Option Explicit

Public Sub Inicializa(ByVal p_CorPadrao_Numero As Variant, ByVal p_CorPadrao_Fundo As Variant, ByVal p_CorSorteado_Numero As Variant, ByVal p_CorSorteado_Fundo As Variant, ByVal p_CorArmado_Numero As Variant, ByVal p_CorArmado_Fundo As Variant)
    ' RECUPERADO: assinatura pública. Corpo não recuperado.
    ' Endereço do dump: 0x1100BB40.
End Sub

Public Sub TrocaCores(ByVal p_CorTitulo As Variant, ByVal p_CorTitulo_Fundo As Variant, ByVal p_CorPadrao_Numero As Variant, ByVal p_CorPadrao_Fundo As Variant, ByVal p_CorSorteado_Numero As Variant, ByVal p_CorSorteado_Fundo As Variant, ByVal p_CorArmado_Numero As Variant, ByVal p_CorArmado_Fundo As Variant)
    ' RECUPERADO: assinatura pública. Corpo não recuperado.
    ' Endereço do dump: 0x1100BE90.
End Sub

Public Sub NumerosCartela(ByVal p_NumerosBilhete As Variant, ByVal p_Sorteado As Variant, ByVal p_Bilhete As Variant)
    ' RECUPERADO: assinatura pública. Corpo não recuperado.
    ' Endereço do dump: 0x1100C730.
End Sub

Public Sub Sorteado(ByVal p_Numero As Variant)
    ' RECUPERADO: assinatura pública. Corpo não recuperado.
    ' Endereço do dump: 0x1100CB30.
End Sub

Public Property Let CorTitulo(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorTitulo(pCor, pCor); pCor_Value é renomeação sintética.
    ' Endereço: 0x1100D3C0.
End Property
Public Property Get CorTitulo() As Variant
    ' Endereço: 0x1100D480. Tipo de retorno original desconhecido.
End Property

Public Property Let CorTitulo_Fundo(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorTitulo_Fundo(pCor, pCor).
    ' Endereço: 0x1100D4F0.
End Property
Public Property Get CorTitulo_Fundo() As Variant
    ' Endereço: 0x1100D5B0.
End Property

Public Property Let CorPadrao_Numero(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorPadrao_Numero(pCor, Unknown).
    ' Endereço: 0x1100D620.
End Property
Public Property Get CorPadrao_Numero() As Variant
    ' Endereço: 0x1100D790.
End Property

Public Property Let CorPadrao_Fundo(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorPadrao_Fundo(pCor, pCor).
    ' Endereço: 0x1100D800.
End Property
Public Property Get CorPadrao_Fundo() As Variant
    ' Endereço: 0x1100D970.
End Property

Public Property Let CorSorteado_Numero(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorSorteado_Numero(pCor, pCor).
    ' Endereço: 0x1100D9E0.
End Property
Public Property Get CorSorteado_Numero() As Variant
    ' Endereço: 0x1100DA40.
End Property

Public Property Let CorSorteado_Fundo(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorSorteado_Fundo(pCor, Unknown).
    ' Endereço: 0x1100DAB0.
End Property
Public Property Get CorSorteado_Fundo() As Variant
    ' Endereço: 0x1100DB10.
End Property

Public Property Let CorArmado_Numero(ByVal pCor As Variant, ByVal pCor_Value As Variant)
    ' Dump original: Property Let CorArmado_Numero(pCor, Unknown).
    ' Endereço: 0x1100DB80.
End Property
Public Property Get CorArmado_Numero() As Variant
    ' Endereço: 0x1100DBE0.
End Property

Public Property Let CorArmado_Fundo(ByVal pCor As Variant, ByVal p_Numero As Variant)
    ' Endereço: 0x1100DC50.
End Property
Public Property Get CorArmado_Fundo() As Variant
    ' Endereço: 0x1100DCB0.
End Property
