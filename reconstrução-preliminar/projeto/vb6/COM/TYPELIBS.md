# Type Libraries recuperadas

Os dados abaixo foram extraidos de recursos MSFT embutidos nos PE ou do
STDOLE2.TLB standalone. LCID 1033. TypeInfos e a contagem de registros do
typelib, nao a quantidade de coclasses.

| Biblioteca | Versao | LIBID | TypeInfos | Artefato |
|---|---:|---|---:|---|
| stdole | 2.0 | {00020430-0000-0000-C000-000000000046} | 42 | STDOLE2.TLB |
| DERuntimeObjects | 1.0 | {3D5C6BF0-69A3-11D0-B393-00A0C9055D8E} | 7 | MSDERUN.DLL |
| StdFormat | 1.0 | {6B263850-900B-11D0-9484-00A0C91110ED} | 14 | MSSTDFMT.DLL |
| SASMTPLib | 1.0 | {258FA12C-45E4-11D3-9678-0090273F1EE9} | 26 | SASMTP.dll |
| Scripting | 1.0 | {420B2830-E718-11CF-893D-00A0C9054228} | 32 | scrrun.dll |
| Painel | 2.0 | {7B417555-4E53-480C-80E6-392698EC5235} | 3 | ctrlPainel.ocx |
| Cartela15 | 5.0 | {F58E820D-BB1C-40E4-8223-6BC5DDE1E398} | 3 | ctrlCartela15.ocx |
| Threed | 3.0 | {065E6FD1-1BF9-11D2-BAE8-00104B9E0792} | 58 | ssa3d30.ocx |
| SSDataWidgets_B_OLEDB | 3.0 | {4A4AA691-3E6F-11D2-822F-00104B9E07A1} | 92 | ssdw3bo.ocx |
| Listbar | 1.0 | {15138B51-7EB6-11D0-9BB7-0000C0F04C96} | 41 | SSLstBar.ocx |
| TDBDate6 | 1.0 | {A49CE0E0-C0F9-11D2-B0EA-00A024695830} | 50 | tidate6.ocx |
| TDBNumber6 | 1.0 | {49CBFCC0-1337-11D2-9BBF-00A024695830} | 40 | tinumb6.ocx |
| TDBTime6 | 1.0 | {66A5AC41-25A9-11D2-9BBF-00A024695830} | 41 | titime6.ocx |
| TrueOleDBGrid60 | 6.0 | {0D6234D1-DBA2-11D1-B5DF-0060976089D0} | 93 | todg6.ocx |

## Interfaces e coclasses relevantes

### True DBInput 6
- TDBDate CLSID {A49CE0E4-C0F9-11D2-B0EA-00A024695830}; ITDBDate IID {A49CE0E2-C0F9-11D2-B0EA-00A024695830}; ITDBDateEvents IID {A49CE0E3-C0F9-11D2-B0EA-00A024695830}; ITDBDateCalendar IID {A49CE0E1-C0F9-11D2-B0EA-00A024695830}.
- TDBNumber CLSID {49CBFCC2-1337-11D2-9BBF-00A024695830}; ITDBNumber IID {49CBFCC1-1337-11D2-9BBF-00A024695830}; ITDBNumEvents IID {49CBFCC4-1337-11D2-9BBF-00A024695830}; ITDBNumCalc IID {49CBFCC6-1337-11D2-9BBF-00A024695830}.
- TDBTime CLSID {66A5AC44-25A9-11D2-9BBF-00A024695830}; ITDBTime IID {66A5AC42-25A9-11D2-9BBF-00A024695830}; ITDBTimeEvents IID {66A5AC43-25A9-11D2-9BBF-00A024695830}.
- Os tres controles compartilham Caption, Spin, DropDown, Key e DataObject; suporte em tibase6.dll/tishare6.dll.

### Sheridan ActiveThreed Plus
- SSPanel CLSID {065E6FDC-1BF9-11D2-BAE8-00104B9E0792}; ISSPanel IID {065E6FD9-1BF9-11D2-BAE8-00104B9E0792}; DSSPanelEvents IID {065E6FDB-1BF9-11D2-BAE8-00104B9E0792}.
- SSCommand CLSID {065E6FE9-1BF9-11D2-BAE8-00104B9E0792}; ISSCommand IID {065E6FE7-1BF9-11D2-BAE8-00104B9E0792}; DSSCommandEvents IID {065E6FE8-1BF9-11D2-BAE8-00104B9E0792}.
- SSCheck CLSID {065E6FE3-1BF9-11D2-BAE8-00104B9E0792}; ISSCheck IID {065E6FE0-1BF9-11D2-BAE8-00104B9E0792}; DSSCheckEvents IID {065E6FE2-1BF9-11D2-BAE8-00104B9E0792}.

