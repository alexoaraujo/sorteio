# AUD-870 — Reconciliação dos projetos VB6 locais e dependências — 2027-01-01

## Objetivo e segurança
Registrar a diferença entre a branch GitHub e os arquivos VB6 existentes somente no Desktop Commander, avaliar a integridade estrutural dos projetos locais e resolver estaticamente as dependências ActiveX encontradas. Nenhum binário foi executado/carregado/registrado; nenhum projeto foi aberto no IDE; nenhum arquivo-fonte local foi sobrescrito; nenhuma conexão de banco foi aberta.

## 1. Estado Git antes/depois da documentação
Branch: `reconstruction/vb6-source-parser-20261230`.
HEAD sincronizado com `origin` após AUD-869: `1944d94eb8b086e9cef8d5de8e0b071f8c73353f`.

Antes desta auditoria havia 215 caminhos não rastreados no checkout:
- `reconstruction/gerencial/`: 203 arquivos, 19.180.804 bytes.
- `reconstruction/sorteio_vb6/`: 12 arquivos adicionais não rastreados.

Os 215 caminhos não foram adicionados ao índice Git nesta etapa. São fontes/designer/resource candidates sem baseline de origem totalmente reconciliado; há stubs vazios, logs com erros de carregamento e dependências externas faltantes. A decisão é preservar a cópia local, documentar a pendência e não transformar automaticamente artefatos potencialmente parciais em “fontes originais” versionadas.

## 2. Inventário de `reconstruction/gerencial`

| Extensão | Quantidade | Bytes |
|---|---:|---:|
| `.frm` | 68 | 13.300.096 |
| `.frx` | 67 | 1.204.908 |
| `.bas` | 11 | 1.377.574 |
| `.dsr` | 17 | 3.036.942 |
| `.dsx` | 17 | 248.342 |
| `.log` | 21 | 5.118 |
| `.vbp` | 1 | 4.226 |
| `.vbw` | 1 | 3.598 |
| **Total** | **203** | **19.180.804** |

O VBP `reconstruction/gerencial/Project.vbp` declara 68 Form entries, 17 Designer entries, 11 Module entries, 10 Object entries e 2 Reference entries. Três módulos `.bas` estão vazios (`basCONST.bas`, `modCommonDlg.bas`, `modDDGetVBPath.bas`). A existência de 67 `.frx` para 68 `.frm` não é, isoladamente, erro: alguns formulários podem não precisar de arquivo de recursos.

### Logs de carregamento
Os 21 logs locais mostram problemas concretos:
- `frmNovaOcorPadrao.log`: classe `GTMaskText.GTMaskText` do controle `txtCodigo` não foi carregada.
- `frmViewer.log`: classe `DDActiveReportsViewerCtl.ARViewer` do controle `arv` não foi carregada.
- `frmCadFranquia.log` e `frmTransFinan.log`: `OleObjectBlob` do controle `pnlFundo` não pôde ser definido.
- Os 17 logs de relatórios `.dsr` apontam tentativas de carregar caminhos `D:\Loto_new\gerencial\...` que não puderam ser carregados.

Esses logs impedem classificar o projeto como pronto para abertura/compilação no VB6. Não foi tentada correção por instalação ou registro de componentes.

## 3. Dependências do Gerencial
O `Project.vbp` local referencia:
- `arviewer.ocx` — GUID e versão em branco/zero no VBP.
- `gtmask32.ocx` — GUID e versão em branco/zero no VBP.
- `RICHTX32.OCX` — entrada VBP `{3B7C8863-D78F-101B-B9B5-04021C009402}#1.2`.
- `ActRpt.dll` — Reference com GUID nulo e caminho legado `C:\WINNT\system32\ActRpt.dll`.

Esses arquivos não estão em `C:\Projetos\Sorteio-Decompiler\Sorteio`. Foram localizados, sem cópia ou registro, em `D:\PROJETO-AUDITORIA\original\Loto\Gerencial\Gerencial`.

### Extração estática de dependências

| Binário | Tamanho | SHA-256 | Versão/fornecedor | Recurso TypeLib | Resultado |
|---|---:|---|---|---|---|
| `arviewer.ocx` | 329.600 | `5c3f4c55c07ec27f39030d305d061b69d3895856375b022eccdfcc881f534fc0` | 1,2,0,1057 / Data Dynamics | MSFT, 34.652 bytes | Parser: 40 TypeInfos, 254 funções, 66 variáveis, sem divergências de contagem |
| `gtmask32.ocx` | 152.544 | `3a902dda2bbf6103b4164a4e17f3490662cda60de103fd660babe38a23d0a79d` | 1.00.524 / GreenTree Technologies | SLTG, 18.868 bytes | Não parseado nesta estação; `winedump` não está disponível localmente |
| `RICHTX32.OCX` | 212.240 | `318cc48cbcfaba9592956e4298886823cc5f37626c770d6dadbcd224849680c5` | 6.01.9782 / Microsoft | MSFT, 38.968 bytes | Parser rejeitou o bloco de funções/variáveis: intervalo inválido (`off=4560`, `size=4294967299`); payload foi preservado como unsupported, não descartado |

