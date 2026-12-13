# ctrlPainel.ocx — contrato COM recuperado

- PE32 x86; file version 1.00; ProductName ctrlPainel; CompanyName Meta.
- TypeLib MSFT Painel 2.0, LCID 1033, 3 TypeInfos.
- LIBID {7B417555-4E53-480C-80E6-392698EC5235}
- Coclass ctrlPainel CLSID {759428A0-DF83-42C4-97B1-506EE538E17A}
- Dispatch interface _ctrlPainel IID {2490DFF7-10CB-4411-8094-7A394BAE4669}, 5 funcs.
- Source/event interface __ctrlPainel IID {0D8B5359-0764-4E9E-BA58-FA867D4E3CD4}, 0 funcs.

| Membro | Endereco do dump | Observacao |
|---|---:|---|
| Property Let CorSorteada(pCor) | 0x1100B0E0 | Setter |
| Property Let CorUltimaSorteada(pCor) | 0x1100B150 | Setter |
| Property Let CorNaoSorteada(pCor) | 0x1100B1C0 | Setter |
| Bola(p_NumBola, p_Fl_Sorteada) | 0x1100B230 | Metodo publico |
| ZeraPainel() | 0x1100B630 | Metodo publico |

A listagem original e Sorteio/ctrlPainel.txt. Ela tambem lista dois eventos
privados UserControl_UnknownEvent (0x1100AF90 e 0x1100AEC0), fora dos cinco
membros publicos. O TypeLib confirma GUIDs/contagem, nao corpos nativos,
VARTYPE ou DISPID. O stub mantem Variant como placeholder.


## Revisão do binário — 2026-12-13

A inspeção PE confirmou PE32 x86, import de MSVBVM60.DLL e referências UserControl/VB6.OLB. O controle Meta é VB6 UserControl. Os dumps `.123`, `.ctx` e `.assinaturas.cls` continuam sendo a evidência disponível para os cinco membros; a tradução nativa completa ainda está pendente. Ver [RECUPERACAO_CODIGO_NATIVO.md](RECUPERACAO_CODIGO_NATIVO.md).

## Revisão nativa dos controles Meta — 2026-12-13

Consultar [reconstrução nativa e referências cruzadas](RECONSTRUCAO_NATIVA_XREFS_META.md). Os quatro dumps (Bola, ZeraPainel, NumerosCartela e Sorteado) têm 1.635 endereços associados aos bytes PE originais; não constituem nova decodificação independente nem fontes VB6 originais. O slot _Label +0x144 corresponde a BackStyle (short), por correlação com IID e IDL externa. O limiar visual de quatro marcações em Sorteado é por grupo de cinco posições. Os callsites individuais no EXE permanecem pendentes; o designer do formulário confirma as duas instâncias.


## Contrato confirmado diretamente no MSFT

[TYPELIB_MEMBROS_META.csv](TYPELIB_MEMBROS_META.csv): 5 registros, DISPIDs, offsets e parâmetros. Bola = ByRef Integer, ByRef Boolean; setters = ByRef Variant. A análise anterior de tipos desconhecidos foi superada. [Referências cruzadas e fontes](CONTRATOS_XREFS_E_FONTES_META.md).
