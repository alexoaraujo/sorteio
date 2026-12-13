Attribute VB_Name = "basEquivDsxCatalogo"
Option Explicit
Public Sub TestarDsxCatalogo()
    Dim RoteiroIntegrado As Collection, RSReobterA As clsAdoRecordsetMock, RSReobterB As clsAdoRecordsetMock
    Dim RodadaIntegrada As clsAdoRecordsetMock, CadastroIntegrado As clsAdoRecordsetMock
    Dim LinhaIntegrada As clsAdoFieldsMock, IDIntegrado As Long, EstadoIntegrado As Long
    Dim LegendaIntegrada As String, ArmadoIntegrado As String, RetornoIntegrado As Variant, ErroIntegrado As Long
    Dim LegendaTesteJogo As String, ArmadoTesteJogo As String, TrilhaTesteJogo As String
    Dim RetornoTesteJogo As Variant, ErroVisualTesteJogo As Long
    Dim RSJogoTeste As clsAdoRecordsetMock, ErroJogoTeste As Long
    Dim StatusTesteJogo As Integer, FlagTesteJogo As Boolean, IDParamTesteJogo As Long
    Dim IDTesteJogo As Long
    IDTesteJogo = 123456
    Verificar (DsXNomeComando(&H000003F3) = "sp_NovaRodada" And DsXRecordsetID(&H000003F3) = -1), "dsx.cmd.000003F3"
    Verificar (DsXNomeComando(&H000003F9) = "sp_BolaSorteada" And DsXRecordsetID(&H000003F9) = -1), "dsx.cmd.000003F9"
    Verificar (DsXNomeComando(&H000003FE) = "qryNRodadaAtual" And DsXRecordsetID(&H000003FE) = &H00000596), "dsx.cmd.000003FE"
    Verificar (DsXNomeComando(&H0000042B) = "qryVerBolaSorteada" And DsXRecordsetID(&H0000042B) = &H00000433), "dsx.cmd.0000042B"
    Verificar (DsXNomeComando(&H00000434) = "qryCartelasRodada" And DsXRecordsetID(&H00000434) = &H000004FF), "dsx.cmd.00000434"
    Verificar (DsXNomeComando(&H00000448) = "qryJogadoresBaterLinha" And DsXRecordsetID(&H00000448) = &H00000500), "dsx.cmd.00000448"
    Verificar (DsXNomeComando(&H0000044E) = "qryJogadoresBaterBingo" And DsXRecordsetID(&H0000044E) = &H00000501), "dsx.cmd.0000044E"
    Verificar (DsXNomeComando(&H00000458) = "sp_IniciarVenda" And DsXRecordsetID(&H00000458) = -1), "dsx.cmd.00000458"
    Verificar (DsXNomeComando(&H0000045A) = "qryBuscaConfigRodada" And DsXRecordsetID(&H0000045A) = &H00000517), "dsx.cmd.0000045A"
    Verificar (DsXNomeComando(&H0000046D) = "qryAtuConfigRodadRES" And DsXRecordsetID(&H0000046D) = -1), "dsx.cmd.0000046D"
    Verificar (DsXNomeComando(&H0000046F) = "qryAtuStatusRodada" And DsXRecordsetID(&H0000046F) = -1), "dsx.cmd.0000046F"
    Verificar (DsXNomeComando(&H00000478) = "qryVerStatusRodada" And DsXRecordsetID(&H00000478) = &H0000047D), "dsx.cmd.00000478"
    Verificar (DsXNomeComando(&H000004A8) = "qryCadConfigGeralPreVenda" And DsXRecordsetID(&H000004A8) = &H0000053B), "dsx.cmd.000004A8"
    Verificar (DsXNomeComando(&H000004AC) = "qryCadConfigGeralRodada" And DsXRecordsetID(&H000004AC) = &H00000558), "dsx.cmd.000004AC"
    Verificar (DsXNomeComando(&H000004C0) = "qryBuscaVlConfigRodadaGeral" And DsXRecordsetID(&H000004C0) = &H000004C9), "dsx.cmd.000004C0"
    Verificar (DsXNomeComando(&H000004CA) = "qryCadTipoJogada" And DsXRecordsetID(&H000004CA) = &H000004CC), "dsx.cmd.000004CA"
    Verificar (DsXNomeComando(&H000004CD) = "qryCadJogoRodadaAtual" And DsXRecordsetID(&H000004CD) = &H000004D5), "dsx.cmd.000004CD"
    Verificar (DsXNomeComando(&H000004D6) = "qryBuscaJogoRodada" And DsXRecordsetID(&H000004D6) = &H00000583), "dsx.cmd.000004D6"
    Verificar (DsXNomeComando(&H000004DC) = "qryBuscaCadJogada" And DsXRecordsetID(&H000004DC) = &H000004E1), "dsx.cmd.000004DC"
    Verificar (DsXNomeComando(&H000004E4) = "qryInserirGanhadorRodada" And DsXRecordsetID(&H000004E4) = -1), "dsx.cmd.000004E4"
    Verificar (DsXNomeComando(&H000004E6) = "qryAtuConfigGeralPreVenda" And DsXRecordsetID(&H000004E6) = -1), "dsx.cmd.000004E6"
    Verificar (DsXNomeComando(&H000004E8) = "qryAtuConfigGeralRodada" And DsXRecordsetID(&H000004E8) = -1), "dsx.cmd.000004E8"
    Verificar (DsXNomeComando(&H000004F1) = "qryAtuJogoRodadaAtual" And DsXRecordsetID(&H000004F1) = -1), "dsx.cmd.000004F1"
    Verificar (DsXNomeComando(&H000004F7) = "sp_ProvaveisCartelas_OLD" And DsXRecordsetID(&H000004F7) = &H0000058E), "dsx.cmd.000004F7"
    Verificar (DsXNomeComando(&H00000509) = "qrySeleJogadorPreVenda" And DsXRecordsetID(&H00000509) = &H00000512), "dsx.cmd.00000509"
    Verificar (DsXNomeComando(&H00000510) = "sp_VenderCartelasPreVenda" And DsXRecordsetID(&H00000510) = -1), "dsx.cmd.00000510"
    Verificar (DsXNomeComando(&H00000513) = "qryExcluirJogadorPreVenda" And DsXRecordsetID(&H00000513) = -1), "dsx.cmd.00000513"
    Verificar (DsXNomeComando(&H00000528) = "qryAchaVlArrecRodada" And DsXRecordsetID(&H00000528) = &H0000052D), "dsx.cmd.00000528"
    Verificar (DsXNomeComando(&H0000052F) = "qryBuscaValoresRodada" And DsXRecordsetID(&H0000052F) = &H00000534), "dsx.cmd.0000052F"
    Verificar (DsXNomeComando(&H00000535) = "qrySeleTodasCartelas" And DsXRecordsetID(&H00000535) = &H00000537), "dsx.cmd.00000535"
    Verificar (DsXNomeComando(&H00000556) = "qryAtuConfigRodada" And DsXRecordsetID(&H00000556) = -1), "dsx.cmd.00000556"
    Verificar (DsXNomeComando(&H00000560) = "sp_Chat" And DsXRecordsetID(&H00000560) = -1), "dsx.cmd.00000560"
    Verificar (DsXNomeComando(&H0000057A) = "sp_AtuInfoRodada_Config" And DsXRecordsetID(&H0000057A) = -1), "dsx.cmd.0000057A"
    Verificar (DsXNomeComando(&H00000581) = "sp_AtuConfigRodadaEmVenda" And DsXRecordsetID(&H00000581) = -1), "dsx.cmd.00000581"
    Verificar (DsXParametro(&H000003F3, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.000003F3.1"
    Verificar (DsXParametro(&H000003F3, 2) = "Dt_IniRodada|1|0|0|135|7"), "dsx.param.000003F3.2"
    Verificar (DsXParametro(&H000003F3, 3) = "Dt_IniSorteio|1|0|0|135|7"), "dsx.param.000003F3.3"
    Verificar (DsXParametro(&H000003F9, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.000003F9.1"
    Verificar (DsXParametro(&H000003F9, 2) = "Id_Rodada|1|10|0|3|3"), "dsx.param.000003F9.2"
    Verificar (DsXParametro(&H000003F9, 3) = "@BolaSorteada|1|3|0|17|17"), "dsx.param.000003F9.3"
    Verificar (DsXParametro(&H000003F9, 4) = "Cancelar|1|10|0|3|3"), "dsx.param.000003F9.4"
    Verificar (DsXParametro(&H0000042B, 1) = "Param1|1|10|4|3|3"), "dsx.param.0000042B.1"
    Verificar (DsXParametro(&H0000042B, 2) = "Param2|1|3|1|17|17"), "dsx.param.0000042B.2"
    Verificar (DsXParametro(&H0000045A, 1) = "Param1|1|10|4|3|3"), "dsx.param.0000045A.1"
    Verificar (DsXParametro(&H0000046D, 1) = "Param1|1|1043|8|6|6"), "dsx.param.0000046D.1"
    Verificar (DsXParametro(&H0000046D, 2) = "Param2|1|1043|8|6|6"), "dsx.param.0000046D.2"
    Verificar (DsXParametro(&H0000046D, 3) = "Param3|1|1043|8|6|6"), "dsx.param.0000046D.3"
    Verificar (DsXParametro(&H0000046D, 4) = "Param4|1|1043|8|6|6"), "dsx.param.0000046D.4"
    Verificar (DsXParametro(&H0000046D, 5) = "Param5|1|1043|8|6|6"), "dsx.param.0000046D.5"
    Verificar (DsXParametro(&H0000046D, 6) = "Param6|1|1043|8|6|6"), "dsx.param.0000046D.6"
    Verificar (DsXParametro(&H0000046D, 7) = "Param7|1|10|4|3|3"), "dsx.param.0000046D.7"
    Verificar (DsXParametro(&H0000046D, 8) = "Param8|1|3|1|17|17"), "dsx.param.0000046D.8"
    Verificar (DsXParametro(&H0000046D, 9) = "Param9|1|10|4|3|3"), "dsx.param.0000046D.9"
    Verificar (DsXParametro(&H0000046D, 10) = "Param10|1|10|4|3|3"), "dsx.param.0000046D.10"
    Verificar (DsXParametro(&H0000046F, 1) = "StatusRodada|1|3|1|17|17"), "dsx.param.0000046F.1"
    Verificar (DsXParametro(&H0000046F, 2) = "Fl_Interrompida|1|5|2|2|2"), "dsx.param.0000046F.2"
    Verificar (DsXParametro(&H0000046F, 3) = "ID_Rodada|1|10|4|3|3"), "dsx.param.0000046F.3"
    Verificar (DsXParametro(&H00000478, 1) = "pID_Rodada|1|10|4|3|3"), "dsx.param.00000478.1"
    Verificar (DsXParametro(&H000004CD, 1) = "pID_Rodada|1|10|4|3|3"), "dsx.param.000004CD.1"
    Verificar (DsXParametro(&H000004D6, 1) = "ID_Rodada|1|10|4|3|3"), "dsx.param.000004D6.1"
    Verificar (DsXParametro(&H000004DC, 1) = "pCd_Jogada|1|10|4|3|3"), "dsx.param.000004DC.1"
    Verificar (DsXParametro(&H000004E4, 1) = "Param1|1|10|4|3|3"), "dsx.param.000004E4.1"
    Verificar (DsXParametro(&H000004E4, 2) = "Param2|1|10|4|3|3"), "dsx.param.000004E4.2"
    Verificar (DsXParametro(&H000004E4, 3) = "Param3|1|10|4|3|3"), "dsx.param.000004E4.3"
    Verificar (DsXParametro(&H000004E4, 4) = "Param4|1|10|4|3|3"), "dsx.param.000004E4.4"
    Verificar (DsXParametro(&H000004E6, 1) = "Param1|1|1043|8|6|6"), "dsx.param.000004E6.1"
    Verificar (DsXParametro(&H000004E6, 2) = "Param2|1|1043|8|6|6"), "dsx.param.000004E6.2"
    Verificar (DsXParametro(&H000004E6, 3) = "Param3|1|1043|8|6|6"), "dsx.param.000004E6.3"
    Verificar (DsXParametro(&H000004E6, 4) = "Param4|1|1043|8|6|6"), "dsx.param.000004E6.4"
    Verificar (DsXParametro(&H000004E6, 5) = "Param5|1|1043|8|6|6"), "dsx.param.000004E6.5"
    Verificar (DsXParametro(&H000004E6, 6) = "Param6|1|1043|8|6|6"), "dsx.param.000004E6.6"
    Verificar (DsXParametro(&H000004E6, 7) = "Param7|1|5|2|2|2"), "dsx.param.000004E6.7"
    Verificar (DsXParametro(&H000004E6, 8) = "Param8|1|3|1|17|17"), "dsx.param.000004E6.8"
    Verificar (DsXParametro(&H000004E6, 9) = "Param9|1|10|4|3|3"), "dsx.param.000004E6.9"
    Verificar (DsXParametro(&H000004E8, 1) = "Vl_Cartela|1|1043|8|6|6"), "dsx.param.000004E8.1"
    Verificar (DsXParametro(&H000004E8, 2) = "Vl_Serie|1|1043|8|6|6"), "dsx.param.000004E8.2"
    Verificar (DsXParametro(&H000004E8, 3) = "Vl_Linha|1|1043|8|6|6"), "dsx.param.000004E8.3"
    Verificar (DsXParametro(&H000004E8, 4) = "Vl_Bingo|1|1043|8|6|6"), "dsx.param.000004E8.4"
    Verificar (DsXParametro(&H000004E8, 5) = "Vl_Acumulado|1|1043|8|6|6"), "dsx.param.000004E8.5"
    Verificar (DsXParametro(&H000004E8, 6) = "Vl_SuperBingo|1|1043|8|6|6"), "dsx.param.000004E8.6"
    Verificar (DsXParametro(&H000004E8, 7) = "Qt_BolaMaxima|1|5|2|2|2"), "dsx.param.000004E8.7"
    Verificar (DsXParametro(&H000004E8, 8) = "TipoSerie|1|3|1|17|17"), "dsx.param.000004E8.8"
    Verificar (DsXParametro(&H000004E8, 9) = "Qt_CartJogador|1|10|4|3|3"), "dsx.param.000004E8.9"
    Verificar (DsXParametro(&H000004E8, 10) = "Fl_ValorPremioFixo|1|5|2|2|2"), "dsx.param.000004E8.10"
    Verificar (DsXParametro(&H000004E8, 11) = "TipoRodada|1|3|1|17|17"), "dsx.param.000004E8.11"
    Verificar (DsXParametro(&H000004F1, 1) = "pID_Rodada|1|10|4|3|3"), "dsx.param.000004F1.1"
    Verificar (DsXParametro(&H000004F1, 2) = "pCd_Jogada|1|10|4|3|3"), "dsx.param.000004F1.2"
    Verificar (DsXParametro(&H000004F7, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.000004F7.1"
    Verificar (DsXParametro(&H000004F7, 2) = "StatusRodada|1|3|0|17|17"), "dsx.param.000004F7.2"
    Verificar (DsXParametro(&H000004F7, 3) = "Cd_Jogador|1|10|0|3|3"), "dsx.param.000004F7.3"
    Verificar (DsXParametro(&H00000510, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.00000510.1"
    Verificar (DsXParametro(&H00000510, 2) = "Cd_Jogador|1|10|0|3|3"), "dsx.param.00000510.2"
    Verificar (DsXParametro(&H00000510, 3) = "Qt|1|10|0|3|3"), "dsx.param.00000510.3"
    Verificar (DsXParametro(&H00000528, 1) = "pId_Rodada|1|10|4|3|3"), "dsx.param.00000528.1"
    Verificar (DsXParametro(&H0000052F, 1) = "pId_Rodada|1|10|4|3|3"), "dsx.param.0000052F.1"
    Verificar (DsXParametro(&H00000556, 1) = "Vl_Cartela|1|1043|8|6|6"), "dsx.param.00000556.1"
    Verificar (DsXParametro(&H00000556, 2) = "Vl_Serie|1|1043|8|6|6"), "dsx.param.00000556.2"
    Verificar (DsXParametro(&H00000556, 3) = "Vl_Linha|1|1043|8|6|6"), "dsx.param.00000556.3"
    Verificar (DsXParametro(&H00000556, 4) = "Vl_Bingo|1|1043|8|6|6"), "dsx.param.00000556.4"
    Verificar (DsXParametro(&H00000556, 5) = "Vl_Acumulado|1|1043|8|6|6"), "dsx.param.00000556.5"
    Verificar (DsXParametro(&H00000556, 6) = "Vl_SuperBingo|1|1043|8|6|6"), "dsx.param.00000556.6"
    Verificar (DsXParametro(&H00000556, 7) = "Qt_BolaMaxima|1|10|4|3|3"), "dsx.param.00000556.7"
    Verificar (DsXParametro(&H00000556, 8) = "TipoSerie|1|3|1|17|17"), "dsx.param.00000556.8"
    Verificar (DsXParametro(&H00000556, 9) = "Qt_CartJogador|1|10|4|3|3"), "dsx.param.00000556.9"
    Verificar (DsXParametro(&H00000556, 10) = "Fl_ValorPremioFixo|1|5|2|2|2"), "dsx.param.00000556.10"
    Verificar (DsXParametro(&H00000556, 11) = "TipoRodada|1|3|1|17|17"), "dsx.param.00000556.11"
    Verificar (DsXParametro(&H00000556, 12) = "Dt_IniSorteio|1|0|16|135|7"), "dsx.param.00000556.12"
    Verificar (DsXParametro(&H00000556, 13) = "ID_Rodada|1|10|4|3|3"), "dsx.param.00000556.13"
    Verificar (DsXParametro(&H00000560, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.00000560.1"
    Verificar (DsXParametro(&H00000560, 2) = "Cd_Sala|1|10|0|3|3"), "dsx.param.00000560.2"
    Verificar (DsXParametro(&H0000057A, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.0000057A.1"
    Verificar (DsXParametro(&H0000057A, 2) = "Dt|3|0|0|135|7"), "dsx.param.0000057A.2"
    Verificar (DsXParametro(&H00000581, 1) = "RETURN_VALUE|4|10|0|3|3"), "dsx.param.00000581.1"
    Verificar (DsXComandoPorCall(&H004CEBB6) = &H000004F1), "dsx.call.004CEBB6"
    Verificar (DsXComandoPorCall(&H004D4EE6) = &H00000581), "dsx.call.004D4EE6"
    Verificar (DsXComandoPorCall(&H004D4F3E) = &H000003FE), "dsx.call.004D4F3E"
    Verificar (DsXComandoPorCall(&H004D5075) = &H000003FE), "dsx.call.004D5075"
    Verificar (DsXComandoPorCall(&H004BC2AA) = &H00000458), "dsx.call.004BC2AA"
    Verificar (DsXComandoPorCall(&H004BF699) = &H0000052F), "dsx.call.004BF699"
    Verificar (DsXComandoPorCall(&H004BF809) = &H0000052F), "dsx.call.004BF809"
    Verificar (DsXComandoPorCall(&H004C05FD) = &H00000434), "dsx.call.004C05FD"
    Verificar (DsXComandoPorCall(&H004C0734) = &H00000434), "dsx.call.004C0734"
    Verificar (DsXComandoPorCall(&H004D42F8) = &H00000448), "dsx.call.004D42F8"
    Verificar (DsXComandoPorCall(&H004D442F) = &H00000448), "dsx.call.004D442F"
    Verificar (DsXComandoPorCall(&H004D4798) = &H0000044E), "dsx.call.004D4798"
    Verificar (DsXComandoPorCall(&H004D48CF) = &H0000044E), "dsx.call.004D48CF"
    Verificar (DsXComandoPorCall(&H0047D883) = &H000004AC), "dsx.call.0047D883"
    Verificar (DsXComandoPorCall(&H0047D9BA) = &H000004AC), "dsx.call.0047D9BA"
    Verificar (DsXNomeComando(0) = vbNullString And DsXRecordsetID(0) = -2), "dsx.invalid"
    Verificar (DsXParametro(&H52F, 2) = vbNullString), "dsx.param.invalid"
    Verificar (DsXComandoPorCall(0) = 0), "dsx.call.invalid"
    Verificar (DsXPrefix48(&H000003F3) = "3|4|0000"), "dsx.prefix.000003F3"
    Verificar (DsXPrefix48(&H000003F9) = "4|4|0000"), "dsx.prefix.000003F9"
    Verificar (DsXPrefix48(&H000003FE) = "0|1|FFFF"), "dsx.prefix.000003FE"
    Verificar (DsXPrefix48(&H0000042B) = "2|1|FFFF"), "dsx.prefix.0000042B"
    Verificar (DsXPrefix48(&H00000434) = "0|1|FFFF"), "dsx.prefix.00000434"
    Verificar (DsXPrefix48(&H00000448) = "0|1|FFFF"), "dsx.prefix.00000448"
    Verificar (DsXPrefix48(&H0000044E) = "0|1|FFFF"), "dsx.prefix.0000044E"
    Verificar (DsXPrefix48(&H00000458) = "0|4|0000"), "dsx.prefix.00000458"
    Verificar (DsXPrefix48(&H0000045A) = "1|1|FFFF"), "dsx.prefix.0000045A"
    Verificar (DsXPrefix48(&H0000046D) = "10|1|0000"), "dsx.prefix.0000046D"
    Verificar (DsXPrefix48(&H0000046F) = "3|1|0000"), "dsx.prefix.0000046F"
    Verificar (DsXPrefix48(&H00000478) = "1|1|FFFF"), "dsx.prefix.00000478"
    Verificar (DsXPrefix48(&H000004A8) = "0|1|FFFF"), "dsx.prefix.000004A8"
    Verificar (DsXPrefix48(&H000004AC) = "0|1|FFFF"), "dsx.prefix.000004AC"
    Verificar (DsXPrefix48(&H000004C0) = "0|1|FFFF"), "dsx.prefix.000004C0"
    Verificar (DsXPrefix48(&H000004CA) = "0|1|FFFF"), "dsx.prefix.000004CA"
    Verificar (DsXPrefix48(&H000004CD) = "1|1|FFFF"), "dsx.prefix.000004CD"
    Verificar (DsXPrefix48(&H000004D6) = "1|1|FFFF"), "dsx.prefix.000004D6"
    Verificar (DsXPrefix48(&H000004DC) = "1|1|FFFF"), "dsx.prefix.000004DC"
    Verificar (DsXPrefix48(&H000004E4) = "4|1|0000"), "dsx.prefix.000004E4"
    Verificar (DsXPrefix48(&H000004E6) = "9|1|0000"), "dsx.prefix.000004E6"
    Verificar (DsXPrefix48(&H000004E8) = "11|1|0000"), "dsx.prefix.000004E8"
    Verificar (DsXPrefix48(&H000004F1) = "2|1|0000"), "dsx.prefix.000004F1"
    Verificar (DsXPrefix48(&H000004F7) = "3|4|FFFF"), "dsx.prefix.000004F7"
    Verificar (DsXPrefix48(&H00000509) = "0|1|FFFF"), "dsx.prefix.00000509"
    Verificar (DsXPrefix48(&H00000510) = "3|4|0000"), "dsx.prefix.00000510"
    Verificar (DsXPrefix48(&H00000513) = "0|1|0000"), "dsx.prefix.00000513"
    Verificar (DsXPrefix48(&H00000528) = "1|1|FFFF"), "dsx.prefix.00000528"
    Verificar (DsXPrefix48(&H0000052F) = "1|1|FFFF"), "dsx.prefix.0000052F"
    Verificar (DsXPrefix48(&H00000535) = "0|1|FFFF"), "dsx.prefix.00000535"
    Verificar (DsXPrefix48(&H00000556) = "13|1|0000"), "dsx.prefix.00000556"
    Verificar (DsXPrefix48(&H00000560) = "2|4|0000"), "dsx.prefix.00000560"
    Verificar (DsXPrefix48(&H0000057A) = "2|4|0000"), "dsx.prefix.0000057A"
    Verificar (DsXPrefix48(&H00000581) = "1|4|0000"), "dsx.prefix.00000581"
    Verificar (DsXPrefix48(0) = vbNullString), "dsx.prefix.invalid"
    Verificar (DsXAlvoFluxo(&H004B4CCA) = &H004BF5E0), "dsx.flow.004B4CCA"
    Verificar (DsXAlvoFluxo(&H004B4FE0) = &H00481A90), "dsx.flow.004B4FE0"
    Verificar (DsXAlvoFluxo(&H004B550E) = &H004BCDF0), "dsx.flow.004B550E"
    Verificar (DsXAlvoFluxo(&H004B6988) = &H004B7C50), "dsx.flow.004B6988"
    Verificar (DsXAlvoFluxo(&H004B69DA) = &H004B7730), "dsx.flow.004B69DA"
    Verificar (DsXAlvoFluxo(&H004B6CE8) = &H004D89D0), "dsx.flow.004B6CE8"
    Verificar (DsXAlvoFluxo(&H004B7D99) = &H004B4AA0), "dsx.flow.004B7D99"
    Verificar (DsXAlvoFluxo(&H004BC3FA) = &H004BF5E0), "dsx.flow.004BC3FA"
    Verificar (DsXAlvoFluxo(&H004D1F3F) = &H004A3EE0), "dsx.flow.004D1F3F"
    Verificar (DsXAlvoFluxo(&H004D2CA4) = &H00487650), "dsx.flow.004D2CA4"
    Verificar (DsXAlvoFluxo(&H004D2CC4) = &H004B2140), "dsx.flow.004D2CC4"
    Verificar (DsXAlvoFluxo(&H004D33FA) = &H004A1DE0), "dsx.flow.004D33FA"
    Verificar (DsXAlvoFluxo(&H004D3444) = &H004A1DE0), "dsx.flow.004D3444"
    Verificar (DsXAlvoFluxo(&H004D345F) = &H004D64C0), "dsx.flow.004D345F"
    Verificar (DsXAlvoFluxo(&H004D348C) = &H004BA3C0), "dsx.flow.004D348C"
    Verificar (DsXAlvoFluxo(&H004D35CE) = &H004D89D0), "dsx.flow.004D35CE"
    Verificar (DsXAlvoFluxo(0) = 0), "dsx.flow.invalid"
    Verificar (DsXComandoPorCall(&H004CE383) = &H000004D6), "dsx.alias.004CE383"
    Verificar (DsXComandoPorCall(&H004CE455) = &H000004D6), "dsx.alias.004CE455"
    Verificar (DsXComandoPorCall(&H004CE535) = &H000004D6), "dsx.alias.004CE535"
    Verificar (DsXComandoPorCall(&H004CE55C) = &H000004D6), "dsx.alias.004CE55C"
    Verificar (DsXComandoPorCall(&H004CE5EB) = &H000004D6), "dsx.alias.004CE5EB"
    Verificar (DsXComandoPorCall(&H004CE78F) = &H000004D6), "dsx.alias.004CE78F"
    Verificar (DsXComandoPorCall(&H004CE98D) = &H000004D6), "dsx.alias.004CE98D"
    Verificar (DsXComandoPorCall(&H004CEC07) = &H000004D6), "dsx.alias.004CEC07"
    Verificar (DsXComandoPorCall(&H004CEE16) = &H000004D6), "dsx.alias.004CEE16"
    Verificar (DsXComandoPorCall(&H004CF041) = &H000004DC), "dsx.alias.004CF041"
    Verificar (DsXComandoPorCall(&H004CF113) = &H000004DC), "dsx.alias.004CF113"
    Verificar (DsXComandoPorCall(&H004CF1BA) = &H000004D6), "dsx.alias.004CF1BA"
    Verificar (DsXComandoPorCall(&H004CF383) = &H000004DC), "dsx.alias.004CF383"
    Verificar (DsXComandoPorCall(&H004CF3D4) = &H000004D6), "dsx.alias.004CF3D4"
    Verificar (DsXComandoPorCall(&H004CF59E) = &H000004DC), "dsx.alias.004CF59E"
    Verificar (DsXComandoPorCall(&H004CF62D) = &H000004DC), "dsx.alias.004CF62D"
    Verificar (DsXComandoPorCall(&H004CF710) = &H000004DC), "dsx.alias.004CF710"
    Verificar (DsXConexaoPorCall(&H0047AD56) = &H3E9 And DsXComandoPorCall(&H0047AD56) = 0), "dsx.conn.0047AD56"
    Verificar (DsXConexaoPorCall(&H0047AF38) = &H3E9 And DsXComandoPorCall(&H0047AF38) = 0), "dsx.conn.0047AF38"
    Verificar (DsXConexaoPorCall(&H0047B119) = &H3E9 And DsXComandoPorCall(&H0047B119) = 0), "dsx.conn.0047B119"
    Verificar (DsXConexaoPorCall(&H0047B2FB) = &H3E9 And DsXComandoPorCall(&H0047B2FB) = 0), "dsx.conn.0047B2FB"
    Verificar (DsXConexaoPorCall(&H0047B4DD) = &H3E9 And DsXComandoPorCall(&H0047B4DD) = 0), "dsx.conn.0047B4DD"
    Verificar (DsXConexaoPorCall(&H0047B512) = &H3E9 And DsXComandoPorCall(&H0047B512) = 0), "dsx.conn.0047B512"
    Verificar (DsXConexaoPorCall(0) = 0), "dsx.conn.invalid"
    Verificar (JogoArgumentoVT(&H4CE535, 1) = &H4003), "jogo.vt.04D6"
    Verificar (JogoArgumentoVT(&H4CEBB6, 1) = &H4003), "jogo.vt.04F1.id"
    Verificar (JogoArgumentoVT(&H4CEBB6, 2) = &H3), "jogo.vt.04F1.codigo"
    Verificar (JogoArgumentoVT(&H4CF383, 1) = &H3), "jogo.vt.04DC"
    Verificar (JogoArgumentoVT(&H4CF383, 2) = -1), "jogo.vt.invalid"
    Verificar (JogoArgumentoVT(0, 1) = -1), "jogo.vt.unknown"
    Verificar (VarType(JogoArgumentoID(IDTesteJogo)) = vbLong And JogoArgumentoID(IDTesteJogo) = 123456), "jogo.id.value"
    Verificar (IDTesteJogo = 123456), "jogo.id.unchanged"
    Verificar (VarType(JogoArgumentoCodigo(CInt(11))) = vbLong And JogoArgumentoCodigo(CInt(11)) = 11), "jogo.codigo.value"
    Verificar (VarType(JogoRetornoNormal(True)) = vbBoolean And JogoRetornoNormal(True) = True), "jogo.return.true"
    Verificar (VarType(JogoRetornoNormal(False)) = vbBoolean And JogoRetornoNormal(False) = False), "jogo.return.false"
    Verificar (ConsultaJogoVazia(True, True)), "jogo.bof.eof"
    Verificar (Not ConsultaJogoVazia(True, False) And Not ConsultaJogoVazia(False, True) And Not ConsultaJogoVazia(False, False)), "jogo.bof.eof.other"
    Verificar (JogoCodigo255(255)), "jogo.255.true"
    Verificar (Not JogoCodigo255(254)), "jogo.255.before"
    Verificar (Not JogoCodigo255(256)), "jogo.255.after"
    Verificar (Not JogoCadastroNaoVazio(True, True)), "jogo.cad.empty"
    Verificar (JogoCadastroNaoVazio(True, False)), "jogo.cad.bof"
    Verificar (JogoCadastroNaoVazio(False, True)), "jogo.cad.eof"
    Verificar (JogoCadastroNaoVazio(False, False)), "jogo.cad.present"
    Verificar (JogoLegendaSemCadastro() = "Sem Jogo"), "jogo.cad.caption"
    Verificar (JogoRetornoNormal(True) = True), "jogo.cad.return"
    JogoArgumentosStatus CInt(11), 123456, StatusTesteJogo, FlagTesteJogo, IDParamTesteJogo
    Verificar (StatusTesteJogo = 11), "jogo.status.i2"
    Verificar (Not FlagTesteJogo), "jogo.status.false"
    Verificar (IDParamTesteJogo = 123456), "jogo.status.id"
    Verificar (DespachoVBGuard(3) = "Err.Raise Err.Number"), "jogo.guard.raise"
    Verificar (DespachoVBGuard(4) = "__vbaResume(-2)"), "jogo.guard.retry"
    Verificar (DespachoVBGuard(5) = "__vbaResume(-1)"), "jogo.guard.next"
    Verificar (DespachoVBGuard(0) = "epilogo"), "jogo.guard.other"
    Verificar (JogoEnderecoEstado(1) = &H004CE2FA), "jogo.state.1"
    Verificar (JogoEnderecoEstado(4) = &H004CE319), "jogo.state.4"
    Verificar (JogoEnderecoEstado(24) = &H004CE771), "jogo.state.24"
    Verificar (JogoEnderecoEstado(28) = &H004CEBE9), "jogo.state.28"
    Verificar (JogoEnderecoEstado(38) = &H004CF01E), "jogo.state.38"
    Verificar (JogoEnderecoEstado(42) = &H004CF023), "jogo.state.42"
    Verificar (JogoEnderecoEstado(58) = &H004CF995), "jogo.state.58"
    Verificar (JogoEnderecoEstado(62) = &H004CFA1A), "jogo.state.62"
    Verificar (JogoEnderecoEstado(70) = &H004CFA5C), "jogo.state.70"
    Verificar (JogoEnderecoEstado(75) = &H004CFA8B), "jogo.state.75"
    Verificar (JogoEnderecoEstado(79) = &H004CFC71), "jogo.state.79"
    Verificar (JogoEnderecoEstado(81) = &H004CFC82), "jogo.state.81"
    Verificar (JogoEnderecoEstado(83) = &H004CFC91), "jogo.state.83"
    Verificar (JogoEnderecoEstado(0) = 0 And JogoEnderecoEstado(84) = 0), "jogo.state.invalid"
    Verificar (JogoDestinoPredicado(&H004CE6A7, True) = &H004CE6AD), "jogo.branch.004CE6A7.true"
    Verificar (JogoDestinoPredicado(&H004CE6A7, False) = &H004CE771), "jogo.branch.004CE6A7.false"
    Verificar (JogoDestinoPredicado(&H004CEDD8, True) = &H004CEDDE), "jogo.branch.004CEDD8.true"
    Verificar (JogoDestinoPredicado(&H004CEDD8, False) = &H004CF023), "jogo.branch.004CEDD8.false"
    Verificar (JogoDestinoPredicado(&H004CF6EC, True) = &H004CF6F2), "jogo.branch.004CF6EC.true"
    Verificar (JogoDestinoPredicado(&H004CF6EC, False) = &H004CF995), "jogo.branch.004CF6EC.false"
    Verificar (Not JogoRecordsetPrecisaFechar(0)), "jogo.state.close.0"
    Verificar (JogoRecordsetPrecisaFechar(1)), "jogo.state.close.1"
    Verificar (JogoRecordsetPrecisaFechar(2)), "jogo.state.close.2"
    Verificar (JogoRecordsetPrecisaFechar(4)), "jogo.state.close.4"
    Verificar (JogoRecordsetPrecisaFechar(8)), "jogo.state.close.8"
    Verificar (JogoRecordsetPrecisaFechar(3)), "jogo.state.close.3"
    Verificar (JogoRecordsetPrecisaFechar(-1)), "jogo.state.close.-1"
    Verificar (JogoRecordsetPrecisaFechar(65536&)), "jogo.state.close.65536"
    Verificar (JogoEstadoAuxWord(1) = 104), "jogo.state.aux.1"
    Verificar (JogoEstadoAuxWord(8) = 106), "jogo.state.aux.8"
    Verificar (JogoEstadoAuxWord(9) = 108), "jogo.state.aux.9"
    Verificar (JogoEstadoAuxWord(22) = 118), "jogo.state.aux.22"
    Verificar (JogoEstadoAuxWord(23) = 121), "jogo.state.aux.23"
    Verificar (JogoEstadoAuxWord(42) = 133), "jogo.state.aux.42"
    Verificar (JogoEstadoAuxWord(58) = 141), "jogo.state.aux.58"
    Verificar (JogoEstadoAuxWord(62) = 145), "jogo.state.aux.62"
    Verificar (JogoEstadoAuxWord(70) = 151), "jogo.state.aux.70"
    Verificar (JogoEstadoAuxWord(81) = 151), "jogo.state.aux.81"
    Verificar (JogoEstadoAuxWord(82) = 0), "jogo.state.aux.82"
    Verificar (JogoEstadoAuxWord(83) = 0), "jogo.state.aux.83"
    Verificar (JogoEstadoAuxWord(0) = -1 And JogoEstadoAuxWord(84) = -1), "jogo.state.aux.invalid"
    Set RSJogoTeste = New clsAdoRecordsetMock
    If JogoRecordsetPrecisaFechar(RSJogoTeste.State) Then RSJogoTeste.Close
    Verificar (RSJogoTeste.State = 0 And RSJogoTeste.TotalClose = 0), "jogo.mock.initial"
    RSJogoTeste.Open "fixture"
    Verificar (RSJogoTeste.State = 1), "jogo.mock.open"
    If JogoRecordsetPrecisaFechar(RSJogoTeste.State) Then RSJogoTeste.Close
    Verificar (RSJogoTeste.State = 0 And RSJogoTeste.TotalClose = 1), "jogo.mock.closed"
    RSJogoTeste.Open "fixture"
    Verificar (RSJogoTeste.State = 1 And RSJogoTeste.TotalOpen = 2), "jogo.mock.reopen"
    RSJogoTeste.FalharClose = True
    On Error Resume Next
    Err.Clear
    RSJogoTeste.Close
    ErroJogoTeste = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (ErroJogoTeste = 5 And RSJogoTeste.State = 1 And RSJogoTeste.TotalClose = 2), "jogo.mock.close.error"
    Verificar (JogoErlEstado(1) = 0), "jogo.erl.1"
    Verificar (JogoErlEstado(2) = 0), "jogo.erl.2"
    Verificar (JogoErlEstado(3) = 104), "jogo.erl.3"
    Verificar (JogoErlEstado(4) = 104), "jogo.erl.4"
    Verificar (JogoErlEstado(7) = 105), "jogo.erl.7"
    Verificar (JogoErlEstado(10) = 106), "jogo.erl.10"
    Verificar (JogoErlEstado(24) = 118), "jogo.erl.24"
    Verificar (JogoErlEstado(28) = 124), "jogo.erl.28"
    Verificar (JogoErlEstado(42) = 133), "jogo.erl.42"
    Verificar (JogoErlEstado(58) = 140), "jogo.erl.58"
    Verificar (JogoErlEstado(62) = 142), "jogo.erl.62"
    Verificar (JogoErlEstado(70) = 149), "jogo.erl.70"
    Verificar (JogoErlEstado(75) = 151), "jogo.erl.75"
    Verificar (JogoErlEstado(79) = 151), "jogo.erl.79"
    Verificar (JogoErlEstado(81) = 151), "jogo.erl.81"
    Verificar (JogoErlEstado(82) = 151), "jogo.erl.82"
    Verificar (JogoErlEstado(83) = 151), "jogo.erl.83"
    Verificar (JogoErlEstado(0) = -1 And JogoErlEstado(84) = -1), "jogo.erl.invalid"
    Verificar (JogoDestinoResume(4, -2) = &H004CE319), "jogo.resume.4"
    Verificar (JogoDestinoResume(4, -1) = &H004CE365), "jogo.resume.next.4"
    Verificar (JogoDestinoResume(7, -2) = &H004CE437), "jogo.resume.7"
    Verificar (JogoDestinoResume(7, -1) = &H004CE4DE), "jogo.resume.next.7"
    Verificar (JogoDestinoResume(24, -2) = &H004CE771), "jogo.resume.24"
    Verificar (JogoDestinoResume(24, -1) = &H004CE95C), "jogo.resume.next.24"
    Verificar (JogoDestinoResume(28, -2) = &H004CEBE9), "jogo.resume.28"
    Verificar (JogoDestinoResume(28, -1) = &H004CEDDE), "jogo.resume.next.28"
    Verificar (JogoDestinoResume(70, -2) = &H004CFA5C), "jogo.resume.70"
    Verificar (JogoDestinoResume(70, -1) = &H004CFA86), "jogo.resume.next.70"
    Verificar (JogoDestinoResume(81, -2) = &H004CFC82), "jogo.resume.81"
    Verificar (JogoDestinoResume(81, -1) = &H004CFC91), "jogo.resume.next.81"
    Verificar (JogoDestinoResume(83, -1) = 0 And JogoDestinoResume(83, -2) = &H4CFC91), "jogo.resume.boundary"
    Verificar (JogoDestinoResume(0, -2) = 0 And JogoDestinoResume(84, -1) = 0 And JogoDestinoResume(4, 0) = 0), "jogo.resume.invalid"
    LegendaTesteJogo = "anterior": ArmadoTesteJogo = "7": TrilhaTesteJogo = ""
    RetornoTesteJogo = JogoProjecaoVisual(&H4CE6AD, "ignorado", LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    Verificar (VarType(RetornoTesteJogo) = vbBoolean And RetornoTesteJogo = False), "jogo.visual.empty.return"
    Verificar (LegendaTesteJogo = "anterior" And ArmadoTesteJogo = "7"), "jogo.visual.empty.preserve"
    Verificar (TrilhaTesteJogo = "Beep|Beep|MsgBox"), "jogo.visual.empty.trace"
    RetornoTesteJogo = JogoProjecaoVisual(&H4CEDDE, "ABCDEFGHIJK", LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    Verificar (VarType(RetornoTesteJogo) = vbBoolean And RetornoTesteJogo = False), "jogo.visual.255.return"
    Verificar (LegendaTesteJogo = "ABCDEFGHIJ" And ArmadoTesteJogo = "7"), "jogo.visual.255.caption"
    Verificar (TrilhaTesteJogo = "Beep|Beep|lblStatus.Caption|DoEvents"), "jogo.visual.255.trace"
    RetornoTesteJogo = JogoProjecaoVisual(&H4CF995, "", LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    Verificar (VarType(RetornoTesteJogo) = vbBoolean And RetornoTesteJogo = True), "jogo.visual.no_game.return"
    Verificar (LegendaTesteJogo = "Sem Jogo" And ArmadoTesteJogo = "7"), "jogo.visual.no_game.preserve"
    Verificar (TrilhaTesteJogo = "lblStatus.Caption"), "jogo.visual.no_game.trace"
    RetornoTesteJogo = JogoProjecaoVisual(&H4CF6F2, "Curto", LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    Verificar (VarType(RetornoTesteJogo) = vbBoolean And RetornoTesteJogo = True), "jogo.visual.found.return"
    Verificar (LegendaTesteJogo = "Curto" And ArmadoTesteJogo = ""), "jogo.visual.found.caption"
    Verificar (TrilhaTesteJogo = "lblStatus.Caption|lblQtArmado.Caption"), "jogo.visual.found.trace"
    RetornoTesteJogo = JogoProjecaoVisual(&H4CF6F2, "", LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    Verificar (LegendaTesteJogo = "" And RetornoTesteJogo = True), "jogo.visual.blank.description"
    Verificar (JogoDescricaoRecordset(&H4CEF99) = &H583), "jogo.visual.source.255"
    Verificar (JogoDescricaoRecordset(&H4CF893) = &H4E1), "jogo.visual.source.found"
    Verificar (JogoDescricaoRecordset(&H4CF946) = 0 And JogoDescricaoRecordset(&H4CF9D0) = 0), "jogo.visual.source.literal"
    LegendaTesteJogo = "preservar": ArmadoTesteJogo = "9": TrilhaTesteJogo = "preservar"
    On Error Resume Next
    Err.Clear
    RetornoTesteJogo = JogoProjecaoVisual(0, "", LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    ErroVisualTesteJogo = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (ErroVisualTesteJogo = 5), "jogo.visual.invalid.error"
    Verificar (LegendaTesteJogo = "preservar" And ArmadoTesteJogo = "9" And TrilhaTesteJogo = "preservar"), "jogo.visual.invalid.preserve"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado)
    Verificar (VarType(RetornoIntegrado) = vbBoolean And RetornoIntegrado = False), "jogo.integrado.empty.ret"
    Verificar (EstadoIntegrado = -99 And IDIntegrado = 123456), "jogo.integrado.empty.state"
    Verificar (LegendaIntegrada = "antes" And ArmadoIntegrado = "9"), "jogo.integrado.empty.caption"
    Verificar (RodadaIntegrada.TotalClose = 0 And CadastroIntegrado.TotalClose = 0), "jogo.integrado.empty.close"
    Verificar (RodadaIntegrada.TotalOpen = 1 And CadastroIntegrado.TotalOpen = 0), "jogo.integrado.empty.open"
    Verificar (TraceMock() = "State.Rodada|04D6:123456|RS.Open|BOF_EOF.Rodada|Beep|Beep|MsgBox|"), "jogo.integrado.empty.trace"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(255)
    LinhaIntegrada.Adicionar "Descricao", "RODADA-ABCDEFGHI"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Descricao", "CADASTRO"
    CadastroIntegrado.AdicionarLinha LinhaIntegrada
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado)
    Verificar (VarType(RetornoIntegrado) = vbBoolean And RetornoIntegrado = False), "jogo.integrado.255.ret"
    Verificar (EstadoIntegrado = -99 And IDIntegrado = 123456), "jogo.integrado.255.state"
    Verificar (LegendaIntegrada = "RODADA-ABC" And ArmadoIntegrado = "9"), "jogo.integrado.255.caption"
    Verificar (RodadaIntegrada.TotalClose = 0 And CadastroIntegrado.TotalClose = 0), "jogo.integrado.255.close"
    Verificar (RodadaIntegrada.TotalOpen = 1 And CadastroIntegrado.TotalOpen = 0), "jogo.integrado.255.open"
    Verificar (TraceMock() = "State.Rodada|04D6:123456|RS.Open|BOF_EOF.Rodada|Field:Cd_Jogada|Binder:255:0:123456|Field:Cd_Jogada|04F1:123456:255|Field:Cd_Jogada|Eq255|Field:Descricao|Beep|Beep|lblStatus.Caption|DoEvents|"), "jogo.integrado.255.trace"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(11)
    LinhaIntegrada.Adicionar "Descricao", "RODADA-ABCDEFGHI"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Descricao", "CADASTRO-XYZ"
    CadastroIntegrado.AdicionarLinha LinhaIntegrada
    RodadaIntegrada.Open "fixture:before"
    CadastroIntegrado.Open "fixture:before"
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado)
    Verificar (VarType(RetornoIntegrado) = vbBoolean And RetornoIntegrado = True), "jogo.integrado.found.ret"
    Verificar (EstadoIntegrado = 11 And IDIntegrado = 123456), "jogo.integrado.found.state"
    Verificar (LegendaIntegrada = "CADASTRO-X" And ArmadoIntegrado = ""), "jogo.integrado.found.caption"
    Verificar (RodadaIntegrada.TotalClose = 1 And CadastroIntegrado.TotalClose = 1), "jogo.integrado.found.close"
    Verificar (RodadaIntegrada.TotalOpen = 2 And CadastroIntegrado.TotalOpen = 2), "jogo.integrado.found.open"
    Verificar (TraceMock() = "State.Rodada|Close.Rodada|RS.Close|04D6:123456|RS.Open|BOF_EOF.Rodada|Field:Cd_Jogada|Binder:11:0:123456|Field:Cd_Jogada|04F1:123456:11|Field:Cd_Jogada|Eq255|State.Cadastro|Close.Cadastro|RS.Close|Field:Cd_Jogada|04DC:11|RS.Open|Field:Cd_Jogada|Estado7C:11|BOF_EOF.Cadastro|Field:Descricao|lblStatus.Caption|lblQtArmado.Caption|"), "jogo.integrado.found.trace"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(10)
    LinhaIntegrada.Adicionar "Descricao", "RODADA"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado)
    Verificar (VarType(RetornoIntegrado) = vbBoolean And RetornoIntegrado = True), "jogo.integrado.missing.ret"
    Verificar (EstadoIntegrado = 10 And IDIntegrado = 123456), "jogo.integrado.missing.state"
    Verificar (LegendaIntegrada = "Sem Jogo" And ArmadoIntegrado = "9"), "jogo.integrado.missing.caption"
    Verificar (RodadaIntegrada.TotalClose = 0 And CadastroIntegrado.TotalClose = 0), "jogo.integrado.missing.close"
    Verificar (RodadaIntegrada.TotalOpen = 1 And CadastroIntegrado.TotalOpen = 1), "jogo.integrado.missing.open"
    Verificar (TraceMock() = "State.Rodada|04D6:123456|RS.Open|BOF_EOF.Rodada|Field:Cd_Jogada|Binder:10:0:123456|Field:Cd_Jogada|04F1:123456:10|Field:Cd_Jogada|Eq255|State.Cadastro|Field:Cd_Jogada|04DC:10|RS.Open|Field:Cd_Jogada|Estado7C:10|BOF_EOF.Cadastro|lblStatus.Caption|"), "jogo.integrado.missing.trace"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", Null
    LinhaIntegrada.Adicionar "Descricao", "RODADA"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    LimparTraceMock
    On Error Resume Next
    Err.Clear
    RetornoIntegrado = AchaJogoRodadaAtualMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado)
    ErroIntegrado = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (ErroIntegrado = 94), "jogo.integrado.null.error"
    Verificar (EstadoIntegrado = -99 And LegendaIntegrada = "antes" And ArmadoIntegrado = "9"), "jogo.integrado.null.preserve"
    Verificar (TraceMock() = "State.Rodada|04D6:123456|RS.Open|BOF_EOF.Rodada|Field:Cd_Jogada|"), "jogo.integrado.null.trace"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(11)
    LinhaIntegrada.Adicionar "Descricao", "RODADA"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    RodadaIntegrada.Open "fixture:before"
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    LimparTraceMock
    RodadaIntegrada.FalharClose = True
    On Error Resume Next
    Err.Clear
    RetornoIntegrado = AchaJogoRodadaAtualMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado)
    ErroIntegrado = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (ErroIntegrado = 5 And RodadaIntegrada.State = 1), "jogo.integrado.close.error"
    Verificar (CadastroIntegrado.TotalOpen = 0 And RodadaIntegrada.TotalOpen = 1), "jogo.integrado.close.no_query"
    Verificar (TraceMock() = "State.Rodada|Close.Rodada|RS.Close|"), "jogo.integrado.close.trace"
    LimparTraceMock
    Verificar (VarType(JogoDescricaoLeftVar("ABCDEFGHIJK")) = vbString), "jogo.coerce.left.string"
    Verificar (JogoDescricaoLeftVar("ABCDEFGHIJK") = "ABCDEFGHIJ"), "jogo.coerce.left.ten"
    Verificar (JogoDescricaoLeftVar("abc") = "abc"), "jogo.coerce.left.short"
    Verificar (JogoDescricaoLeftVar("") = ""), "jogo.coerce.left.emptystring"
    Verificar (JogoDescricaoLeftVar(Empty) = ""), "jogo.coerce.left.empty"
    Verificar (IsNull(JogoDescricaoLeftVar(Null))), "jogo.coerce.left.null"
    Verificar (JogoDescricaoCaption(CLng(12345)) = "12345"), "jogo.coerce.caption.long"
    Verificar (JogoDescricaoCaption("ABCDEFGHIJK") = "ABCDEFGHIJ"), "jogo.coerce.caption.ten"
    LegendaTesteJogo = "antes": ArmadoTesteJogo = "9": TrilhaTesteJogo = "antes"
    On Error Resume Next
    Err.Clear
    RetornoTesteJogo = JogoProjecaoVisual(&H4CEDDE, Null, LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    ErroVisualTesteJogo = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (ErroVisualTesteJogo = 94), "jogo.coerce.caption.null.255"
    Verificar (LegendaTesteJogo = "antes" And ArmadoTesteJogo = "9"), "jogo.coerce.null.255.preserve"
    On Error Resume Next
    Err.Clear
    RetornoTesteJogo = JogoProjecaoVisual(&H4CF6F2, Null, LegendaTesteJogo, ArmadoTesteJogo, TrilhaTesteJogo)
    ErroVisualTesteJogo = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar (ErroVisualTesteJogo = 94), "jogo.coerce.caption.null.found"
    Verificar (LegendaTesteJogo = "antes" And ArmadoTesteJogo = "9"), "jogo.coerce.null.found.preserve"
    Verificar (JogoRecordsetDISPID(&H4CE383) = &H0583), "jogo.reobter.004CE383"
    Verificar (JogoRecordsetDISPID(&H4CE455) = &H0583), "jogo.reobter.004CE455"
    Verificar (JogoRecordsetDISPID(&H4CE55C) = &H0583), "jogo.reobter.004CE55C"
    Verificar (JogoRecordsetDISPID(&H4CE5EB) = &H0583), "jogo.reobter.004CE5EB"
    Verificar (JogoRecordsetDISPID(&H4CE78F) = &H0583), "jogo.reobter.004CE78F"
    Verificar (JogoRecordsetDISPID(&H4CE98D) = &H0583), "jogo.reobter.004CE98D"
    Verificar (JogoRecordsetDISPID(&H4CEC07) = &H0583), "jogo.reobter.004CEC07"
    Verificar (JogoRecordsetDISPID(&H4CEE16) = &H0583), "jogo.reobter.004CEE16"
    Verificar (JogoRecordsetDISPID(&H4CF041) = &H04E1), "jogo.reobter.004CF041"
    Verificar (JogoRecordsetDISPID(&H4CF113) = &H04E1), "jogo.reobter.004CF113"
    Verificar (JogoRecordsetDISPID(&H4CF1BA) = &H0583), "jogo.reobter.004CF1BA"
    Verificar (JogoRecordsetDISPID(&H4CF3D4) = &H0583), "jogo.reobter.004CF3D4"
    Verificar (JogoRecordsetDISPID(&H4CF59E) = &H04E1), "jogo.reobter.004CF59E"
    Verificar (JogoRecordsetDISPID(&H4CF62D) = &H04E1), "jogo.reobter.004CF62D"
    Verificar (JogoRecordsetDISPID(&H4CF710) = &H04E1), "jogo.reobter.004CF710"
    Verificar (JogoRecordsetDISPID(0) = 0), "jogo.reobter.invalid"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(11)
    LinhaIntegrada.Adicionar "Descricao", "BASE"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set RoteiroIntegrado = New Collection
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    Set RSReobterA = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(12)
    LinhaIntegrada.Adicionar "Descricao", "APOS BINDER"
    RSReobterA.AdicionarLinha LinhaIntegrada
    RSReobterA.Open "fixture:reacquire"
    Set RSReobterB = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(255)
    LinhaIntegrada.Adicionar "Descricao", "ABCDEFGHIJK"
    RSReobterB.AdicionarLinha LinhaIntegrada
    RSReobterB.Open "fixture:reacquire"
    RoteiroIntegrado.Add RSReobterA, "VA4CE98D"
    RoteiroIntegrado.Add RSReobterB, "VA4CEC07"
    RoteiroIntegrado.Add RSReobterB, "VA4CEE16"
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualRoteiroMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado, RoteiroIntegrado)
    Verificar (VarType(RetornoIntegrado) = vbBoolean And RetornoIntegrado = False), "jogo.reobter.after_update.ret"
    Verificar (EstadoIntegrado = -99 And LegendaIntegrada = "ABCDEFGHIJ" And ArmadoIntegrado = "9"), "jogo.reobter.after_update.caption"
    Verificar (TraceMock() = "State.Rodada|04D6:123456|RS.Open|BOF_EOF.Rodada|Field:Cd_Jogada|Binder:11:0:123456|Field:Cd_Jogada|04F1:123456:12|Field:Cd_Jogada|Eq255|Field:Descricao|Beep|Beep|lblStatus.Caption|DoEvents|"), "jogo.reobter.after_update.trace"
    Verificar (CadastroIntegrado.TotalOpen = 0 And RSReobterB.TotalOpen = 1), "jogo.reobter.after_update.no_refresh"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(11)
    LinhaIntegrada.Adicionar "Descricao", "BASE"
    RodadaIntegrada.AdicionarLinha LinhaIntegrada
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set RoteiroIntegrado = New Collection
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    Set RSReobterA = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(21)
    LinhaIntegrada.Adicionar "Descricao", "A"
    RSReobterA.AdicionarLinha LinhaIntegrada
    RSReobterA.Open "fixture:reacquire"
    Set RSReobterB = New clsAdoRecordsetMock
    Set LinhaIntegrada = New clsAdoFieldsMock
    LinhaIntegrada.Adicionar "Cd_Jogada", CLng(22)
    LinhaIntegrada.Adicionar "Descricao", "B"
    RSReobterB.AdicionarLinha LinhaIntegrada
    RSReobterB.Open "fixture:reacquire"
    RoteiroIntegrado.Add RSReobterA, "VA4CF1BA"
    RoteiroIntegrado.Add RSReobterB, "VA4CF3D4"
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualRoteiroMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado, RoteiroIntegrado)
    Verificar (VarType(RetornoIntegrado) = vbBoolean And RetornoIntegrado = True), "jogo.reobter.separate_reads.ret"
    Verificar (EstadoIntegrado = 22 And LegendaIntegrada = "Sem Jogo" And ArmadoIntegrado = "9"), "jogo.reobter.separate_reads.state"
    Verificar (InStr(TraceMock(), "04DC:21|RS.Open|Field:Cd_Jogada|Estado7C:22|") > 0), "jogo.reobter.separate_reads.trace"
    Verificar (RSReobterA.TotalRequery = 0 And RSReobterB.TotalRequery = 0), "jogo.reobter.separate_reads.no_requery"
    Set RodadaIntegrada = New clsAdoRecordsetMock
    Set CadastroIntegrado = New clsAdoRecordsetMock
    Set RoteiroIntegrado = New Collection
    EstadoIntegrado = -99: LegendaIntegrada = "antes": ArmadoIntegrado = "9"
    IDIntegrado = 123456
    Set RSReobterA = New clsAdoRecordsetMock
    RSReobterA.Open "fixture:reacquire"
    Set RSReobterB = New clsAdoRecordsetMock
    RSReobterB.Open "fixture:reacquire"
    RoteiroIntegrado.Add RSReobterA, "VA4CE383"
    RoteiroIntegrado.Add RSReobterB, "VA4CE455"
    LimparTraceMock
    RetornoIntegrado = AchaJogoRodadaAtualRoteiroMock(RodadaIntegrada, CadastroIntegrado, IDIntegrado, EstadoIntegrado, LegendaIntegrada, ArmadoIntegrado, RoteiroIntegrado)
    Verificar (RSReobterA.State = 1 And RSReobterA.TotalClose = 0), "jogo.reobter.state_source_preserved"
    Verificar (RSReobterB.State = 0 And RSReobterB.TotalClose = 1), "jogo.reobter.close_source_distinct"
    Verificar (RodadaIntegrada.TotalOpen = 1 And RodadaIntegrada.TotalClose = 0), "jogo.reobter.base_open"
    Verificar (RetornoIntegrado = False And EstadoIntegrado = -99), "jogo.reobter.empty.ret"
    LimparTraceMock
    Verificar (JogoInvokeOffset(1) = &H08), "jogo.invoke.arg.1"
    Verificar (JogoInvokeOffset(2) = &H0C), "jogo.invoke.arg.2"
    Verificar (JogoInvokeOffset(3) = &H10), "jogo.invoke.arg.3"
    Verificar (JogoInvokeOffset(4) = &H14), "jogo.invoke.arg.4"
    Verificar (JogoInvokeOffset(5) = &H18), "jogo.invoke.arg.5"
    Verificar (JogoInvokeOffset(6) = &H1C), "jogo.invoke.arg.6"
    Verificar (JogoInvokeOffset(7) = &H20), "jogo.invoke.arg.7"
    Verificar (JogoInvokeOffset(8) = &H24), "jogo.invoke.arg.8"
    Verificar (JogoInvokeOffset(9) = &H28), "jogo.invoke.arg.9"
    Verificar (JogoInvokeOffset(0) = 0 And JogoInvokeOffset(10) = 0), "jogo.invoke.arg.invalid"
    Verificar (JogoInvokeDefaultFlags() = 3 And JogoInvokeDefaultDISPID() = 0), "jogo.invoke.default"
    Verificar (JogoInvokeDefaultArgCount() = 0), "jogo.invoke.noargs"
    Verificar (JogoFreeVarDestino(0) = &H660FEA5C), "jogo.freevar.0"
    Verificar (JogoFreeVarDestino(1) = &H660FEA5C), "jogo.freevar.1"
    Verificar (JogoFreeVarDestino(2) = &H660FEA5C), "jogo.freevar.2"
    Verificar (JogoFreeVarDestino(3) = &H660FEA5C), "jogo.freevar.3"
    Verificar (JogoFreeVarDestino(4) = &H660FEA5C), "jogo.freevar.4"
    Verificar (JogoFreeVarDestino(5) = &H660FEA5C), "jogo.freevar.5"
    Verificar (JogoFreeVarDestino(6) = &H660FEA5C), "jogo.freevar.6"
    Verificar (JogoFreeVarDestino(7) = &H660FEA5C), "jogo.freevar.7"
    Verificar (JogoFreeVarDestino(8) = &H66103985), "jogo.freevar.8"
    Verificar (JogoFreeVarDestino(9) = &H6610399F), "jogo.freevar.9"
    Verificar (JogoFreeVarDestino(10) = &H660FEA5C), "jogo.freevar.10"
    Verificar (JogoFreeVarDestino(11) = &H660FEA5C), "jogo.freevar.11"
    Verificar (JogoFreeVarDestino(12) = &H661039B8), "jogo.freevar.12"
    Verificar (JogoFreeVarDestino(13) = &H6610399F), "jogo.freevar.13"
    Verificar (JogoFreeVarDestino(14) = &H660FEA5C), "jogo.freevar.14"
    Verificar (JogoFreeVarDestino(15) = &H661039B8), "jogo.freevar.15"
    Verificar (JogoFreeVarDestino(16) = &H661039B8), "jogo.freevar.16"
    Verificar (JogoFreeVarDestino(17) = &H660FEA5C), "jogo.freevar.17"
    Verificar (JogoFreeVarDestino(16392&) = &H660FEA5C), "jogo.freevar.flags.16392"
    Verificar (JogoFreeVarDestino(16393&) = &H660FEA5C), "jogo.freevar.flags.16393"
    Verificar (JogoFreeVarDestino(24588&) = &H660FEA5C), "jogo.freevar.flags.24588"
    Verificar (JogoFreeVarDestino(8200&) = &H661039B8), "jogo.freevar.flags.8200"
    Verificar (JogoFreeVarDestino(8204&) = &H661039B8), "jogo.freevar.flags.8204"
    Verificar (JogoFreeVarDestino(32776&) = &H66103985), "jogo.freevar.flags.32776"
    Verificar (JogoFreeVarDestino(36&) = &H661039B8), "jogo.freevar.flags.36"
    Verificar (JogoFreeVarDestino(-1) = -1 And JogoFreeVarDestino(65536&) = -1), "jogo.freevar.invalid"
    Verificar (JogoObjSetAdquireReferencia(350) And Not JogoObjSetAdquireReferencia(349)), "jogo.objset.mode"
    Verificar (JogoExcepInfoOffset(1) = 0), "jogo.excepinfo.field.1"
    Verificar (JogoExcepInfoOffset(2) = 2), "jogo.excepinfo.field.2"
    Verificar (JogoExcepInfoOffset(3) = 4), "jogo.excepinfo.field.3"
    Verificar (JogoExcepInfoOffset(4) = 8), "jogo.excepinfo.field.4"
    Verificar (JogoExcepInfoOffset(5) = 12), "jogo.excepinfo.field.5"
    Verificar (JogoExcepInfoOffset(6) = 16), "jogo.excepinfo.field.6"
    Verificar (JogoExcepInfoOffset(7) = 20), "jogo.excepinfo.field.7"
    Verificar (JogoExcepInfoOffset(8) = 24), "jogo.excepinfo.field.8"
    Verificar (JogoExcepInfoOffset(9) = 28), "jogo.excepinfo.field.9"
    Verificar (JogoExcepInfoOffset(0) = -1 And JogoExcepInfoOffset(10) = -1), "jogo.excepinfo.invalid"
    Verificar (JogoExcepInfoTamanho() = 32), "jogo.excepinfo.size"
    Verificar (Not JogoInvokeFalhou(0) And Not JogoInvokeFalhou(1)), "jogo.invoke.succeeded"
    Verificar (JogoInvokeFalhou(&H80020009)), "jogo.invoke.failed.exception"
    Verificar (JogoInvokeFalhou(&H800A005B)), "jogo.invoke.failed.nothing"
    Verificar (JogoInvokeFalhou(&H80010108)), "jogo.invoke.failed.disconnected"
    Verificar (JogoInvokeTemExcepInfo(&H80020009) And Not JogoInvokeTemExcepInfo(&H80020005)), "jogo.invoke.exception.class"
    Verificar (Not JogoInvokeTemExcepInfo(0) And Not JogoInvokeTemExcepInfo(&H800A005E)), "jogo.invoke.exception.other"
    Verificar (JogoADOVersaoReferenciada() = "2.5"), "jogo.ado.ref.version"
    Verificar (JogoADOMembroOriginal(&H00000513, &H00000028) = "Append"), "jogo.ado.original.1"
    Verificar (JogoADOMembroOriginal(&H00000508, &H00000028) = "ActiveConnection.put"), "jogo.ado.original.2"
    Verificar (JogoADOMembroOriginal(&H00000508, &H00000030) = "CommandText.put"), "jogo.ado.original.3"
    Verificar (JogoADOMembroOriginal(&H00000508, &H00000040) = "Prepared.put"), "jogo.ado.original.4"
    Verificar (JogoADOMembroOriginal(&H00000508, &H00000044) = "Execute"), "jogo.ado.original.5"
    Verificar (JogoADOMembroOriginal(&H00000508, &H00000048) = "CreateParameter"), "jogo.ado.original.6"
    Verificar (JogoADOMembroOriginal(&H00000508, &H0000004C) = "Parameters.get"), "jogo.ado.original.7"
    Verificar (JogoADOMembroOriginal(&H00000508, &H00000050) = "CommandType.put"), "jogo.ado.original.8"
    Verificar (JogoADOMembroOriginal(&H00000515, &H00000040) = "Execute"), "jogo.ado.original.9"
    Verificar (JogoADOMembroOriginal(&H0000054C, &H00000034) = "Value.get"), "jogo.ado.original.10"
    Verificar (JogoADOMembroOriginal(&H00000506, &H00000028) = "Item.get"), "jogo.ado.original.11"
    Verificar (JogoADOMembroOriginal(&H0000050C, &H00000028) = "Value.get"), "jogo.ado.original.12"
    Verificar (JogoADOMembroOriginal(&H0000050C, &H0000002C) = "Value.put"), "jogo.ado.original.13"
    Verificar (JogoADOMembroOriginal(&H0000050D, &H00000030) = "Item.get"), "jogo.ado.original.14"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H0000002C) = "ActiveConnection.put"), "jogo.ado.original.15"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H00000034) = "BOF.get"), "jogo.ado.original.16"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H0000004C) = "CursorType.put"), "jogo.ado.original.17"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H00000050) = "EOF.get"), "jogo.ado.original.18"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H00000054) = "Fields.get"), "jogo.ado.original.19"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H0000005C) = "LockType.put"), "jogo.ado.original.20"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H00000098) = "MoveFirst"), "jogo.ado.original.21"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H000000A0) = "Open"), "jogo.ado.original.22"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H000000A4) = "Requery"), "jogo.ado.original.23"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H000000F0) = "CursorLocation.put"), "jogo.ado.original.24"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H00000080) = "Close"), "jogo.ado.original.0000050E.00000080"
    Verificar (JogoADOMembroOriginal(&H0000050E, &H000000DC) = "State.get"), "jogo.ado.original.0000050E.000000DC"
    Verificar (JogoADOMembroOriginal(&H0000054C, &H00000038) = "Value.put"), "jogo.ado.original.0000054C.00000038"
    Verificar (JogoADOMembroOriginal(0, 0) = "" And JogoADOMembroOriginal(&H50E, 0) = ""), "jogo.ado.original.unknown"
    Verificar (JogoInvokeDestinoAposRetorno(&H80020009, 8, 8) = &H660E0ABC), "jogo.invoke.partial.bstr"
    Verificar (JogoInvokeDestinoAposRetorno(&H80004005, 9, 8) = &H660E0ABC), "jogo.invoke.partial.dispatch"
    Verificar (JogoInvokeDestinoAposRetorno(&H80004005, 0, 8) = &H660E0ABC), "jogo.invoke.empty.failure"
    Verificar (JogoInvokeDestinoAposRetorno(0, 8, 8) = &H660E0A53), "jogo.invoke.move"
    Verificar (JogoInvokeDestinoAposRetorno(1, 1, 8) = &H660E0A3D), "jogo.invoke.coerce"
    Verificar (JogoDeferredCodigoInicial(&H800A005E) = 94), "jogo.deferred.null"
    Verificar (JogoDeferredCodigoInicial(&H800A01B8) = 440), "jogo.deferred.automation"
    Verificar (JogoDeferredCodigoInicial(&H80020009) = 440), "jogo.deferred.nonvb"
    Verificar (JogoDeferredCodigoInicial(&H800A9C68) = 40040), "jogo.deferred.raw.number"
    Verificar (Ado25ParametroRetval(&HA) And Ado25ParametroSaida(&HA)), "ado25.param.retval"
    Verificar (Ado25ParametroSaida(&H12) And Not Ado25ParametroRetval(&H12)), "ado25.param.out.optional"
    Verificar (Ado25ParametroOpcional(&H11) And Not Ado25ParametroTemDefault(&H11)), "ado25.param.optional.no.default"
    Verificar (Ado25ParametroOpcional(&H31) And Ado25ParametroTemDefault(&H31)), "ado25.param.optional.default"
    Verificar (Not Ado25ParametroSaida(1) And Not Ado25ParametroRetval(1) And Not Ado25ParametroOpcional(1)), "ado25.param.in"
End Sub
