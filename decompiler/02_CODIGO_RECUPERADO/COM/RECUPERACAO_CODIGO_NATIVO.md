# Recuperação de código nativo — OCX/DLL — 2026-12-13

| Binário | Recuperado | Estado do código |
|---|---|---|
| ctrlPainel.ocx | TypeLib, signatures, `.123`, `.ctx`, imports | Pseudocódigo parcial, 5 membros |
| ctrlCartela15.ocx | TypeLib, signatures, `.123`, `.ctx`, imports | Pseudocódigo parcial, 20 membros |
| ssa3d30.ocx | TypeLib Threed, strings SSPanel/SSCommand/SSCheck/SSFrame/SSOption | Sem decompilação integral |
| ssdw3bo.ocx | TypeLib DataWidgets, strings de grid/combo e eventos Update | Sem decompilação integral |
| todg6.ocx | TypeLib TrueOleDBGrid, objetos Columns/Rows/Layout/RowBuffer | Sem decompilação integral |
| tidate6/tinumb6/titime6.ocx | TypeLibs True DBInput e strings de validação/edição | Sem decompilação integral |
| SSLstBar.ocx | TypeLib Listbar e strings SSListBar/SSListItem | Sem decompilação integral; uso não confirmado |
| gtdate32.ocx | Strings GreenTree DataMask e mensagens trial | Sem decompilação integral; uso não confirmado |
| SASMTP.dll | TypeLib SASMTPLib, ISMTPMail/ISMTPDictionary, ProgIDs/CLSIDs | Contrato recuperado; uso não confirmado |
| tibase6/tishare6.dll | Strings e contratos compartilhados True DBInput | Sem decompilação integral |
| tdbgpp.dll/todgub6.dll | Strings de impressão e OLE DB unbound mode | Sem decompilação integral |
| ssmedt32/ssprn32/ssr2c.dll | Strings/imports auxiliares Sheridan | Sem decompilação integral |
| DLLs Microsoft | PE32, imports e strings de runtime | Infraestrutura; não é lógica de negócio |

## Contratos úteis à reconstrução

**Data Widgets:** strings confirmam BeforeUpdate, AfterUpdate, BeforeColUpdate, AfterColUpdate, CancelUpdate, BatchUpdate e UpdateError. Para argumentos e DISPIDs, usar a TypeLib extraída.

**True DBGrid:** strings confirmam objetos de colunas, group columns, seleção, layouts e row buffer. tdbgpp.dll e todgub6.dll suportam impressão e modo unbound; presença no pacote não prova uso de todos os recursos.

**SMTP:** SASMTP confirma ISMTPMail/ISMTPDictionary e mensagens de conexão. A capacidade da biblioteca não prova que o aplicativo invoque o componente.

## Regras de fidelidade

Não criar stubs que aparentem ser código original de fornecedor; não atribuir regras de sorteio, persistência ou premiação aos componentes comerciais. Todo pseudocódigo derivado deve ser marcado como reconstrução parcial. Análise dinâmica somente em VM isolada, sem registrar DLLs antigas na máquina de trabalho. Próximo alvo de alto valor: converter ctrlPainel.123 e ctrlCartela15.123 em pseudocódigo legível com xrefs do EXE.
