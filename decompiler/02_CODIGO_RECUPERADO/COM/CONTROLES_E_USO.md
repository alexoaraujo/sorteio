# Controles ActiveX efetivamente referenciados pelo projeto

## Project.vbp

O VBP reconstruido tinha GUIDs nulos nas oito entradas Object=. Os GUIDs
foram substituidos pelos LIBIDs e versoes dos TypeLibs. LIBID nao e CLSID.

| Arquivo | Biblioteca | Classe / CLSID | Forms observadas |
|---|---|---|---|
| ctrlCartela15.ocx | Cartela15 5.0 | ctrlCartela15 / {A727D19C-D32F-49BD-B7AB-F66430D7DAFA} | frmSorteioRandomico: Bilhete |
| ctrlPainel.ocx | Painel 2.0 | ctrlPainel / {759428A0-DF83-42C4-97B1-506EE538E17A} | frmSorteioRandomico: Painel |
| ssa3d30.ocx | Threed 3.0 | SSPanel, SSCommand, SSCheck | varias forms |
| ssdw3bo.ocx | SSDataWidgets_B_OLEDB 3.0 | SSOleDBCombo / {4A4AA69A-3E6F-11D2-822F-00104B9E07A1} | frmSorteioRandomico, frmProgramacao, frmConfigGeralRodada |
| todg6.ocx | TrueOleDBGrid60 6.0 | TDBGrid / {0D6234D0-DBA2-11D1-B5DF-0060976089D0} | frmProgramacao, frmSelecConfig |
| tidate6.ocx | TDBDate6 1.0 | TDBDate / {A49CE0E4-C0F9-11D2-B0EA-00A024695830} | frmProgramacao, frmConfigGeralRodada, frmDtIniSorteio |
| tinumb6.ocx | TDBNumber6 1.0 | TDBNumber / {49CBFCC2-1337-11D2-9BBF-00A024695830} | frmProgramacao, frmConfigGeralRodada |
| titime6.ocx | TDBTime6 1.0 | TDBTime / {66A5AC44-25A9-11D2-9BBF-00A024695830} | frmProgramacao, frmConfigGeralRodada, frmDtIniSorteio |

Referencias adicionais:
- STDOLE2.TLB: stdole 2.0, LIBID {00020430-0000-0000-C000-000000000046}.
- MSDERUN.DLL: DERuntimeObjects 1.0, LIBID {3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}; Designer envJogoBingo.dsr.

## Declaracoes Begin encontradas nas forms

frmSorteioRandomico.frm:
- Cartela15.ctrlCartela15 Bilhete
- Painel.ctrlPainel Painel
- SSDataWidgets_B_OLEDB.SSOleDBCombo cboProgramacao
- Threed.SSPanel, Threed.SSCheck e Threed.SSCommand

frmProgramacao.frm:
- TDBDate6Ctl.TDBDate, TDBTime6Ctl.TDBTime, TDBNumber6Ctl.TDBNumber
- SSDataWidgets_B_OLEDB.SSOleDBCombo
- TrueOleDBGrid60.TDBGrid grd

frmConfigGeralRodada.frm:
- TDBNumber6Ctl.TDBNumber, TDBTime6Ctl.TDBTime, TDBDate6Ctl.TDBDate
- SSDataWidgets_B_OLEDB.SSOleDBCombo
- Threed.SSPanel, SSCheck e SSCommand

frmDtIniSorteio.frm:
- TDBTime6Ctl.TDBTime, TDBDate6Ctl.TDBDate
- Threed.SSPanel e SSCommand

frmSelecConfig.frm:
- TrueOleDBGrid60.TDBGrid grd
- Threed.SSPanel e SSCommand

## Arquivos no diretorio sem uso direto confirmado

