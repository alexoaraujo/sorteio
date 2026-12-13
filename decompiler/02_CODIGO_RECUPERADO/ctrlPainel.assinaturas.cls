' CONTRATO COM RECUPERADO — ctrlPainel.ocx
' Interface _ctrlPainel — IID {2490DFF7-10CB-4411-8094-7A394BAE4669}
' TypeLib MSFT: recurso TYPELIB no offset PE 0xD520, tamanho 2072 bytes.
' DISPIDs/slots:
' CorSorteada 68030002/+07A4; CorUltimaSorteada 68030001/+07A8;
' CorNaoSorteada 68030000/+07AC; Bola 60030005/+07B0; ZeraPainel 60030006/+07B4.
' A interface-fonte __ctrlPainel possui zero métodos.

Option Explicit

Public Property Let CorSorteada(ByRef pCor As Variant)
End Property

Public Property Let CorUltimaSorteada(ByRef pCor As Variant)
End Property

Public Property Let CorNaoSorteada(ByRef pCor As Variant)
End Property

Public Sub Bola(ByRef p_NumBola As Integer, ByRef p_Fl_Sorteada As Boolean)
    ' Native VA 1100B230. O corpo dereferencia Integer e Boolean.
    ' p_NumBola indexa o array de 90 Labels; p_Fl_Sorteada escolhe o ramo
    ' de destaque ou restauração visual.
End Sub

Public Sub ZeraPainel()
    ' Native VA 1100B630. Restaura ForeColor/BackStyle nos índices 1..90
    ' e zera o índice da última bola; não há evidência de limpeza de Caption.
End Sub

' Estado interno:
' CorSorteada       -> campo +003C
' CorUltimaSorteada -> campo +005C
' CorNaoSorteada    -> campo +007C
' Última bola       -> campo +008C
'
' Bola(True): bola corrente usa campo +005C e BackStyle=1; se havia bola
' anterior, ela usa campo +003C. Bola(False) restaura a bola indicada.
' ZeraPainel percorre 1..90, usa CorNaoSorteada e BackStyle=0.
'
' Chamadores: frmSorteioRandomico.frm Proc_15_21 (cores + ZeraPainel) e
' Proc_15_38 (Bola(numero_atual, True)).
