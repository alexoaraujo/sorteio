# TypeLib original do DERuntime — contratos Load, Init e IStream

Base branch 89ce396d785e7808a38135e9067499febe5b495f. Origem: recurso TYPELIB/1/1033 embutido em Sorteio/MSDERUN.DLL (blob c5c130af8992bc7558a7863a546f5d4fa3bd965b). DLL size 136192 bytes; resource RVA 1B2E0h, raw 182E0h, size 4792 bytes; formato MSFT; LCID 0409h; TypeLib DERuntimeObjects, versão 1.0, GUID {3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}; 7 TypeInfos. Extração preserva bytes originais do recurso em 04_TYPELIBS/MSDERUN_TYPELIB_1_1033.tlb.

## Identidade do descriptor 0040D8FC

O descriptor em Sorteio.exe, VA 0040D8FC, contém no campo +2Ch o GUID {3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}, CLSID DataEnvironment / DERuntime. Isso conecta o ObjectInfo ao coclass DataEnvironment descrito pela TypeLib original. O GUID no campo +04h (EE42864D-7AB1-6349-A5C4-2B75BD3A2894) permanece sem identificação.

## Contratos da TypeLib

TypeInfo _HDataEnvironment, IID {C0E45033-5775-11D0-B388-00A0C9055D8E}, TKIND_INTERFACE:
- Recordsets, memid 11, vtable offset 0, HRESULT, [out, retval] ppRecordsets: IDispatch** (IID da coleção {3D5C6BF5-69A3-11D0-B393-00A0C9055D8E}).
- Connections, memid 10, vtable offset 4, HRESULT, [out, retval] ppConnections: IDispatch** (IID {3D5C6BF4-69A3-11D0-B393-00A0C9055D8E}).
- Commands, memid 20, vtable offset 8, HRESULT, [out, retval] ppCommands: IDispatch** (IID {3D5C6BF6-69A3-11D0-B393-00A0C9055D8E}).
- Load, memid 12, vtable offset 12, HRESULT, pbstrPath: BSTR [in], pbstrFilename: BSTR [in], pvtIStream: VARIANT* [out, retval].
- Init, memid 13, vtable offset 16, HRESULT, vtIStream: VARIANT [in].
- AboutBox, memid -552, vtable offset 20, HRESULT, sem argumentos.

TypeInfo _DataEnvironment, IID {C0E4503B-5775-11D0-B388-00A0C9055D8E}, TKIND_DISPATCH. Coclass DataEnvironment, CLSID {3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}, descrição “Microsoft Data Environment Instance 1.0 (SP4)”. TypeInfo DDEDesignerEvents IID {C0E45034-5775-11D0-B388-00A0C9055D8E}.

## Evidência IStream no MSDERUN.DLL

Imports OLE32 identificados: CreateStreamOnHGlobal IAT 572121D4; GetHGlobalFromStream IAT 572121D0. Call sites:
- 5720518D CreateStreamOnHGlobal; 572051C2 GetHGlobalFromStream.
- 572052DD CreateStreamOnHGlobal.
- 57205623 GetHGlobalFromStream; 57205643 CreateStreamOnHGlobal.
Os caminhos usam métodos IStream por vtable: SetSize (+18h), CopyTo (+1Ch), Seek (+14h), além de leitura/escrita e recuperação do HGLOBAL. CreateStreamOnHGlobal usa flags fDeleteOnRelease 1 em alguns caminhos e 0 em outro; GetHGlobalFromStream recupera o HGLOBAL associado.

Foi localizada uma tabela de 14 slots compatível com IStream em VA 57212778: QI/AddRef/Release, Read, Write, Seek, SetSize, CopyTo, Commit, Revert, LockRegion, UnlockRegion, Stat e Clone. IID_IStream {0000000C-0000-0000-C000-000000000046} também está presente no binário. A tabela secundária em 57212760 compartilha os métodos IStream a partir de +18h, mas sua interface adicional ainda não foi nomeada.

## Conclusão e limites

A TypeLib prova o contrato público: Load produz pvtIStream como VARIANT* [out, retval], e Init consome vtIStream como VARIANT [in]. MSDERUN.DLL cria streams em memória e manipula HGLOBAL via IStream. O CLSID no descriptor 0040D8FC identifica o mesmo coclass DERuntime. Isso fecha o vínculo de classe e o contrato Load/Init, mas não prova ainda qual call site interno implementa cada método, nem que o stream específico é o descritor 0040D8FC em cada caminho. A associação de cada call site às entradas da vtable DataEnvironment continua em aberto.

## Próximo passo

Resolver os thunks/métodos Load e Init no vtable real do coclass, ligar a saída VARIANT de Load à entrada VARIANT de Init e rastrear o caminho específico do descriptor 0040D8FC. Depois validar os contratos ADO externos importados (msado25.tlb) e continuar DSX/MethodLinks.

## Errata — revisão 3 do objetivo 6 (2026-12-14)
A análise da QI e construtor do MSDERUN original comprovou que 57212778 é a tabela principal, não uma vtable IStream; contém QI interno 57204A04 e rotinas de IDispatch. A tabela 572126A0 é IPersistStreamInit, cujo slot +14h=57204C4C é o Load de persistência, distinto de _HDataEnvironment::Load da TypeLib. A interface IDispatch fica em base+3Ch/57212740 e o IUnknown não delegante em base+0Ch/57212998. O IID _HDataEnvironment direto é rejeitado no QI original (cadeia 57204A04->5720797B->572073F5->57207F5C), não demonstrando inacessibilidade por Automation. Ver ../../../../37_P0_THREAD_REGISTRY_QI/README.md (workflow 49422124478). Não atribuir o stream específico ao recurso sem def-use.
