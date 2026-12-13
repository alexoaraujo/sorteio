Attribute VB_Name = "basDsxCatalogoRecuperado"
Option Explicit
' Static designer metadata only; no SQL, COM or server connection.
' DSX indirect review: 11/34 commands, 32 designer sites; 23 pending.
' Independent ADO binders 004A11E0, 004A9530, 004A7BA0, 004A4860 are not designer aliases.
Public Function DsXNomeComando(ByVal ID As Long) As String
    Select Case ID
        Case &H000003F3: DsXNomeComando = "sp_NovaRodada"
        Case &H000003F9: DsXNomeComando = "sp_BolaSorteada"
        Case &H000003FE: DsXNomeComando = "qryNRodadaAtual"
        Case &H0000042B: DsXNomeComando = "qryVerBolaSorteada"
        Case &H00000434: DsXNomeComando = "qryCartelasRodada"
        Case &H00000448: DsXNomeComando = "qryJogadoresBaterLinha"
        Case &H0000044E: DsXNomeComando = "qryJogadoresBaterBingo"
        Case &H00000458: DsXNomeComando = "sp_IniciarVenda"
        Case &H0000045A: DsXNomeComando = "qryBuscaConfigRodada"
        Case &H0000046D: DsXNomeComando = "qryAtuConfigRodadRES"
        Case &H0000046F: DsXNomeComando = "qryAtuStatusRodada"
        Case &H00000478: DsXNomeComando = "qryVerStatusRodada"
        Case &H000004A8: DsXNomeComando = "qryCadConfigGeralPreVenda"
        Case &H000004AC: DsXNomeComando = "qryCadConfigGeralRodada"
        Case &H000004C0: DsXNomeComando = "qryBuscaVlConfigRodadaGeral"
        Case &H000004CA: DsXNomeComando = "qryCadTipoJogada"
        Case &H000004CD: DsXNomeComando = "qryCadJogoRodadaAtual"
        Case &H000004D6: DsXNomeComando = "qryBuscaJogoRodada"
        Case &H000004DC: DsXNomeComando = "qryBuscaCadJogada"
        Case &H000004E4: DsXNomeComando = "qryInserirGanhadorRodada"
        Case &H000004E6: DsXNomeComando = "qryAtuConfigGeralPreVenda"
        Case &H000004E8: DsXNomeComando = "qryAtuConfigGeralRodada"
        Case &H000004F1: DsXNomeComando = "qryAtuJogoRodadaAtual"
        Case &H000004F7: DsXNomeComando = "sp_ProvaveisCartelas_OLD"
        Case &H00000509: DsXNomeComando = "qrySeleJogadorPreVenda"
        Case &H00000510: DsXNomeComando = "sp_VenderCartelasPreVenda"
        Case &H00000513: DsXNomeComando = "qryExcluirJogadorPreVenda"
        Case &H00000528: DsXNomeComando = "qryAchaVlArrecRodada"
        Case &H0000052F: DsXNomeComando = "qryBuscaValoresRodada"
        Case &H00000535: DsXNomeComando = "qrySeleTodasCartelas"
        Case &H00000556: DsXNomeComando = "qryAtuConfigRodada"
        Case &H00000560: DsXNomeComando = "sp_Chat"
        Case &H0000057A: DsXNomeComando = "sp_AtuInfoRodada_Config"
        Case &H00000581: DsXNomeComando = "sp_AtuConfigRodadaEmVenda"
    End Select
