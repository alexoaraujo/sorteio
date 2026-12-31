# AUD-778 — Candidatos de propriedade para SSOleDBCombo e lacuna de TypeLib TDBInput — 2026-12-31

## Objetivo

Avançar na resolução das leituras late-bound de `cboTipoRodada` e `cboTipoSerie`, separando o que o inventário de DataWidgets permite afirmar do que ainda não está correlacionado aos callsites de `cmdProcessar`.

## Fontes

- `SHERIDAN_DATAWIDGETS_VARIAVEIS.csv`, blob `654c17de7fca346c47d46e642461f646170e4594`.
- `COM_DISPIDS_CONTROLES.csv`, blob `3790a7e1455dae22d7dd775decb6432e07f33423`.
- `TDB_INPUT_TYPEINFOS.csv`, blob `d11fd2789dc2212b27d84383773d00eae6158567`.
- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.

## SSOleDBCombo

O inventário estático de DataWidgets contém, para `_DSSDBCombo`:
- `Value`, DISPID `0x2E`, tipo Variant;
- `Text`, DISPID `0xFFFFFDFB`, tipo BSTR;
- `Bookmark`, DISPID `0x09`;
- `DataFieldToDisplay`, DISPID `0x12F);
- `DataSourceList`, DISPID `0x3F1);
- `DataMemberList`, DISPID `0x3F2).

Em outra instância do mesmo tipo de controle, `frmSorteioRandomico.cboProgramacao`, `COM_DISPIDS_CONTROLES.csv` registra:
- `Value` — put, DISPID `0x2E`;
- `Text` — get, DISPID `0xFFFFFDFB`.

Isso confirma que os membros existem e são usados no projeto, mas não identifica qual deles é chamado pelos late calls de `frmProgramacao`. Para `cboTipoRodada` e `cboTipoSerie`, `Value` é candidato plausível ao valor gravado no Recordset, não membro confirmado do callsite.

## TDBNumber, TDBDate e TDBTime

O inventário `TDB_INPUT_TYPEINFOS.csv` confirma:
- `ITDBNumber`, IID `49CBFCC1-1337-11D2-9BBF-00A024695830`, 101 funções;
- `ITDBDate`, IID `A49CE0E2-C0F9-11D2-B0EA-00A024695830`, 122 funções;
- `ITDBTime`, IID `66A5AC42-25A9-11D2-9BBF-00A024695830`, 108 funções.

O CSV é inventário de TypeInfo/contagens e não contém o mapa de nomes de membros, DISPIDs e invkind dessas interfaces. O documento `TRUE_DB_COMPONENTS.typelib.md` também registra os IIDs/contagens, sem listar a interface completa. Assim, não é possível confirmar `Value`, `Text` ou outro membro para os sete controles numéricos e os quatro controles de data/hora usados no procedimento.

## Matriz de resolução

| Controle | Classe | Propriedade candidata | Estado |
|---|---|---|---|
| cboTipoRodada | SSOleDBCombo | Value | candidato, sem callsite/DISPID ligado |
| cboTipoSerie | SSOleDBCombo | Value | candidato, sem callsite/DISPID ligado |
| txtVl_Cartela | TDBNumber | não resolvida | pendente TypeLib members |
| txtVl_Serie | TDBNumber | não resolvida | pendente TypeLib members |
| txtVl_Linha | TDBNumber | não resolvida | pendente TypeLib members |
| txtVl_Bingo | TDBNumber | não resolvida | pendente TypeLib members |
| txtQt_BolaMaxima | TDBNumber | não resolvida | pendente TypeLib members |
| txtQt_CartJogador | TDBNumber | não resolvida | pendente TypeLib members |
| txtIntervalo | TDBNumber | não resolvida | pendente TypeLib members |
| txtDt_Inicio / txtDt_Fim | TDBDate | não resolvida | pendente TypeLib members |
| txtHr_Inicio / txtHr_Fim | TDBTime | não resolvida | pendente TypeLib members |

## Próxima etapa técnica

O repositório contém o parser estático `decompiler/14_FERRAMENTAS/analisar_typelib_msft.py`, que lê recursos TypeLib MSFT diretamente dos bytes PE e declara explicitamente que não carrega nem executa OCX. O parser atual está parametrizado para `ctrlCartela15` e `ctrlPainel`; a extensão segura é torná-lo genérico para os OCXs True DBInput/DataWidgets, produzir CSV de membros e acrescentar testes com fixtures sintéticas. Não se deve abrir os OCXs por COM nem registrar TypeLib.

## Salvaguardas

Nenhum OCX foi carregado, nenhum controle foi instanciado e nenhum membro late-bound foi invocado. Candidatos não foram promovidos a semântica confirmada.
