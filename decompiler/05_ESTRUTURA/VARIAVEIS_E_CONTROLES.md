# Nomes de variáveis e campos recuperados

Nomes extraídos das strings embutidas em `Sorteio.exe`. A recuperação de um nome não revela, por si só, tipo, escopo, inicialização ou uso exato.

## Estado da rodada / sorteio
- `Fl_Cancelar`
- `Fl_AguardandoInicio`
- `Fl_RodadaEmAndamento`
- `Fl_SorteioEmAndamento`
- `Fl_Cancelou`
- `pID_Rodada`
- `ID_Rodada`
- `Cd_Rodada`
- `ID_Programacao`
- `NBolaSorteada`
- `NBolaAtual`
- `QtBolaSorteada`
- `matBolasSorteadas`
- `SaiuLinha`
- `HrIniRodada`
- `NRodadaAtual`
- `Tentativa`
- `BolaNum`
- `BolaSorteada`
- `Fl_Cancelada`

## Configuração / valores
- `Vl_Cartela`
- `Vl_Serie`
- `Vl_Linha`
- `Vl_Bingo`
- `Vl_Acumulado`
- `Vl_SuperBingo`
- `Qt_BolaMaxima`
- `TipoSerie`
- `Qt_CartJogador`
- `TipoRodada`
- `Fl_ValorPremioFixo`
- `Fl_HabilitarPreVenda`
- `Dt_ProxTurno`
- `Dt_IniSorteio`
- `Dt_IniRodada`
- `StatusRodada`
- `Fl_Interrompida`

## Variáveis globais relacionadas a conexão / usuário (nomes somente; valores omitidos)
- `gConexao`
- `gStrConexao`
- `gNm_Server`
- `gNm_Database`
- `gUser`
- `gPassWord`
- `gNm_Usuario`
- `gNomeIni`
- `gSenhaDigitada`
- `gCd_DireitoModulo`
- `gCd_Franquia`
- `gNm_TabCod`
- `gTXT`
- `gDisableIgnore`
- `gEMailFromName`
- `gEMailFromAddress`

## Interpretações

- `Fl_` é convenção nominal compatível com flags booleanas, mas o tipo não foi recuperado.
- `Qt` sugere quantidade; `Vl` sugere valor; `Dt` sugere data; `Hr` sugere hora. São convenções de nomenclatura, não prova de tipos.
- Não foram recuperados comentários originais do programador. Comentários nos arquivos `.cls` e `.bas` deste pacote são notas de auditoria produzidas nesta reconstrução.
