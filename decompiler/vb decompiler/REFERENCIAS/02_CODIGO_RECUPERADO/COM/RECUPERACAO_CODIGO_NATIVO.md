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

## Progresso da tradução para pseudocódigo

[RECONSTRUCAO_NATIVA_XREFS_META.md](RECONSTRUCAO_NATIVA_XREFS_META.md) consolida os quatro métodos: Bola, ZeraPainel, NumerosCartela e Sorteado. Foram publicados 1.635 endereços de instruções com bytes dos PE originais em 08_DESASSEMBLY, associados ao dump existente (não nova decodificação independente).

- _Label: Caption, BackColor, ForeColor, BackStyle (short) correlacionados por IID e IDL externa.
- Sorteado: contador e segunda passagem por grupo de cinco, não total da cartela.
- NumerosCartela: SAFEARRAY 1..15 e chamada própria +0x7B0 candidata a Sorteado.
- Formulário: designer e IIDs confirmados; callsites do EXE não resolvidos.

[Pseudocódigo anterior](PSEUDOCODIGO_CONTROLES_META.md) mantido e revisado. Nenhum trecho é código-fonte original.

## Contratos úteis à reconstrução

**Data Widgets:** strings confirmam BeforeUpdate, AfterUpdate, BeforeColUpdate, AfterColUpdate, CancelUpdate, BatchUpdate e UpdateError. Para argumentos e DISPIDs, usar a TypeLib extraída.

**True DBGrid:** strings confirmam objetos de colunas, group columns, seleção, layouts e row buffer. tdbgpp.dll e todgub6.dll suportam impressão e modo unbound; presença no pacote não prova uso de todos os recursos.

**SMTP:** SASMTP confirma ISMTPMail/ISMTPDictionary e mensagens de conexão. A capacidade da biblioteca não prova que o aplicativo invoque o componente.

## Regras de fidelidade

Não criar stubs que aparentem ser código original de fornecedor; não atribuir regras de sorteio, persistência ou premiação aos componentes comerciais. Todo pseudocódigo derivado deve ser marcado como reconstrução parcial. Análise dinâmica somente em VM isolada, sem registrar DLLs antigas na máquina de trabalho.

## Próxima etapa técnica

Decodificar independentemente os bytes, completar destinos de overflow, recuperar TypeLib VB6.OLB local e resolver os callsites do EXE e os getters de imagem.


## Nova etapa: fontes e validação

[Contratos, xrefs e fontes Meta](CONTRATOS_XREFS_E_FONTES_META.md): 25 registros COM extraídos, 7 callsites correlacionados via DISPID, quatro fatias desmontadas independentemente com GNU objdump e dois UserControls .ctl reconstruídos. Ghidra e testes VB6 permanecem pendentes. Não substituir os OCXs originais.
