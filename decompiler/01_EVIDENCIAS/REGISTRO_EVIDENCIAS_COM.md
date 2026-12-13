# Registro de evidências — correlação COM/TypeLib

Data: 2026-12-13  
Branch: \`decompiler\`

| ID | Evidência primária | Localização | Conclusão | Confiança |
|---|---|---|---|---|
| COM-001 | TYPELIB ctrlCartela15 | Sorteio/ctrlCartela15.ocx, offset 0x10754, 3532 bytes | _ctrlCartela15 IID 0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E; 20 funções | Confirmada |
| COM-002 | TYPELIB ctrlPainel | Sorteio/ctrlPainel.ocx, offset 0xD520, 2072 bytes | _ctrlPainel IID 2490DFF7-10CB-4411-8094-7A394BAE4669; 5 funções | Confirmada |
| COM-003 | FUNCINFO/MemberID/NameOffset ctrlCartela15 | TYPELIB MSFT _ctrlCartela15 | DISPIDs e VtableOffsets de Inicializa/TrocaCores/NumerosCartela/Sorteado | Confirmada |
| COM-004 | FUNCINFO/MemberID/NameOffset ctrlPainel | TYPELIB MSFT _ctrlPainel | DISPIDs e VtableOffsets de Bola/ZeraPainel e três propriedades | Confirmada |
| COM-005 | Getter Bilhete | frmSorteioRandomico.frm, Proc_15_21, call [form+039C] antes de DISPID 60030009 | getter +039C retorna Bilhete/ctrlCartela15 | Confirmada pela concordância TypeLib |
| COM-006 | Getter Painel | frmSorteioRandomico.frm, Proc_15_21/38, call [form+03D0] antes de DISPIDs 680300xx/60030005/06 | getter +03D0 retorna Painel/ctrlPainel | Confirmada pela concordância TypeLib |
| COM-007 | Inicializa | frm Proc_15_21, helper 004BDD2F | Bilhete.Inicializa argc=0; corpo não lê seis Optional Variant | Confirmada |
| COM-008 | Paleta Painel | frm Proc_15_21, helpers 004BDDA9/004BDDF3/004BDE3D | CorSorteada=FFFFFF; CorUltimaSorteada=FFFFFF; CorNaoSorteada=C0C0C0 | Confirmada |
| COM-009 | Reset Painel | frm Proc_15_21, helper 004BDE58 | Painel.ZeraPainel, argc=0 | Confirmada |
| COM-010 | Bola corrente | frm Proc_15_38, helper 004D0BEB | Painel.Bola(numero_atual, True), VARIANTs VT_I2/VT_BOOL | Confirmada |
| COM-011 | Conteúdo cartela | frm Proc_15_41, helper 004D3C99 | Bilhete.NumerosCartela: SAFEARRAY(BSTR) 15 elementos, Integer mask, BSTR opcional | Confirmada |
| COM-012 | Sorteado interno | ctrlCartela15.123 + TypeLib VtableOffset +07B0 | slot +07B0 é Sorteado, DISPID 6003000E | Confirmada |
| COM-013 | CorArmado | ctrlCartela15.123, Sorteado VA 1100CB30 | contador por grupo de cinco; limiar >=4 no mesmo grupo | Confirmada como regra visual |
| COM-014 | Bola parâmetros | ctrlPainel.123 linhas 2189–2255 + TypeLib ParamInfo | ByRef Integer e ByRef Boolean; corpo dereferencia ambos | Confirmada |
| COM-015 | Resize/Initialize | .123 + UserControlEvents padrão | UnknownEvent_7=Resize; UnknownEvent_17=Initialize | Confirmada por ordinal e corpo |
| COM-016 | Persistência UserControl | ctrlCartela15.123 UnknownEvent_1F/_20 | _1F grava PropertyBag; _20 lê PropertyBag | Confirmada pelo corpo |
| COM-017 | Slots _Label/_PictureBox | OCXs + VB6.OLB IDL | Caption/BackColor/ForeColor/BackStyle/Picture slots mapeados | Confirmada |
| COM-018 | Array de controles | OCXs, chamadas +040 com índice e objeto de retorno | Item(Index) | Inferência forte |
| COM-019 | Bytes dos sete callsites | 08_DESASSEMBLY/XREF_META_DISPID_EXE.csv | push DISPIDs e chamadas FF 15 44 10 40 00 / FF 15 7C 13 40 00 | Confirmada |

## Preservação

Os binários originais em \`Sorteio/\` e os listings \`.123\` não foram reescritos. Os contratos estão nos arquivos \`.assinaturas.cls\`; os metadados TypeLib estão em \`02_CODIGO_RECUPERADO/COM/\`; a matriz PEOS está em \`06_TESTES/MATRIZ_EVIDENCIAS.md\`.

Referência externa do IDL VB6.OLB (OLE_COLOR, _Label, _PictureBox e UserControlEvents): https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a.
