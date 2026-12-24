# AUD-61 — Reconciliação TypeLib/CoClass e candidato de reparo dos formulários
Data: 2026-12-24

## Escopo e preservação
Inspeção somente de leitura de TypeLibs e registro COM x86, seguida da criação de uma cópia candidata isolada. Não foram alteradas chaves de Registro, binários OCX/DLL, fontes originais ou banco. `Project.vbp` e os formulários originais permanecem intactos.

## TypeLibs e CoClasses confirmadas
As TypeLibs foram lidas diretamente dos oito OCX presentes no staging via `pythoncom.LoadTypeLib`. GUIDs de biblioteca:
- Threed: LIBID `{065E6FD1-1BF9-11D2-BAE8-00104B9E0792}`, versão 3.0.
- TDBTime6: LIBID `{66A5AC41-25A9-11D2-9BBF-00A024695830}`, versão 1.0; CoClass TDBTime CLSID `{66A5AC44-25A9-11D2-9BBF-00A024695830}`.
- TDBDate6: LIBID `{A49CE0E0-C0F9-11D2-B0EA-00A024695830}`, versão 1.0; CoClass TDBDate CLSID `{A49CE0E4-C0F9-11D2-B0EA-00A024695830}`.
- TDBNumber6: LIBID `{49CBFCC0-1337-11D2-9BBF-00A024695830}`, versão 1.0; CoClass TDBNumber CLSID `{49CBFCC2-1337-11D2-9BBF-00A024695830}`.
- TrueOleDBGrid60: LIBID `{0D6234D1-DBA2-11D1-B5DF-0060976089D0}`, versão 6.0; CoClass TDBGrid CLSID `{0D6234D0-DBA2-11D1-B5DF-0060976089D0}`.
- Painel: LIBID `{7B417555-4E53-480C-80E6-392698EC5235}`, versão 2.0; CoClass ctrlPainel CLSID `{759428A0-DF83-42C4-97B1-506EE538E17A}`.
- Cartela15: LIBID `{F58E820D-BB1C-40E4-8223-6BC5DDE1E398}`, versão 5.0; CoClass ctrlCartela15 CLSID `{A727D19C-D32F-49BD-B7AB-F66430D7DAFA}`.

## Reconciliação COM x86
- Threed.SSPanel CLSID `{065E6FDC-1BF9-11D2-BAE8-00104B9E0792}` e Threed.SSCommand CLSID `{065E6FE9-1BF9-11D2-BAE8-00104B9E0792}` estão registrados. ProgIDs versionados: `Threed.SSPanel.3` e `Threed.SSCommand.3`. O InprocServer32 aponta para a cópia histórica ssa3d30.OCX; o arquivo existe, e hash/versão/tamanho são idênticos ao staging. TypeLib 3.0 está registrada e aponta para esse mesmo arquivo.
- TDBTime, TDBDate e TDBNumber têm CLSID e InprocServer32 x86 registrados apontando para `C:\\Windows\\SysWow64\\titime6.ocx`, `tidate6.ocx` e `tinumb6.ocx`, respectivamente. Arquivos são idênticos por SHA-256 às cópias de staging.
- ProgIDs reais desses controles são `Apex.Time6.6`, `Apex.Date6.6` e `Apex.Number6.6`; não foram encontrados os ProgIDs/classes textuais `TDBTime6Ctl.TDBTime`, `TDBDate6Ctl.TDBDate`, `TDBNumber6Ctl.TDBNumber` usados nos formulários exportados.
- TrueOleDBGrid60, ctrlPainel e ctrlCartela15 também têm CoClass/InprocServer32 registrados e binários coincidentes com staging.

## Defeito estrutural nos formulários exportados
Cinco formulários apresentam no cabeçalho a referência:
`Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"`
A referência é inválida/incompleta e não corresponde à TypeLib Threed identificada. Arquivos:
- frmDtIniSorteio.frm
- frmConfigGeralRodada.frm
- frmSorteioRandomico.frm
- frmSelecConfig.frm
- frmProgramacao.frm

## Candidato isolado preparado
Criada a pasta `project\\forms_candidate` com cópias dos cinco formulários e seus FRX correspondentes. Nos candidatos:
- A referência nula de Threed foi substituída pela LIBID/versão verificadas: `{065E6FD1-1BF9-11D2-BAE8-00104B9E0792}#3.0#0`.
- Foram adicionadas as referências TypeLib correspondentes para TDBTime6, TDBDate6 e TDBNumber6 quando usadas.
- Os nomes de tipo foram normalizados para os nomes documentados nas TypeLibs: `TDBTime6.TDBTime`, `TDBDate6.TDBDate`, `TDBNumber6.TDBNumber`. Essa normalização é uma hipótese de compatibilidade a ser validada pelo VB6; não foi aplicada aos formulários originais.
- Criado `Project_NoDesigner_OcxCandidate.vbp`, que aponta para os formulários candidatos, omite o DataEnvironment designer e define nome de saída distinto `Sorteio_NO_DESIGNER_OCXFIX.exe`.

## Resultado e limites
- O candidato foi criado e os cabeçalhos/referências foram relidos.
- Não foi compilado ainda. A instância VB6 iniciada pela tentativa anterior de build permaneceu aberta/responsiva após a apresentação de erro; não foi encerrada à força.
- O candidato sem designer não é release e não prova equivalência funcional.
- O DataEnvironment continua sem registro de designer; o build integral permanece bloqueado.

## Próximas ações
1. Validar os formulários candidatos em instância VB6 limpa, em staging.
2. Se as classes carregarem, prosseguir para os próximos formulários e corrigir divergências de TypeLib de forma rastreável.
3. Reconciliar o DataEnvironment com o Setup oficial em VM/snapshot ou sessão Windows legitimamente elevada.
4. Não criar ProgIDs/CLSID manualmente nem registrar OCX/DLL às cegas.
5. Manter o runtime MSDERUN.DLL 6.00.8804 e proteger os originais.
