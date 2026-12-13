# COM / ActiveX — artefatos recuperados

Analise estatica dos 31 arquivos *.ocx, *.dll e *.tlb em Sorteio/: 20 DLLs,
10 OCXs e um TLB. Todos os 31 containers sao PE32 x86. Os 10 OCXs possuem
recurso TYPELIB: nove MSFT e gtdate32 em SLTG. Tambem ha TypeLibs em DLLs
e em STDOLE2.TLB.

Foram identificados 17 TypeLibs MSFT e 2 SLTG. Os controles proprios Meta
possuem exports nativos .123, blobs OLE .ctx e stubs .assinaturas.cls:
- ctrlPainel: 5 metodos/acessores publicos.
- ctrlCartela15: 20 metodos/acessores publicos.
- Total: 25 faixas de assembly x86; pseudocodigo de alto nivel parcial.

Arquivos deste diretorio:
- INVENTARIO_BINARIOS.csv: tamanho, versao, fabricante, TypeLib, SHA-256 e Git blob SHA.
- TYPELIBS.md: LIBIDs, versoes, TypeInfos e GUIDs de classes/interfaces.
- CONTROLES_E_USO.md: referencias VBP e declaracoes Begin das forms.
- DEPENDENCIAS_E_LIMITES.md: imports/exports e limites.
- ctrlPainel.typelib.md / ctrlCartela15.typelib.md: contrato e comportamento parcial.
- SASMTP.typelib.md: interfaces da biblioteca SMTP.
- TRUE_DB_COMPONENTS.typelib.md / SHERIDAN_COMPONENTS.typelib.md: familias de terceiros.

Metodologia: parsing de PE, recursos TYPELIB, VERSIONINFO, imports/exports,
strings ANSI/UTF-16 e correlacao com Project.vbp e forms. A desmontagem dos
dois controles proprios esta em 02_CODIGO_RECUPERADO/*.123 e os excertos
objdump em 08_DESASSEMBLY. Ver tambem 03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md
e 10_COMPONENTES/TYPELIBS_E_CONTRATOS_COM.md.

Limites:
- Nenhum OCX/DLL foi executado ou registrado.
- Os binarios originais nao foram alterados.
- TypeLib recupera contratos COM, nao implementacao interna.
- Os 25 metodos/acessores Meta tem assembly nativo; ainda falta traducao
  completa para pseudocodigo e resolucao de todos os slots COM.
- Bibliotecas de terceiros foram inventariadas e tiveram interfaces extraidas,
  mas seus corpos nativos nao foram decompilados integralmente.


## Revisão estática ampliada — 2026-12-13

Todos os 31 artefatos foram inspecionados: 30 PE32 x86 e um TLB standalone. O relatório por família e por arquivo está em [ANALISE_ESTATICA_BINARIOS_2026-12-13.md](ANALISE_ESTATICA_BINARIOS_2026-12-13.md); a matriz de evidências está em [REFERENCIAS_BINARIOS.csv](REFERENCIAS_BINARIOS.csv). O estado de recuperação de código nativo está em [RECUPERACAO_CODIGO_NATIVO.md](RECUPERACAO_CODIGO_NATIVO.md).

Novos achados de strings/imports: Data Widgets expõe eventos Before/AfterUpdate, CancelUpdate, BatchUpdate e UpdateError; True DBGrid contém objetos Columns/GroupColumns/SelRows/Layouts/RowBuffer e depende de tdbgpp.dll/todgub6.dll para impressão/unbound mode; Apex DBInput compartilha tibase6.dll/tishare6.dll; SASMTP contém interfaces ISMTPMail/ISMTPDictionary e ProgIDs SoftArtisans; SSLstBar contém SSListBar/SSListItem e referência textual SSPng2.dll. Esses são contratos/capacidades, não prova de execução.


## Revisão nativa dos controles Meta — 2026-12-13

Consultar [reconstrução nativa e referências cruzadas](RECONSTRUCAO_NATIVA_XREFS_META.md). Os quatro dumps (Bola, ZeraPainel, NumerosCartela e Sorteado) têm 1.635 endereços associados aos bytes PE originais; não constituem nova decodificação independente nem fontes VB6 originais. O slot _Label +0x144 corresponde a BackStyle (short), por correlação com IID e IDL externa. O limiar visual de quatro marcações em Sorteado é por grupo de cinco posições. Os callsites individuais no EXE permanecem pendentes; o designer do formulário confirma as duas instâncias.
