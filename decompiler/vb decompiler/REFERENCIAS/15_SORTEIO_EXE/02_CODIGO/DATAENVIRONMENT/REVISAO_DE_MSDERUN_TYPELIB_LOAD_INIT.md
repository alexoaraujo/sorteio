> **Correção de 15/12/2026:** a atribuição histórica de 57212678 a _HDataEnvironment foi refutada por QueryInterface. Leia a correção ao final deste documento; o contrato atual é IPersistStorage.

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


## MSDERUN / recurso embutido — vínculo estático de persistência confirmado
Batch disassembly run 49441450622: artefato MSDERUN disassembly 16834495467 (1.729.304 bytes; SHA-256 0dafbc9df6eeca8398c7ff477e65fc07648ed8300cd1c0f93fd40938119bb54d), funções/CFG 16834820379 (30.697 bytes; SHA-256 5d76a6f7af7c177dc1f024fc59ca6ff08c09d085eee9dcfdede4bfd03e6f4b85). Vtable +4C 57212678: _HDataEnvironment.Load=57204EA7 e Init=57204F62. Vtable +48 572126A0: IPersistStreamInit.Load=57204C4C. O loader oculto abre IStorage::OpenStream no slot +10 com nome UTF-16 RuntimeSaveStream e modo 10h (57204EBF), chama IPersistStreamInit::Load no slot +14 (57204ED3) e libera o stream (57204EDE). O parser IPersistStreamInit::Load lê 12 bytes por IStream::Read (57204C63), compara magic 27083417 (57204C6E) e versão 00020001 (57204C77). No Sorteio.exe, descriptor 0040D8FC aponta por 0040D944 para recurso 004283EC; cabeçalho em 0042848F contém magic 27083417, versão 00020001 e tamanho 00003BD8; conBingo começa em 004284AB. Vínculo de formato estático confirmado, não callsite runtime. TypeLib argc de Load=3/Init=1 diverge dos destinos (ret8/ret0C); não corrigir por inferência. Workflow Ghidra focado criado para decompilar os três alvos. Primeiro objetivo não encerrado continua 6; 23 DSX continuam pendentes.


## 15/12/2026 — correção de identidade COM e readback CI
A vtable 57212678 é IPersistStorage (IID 0000010A-0000-0000-C000-000000000046), não _HDataEnvironment. Prova independente dos slots: bytes originais em 57213060 = 0A01000000000000C000000000000046; QI 57204B63 = 390D60302157751B6A10BF603021575933DBF3A6750D8BCA83C24C compara o GUID e seleciona objeto+4C; construtor 57204517 = C7464C78262157 instala a tabela. Dez slots confirmados nos bytes, incluindo +24 HandsOffStorage. Load +18=57204EA7 ret8 (this,IStorage*); Save +1C=57204F62 ret0C (this,IStorage*,BOOL) retorna E_NOTIMPL. InitNew +14=57204E9C ret8; SaveCompleted +20=57204F6A ret8/E_NOTIMPL; HandsOffStorage +24=57204C31 ret4. A aparente divergência de ABI era atribuição indevida da TypeLib de outra interface. O IID oculto permanece documentado, mas seu destino nativo não está provado. Ver DE_MSDERUN_IPERSISTSTORAGE_VTABLE.csv; CSV HIDDEN anterior é hipótese refutada. Referência de ABI: https://learn.microsoft.com/en-us/windows/win32/api/objidl/nn-objidl-ipersiststorage. O vínculo estático RuntimeSaveStream -> IPersistStreamInit::Load e cabeçalho do recurso permanece válido; produtor efetivo e instância do Sorteio não observados.

CI 49451609428/job 152226177845: 29/29 verificações do validador anterior PASS, Ghidra e arquivos obrigatórios PASS, artefato 16838342012, 6635 bytes, SHA-256 publicado fac3a6ce3714f8dbbfbe18764f9be46c317aa93c348b18d77a1b41b2a5ac322f; não implica identidade da interface (os antigos testes de slots eram tautológicos). CI 49451609503/job 152226178245: 122 ponteiros/10 objetos PASS; 3 candidatos FF /2 disp32, nenhum com IID default de envJogoBingo; base 0040EAB0 não demonstrada. Artefato 16837509855, 730 bytes, SHA-256 publicado 7608d530494a645f5848dec5a7284b401d4fe3b5b0091c97a867a34bf3e9f383. ZIPs não rehashados. Validador corrigido nesta revisão, CI nova pendente. Primeiro objetivo não encerrado 6; 23 DSX pendentes; nenhuma promoção runtime ou alteração dos binários/banco/autorização.
