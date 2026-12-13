' TypeLib MSFT embutida em Sorteio/ctrlPainel.ocx (PE32 x86).
' LIBID Painel {7B417555-4E53-480C-80E6-392698EC5235}, versao 2.0, LCID 1033.
' Interface _ctrlPainel IID {2490DFF7-10CB-4411-8094-7A394BAE4669}: dispatch, 5 funcs.
' Coclass ctrlPainel CLSID {759428A0-DF83-42C4-97B1-506EE538E17A}.
' Interface de eventos __ctrlPainel IID {0D8B5359-0764-4E9E-BA58-FA867D4E3CD4}: 0 funcs.
' O TypeLib confirma 3 TypeInfos.
' FileVersion PE 1.00; ProductName ctrlPainel; CompanyName Meta.

' Stub documental baseado em ctrlPainel.123 e no excerto objdump.
' NAO E O CODIGO-FONTE ORIGINAL. Os corpos VB6 foram compilados em codigo nativo.
' Variant/ByVal sao placeholders de sintaxe: tipos e convencao ByVal/ByRef originais
' nao foram determinados pela desmontagem/TypeLib nesta etapa.
'
' Correcao de assinatura: ctrlPainel.metadata.txt preserva nomes duplicados em
' Property Let, mas ctrlPainel.123 declara um argumento explicito (pCor) e cada
' acessor termina com retn 8h. Os stubs usam um argumento de valor por Property Let.

Option Explicit

Public Property Let CorSorteada(ByVal pCor As Variant)
    ' VA 0x1100B0E0; valor armazenado no campo interno +0x3C.
End Property

Public Property Let CorUltimaSorteada(ByVal pCor As Variant)
    ' VA 0x1100B150; valor armazenado no campo interno +0x5C.
End Property

Public Property Let CorNaoSorteada(ByVal pCor As Variant)
    ' VA 0x1100B1C0; valor armazenado no campo interno +0x7C.
End Property

Public Sub Bola(ByVal p_NumBola As Variant, ByVal p_Fl_Sorteada As Variant)
    ' VA 0x1100B230.
    ' Evidencia x86: p_Fl_Sorteada e lido como WORD e ramifica quando zero.
    ' Caminho nao zero: aplica CorUltimaSorteada ao numero atual, ativa uma
    ' propriedade booleana (slot COM +0x144; nome ainda nao resolvido),
    ' recolore o numero anteriormente guardado com CorSorteada (o ramo nao mostra
    ' reset explicito do slot booleano +0x144 para essa bola) e guarda p_NumBola no campo interno +0x8C.
    ' Caminho zero: aplica CorNaoSorteada ao numero indicado e escreve 0 no slot +0x144.
    ' A identificacao nominal dos slots COM ainda depende de correlacao TypeLib/vtable.
End Sub

Public Sub ZeraPainel()
    ' VA 0x1100B630.
    ' Zera o campo de ultima bola (+0x8C), percorre os indices 1..90,
    ' aplica CorNaoSorteada e escreve 0 no slot booleano COM +0x144.
    ' As legendas 01..90 nao sao apagadas pelo trecho examinado.
End Sub

' Revisao estatica 2026-12-13:
' ctrlPainel.ocx e PE32 x86, importa MSVBVM60.DLL e contem strings
' UserControl/VB6.OLB. Isso confirma a origem VB6 do controle Meta.
' O dump .123 permanece a fonte de offsets e instrucoes; a TypeLib confirma
' cinco membros publicos, mas nao fornece corpos nem VARTYPE/ByRef originais.
' Inventario/analise: COM/ANALISE_ESTATICA_BINARIOS_2026-12-13.md.