End Function
Public Function DsXRecordsetID(ByVal ID As Long) As Long
    DsXRecordsetID = -2 ' Unknown command; -1 means no declared recordset.
    Select Case ID
        Case &H000003F3: DsXRecordsetID = -1
        Case &H000003F9: DsXRecordsetID = -1
        Case &H000003FE: DsXRecordsetID = &H00000596
        Case &H0000042B: DsXRecordsetID = &H00000433
        Case &H00000434: DsXRecordsetID = &H000004FF
        Case &H00000448: DsXRecordsetID = &H00000500
        Case &H0000044E: DsXRecordsetID = &H00000501
        Case &H00000458: DsXRecordsetID = -1
        Case &H0000045A: DsXRecordsetID = &H00000517
        Case &H0000046D: DsXRecordsetID = -1
        Case &H0000046F: DsXRecordsetID = -1
        Case &H00000478: DsXRecordsetID = &H0000047D
        Case &H000004A8: DsXRecordsetID = &H0000053B
        Case &H000004AC: DsXRecordsetID = &H00000558
        Case &H000004C0: DsXRecordsetID = &H000004C9
        Case &H000004CA: DsXRecordsetID = &H000004CC
        Case &H000004CD: DsXRecordsetID = &H000004D5
        Case &H000004D6: DsXRecordsetID = &H00000583
        Case &H000004DC: DsXRecordsetID = &H000004E1
        Case &H000004E4: DsXRecordsetID = -1
        Case &H000004E6: DsXRecordsetID = -1
        Case &H000004E8: DsXRecordsetID = -1
        Case &H000004F1: DsXRecordsetID = -1
        Case &H000004F7: DsXRecordsetID = &H0000058E
        Case &H00000509: DsXRecordsetID = &H00000512
        Case &H00000510: DsXRecordsetID = -1
        Case &H00000513: DsXRecordsetID = -1
        Case &H00000528: DsXRecordsetID = &H0000052D
        Case &H0000052F: DsXRecordsetID = &H00000534
        Case &H00000535: DsXRecordsetID = &H00000537
        Case &H00000556: DsXRecordsetID = -1
        Case &H00000560: DsXRecordsetID = -1
        Case &H0000057A: DsXRecordsetID = -1
        Case &H00000581: DsXRecordsetID = -1
    End Select
