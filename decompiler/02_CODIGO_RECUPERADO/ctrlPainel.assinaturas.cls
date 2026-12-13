' TypeLib MSFT embutida em Sorteio/ctrlPainel.ocx (PE32 x86).
' LIBID Painel {7B417555-4E53-480C-80E6-392698EC5235}, versao 2.0, LCID 1033.
' Interface _ctrlPainel IID {2490DFF7-10CB-4411-8094-7A394BAE4669}: dispatch, 5 funcs.
' Coclass ctrlPainel CLSID {759428A0-DF83-42C4-97B1-506EE538E17A}.
' Interface de eventos __ctrlPainel IID {0D8B5359-0764-4E9E-BA58-FA867D4E3CD4}: 0 funcs.
' O TypeLib confirma 3 TypeInfos.
' FileVersion PE 1.00; ProductName ctrlPainel; CompanyName Meta.

' Stub documental baseado em ctrlPainel.123 e no excerto objdump.
' NAO E O CODIGO-FONTE ORIGINAL. Os corpos VB6 foram compilados em codigo nativo.
' Revisao TypeLib MSFT: 5 membros; variantes dos setters por referencia.
' Bola: Integer e Boolean ByRef. DISPIDs e slots em COM/TYPELIB_MEMBROS_META.csv.
'
' Correcao de assinatura: ctrlPainel.metadata.txt preserva nomes duplicados em
' Property Let, mas ctrlPainel.123 declara um argumento explicito (pCor) e cada
' acessor termina com retn 8h. Os stubs usam um argumento de valor por Property Let.

Option Explicit

Public Property Let CorSorteada(ByRef pCor As Variant)
    ' VA 0x1100B0E0; valor armazenado no campo interno +0x3C.
End Property

Public Property Let CorUltimaSorteada(ByRef pCor As Variant)
    ' VA 0x1100B150; valor armazenado no campo interno +0x5C.
End Property

Public Property Let CorNaoSorteada(ByRef pCor As Variant)
    ' VA 0x1100B1C0; valor armazenado no campo interno +0x7C.
End Property

Public Sub Bola(ByRef p_NumBola As Integer, ByRef p_Fl_Sorteada As Boolean)
    ' VA 0x1100B230.
    ' B270: flag WORD lido por ponteiro; numero tambem WORD por ponteiro.
    ' B2D8/B341/B3BF: ForeColor campo +0x5C, BackStyle=1, BackColor +0x6C.
    ' B3E6/B446/B4BF: se ultima<>0, ForeColor +0x3C e BackColor +0x4C.
    ' B4EC: guarda numero (WORD) em +0x8C.
    ' B545/B5BE: ramo zero muda ForeColor +0x7C e BackStyle=0, sem alterar ultima.
    ' _Label IID confirmado; nomes dos slots por correlacao IDL externa.
    ' BackStyle e short, nao booleano. Ver COM/RECONSTRUCAO_NATIVA_XREFS_META.md.
End Sub

Public Sub ZeraPainel()
    ' VA 0x1100B630.
    ' Zera o campo de ultima bola (+0x8C), percorre os indices 1..90,
    ' aplica ForeColor +0x7C (B6D1) e BackStyle=0 (B73F).
    ' As legendas 01..90 nao sao apagadas pelo trecho examinado.
End Sub

' Revisao estatica 2026-12-13:
' ctrlPainel.ocx e PE32 x86, importa MSVBVM60.DLL e contem strings
' UserControl/VB6.OLB. Isso confirma a origem VB6 do controle Meta.
' O dump .123 permanece a fonte de offsets e instrucoes; a TypeLib confirma
' cinco membros publicos; tipos, memids e slots extraidos na revisao COM.
' Inventario/analise: COM/ANALISE_ESTATICA_BINARIOS_2026-12-13.md.

' Implementacao separada: ctrlPainel.reconstruido.ctl (nao original).
