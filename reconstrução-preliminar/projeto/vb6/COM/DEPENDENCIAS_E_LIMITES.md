# Imports, exports e limites da analise estatica

## Plataforma

Os 30 arquivos PE reportam Machine=0x014C (IMAGE_FILE_MACHINE_I386), PE32.
STDOLE2.TLB e Type Library standalone. ctrlPainel.ocx e ctrlCartela15.ocx
importam MSVBVM60.DLL e exportam os quatro pontos de entrada COM usuais.

## Imports estaticos por grupos

- Runtime Microsoft: MSVBVM60.DLL importa KERNEL32, USER32, GDI32, ADVAPI32,
  OLE32 e OLEAUT32. MSVCRT importa KERNEL32. MFC42 importa MSVCRT, KERNEL32,
  GDI32 e USER32.
- COM/OLE: ASYCFILT, COMCAT, OLEAUT32, OLEPRO32, MSDERUN e MSSTDFMT importam
  OLE32/OLEAUT32 e APIs Win32.
- ActiveThreed (ssa3d30.ocx): OLEPRO32, OLE32, OLEAUT32, GDI32, WINMM,
  SHELL32, USER32, KERNEL32, ADVAPI32 e MSVCRT.
- Data Widgets (ssdw3bo.ocx): MFC42, MSVCRT, OLEPRO32, OLEAUT32, OLE32,
  GDI32, USER32, SHELL32, ADVAPI32 e KERNEL32.
- True DBInput (tidate6/tinumb6/titime6): OLE32, OLEAUT32, OLEPRO32,
  VERSION, SHELL32 e APIs Win32; tibase6.dll/tishare6.dll sao auxiliares.
- True OLE DBGrid (todg6.ocx): OLE32/OLEAUT32, COMCTL32, COMDLG32, SHELL32,
  GDI32 e APIs Win32; tdbgpp.dll fornece impressao e todgub6.dll suporte
  OLE DB unbound mode.
- Impressao: ssprn32.dll e tdbgpp.dll importam WINSPOOL.DRV e COMDLG32.
- SMTP: SASMTP.dll importa WSOCK32, OLE32 e OLEAUT32.
- ActiveListBar: SSLstBar.ocx contem referencia textual a SSPng2.dll e
  MFC42LOC.DLL; SSPng2.dll nao aparece como import estatico, logo a ligacao
  e provavelmente dinamica ou via recurso.

## Exports relevantes

- DLLs COM/OCX normalmente expoem DllCanUnloadNow, DllGetClassObject,
  DllRegisterServer e DllUnregisterServer.
- VB6STKIT.DLL expoe 20 funcoes de setup, incluindo RegisterTLB e
  GetClsidFromActXFile.
- SSPng2.dll expoe SSPng01 (ordinal 100).
- tdbgpp.dll expoe 61 simbolos C++ do modulo de impressao.
- tibase6.dll nao apresenta exports PE nomeados nesta build.
- MSVBVM60.DLL, MSVCRT.DLL e OLEAUT32.DLL tem tabelas extensas de exports.

## Limites e confianca

1. A extracao MSFT TypeLib recupera LIBID, versao, LCID, TypeInfos, GUIDs e
   contadores de membros; nao recupera o corpo nativo dos metodos.
2. ctrlPainel.txt e o mapa VB Decompiler disponivel. ctrlCartela15 nao tem
   dump textual original em Sorteio/main; o stub preexistente foi validado
   contra 20 funcoes no TypeLib.
3. A presenca no pacote nao prova que todos os DLLs/OCXs sao carregados em
   cada execucao. A classificacao separa referencias diretas, imports,
   referencias textuais/dinamicas e artefatos sem uso confirmado.
4. Nenhum componente foi executado, registrado no Windows, alterado ou
   recompilado. Nao foram reconstruidos corpos C/C++ ou VB6 nativos de
   bibliotecas de terceiros.


## Revisão por inspeção direta dos binários — 2026-12-13

Os 31 artefatos foram lidos estaticamente por cabeçalhos, seções PE, imports e strings ANSI. Confirma-se que 30 são PE32 x86 (Machine 0x014C) e STDOLE2.TLB é Type Library standalone. Evidências detalhadas e Git blob SHAs: [ANALISE_ESTATICA_BINARIOS_2026-12-13.md](ANALISE_ESTATICA_BINARIOS_2026-12-13.md).

- ssdw3bo.ocx: strings confirmam BeforeUpdate/AfterUpdate, BeforeColUpdate/AfterColUpdate, BatchUpdate, CancelUpdate e UpdateError.
- todg6.ocx: objetos internos de colunas, group columns, seleção, layouts e row buffer; tdbgpp.dll (print) e todgub6.dll (unbound OLE DB).
- tidate6/tinumb6/titime6.ocx: recursos DataBind/ValidateMode/TabAction, calendário, spin e dropdown; tibase6/tishare6 como módulos compartilhados.
- SASMTP.dll: ISMTPMail/ISMTPDictionary, ProgIDs e CLSIDs SoftArtisans; sem uso direto confirmado.
- SSLstBar.ocx: SSListBar/SSListItem e referência textual a SSPng2.dll; sem import estático comprovado pela string.

A extração de strings não equivale a descompilação de funções. Nenhum binário comercial teve pseudocódigo nativo integral recuperado nesta etapa.
