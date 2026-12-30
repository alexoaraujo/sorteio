# AUD-480 — IDENTIFICACAO ESTATICA DE TYPELIB NO SSDW3BO.OCX

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 8763d24f2b1ff4eee950d14cd18d4bc51b0ddb42

## 1. Objetivo

Inspecionar estaticamente o binario `Sorteio/ssdw3bo.ocx` para verificar a existencia de metadados de TypeLib e inventariar nomes de membros associados ao controle `SSDataWidgets_B_OLEDB.SSOleDBCombo`, sem carregar ou registrar o componente.

## 2. Identidade do arquivo

- Caminho no repositorio: `Sorteio/ssdw3bo.ocx`.
- Tamanho: 898.096 bytes.
- Git blob SHA: `bd35688410c699c0b4c45def08c893efc27fcb65`.
- SHA-256 do membro CAB previamente inventariado: `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`.
- Formato PE32 x86 (Machine `0x014C`).
- Secoes observadas: `.text`, `.rdata`, `.data`, `.rsrc`, `.reloc`.
- Diretorio COM Descriptor (indice 14): RVA/tamanho zero; isso nao impede que o OCX contenha TypeLib em recurso Win32.

## 3. TypeLib encontrada no recurso

A arvore de recursos PE foi percorrida estaticamente. Foi localizado um recurso nomeado (identificador de nome interno 5128), idioma 1033, com:

- RVA: `0x000B73A8` (751176 decimal).
- Tamanho: 98.176 bytes.
- Offset de arquivo: `0x000B6388` (747080 decimal).
- Assinatura no inicio do recurso: `MSFT`.

A assinatura `MSFT` e consistente com o formato binario MSFT de TypeLib OLE. O recurso, portanto, contem dados de TypeLib embutidos no OCX. A presente etapa nao decodificou integralmente os registros TYPEINFO, coclasses, interfaces e FUNCDESC; nao se atribuem ainda LIBID, CLSID, DISPIDs ou assinaturas de membros.

## 4. Strings de metadados e membros recuperadas

A extracao ASCII estatica do arquivo recuperou, entre outras, as seguintes strings:

### Identificadores de classe/controle

- `SSDataWidgets.SSOleDBComboCtrlApt.3`
- `SSDataWidgets.SSOleDBComboCtrl.3`
- `SSDataWidgets.SSDBComboPropPage.2`
- `SSDataWidgets.SSDBDropDownPropPage.2`
- `SSDataWidgets.SSOleDBDropDownCtrlApt.3`
- `SSDataWidgets.SSOleDBDropDownCtrl.3`
- `CSSDBCombo`
- `CSSDBComboPropPage`
- `CSSDBDropDown`

### Nomes de propriedades/metodos ou campos internos

- `DataField`
- `DataSource`
- `DataFieldList`
- `DataFieldToDisplay`
- `DataSourceList`
- `Value`
- `Selected`
- `SelText`
- `ListCount`
- `ListIndex`
- `ItemData`
- `Bookmark`
- `GetBookmark`
- `RowBookmark`
- `SelBookmarks`
- `AddItemBookmark`
- `ComboDroppedDown`
- `ComboDropDown`
- `ComboCloseUp`
- `DropDown`
- `MaxDropDownItems`
- `MinDropDownItems`
- `TextFormat`
- `IsTextValid`
- `TextError`
- `InitColumnProps`

Esses nomes sao evidencias lexicais do componente, mas a extracao de strings nao determina se cada nome e membro publico de automacao, campo interno, recurso de interface ou nome de implementacao. A TypeLib precisa ser decodificada para separar esses casos.

## 5. Correlacao com o formulario e o executavel

- O catalogo do formulario identifica dois controles `SSDataWidgets_B_OLEDB.SSOleDBCombo`: `cboTipoSerie` e `cboTipoRodada`.
- O VBP declara `ssdw3bo.ocx` com GUID nulo; nao fornece LIBID/versao confiavel.
- O executavel faz chamadas late-bound em `cmdAtualizar`, incluindo a chamada em `0047C63D` associada ao fragmento SQL `Fl_ValorPremioFixo =`.
- O fato de o OCX conter membros com nomes `Value`, `Selected`, `ListIndex` etc. nao prova qual membro foi chamado no endereco nativo nem qual dos dois combos e o receiver.
- O slot indireto `+0x37C` e o argumento imediato `0x2E` permanecem sem identificacao semantica.

## 6. Proxima etapa

Decodificar a estrutura MSFT da TypeLib de forma offline, extraindo LIBID, versao, coclasses, interfaces, DISPIDs, invkind e tipos dos parametros/retornos. Depois comparar as assinaturas exatas com os callsites nativos e com os descritores do formulario. Preservar os offsets e hashes para permitir reproducao.

## 7. Decisao de engenharia e limites

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. Nenhuma atribuicao do accessor de `0047C63D` a `Value`, `Selected`, `ListIndex` ou a qualquer outro membro nesta etapa.

- Analise somente estatica de bytes do arquivo OCX obtido do repositorio.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso a banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.
