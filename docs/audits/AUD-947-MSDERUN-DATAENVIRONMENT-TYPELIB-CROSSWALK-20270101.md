# AUD-947 ? TypeLib do Microsoft Data Environment e crosswalk do envJogoBingo.dsr

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230

## 1. Invent?rio do runtime

O Project.vbp recuperado referencia MSDE RUNTIME. O arquivo existe no computador:

- Caminho: C:\Arquivos de programas\Arquivos comuns\Designer\MSDERUN.DLL
- Tamanho: 136.192 bytes.
- SHA-256: b49a5bdd1fd88de34d807d68a8e18068ef906844d925d3a486f5bea4a031ee84
- TypeLib GUID: 3d5c6bf0-69a3-11d0-b393-00a0c9055d8e
- Invent?rio: 7 TypeInfos, 15 fun??es.

O header de envJogoBingo.dsr identifica o designer como CLSID C0E45035-5775-11D0-B388-00A0C9055D8E. A TypeLib inclui _HDataEnvironment IID C0E45033-5775-11D0-B388-00A0C9055D8E e _DataEnvironment IID C0E4503B-5775-11D0-B388-00A0C9055D8E.

## 2. Contratos presentes na TypeLib MSderun

### 2.1 _HDataEnvironment

IID: c0e45033-5775-11d0-b388-00a0c9055d8e; cbSizeVft 24.

| Offset TypeInfo | Membro | Tipo |
|---|---|---|
| +0x00 | Recordsets | PROPERTYGET |
| +0x04 | Connections | PROPERTYGET |
| +0x08 | Commands | PROPERTYGET |
| +0x0C | Load | FUNC |
| +0x10 | Init | FUNC |
| +0x14 | AboutBox | FUNC |

### 2.2 Cole??es

| TypeInfo | IID | +0x1C | +0x20 | +0x24 |
|---|---|---|---|---|
| Connections | 3d5c6bf4-69a3-11d0-b393-00a0c9055d8e | Count | Item | _NewEnum |
| Recordsets | 3d5c6bf5-69a3-11d0-b393-00a0c9055d8e | Count | Item | _NewEnum |
| Commands | 3d5c6bf6-69a3-11d0-b393-00a0c9055d8e | Count | Item | _NewEnum |

A TypeLib n?o cont?m TypeInfos nomeados DECommand, DEConnection ou DEParameter. As strings de documenta??o existem no bin?rio, mas a interface completa desses objetos n?o foi exposta pelo invent?rio. Os offsets acima s?o os membros do TypeInfo; n?o devem ser atribu?dos a callsites sem validar o IID e o receptor.

## 3. Correla??o est?tica com envJogoBingo.dsr

Fonte: D:\Ghidra_Loto\Nova pasta\envJogoBingo.dsr, 863 linhas, SHA-256 893027ee79011d6674ee4c8089c501d878b7f8443b11f6f923840a4433e0e8a7.

O corpo Proc_1_0_47ACD0 cont?m o texto diagn?stico DataEnvironment_Initialize e o nome envJogoBingo.

### 3.1 Limite da interface raiz

O DSR identifica a classe designer por CLSID, mas os calls abaixo n?o provam os getters Connections e Commands de _HDataEnvironment:

- Linha 39 / VA 0047AD22: call bruto +0x04 no receiver arg_8, sem sequ?ncia de __vbaHresultCheckObj associada. ? compat?vel com opera??o base IUnknown::AddRef; n?o prova _HDataEnvironment.Connections.
- Linha 782 / VA 0047B875: call bruto +0x08 no receiver arg_8, seguido pelo ep?logo e sem __vbaHresultCheckObj dentro do procedimento. ? compat?vel com opera??o base IUnknown::Release; n?o prova _HDataEnvironment.Commands.

A identidade da classe designer ? confirmada pelo DSR, mas nenhum callsite neste corpo foi associado diretamente ao IID _HDataEnvironment. O mapeamento dos m?todos do root permanece aberto.