End Function
Public Function DsXParametro(ByVal ID As Long, ByVal Posicao As Integer) As String
    Select Case ID
        Case &H000003F3
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
                Case 2: DsXParametro = "Dt_IniRodada|1|0|0|135|7"
                Case 3: DsXParametro = "Dt_IniSorteio|1|0|0|135|7"
            End Select
        Case &H000003F9
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
                Case 2: DsXParametro = "Id_Rodada|1|10|0|3|3"
                Case 3: DsXParametro = "@BolaSorteada|1|3|0|17|17"
                Case 4: DsXParametro = "Cancelar|1|10|0|3|3"
            End Select
        Case &H0000042B
            Select Case Posicao
                Case 1: DsXParametro = "Param1|1|10|4|3|3"
                Case 2: DsXParametro = "Param2|1|3|1|17|17"
            End Select
        Case &H0000045A
            Select Case Posicao
                Case 1: DsXParametro = "Param1|1|10|4|3|3"
            End Select
        Case &H0000046D
            Select Case Posicao
                Case 1: DsXParametro = "Param1|1|1043|8|6|6"
                Case 2: DsXParametro = "Param2|1|1043|8|6|6"
                Case 3: DsXParametro = "Param3|1|1043|8|6|6"
                Case 4: DsXParametro = "Param4|1|1043|8|6|6"
                Case 5: DsXParametro = "Param5|1|1043|8|6|6"
                Case 6: DsXParametro = "Param6|1|1043|8|6|6"
                Case 7: DsXParametro = "Param7|1|10|4|3|3"
                Case 8: DsXParametro = "Param8|1|3|1|17|17"
                Case 9: DsXParametro = "Param9|1|10|4|3|3"
                Case 10: DsXParametro = "Param10|1|10|4|3|3"
            End Select
        Case &H0000046F
            Select Case Posicao
                Case 1: DsXParametro = "StatusRodada|1|3|1|17|17"
                Case 2: DsXParametro = "Fl_Interrompida|1|5|2|2|2"
                Case 3: DsXParametro = "ID_Rodada|1|10|4|3|3"
            End Select
        Case &H00000478
            Select Case Posicao
                Case 1: DsXParametro = "pID_Rodada|1|10|4|3|3"
            End Select
        Case &H000004CD
            Select Case Posicao
                Case 1: DsXParametro = "pID_Rodada|1|10|4|3|3"
            End Select
        Case &H000004D6
            Select Case Posicao
                Case 1: DsXParametro = "ID_Rodada|1|10|4|3|3"
            End Select
        Case &H000004DC
            Select Case Posicao
                Case 1: DsXParametro = "pCd_Jogada|1|10|4|3|3"
            End Select
        Case &H000004E4
            Select Case Posicao
                Case 1: DsXParametro = "Param1|1|10|4|3|3"
                Case 2: DsXParametro = "Param2|1|10|4|3|3"
                Case 3: DsXParametro = "Param3|1|10|4|3|3"
                Case 4: DsXParametro = "Param4|1|10|4|3|3"
            End Select
        Case &H000004E6
            Select Case Posicao
                Case 1: DsXParametro = "Param1|1|1043|8|6|6"
                Case 2: DsXParametro = "Param2|1|1043|8|6|6"
                Case 3: DsXParametro = "Param3|1|1043|8|6|6"
                Case 4: DsXParametro = "Param4|1|1043|8|6|6"
                Case 5: DsXParametro = "Param5|1|1043|8|6|6"
                Case 6: DsXParametro = "Param6|1|1043|8|6|6"
                Case 7: DsXParametro = "Param7|1|5|2|2|2"
                Case 8: DsXParametro = "Param8|1|3|1|17|17"
                Case 9: DsXParametro = "Param9|1|10|4|3|3"
            End Select
        Case &H000004E8
            Select Case Posicao
                Case 1: DsXParametro = "Vl_Cartela|1|1043|8|6|6"
                Case 2: DsXParametro = "Vl_Serie|1|1043|8|6|6"
                Case 3: DsXParametro = "Vl_Linha|1|1043|8|6|6"
                Case 4: DsXParametro = "Vl_Bingo|1|1043|8|6|6"
                Case 5: DsXParametro = "Vl_Acumulado|1|1043|8|6|6"
                Case 6: DsXParametro = "Vl_SuperBingo|1|1043|8|6|6"
                Case 7: DsXParametro = "Qt_BolaMaxima|1|5|2|2|2"
                Case 8: DsXParametro = "TipoSerie|1|3|1|17|17"
                Case 9: DsXParametro = "Qt_CartJogador|1|10|4|3|3"
                Case 10: DsXParametro = "Fl_ValorPremioFixo|1|5|2|2|2"
                Case 11: DsXParametro = "TipoRodada|1|3|1|17|17"
            End Select
        Case &H000004F1
            Select Case Posicao
                Case 1: DsXParametro = "pID_Rodada|1|10|4|3|3"
                Case 2: DsXParametro = "pCd_Jogada|1|10|4|3|3"
            End Select
        Case &H000004F7
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
                Case 2: DsXParametro = "StatusRodada|1|3|0|17|17"
                Case 3: DsXParametro = "Cd_Jogador|1|10|0|3|3"
            End Select
        Case &H00000510
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
                Case 2: DsXParametro = "Cd_Jogador|1|10|0|3|3"
                Case 3: DsXParametro = "Qt|1|10|0|3|3"
            End Select
        Case &H00000528
            Select Case Posicao
                Case 1: DsXParametro = "pId_Rodada|1|10|4|3|3"
            End Select
        Case &H0000052F
            Select Case Posicao
                Case 1: DsXParametro = "pId_Rodada|1|10|4|3|3"
            End Select
        Case &H00000556
            Select Case Posicao
                Case 1: DsXParametro = "Vl_Cartela|1|1043|8|6|6"
                Case 2: DsXParametro = "Vl_Serie|1|1043|8|6|6"
                Case 3: DsXParametro = "Vl_Linha|1|1043|8|6|6"
                Case 4: DsXParametro = "Vl_Bingo|1|1043|8|6|6"
                Case 5: DsXParametro = "Vl_Acumulado|1|1043|8|6|6"
                Case 6: DsXParametro = "Vl_SuperBingo|1|1043|8|6|6"
                Case 7: DsXParametro = "Qt_BolaMaxima|1|10|4|3|3"
                Case 8: DsXParametro = "TipoSerie|1|3|1|17|17"
                Case 9: DsXParametro = "Qt_CartJogador|1|10|4|3|3"
                Case 10: DsXParametro = "Fl_ValorPremioFixo|1|5|2|2|2"
                Case 11: DsXParametro = "TipoRodada|1|3|1|17|17"
                Case 12: DsXParametro = "Dt_IniSorteio|1|0|16|135|7"
                Case 13: DsXParametro = "ID_Rodada|1|10|4|3|3"
            End Select
        Case &H00000560
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
                Case 2: DsXParametro = "Cd_Sala|1|10|0|3|3"
            End Select
        Case &H0000057A
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
                Case 2: DsXParametro = "Dt|3|0|0|135|7"
            End Select
        Case &H00000581
            Select Case Posicao
                Case 1: DsXParametro = "RETURN_VALUE|4|10|0|3|3"
            End Select
    End Select