### Sheridan Data Widgets / Infragistics
- SSOleDBGrid CLSID {4A4AA697-3E6F-11D2-822F-00104B9E07A1}; _DSSDBGrid IID {4A4AA695-3E6F-11D2-822F-00104B9E07A1}; events IID {4A4AA696-3E6F-11D2-822F-00104B9E07A1}.
- SSOleDBCombo CLSID {4A4AA69A-3E6F-11D2-822F-00104B9E07A1}; _DSSDBCombo IID {4A4AA698-3E6F-11D2-822F-00104B9E07A1}; events IID {4A4AA699-3E6F-11D2-822F-00104B9E07A1}.
- SSOleDBDropDown CLSID {4A4AA69D-3E6F-11D2-822F-00104B9E07A1}; _DSSDBDropDown IID {4A4AA69B-3E6F-11D2-822F-00104B9E07A1}; events IID {4A4AA69C-3E6F-11D2-822F-00104B9E07A1}.

### True OLE DBGrid 6
- TDBGrid CLSID {0D6234D0-DBA2-11D1-B5DF-0060976089D0}; ITrueDBGridCtrl IID {0D6234D2-DBA2-11D1-B5DF-0060976089D0}; TrueDBGridEvents IID {0D6234D5-DBA2-11D1-B5DF-0060976089D0}.
- TDBDropDown CLSID {0D6234E9-DBA2-11D1-B5DF-0060976089D0}; ITrueDBDropDownCtrl IID {0D6234EA-DBA2-11D1-B5DF-0060976089D0}.

### Outras bibliotecas
- Listbar: SSListBar CLSID {15138B54-7EB6-11D0-9BB7-0000C0F04C96}; ISSListbar IID {15138B52-7EB6-11D0-9BB7-0000C0F04C96}; events IID {15138B53-7EB6-11D0-9BB7-0000C0F04C96}.
- DERuntimeObjects: DataEnvironment CLSID {3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}; _HDataEnvironment IID {C0E45033-5775-11D0-B388-00A0C9055D8E}.
- StdFormat: StdDataFormat CLSID {6D835690-900B-11D0-9484-00A0C91110ED}; IStdDataFormatDisp IID {6C51B910-900B-11D0-9484-00A0C91110ED}.
- Scripting: Dictionary CLSID {EE09B103-97E0-11CF-978F-00A02463E06F}; FileSystemObject CLSID {0D43FE01-F093-11CF-8940-00A0C9054228}; TextStream CLSID {0BB02EC0-EF49-11CF-8940-00A0C9054228}.
- SASMTPLib: CoSMTPMail CLSID {258FA145-45E4-11D3-9678-0090273F1EE9}; ISMTPMail IID {258FA144-45E4-11D3-9678-0090273F1EE9}.


## Evidências complementares de binários — 2026-12-13

As strings ANSI dos binários complementam as TypeLibs sem substituir suas assinaturas: ssdw3bo.ocx contém eventos BeforeUpdate/AfterUpdate/CancelUpdate/BatchUpdate; todg6.ocx contém objetos de coluna, seleção, layouts e row buffer; tidate6/tinumb6/titime6 contêm propriedades de validação/data binding; SSLstBar contém SSListBar/SSListItem; SASMTP.dll contém ProgIDs e classes SMTP. Detalhes em [ANALISE_ESTATICA_BINARIOS_2026-12-13.md](ANALISE_ESTATICA_BINARIOS_2026-12-13.md).

## Contratos e DISPIDs recuperados — 2026-12-13

### ctrlCartela15

| Membro | DISPID | VtableOffset |
|---|---:|---:|
| Inicializa | 60030009 | 07A4 |
| TrocaCores | 6003000A | 07A8 |
| NumerosCartela | 6003000D | 07AC |
| Sorteado | 6003000E | 07B0 |
| CorTitulo Let/Get | 68030007 | 07B4 / 07B8 |
| CorTitulo_Fundo Let/Get | 68030006 | 07BC / 07C0 |
| CorPadrao_Numero Let/Get | 68030005 | 07C4 / 07C8 |
| CorPadrao_Fundo Let/Get | 68030004 | 07CC / 07D0 |
| CorSorteado_Numero Let/Get | 68030003 | 07D4 / 07D8 |
| CorSorteado_Fundo Let/Get | 68030002 | 07DC / 07E0 |
| CorArmado_Numero Let/Get | 68030001 | 07E4 / 07E8 |
| CorArmado_Fundo Let/Get | 68030000 | 07EC / 07F0 |

Assinaturas: Inicializa (6 Optional ByRef Variant); TrocaCores (8 Optional ByRef Variant); NumerosCartela (ByRef SAFEARRAY(BSTR), Integer, Optional ByRef BSTR); Sorteado (Long). Property Let de cores: ByRef OLE_COLOR; Get: Long.

### ctrlPainel

| Membro | DISPID | VtableOffset |
|---|---:|---:|
| CorSorteada Let | 68030002 | 07A4 |
| CorUltimaSorteada Let | 68030001 | 07A8 |
| CorNaoSorteada Let | 68030000 | 07AC |
| Bola | 60030005 | 07B0 |
| ZeraPainel | 60030006 | 07B4 |

Assinaturas: propriedades de cor ByRef Variant; Bola(ByRef Integer, ByRef Boolean); ZeraPainel().

Os VtableOffsets pertencem às interfaces dos OCXs. O formulário chama os membros por IDispatch/DISPID; não se deve confundir esses slots com os do objeto formulário.