### 3.2 Cadeia de propriedades ADO da conex?o

A rotina obt?m um objeto COM nomeado por LateIdCallLd com DISPID literal 0x3E9, converte o objeto e segue uma cadeia de propriedades. Os IIDs usados por __vbaHresultCheckObj confirmam os contratos:

- Linha 67 / VA 0047AD8A: +0x1C no objeto var_BC, IID _ADO em 00418EC4 (00000534-0000-0010-8000-00aa006d2ea4), membro Properties PROPERTYGET.
- Linha 103 / VA 0047AE1E: +0x28 no objeto cole??o var_C4, IID Properties em 00418ED4 (00000504-0000-0010-8000-00aa006d2ea4), membro Item PROPERTYGET.
- Linha 138 / VA 0047AEBC: +0x20 no objeto var_CC, IID Property em 00418EE4 (00000503-0000-0010-8000-00aa006d2ea4), membro Value PROPERTYPUT.

A rotina repete o padr?o: +0x1C em 0047AF6C, 0047B14D e 0047B32F; +0x28 em 0047B000, 0047B1E1 e 0047B3C3; +0x20 em 0047B09D, 0047B27F e 0047B461 para Property.Value PROPERTYPUT.

Em 0047B546 (linha 563), o slot +0x20 usa IID _Connection15 em 00418F44 (00000515-0000-0010-8000-00aa006d2ea4): o membro ? ConnectionString PROPERTYGET, n?o Property.Value.

### 3.3 Abertura da conex?o

- Linha 587 / VA 0047B5A6: call +0x50 no objeto var_C4, com quatro argumentos empilhados: connection string, UserID, Password e Options (-1).
- A TypeLib MSADO20 define _Connection15.Open no offset +0x50 com a mesma assinatura.
- O IID _Connection15 ? validado pelo ponteiro 00418F44.

Este ? um strong contextual match para Connection.Open.

### 3.4 _ErrObject e distin??o de +0x44

O runtime VB6 MSVBVM60.DLL cont?m TypeLib GUID ea544a21-c82d-11d1-a3e4-00a0c90aea82, 96 TypeInfos. O IID A4C466B8-499F-101B-BB78-00AA00383CBB em 004188D4 identifica _ErrObject.

- Linha 676 / VA 0047B720: +0x1C, IID _ErrObject, Number PROPERTYGET.
- Linha 705 / VA 0047B787: +0x44, IID _ErrObject, Raise com cinco argumentos.

Portanto, o +0x44 em 0047B787 n?o ? _Connection15.BeginTrans. O receiver foi criado via rtcErrObj e o IID confirma _ErrObject.Raise.

## 4. Limites e implica??es

1. MSderun confirma a fam?lia de classes e interfaces do designer DataEnvironment.
2. O DSR inicializa propriedades de uma conex?o ADO, obt?m propriedades ADO e chama Connection.Open.
3. Os calls +0x04 e +0x08 no receiver arg_8 s?o opera??es base compat?veis com AddRef/Release; n?o os rotular como getters Connections/Commands sem IID _HDataEnvironment.
4. A TypeLib MSderun n?o exp?e TypeInfos completos DECommand/DEParameter. A interface desses objetos continua pendente.
5. O mesmo slot pode significar m?todos diferentes em interfaces diferentes; a associa??o deve seguir IID e objeto receptor.

Nenhum componente COM foi registrado ou instanciado. Nenhum bin?rio, DSR, DSX, formul?rio, FRX ou banco foi alterado.

## 5. Nota de revisão

A primeira versão deste relatório atribuía os calls +0x04 e +0x08 do receiver arg_8 aos getters Connections e Commands de _HDataEnvironment. A revisão do corpo e dos checks COM mostrou que são calls brutos compatíveis com AddRef e Release; essa atribuição foi removida. Os membros Connections/Commands permanecem no inventário TypeLib, mas sem callsite diretamente confirmado neste procedimento.