No `arviewer.ocx`, a TypeLib contém `IARViewer` IID `00C7C2A1-8B82-11D1-8B57-00A0C98CD92B` e TypeInfo coclass `ARViewer` CLSID `00C7C2A0-8B82-11D1-8B57-00A0C98CD92B`. Isso identifica a classe/interface candidata, mas não recupera por si só o LIBID/version que o VBP omitiu. Não substituir o GUID nulo no VBP por um IID ou CLSID sem confirmar a semântica do campo `Object=`.

Para `gtmask32`, o VBP mantém GUID/version em branco e a TypeLib é SLTG; a identidade de TypeLib/coclass permanece pendente. Para `RICHTX32`, o GUID e a versão constam no VBP, mas o parser MSFT atual não conseguiu decodificar o recurso. Não se promoveu o GUID VBP a IID ou LIBID sem confirmação estrutural.

## 4. Inventário de `reconstruction/sorteio_vb6`
Existem 12 arquivos não rastreados adicionais no checkout (Form1 e recursos, Project1 VBP/VBW, quatro formulários e seus recursos associados). O `Project1.vbp` declara referências para os OCXs APEX/controles já presentes em `Sorteio/`, mas três formulários externos estão apontados por caminhos relativos:
- `..\..\Ghidra_Loto\Nova pasta\frmFundo.frm`
- `..\..\Ghidra_Loto\Nova pasta\frmImgBola.frm`
- `..\..\Ghidra_Loto\Nova pasta\frmSenhaMes.frm`

A partir da pasta local do projeto, esses caminhos resolvem para `C:\Projetos\Sorteio-Decompiler\Ghidra_Loto\Nova pasta`, onde os arquivos não existem. Há candidatos em `D:\Ghidra_Loto\Nova pasta`, mas as variantes locais e de validação divergem em tamanho/hash. Nenhuma variante foi copiada ou promovida automaticamente. Consultar a matriz de dependências já documentada em `D:\AUDITORIA_DEPENDENCIAS_PROJETOS_VB6_LOCAIS_20270101.md` antes de alterar o VBP.

## 5. Decisão de sincronização
1. O histórico rastreado foi sincronizado e está publicado no GitHub.
2. Os 215 caminhos locais permanecem não rastreados e preservados no Desktop Commander; não foram adicionados ao commit AUD-870.
3. Dependências ActiveX/Report Designer ausentes do checkout foram identificadas nos arquivos originais em D:, mas não foram copiadas, registradas nem executadas.
4. As variantes externas de formulários continuam em quarentena de comparação; não sobrescrever os arquivos locais.
5. A prontidão do projeto Gerencial permanece bloqueada por módulos vazios, classes ActiveX não resolvidas, logs de falha e referência de caminhos externos.

## 6. Próximos passos
- Obter um parser SLTG compatível para `gtmask32.ocx` e extrair LIBID/CLSID sem ativar COM.
- Corrigir/estender o parser MSFT com fixture de referência para o recurso de `RICHTX32.OCX`; manter o payload original preservado até a validação.
- Correlacionar `arviewer` e `gtmask32` com GUIDs/versões corretos no VBP, usando LIBID e coclass separados.
- Recuperar/validar a origem dos 3 módulos `.bas` vazios e os 17 designers que apontam para caminho antigo.
- Resolver os três formulários externos de `Project1.vbp` por comparação semântica, não por escolha de tamanho ou nome.
- Somente após proveniência, integridade e dependências fechadas, decidir quais fontes/recursos devem ser adicionados ao Git.

## Integridade
Nenhum arquivo-fonte local, `.frx`, `.dsr`, `.dsx`, OCX ou DLL foi sobrescrito. Nenhum binário foi carregado, registrado ou executado. A branch `reconstruction/vb6-source-parser-20261230` e `main` não foram reescritas ou misturadas nesta auditoria.


## Errata posterior ? parser MSFT e LIBIDs (AUD-871)

A valida??o inicial de `RICHTX32.OCX` exp?s que TypeInfos sem fun??es/vari?veis podem conter ponteiro sentinela para o bloco de membros. O parser foi corrigido para n?o dereferenciar esse ponteiro quando as contagens declaradas s?o zero. A extra??o agora conclui com 27 TypeInfos, 143 fun??es e 83 vari?veis, sem diverg?ncias. O parser tamb?m exp?e `library_guid` a partir da primeira entrada da tabela GUID. Ver AUD-871 para o teste, os hashes e a reconcilia??o dos LIBIDs de `arviewer.ocx`, `ActRpt.dll` e `RICHTX32.OCX`.
