# Análise estática dos binários COM/ActiveX — 2026-12-13

## Escopo e método

Foram inspecionados os 31 arquivos `.ocx`, `.dll` e `.tlb` de `Sorteio/` na branch `main`. 30 são PE32 x86 (Machine 0x014C); `STDOLE2.TLB` é Type Library standalone. A inspeção abrange cabeçalho/sections PE, imports e strings ANSI, correlacionados com TypeLibs e Project.vbp já extraídos. Não houve execução, registro COM ou decompilação integral C++/VB6 de bibliotecas comerciais. Git blob SHA é identificador do objeto Git, não hash criptográfico.

## Controles próprios Meta

**ctrlPainel.ocx** — blob `c4171d9e50eb3aa4cfe016d1a478ea44be3b24a4`, 61.440 bytes, PE32, imports MSVBVM60.DLL, strings UserControl/VB6.OLB, TypeLib Painel 2.0, LIBID `{7B417555-4E53-480C-80E6-392698EC5235}`. O dump `.123`, contexto `.ctx` e assinatura `.cls` existentes descrevem cinco métodos/acessores públicos. Uso em Project.vbp e frmSorteioRandomico como Painel.

**ctrlCartela15.ocx** — blob `fd9527b41b5db3dc44b74282bba3bd766b101dfe`, 77.824 bytes, PE32, imports MSVBVM60.DLL, strings UserControl/VB6.OLB, TypeLib Cartela15 5.0, LIBID `{F58E820D-BB1C-40E4-8223-6BC5DDE1E398}`. Dump `.123`, contexto `.ctx` e assinatura `.cls` descrevem quatro métodos e oito pares Get/Let (20 membros TypeLib). Uso em Project.vbp e frmSorteioRandomico como Bilhete.

## Componentes comerciais identificados

- **SSLstBar.ocx** (blob `17a87040401751aa2a246cb85dc262cbceba2806`): Sheridan ActiveListBar; strings SSListBar, SSListItems, SSListItem e SSListbarWndClass; TypeLib Listbar 1.0. Importa MFC42/MSVCRT e OLE/Win32. Referência textual a SSPng2.dll; não é prova de import estático. Sem uso direto confirmado nas forms/VBP.
- **ssa3d30.ocx** (blob `099b0c15c3101f40f613ef362c407cddab5cb4e0`): Sheridan ActiveThreed Plus; strings SSPanel, SSCommand, SSCheck, SSOption, SSFrame e SSRibbon. Uso direto em forms.
- **ssdw3bo.ocx** (blob `bd35688410c699c0b4c45def08c893efc27fcb65`): Sheridan Data Widgets OLEDB; strings SSOleDBGrid/Combo/DropDown e eventos BeforeUpdate, AfterUpdate, BeforeColUpdate, AfterColUpdate, BatchUpdate, CancelUpdate e UpdateError. Uso direto SSOleDBCombo em três forms.
- **todg6.ocx** (blob `9236497fa1e90fd5f425fa237695ef7aba32f3da`): Apex True OLE DBGrid 6.0; strings TDBGrid, Columns, Group Columns, SelRows, Layouts e RowBuffer. `tdbgpp.dll` fornece módulo de impressão; `todgub6.dll` fornece OLE DB unbound mode. Uso em frmProgramacao e frmSelecConfig.
- **tidate6.ocx**, **tinumb6.ocx**, **titime6.ocx**: Apex True DBInput 6; interfaces de data/calendário, entrada numérica e horário/validação. Compartilham tibase6.dll e tishare6.dll. As strings incluem DataBind, ValidateMode, TabAction, Spin e DropDown. Mensagens de trial/licença são recursos dos binários, não evidência de estado da máquina atual.
- **gtdate32.ocx**: GreenTree DataMask, versão 1.00j build 523; strings de GTMaskDate, validação e mensagens trial/expired. Sem uso direto confirmado.

## DLLs auxiliares

- **SASMTP.dll** (blob `72e3e37c9abdc2ac8f8779d95d3750c023e432c5`): SoftArtisans SA-SMTPMail 1.0; TypeLib SASMTPLib; strings ISMTPMail, ISMTPDictionary, CoSMTPMail, SMTPDictionary, ProgIDs SoftArtisans e mensagens SMTP. Capacidade do componente confirmada; uso pelo Sorteio não confirmado.
- **SSPng2.dll**: suporte PNG Sheridan/Infragistics; strings libpng/zlib; referência textual em SSLstBar.
- **tibase6.dll/tishare6.dll**: módulos compartilhados True DBInput.
- **tdbgpp.dll**: Apex True DBGrid Print Module; strings de print job, Apex Report File e cabeçalho/rodapé.
- **todgub6.dll**: Apex OLE DB Data Source for Unbound Mode; strings IRowsetUpdate, Updatability e Row Update Notification.
- **ssmedt32.dll**, **ssprn32.dll**, **ssr2c.dll**: helpers Sheridan de edição mascarada, impressão e rowset/OLE DB; ssr2c contém COLUMN_UPDATABLE.
- **MSDERUN.DLL**, **MSSTDFMT.DLL**, **scrrun.dll**: Data Environment Runtime, Data Formatting e Microsoft Scripting Runtime.
- **MSVBVM60.DLL**, **MSVCRT.DLL**, **mfc42.dll**, **OLEAUT32.DLL**, **OLEPRO32.DLL**, **COMCAT.DLL**, **ASYCFILT.DLL**, **VB6STKIT.DLL** e **STDOLE2.TLB**: runtimes e infraestrutura VB6/C++/COM/OLE/installer; não são código de negócio do Sorteio.

## Limites

Strings e imports identificam capacidades e dependências, não fluxo de execução. TypeLib descreve interfaces, DISPIDs, tipos e eventos, não corpos nativos. Os componentes comerciais não foram descompilados integralmente. Próximo alvo: traduzir os dumps x86 já existentes dos dois OCXs Meta em pseudocódigo, mantendo offsets e evidências.