End Function
Public Function DsXComandoPorCall(ByVal VA As Long) As Long
    Select Case VA
        Case &H004CEBB6: DsXComandoPorCall = &H000004F1
        Case &H004D4EE6: DsXComandoPorCall = &H00000581
        Case &H004D4F3E: DsXComandoPorCall = &H000003FE
        Case &H004D5075: DsXComandoPorCall = &H000003FE
        Case &H004BC2AA: DsXComandoPorCall = &H00000458
        Case &H004BF699: DsXComandoPorCall = &H0000052F
        Case &H004BF809: DsXComandoPorCall = &H0000052F
        Case &H004C05FD: DsXComandoPorCall = &H00000434
        Case &H004C0734: DsXComandoPorCall = &H00000434
        Case &H004D42F8: DsXComandoPorCall = &H00000448
        Case &H004D442F: DsXComandoPorCall = &H00000448
        Case &H004D4798: DsXComandoPorCall = &H0000044E
        Case &H004D48CF: DsXComandoPorCall = &H0000044E
        Case &H0047D883: DsXComandoPorCall = &H000004AC
        Case &H0047D9BA: DsXComandoPorCall = &H000004AC
        Case &H004CE383: DsXComandoPorCall = &H000004D6
        Case &H004CE455: DsXComandoPorCall = &H000004D6
        Case &H004CE535: DsXComandoPorCall = &H000004D6
        Case &H004CE55C: DsXComandoPorCall = &H000004D6
        Case &H004CE5EB: DsXComandoPorCall = &H000004D6
        Case &H004CE78F: DsXComandoPorCall = &H000004D6
        Case &H004CE98D: DsXComandoPorCall = &H000004D6
        Case &H004CEC07: DsXComandoPorCall = &H000004D6
        Case &H004CEE16: DsXComandoPorCall = &H000004D6
        Case &H004CF041: DsXComandoPorCall = &H000004DC
        Case &H004CF113: DsXComandoPorCall = &H000004DC
        Case &H004CF1BA: DsXComandoPorCall = &H000004D6
        Case &H004CF383: DsXComandoPorCall = &H000004DC
        Case &H004CF3D4: DsXComandoPorCall = &H000004D6
        Case &H004CF59E: DsXComandoPorCall = &H000004DC
        Case &H004CF62D: DsXComandoPorCall = &H000004DC
        Case &H004CF710: DsXComandoPorCall = &H000004DC
    End Select
End Function

