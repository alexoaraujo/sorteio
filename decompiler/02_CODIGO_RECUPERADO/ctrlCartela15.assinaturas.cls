' TypeLib MSFT embutida em Sorteio/ctrlCartela15.ocx (PE32 x86).
' LIBID Cartela15 {F58E820D-BB1C-40E4-8223-6BC5DDE1E398}, versao 5.0, LCID 1033.
' Interface _ctrlCartela15 IID {0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E}: dispatch, 20 funcs.
' Coclass ctrlCartela15 CLSID {A727D19C-D32F-49BD-B7AB-F66430D7DAFA}.
' Interface de eventos __ctrlCartela15 IID {E4049465-83C2-45B3-B5D5-6C440FDBBD6A}: 0 funcs.
' Quatro metodos + oito pares Property Get/Let = 20 funcoes, conforme TypeLib.
' FileVersion PE 1.01; ProductName ctrlCartela15; CompanyName Meta.

' Stub documental baseado em ctrlCartela15.123, designer e desmontagem x86.
' NAO E O CODIGO-FONTE ORIGINAL. Tipos e passagem extraidos da TypeLib MSFT.
' Ver COM/TYPELIB_MEMBROS_META.csv; ultimo BSTR tem flag optional, cParamsOpt=0.
'
' Correcao de assinatura: o metadata.txt registra argumentos duplicados/Unknown
' em Property Let; ctrlCartela15.123 mostra um unico argumento explicito por Let
' e epilogos retn 8h. TrocaCores testa IsMissing para cada um dos oito argumentos,
' portanto os parametros foram marcados Optional neste stub.

Option Explicit

Public Sub Inicializa(Optional ByRef p_CorPadrao_Numero As Variant, Optional ByRef p_CorPadrao_Fundo As Variant, Optional ByRef p_CorSorteado_Numero As Variant, Optional ByRef p_CorSorteado_Fundo As Variant, Optional ByRef p_CorArmado_Numero As Variant, Optional ByRef p_CorArmado_Fundo As Variant)
    ' VA 0x1100BB40.
    ' Zera o estado/mask interno (+0x58) e percorre 3 grupos (10,20,30)
    ' x 5 posicoes (1..5), formando indices de controle 11..15, 21..25, 31..35.
    ' Os seis argumentos sao opcionais e nao lidos no corpo; usa campos existentes.
End Sub

Public Sub TrocaCores(Optional ByRef p_CorTitulo As Variant, Optional ByRef p_CorTitulo_Fundo As Variant, Optional ByRef p_CorPadrao_Numero As Variant, Optional ByRef p_CorPadrao_Fundo As Variant, Optional ByRef p_CorSorteado_Numero As Variant, Optional ByRef p_CorSorteado_Fundo As Variant, Optional ByRef p_CorArmado_Numero As Variant, Optional ByRef p_CorArmado_Fundo As Variant)
    ' VA 0x1100BE90.
    ' rtcIsMissing e testado para os oito argumentos; atualiza somente os valores
    ' fornecidos. Os dois primeiros correspondem as cores do titulo; os demais
    ' correspondem as cores de numero/fundo padrao, sorteado e armado.
End Sub

Public Sub NumerosCartela(ByRef p_NumerosBilhete() As String, ByVal p_Sorteado As Integer, Optional ByRef p_Bilhete As String = "")
    ' VA 0x1100C730.
    ' C78D/C794: rtcIsEmpty sobre BSTR por referencia do bilhete.
    ' C7BF/C818: Caption do titulo; C9E8/CA49: lblNum(base+coluna).
    ' CA00-CA34: SAFEARRAY unidimensional; limites e indice logico 1..15.
    ' CABE: slot proprio +0x7B0 = Sorteado, confirmado pela TypeLib.
    ' DISPID 0x6003000E.
End Sub

Public Sub Sorteado(ByVal p_Numero As Long)
    ' VA 0x1100CB30.
    ' p_Numero e usado como mascara de 15 bits: posicao i testa 2^(i-1).
    ' O estado de cada posicao e materializado em um array interno; a mascara
    ' recebida e guardada no campo +0x58.
    ' CBB4: contador reiniciado a cada grupo de cinco posicoes.
    ' D032: se contagem DO GRUPO >=4, segunda passagem nas cinco posicoes.
    ' D18E/D208: cores sorteado nas marcadas; D269/D2E3: armado nas demais.
    ' CD67-CDB2 e CF44-CF57: atribuicao/limpeza de imagem COM.
    ' D34F: grava mascara em +0x58. Nao e regra de premiacao comprovada.
    ' Ver COM/RECONSTRUCAO_NATIVA_XREFS_META.md.
End Sub

Public Property Let CorTitulo(ByRef pCor As OLE_COLOR)
    ' VA 0x1100D3C0; campo interno +0x5C.
End Property
Public Property Get CorTitulo() As OLE_COLOR
    ' VA 0x1100D480; retorno OLE_COLOR identificado no HREFTYPE 0xD.
End Property

Public Property Let CorTitulo_Fundo(ByRef pCor As OLE_COLOR)
    ' VA 0x1100D4F0; campo interno +0x60.
End Property
Public Property Get CorTitulo_Fundo() As OLE_COLOR
    ' VA 0x1100D5B0.
End Property

Public Property Let CorPadrao_Numero(ByRef pCor As OLE_COLOR)
    ' VA 0x1100D620; campo interno +0x64.
End Property
Public Property Get CorPadrao_Numero() As OLE_COLOR
    ' VA 0x1100D790.
End Property

Public Property Let CorPadrao_Fundo(ByRef pCor As OLE_COLOR)
    ' VA 0x1100D800; campo interno +0x68.
End Property
Public Property Get CorPadrao_Fundo() As OLE_COLOR
    ' VA 0x1100D970.
End Property

Public Property Let CorSorteado_Numero(ByRef pCor As OLE_COLOR)
    ' VA 0x1100D9E0; campo interno +0x6C.
End Property
Public Property Get CorSorteado_Numero() As OLE_COLOR
    ' VA 0x1100DA40.
End Property

Public Property Let CorSorteado_Fundo(ByRef pCor As OLE_COLOR)
    ' VA 0x1100DAB0; campo interno +0x70.
End Property
Public Property Get CorSorteado_Fundo() As OLE_COLOR
    ' VA 0x1100DB10.
End Property

Public Property Let CorArmado_Numero(ByRef pCor As OLE_COLOR)
    ' VA 0x1100DB80; campo interno +0x74.
End Property
Public Property Get CorArmado_Numero() As OLE_COLOR
    ' VA 0x1100DBE0.
End Property

Public Property Let CorArmado_Fundo(ByRef pCor As OLE_COLOR)
    ' VA 0x1100DC50; campo interno +0x78.
End Property
Public Property Get CorArmado_Fundo() As OLE_COLOR
    ' VA 0x1100DCB0.
End Property

' Revisao estatica 2026-12-13:
' ctrlCartela15.ocx e PE32 x86, importa MSVBVM60.DLL e contem strings
' UserControl/VB6.OLB. Isso confirma a origem VB6 do controle Meta.
' O dump .123 permanece a fonte de offsets e instrucoes; a TypeLib confirma
' quatro metodos e oito pares Get/Let, totalizando vinte membros.
' Inventario/analise: COM/ANALISE_ESTATICA_BINARIOS_2026-12-13.md.

' Implementacao separada: ctrlCartela15.reconstruido.ctl (nao original).
