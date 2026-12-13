' CONTRATO COM RECUPERADO — ctrlCartela15.ocx
' Interface _ctrlCartela15 — IID {0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E}
' TypeLib MSFT: recurso TYPELIB no offset PE 0x10754, tamanho 3532 bytes.
' DISPIDs/slots: Inicializa 60030009/+07A4; TrocaCores 6003000A/+07A8;
' NumerosCartela 6003000D/+07AC; Sorteado 6003000E/+07B0.
'
' Inicializa: seis Optional ByRef Variant na TypeLib. O corpo nativo não lê
' esses argumentos; o formulário chama Bilhete.Inicializa sem argumentos.
' TrocaCores: oito Optional ByRef Variant; usa rtcIsMissing e reaplica Sorteado.
' NumerosCartela: ByRef SAFEARRAY(BSTR) de 15 posições, Integer-mask e
' Optional ByRef BSTR de identificação/título.
' Sorteado: ByVal Long; máscara de 15 bits, processada em três grupos de cinco.
'
' Propriedades de cor: DISPID CorTitulo 68030007; CorTitulo_Fundo 68030006;
' CorPadrao_Numero 68030005; CorPadrao_Fundo 68030004;
' CorSorteado_Numero 68030003; CorSorteado_Fundo 68030002;
' CorArmado_Numero 68030001; CorArmado_Fundo 68030000.
' Property Let recebe OLE_COLOR por referência; Property Get retorna Long.

Option Explicit

Public Sub Inicializa( _
    Optional ByRef p_CorPadrao_Numero As Variant, _
    Optional ByRef p_CorPadrao_Fundo As Variant, _
    Optional ByRef p_CorSorteado_Numero As Variant, _
    Optional ByRef p_CorSorteado_Fundo As Variant, _
    Optional ByRef p_CorArmado_Numero As Variant, _
    Optional ByRef p_CorArmado_Fundo As Variant)
    ' Native VA 1100BB40. Os argumentos existem no contrato TypeLib, mas
    ' não são lidos pelo corpo recuperado; usa as propriedades já armazenadas.
End Sub

Public Sub TrocaCores( _
    Optional ByRef p_CorTitulo As Variant, _
    Optional ByRef p_CorTitulo_Fundo As Variant, _
    Optional ByRef p_CorPadrao_Numero As Variant, _
    Optional ByRef p_CorPadrao_Fundo As Variant, _
    Optional ByRef p_CorSorteado_Numero As Variant, _
    Optional ByRef p_CorSorteado_Fundo As Variant, _
    Optional ByRef p_CorArmado_Numero As Variant, _
    Optional ByRef p_CorArmado_Fundo As Variant)
    ' Native VA 1100BE90. Parâmetros opcionais; a rotina testa ausência e
    ' re-renderiza a máscara chamando Sorteado pelo slot +07B0.
End Sub

Public Sub NumerosCartela( _
    ByRef p_NumerosBilhete() As String, _
    ByVal p_Sorteado As Integer, _
    Optional ByRef p_Bilhete As String)
    ' Native VA 1100C730. SAFEARRAY(BSTR) unidimensional, 15 elementos;
    ' p_Sorteado é máscara Integer; p_Bilhete é BSTR opcional.
    ' O corpo popula as 15 posições e chama Sorteado(p_Sorteado).
End Sub

Public Sub Sorteado(ByVal p_Numero As Long)
    ' Native VA 1100CB30. Máscara Long. O contador é reiniciado por grupo
    ' de cinco; >=4 posições marcadas no mesmo grupo acionam CorArmado nas
    ' posições restantes daquele grupo.
End Sub

Public Property Let CorTitulo(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorTitulo() As Long
End Property

Public Property Let CorTitulo_Fundo(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorTitulo_Fundo() As Long
End Property

Public Property Let CorPadrao_Numero(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorPadrao_Numero() As Long
End Property

Public Property Let CorPadrao_Fundo(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorPadrao_Fundo() As Long
End Property

Public Property Let CorSorteado_Numero(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorSorteado_Numero() As Long
End Property

Public Property Let CorSorteado_Fundo(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorSorteado_Fundo() As Long
End Property

Public Property Let CorArmado_Numero(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorArmado_Numero() As Long
End Property

Public Property Let CorArmado_Fundo(ByRef pCor As OLE_COLOR)
End Property
Public Property Get CorArmado_Fundo() As Long
End Property

' Referências: ctrlCartela15.123 linhas 1599-1896 (Inicializa),
' 1898-2136 (TrocaCores), 2138-2491 (NumerosCartela), 2493-3236 (Sorteado).
' Chamadores: frmSorteioRandomico.frm Proc_15_21 (Inicializa, argc=0) e
' Proc_15_41 (NumerosCartela, argc=3). O formulário não chama diretamente
' TrocaCores/Sorteado no listing recuperado; Sorteado é chamado internamente.