' DSX prefix raw values: count, kind, word20h; no provider inference.
Public Function DsXPrefix48(ByVal ID As Long) As String
    Select Case ID
        Case &H000003F3: DsXPrefix48 = "3|4|0000"
        Case &H000003F9: DsXPrefix48 = "4|4|0000"
        Case &H000003FE: DsXPrefix48 = "0|1|FFFF"
        Case &H0000042B: DsXPrefix48 = "2|1|FFFF"
        Case &H00000434: DsXPrefix48 = "0|1|FFFF"
        Case &H00000448: DsXPrefix48 = "0|1|FFFF"
        Case &H0000044E: DsXPrefix48 = "0|1|FFFF"
        Case &H00000458: DsXPrefix48 = "0|4|0000"
        Case &H0000045A: DsXPrefix48 = "1|1|FFFF"
        Case &H0000046D: DsXPrefix48 = "10|1|0000"
        Case &H0000046F: DsXPrefix48 = "3|1|0000"
        Case &H00000478: DsXPrefix48 = "1|1|FFFF"
        Case &H000004A8: DsXPrefix48 = "0|1|FFFF"
        Case &H000004AC: DsXPrefix48 = "0|1|FFFF"
        Case &H000004C0: DsXPrefix48 = "0|1|FFFF"
        Case &H000004CA: DsXPrefix48 = "0|1|FFFF"
        Case &H000004CD: DsXPrefix48 = "1|1|FFFF"
        Case &H000004D6: DsXPrefix48 = "1|1|FFFF"
        Case &H000004DC: DsXPrefix48 = "1|1|FFFF"
        Case &H000004E4: DsXPrefix48 = "4|1|0000"
        Case &H000004E6: DsXPrefix48 = "9|1|0000"
        Case &H000004E8: DsXPrefix48 = "11|1|0000"
        Case &H000004F1: DsXPrefix48 = "2|1|0000"
        Case &H000004F7: DsXPrefix48 = "3|4|FFFF"
        Case &H00000509: DsXPrefix48 = "0|1|FFFF"
        Case &H00000510: DsXPrefix48 = "3|4|0000"
        Case &H00000513: DsXPrefix48 = "0|1|0000"
        Case &H00000528: DsXPrefix48 = "1|1|FFFF"
        Case &H0000052F: DsXPrefix48 = "1|1|FFFF"
        Case &H00000535: DsXPrefix48 = "0|1|FFFF"
        Case &H00000556: DsXPrefix48 = "13|1|0000"
        Case &H00000560: DsXPrefix48 = "2|4|0000"
        Case &H0000057A: DsXPrefix48 = "2|4|0000"
        Case &H00000581: DsXPrefix48 = "1|4|0000"
    End Select
End Function

' Static edge lookup, not a runtime execution trace.
Public Function DsXAlvoFluxo(ByVal CallVA As Long) As Long
    Select Case CallVA
        Case &H004B4CCA: DsXAlvoFluxo = &H004BF5E0
        Case &H004B4FE0: DsXAlvoFluxo = &H00481A90
        Case &H004B550E: DsXAlvoFluxo = &H004BCDF0
        Case &H004B6988: DsXAlvoFluxo = &H004B7C50
        Case &H004B69DA: DsXAlvoFluxo = &H004B7730
        Case &H004B6CE8: DsXAlvoFluxo = &H004D89D0
        Case &H004B7D99: DsXAlvoFluxo = &H004B4AA0
        Case &H004BC3FA: DsXAlvoFluxo = &H004BF5E0
        Case &H004D1F3F: DsXAlvoFluxo = &H004A3EE0
        Case &H004D2CA4: DsXAlvoFluxo = &H00487650
        Case &H004D2CC4: DsXAlvoFluxo = &H004B2140
        Case &H004D33FA: DsXAlvoFluxo = &H004A1DE0
        Case &H004D3444: DsXAlvoFluxo = &H004A1DE0
        Case &H004D345F: DsXAlvoFluxo = &H004D64C0
        Case &H004D348C: DsXAlvoFluxo = &H004BA3C0
        Case &H004D35CE: DsXAlvoFluxo = &H004D89D0
    End Select
End Function

' Connection member is not a DSX command.
Public Function DsXConexaoPorCall(ByVal VA As Long) As Long
    Select Case VA
        Case &H0047AD56, &H0047AF38, &H0047B119, &H0047B2FB, &H0047B4DD, &H0047B512: DsXConexaoPorCall = &H3E9
    End Select
End Function