SSLstBar.ocx/Listbar, gtdate32.ocx/GreenTree DataMask e SASMTP.dll/SA-SMTPMail
nao aparecem como Object/Reference no VBP ou em Begin das forms inspecionadas.
SASMTP tambem nao teve ProgID SoftArtisans encontrado no export Sorteio.bas.
Isto nao prova que nunca sejam carregados por late binding ou por outro modulo;
significa apenas que nao ha referencia direta confirmada nesta revisao.


## Correlação com imports/strings — 2026-12-13

A inspeção dos binários confirmou os controles já identificados no VBP e acrescentou evidência de recursos internos: Data Widgets expõe eventos de edição/atualização; True DBGrid tem objetos de colunas/seleção/layout e módulos auxiliares de impressão/unbound OLE DB; True DBInput expõe validação/data binding e compartilha tibase6.dll/tishare6.dll. SSLstBar e gtdate32 continuam sem uso direto confirmado; SASMTP também não possui referência direta no VBP/forms inspecionados. Ver [ANALISE_ESTATICA_BINARIOS_2026-12-13.md](ANALISE_ESTATICA_BINARIOS_2026-12-13.md).

## Correlação confirmada com frmSorteioRandomico.frm — 2026-12-13

Os getters internos do formulário foram associados pela concordância entre objeto retornado e DISPIDs das TypeLibs:
- \`frmSorteioRandomico +0x39C\` → \`Bilhete\` / \`ctrlCartela15\`.
- \`frmSorteioRandomico +0x3D0\` → \`Painel\` / \`ctrlPainel\`.

| Procedimento | Ação | DISPID | argc | VA helper |
|---|---|---:|---:|---:|
| Proc_15_21_4BCDF0 | Bilhete.Inicializa() | 60030009 | 0 | 004BDD2F |
| Proc_15_21_4BCDF0 | Painel.CorSorteada=&HFFFFFF | 68030002 | — | 004BDDA9 |
| Proc_15_21_4BCDF0 | Painel.CorUltimaSorteada=&HFFFFFF | 68030001 | — | 004BDDF3 |
| Proc_15_21_4BCDF0 | Painel.CorNaoSorteada=&HC0C0C0 | 68030000 | — | 004BDE3D |
| Proc_15_21_4BCDF0 | Painel.ZeraPainel() | 60030006 | 0 | 004BDE58 |
| Proc_15_38_4D0750 | Painel.Bola(numero_atual, True) | 60030005 | 2 | 004D0BEB |
| Proc_15_41_4D38A0 | Bilhete.NumerosCartela(array15, mask, bilhete) | 6003000D | 3 | 004D3C99 |

As chamadas usam \`__vbaLateIdCall\`/\`__vbaLateIdSt\` (IDispatch/late binding), não chamadas diretas aos slots de vtable dos OCXs.

### Argumentos recuperados

- \`Painel.Bola\`: primeiro VARIANT VT_I2 derivado do campo do formulário \`+0xA0\`; segundo VT_BOOL com valor \`-1\` (True). A implementação do OCX dereferencia Integer e Boolean.
- \`Bilhete.NumerosCartela\`: primeiro argumento \`SAFEARRAY(BSTR)\` de 15 elementos (\`VT_ARRAY | VT_BYREF | VT_BSTR\`); segundo máscara Integer (\`VT_BYREF | VT_I2\` no VARIANT do chamador); terceiro BSTR opcional (\`VT_BYREF | VT_BSTR\`).
- \`Bilhete.Inicializa\`: chamado com zero argumentos, embora a TypeLib declare seis Optional ByRef Variant; o corpo nativo não lê esses parâmetros.

### Chamadas internas/ausências

- \`NumerosCartela\` chama \`Sorteado\` internamente pelo slot \`+0x7B0\`; a TypeLib confirma \`Sorteado\`, DISPID \`0x6003000E\`.
- \`TrocaCores\` também reaplica a máscara chamando \`Sorteado\`.
- Não foi encontrada chamada direta do formulário para \`TrocaCores\` (6003000A) ou \`Sorteado\` (6003000E); a ausência vale para o listing recuperado, não para todos os builds.
