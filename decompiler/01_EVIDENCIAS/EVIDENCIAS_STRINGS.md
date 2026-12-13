# Evidências estáticas extraídas de `Sorteio.exe`

Fonte: strings ASCII e UTF-16LE extraídas do PE. Os offsets indicados são offsets de arquivo reportados por `strings -t x`; não são RVAs nem endereços de função.

## Identificadores de módulos e formulários

**Módulos / objetos identificados:**
- `RotinasSQL`
- `basRotinasBingo`
- `basSenhaMes`
- `basCONST`
- `basSORTEIO`
- `Rotinas`
- `modVBGuard`
- `envJogoBingo`
- `qryBINGO`

**Formulários identificados:**
- `frmDtIniSorteio`
- `frmConfigGeralRodada`
- `frmFundo`
- `frmSelecConfig`
- `frmImgBola`
- `frmSenhaMes`
- `frmProgramacao`
- `frmSorteioRandomico`
- `frmVBGuard`

**Controles e eventos de interface identificados:**
- `tmrSorteio`
- `tmrIniSorteio`
- `tmrHora`
- `tmrRelogio`
- `cmdPlay`
- `cmdPause`
- `cmdConfRodada`
- `cmdProgramacao`
- `cmdProgramaDia`
- `cmdVerVenda`
- `imgBolaSorteada`
- `lblBolasRecentes`
- `txtQt_BolaMaxima`
- `txtQt_CartJogador`
- `txtVl_Cartela`
- `txtVl_Acumulado`

## Identificadores associados ao sorteio

| Identificador | Evidência |
|---|---|
| `SortearTodasBolas` | String UTF-16LE presente; linha(s) da extração: 883. |
| `SortearBola` | String UTF-16LE presente; linha(s) da extração: 944, 948. |
| `SortearBolaOLD` | String UTF-16LE presente; linha(s) da extração: 948. |
| `BolaSorteada` | String UTF-16LE presente; linha(s) da extração: 589, 594, 985, 1010, 1134. |
| `NBolaSorteada` | String UTF-16LE presente; linha(s) da extração: 1010. |
| `matBolasSorteadas` | String UTF-16LE presente; linha(s) da extração: 984. |
| `QtBolaSorteada` | String UTF-16LE presente; linha(s) da extração: 985. |
| `NBolaAtual` | String UTF-16LE presente; linha(s) da extração: 986. |
| `Fl_RodadaEmAndamento` | String UTF-16LE presente; linha(s) da extração: 962. |
| `Fl_SorteioEmAndamento` | String UTF-16LE presente; linha(s) da extração: 974. |
| `Fl_AguardandoInicio` | String UTF-16LE presente; linha(s) da extração: 973. |
| `Fl_Cancelar` | String UTF-16LE presente; linha(s) da extração: 151. |
| `Fl_Cancelou` | String UTF-16LE presente; linha(s) da extração: 504. |
| `ID_Rodada` | String UTF-16LE presente; linha(s) da extração: 588, 605, 618, 642, 653. |
| `BolaNum` | String UTF-16LE presente; linha(s) da extração: 605, 606, 607. |
| `Fl_Cancelada` | String UTF-16LE presente; linha(s) da extração: 605, 1140. |

## Variáveis globais e locais recuperadas como nomes embutidos

Os nomes abaixo foram recuperados de strings do executável. O tipo, escopo real e valor inicial não são determinados apenas por esta evidência.

- `Fl_Cancelar`
- `Fl_AguardandoInicio`
- `Fl_RodadaEmAndamento`
- `Fl_SorteioEmAndamento`
- `pID_Rodada`
- `Fl_Cancelou`
- `Cd_Rodada`
- `ID_Programacao`
- `Tentativa`
- `Fl_Definir`
- `NBolaSorteada`
- `SaiuLinha`
- `HrIniRodada`
- `NRodadaAtual`
- `tQtJogadoresBaterLinha`
- `tQtJogadoresBaterBingo`
- `gCd_DireitoModulo`
- `gConexao`
- `gStrConexao`
- `gNm_Server`
- `gNm_Database`
- `gUser`
- `gPassWord`
- `gNm_Usuario`
- `gNomeIni`
- `gEMailFromName`
- `gEMailFromAddress`
- `gSenhaDigitada`
- `gNm_TabCod`
- `gTXT`
- `gDisableIgnore`
- `gCd_Franquia`
- `matBolasSorteadas`
- `QtBolaSorteada`
- `NBolaAtual`
- `BolaNum`
- `BolaSorteada`
- `Fl_Cancelada`
- `ID_Rodada`

## Offset de arquivo de strings críticas

Offsets obtidos em `strings -el -t x Sorteio.exe`:
- `1d964 sp_BolaSorteada`
- `1db40 Select Top 1 * From BolasRodada`
- `20fec SortearTodasBolas`
- `21e88 SortearBola`
- `2239c Fl_RodadaEmAndamento`
- `22740 matBolasSorteadas`
- `28af5 qryVerBolaSorteadaSelect BolaSorteada From BolasRodada Where  ID_Rodada = ? and BolaSorteada = ? and Fl_Cancelada = 0`

## Redações de segurança

- O executável contém uma string de conexão SQL e o utilitário contém chaves e valores de configuração de conexão. Os valores sensíveis foram deliberadamente omitidos desta documentação.
- A extração integral de strings permanece no ambiente de análise local; não deve ser publicada sem sanitização.

## Utilitário `AlteraConfig.exe`

Strings relevantes identificam: `frmConfigura`, `cmdOk_Click`, `Form_Load`, `RecuperaRegistro`, `optLoto_Click`, `optLotoMania_Click`, `AbreDialogoImpressao`, `ImprimeNotaAbaixoColorida`, `txtNm_Server`, `txtNm_Database`, `txtSenha`, `META.INI`, `Cd_Cliente`, `Cliente`, `PathFotos` e `LayOutPlano`. O utilitário também contém o template de conexão SQL Server e valores de configuração; os valores de host, usuário e credenciais foram redigidos.
