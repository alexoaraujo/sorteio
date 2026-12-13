# Revisão — produtores de predicados, copybacks e DefaultIIDs

Base cee2ec09e09fe2e44af99effee9f04256bf8e820. PE Sorteio/Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; frmSorteioRandomico.frm blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840. Leitura estática via conector, sem execução. Preserva [fluxos](REVISAO_TIMER_FLUXOS.md) e [valores](REVISAO_TIMER_VALORES.md).

## GUIObjectInfo / DefaultIID

OEP 0040CC20 push 0040CEAC (VB5!), RuntimeBuild=8988 (231Ch), RuntimeDLLVersion=10. Esses campos não identificam por si a DLL instalada. VBHeader+4Ch -> GuiTable 0040D8AC, FormCount=10, stride 50h; ProjectInfo -> ObjectTable -> 00417D74, 18 descritores stride 30h. Cada GuiTable+24h fornece índice de objeto, +48h fornece GUIObjectInfo (signature 0031CCFF); GUID em +5 coincide em 10/10 com GuiTable+4, DefaultIID em +15h e eventos em +25h. Nome vem do descritor +18h e ObjectInfo de +0. Os counts de controles serializados não são equivalentes aos counts de ControlInfo. Layout: https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html (GuiTable, GUIObjectInfo, tObject).

004196DC coincide com DefaultIID 0042C0A1 de frmSorteioRandomico (objeto 15, GuiTable 0040DB2C, GUIObjectInfo 0042C08C). 00422B7C coincide com DefaultIID 00423FA5 de frmVBGuard (objeto 17, GuiTable 0040DB7C, GUIObjectInfo 00423F90). Identidade dos dois receptores resolvida por metadados; não se trata de IID público universal. [Catálogo dos dez](../../03_CONTRATOS/GUI_DEFAULT_IIDS.csv). IID_PENDENTES_XREF.csv é snapshot histórico da revisão anterior.

Slots: referência _Form, https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a : índices 20/21 Caption get/put; 167 Missing167, 168 Refresh, 169 Move, 170 SetFocus, 171 ZOrder, 172 Show, 173 Hide, 174 PrintForm. Correlacionados com assinatura local: 004B5002 +50 ponteiro BSTR de saída; 004B5412 +54 BSTR de entrada; 004ADA39 e 004D9435 +2B0 dois Variants de entrada; 004DA9A3 +2B8 sem argumentos explícitos em cmdImprimir_Click. Cinco call sites; nomes corroborados por layout e callsite, não ativação COM. Não extrapolar para outros slots. [Mapa](../../03_CONTRATOS/FORM_IID_SLOTS_RESOLVIDOS.csv).

## Comparações 004B8F89 e 004B91C6

004B8F64 rtcDateDiff("s", data copiada de 004DC284/288 para var_38, Me+44, firstday=1, firstweek=1) gera var_60. 004B8F6A/74 monta constante 1 com tag interna 8002h. 004B8F81 empilha &var_60, 004B8F88 empilha &var_D0; call 004B8F89, AX -> var_100. Segunda: 004B91A7/B1 constante 2, tag 8002h; 004B91BE empilha &var_60, 004B91C5 &var_C0; call 004B91C6, AX -> var_118. Em ambos: na entrada do helper a constante está em ESP+4 e o valor dinâmico em ESP+8, sem limpeza explícita pelo caller. Não tratar 8002h como VARTYPE COM público sem documentação.

Hipótese forte de operandos semânticos: primeiro PUSH dinâmico, segundo PUSH constante, portanto DateDiff(...) < 1 e Qt < 2. Evidência secundária https://hvoidcode.wordpress.com/2016/02/06/vb-function-description-for-reversing/ descreve essa ordem; https://ahageek.com/writer/migration/VBReversing/index.html contém descrições conflitantes, logo não é prova independente. Evidência interna: resultado zero da primeira comparação leva ao texto de contagem para início 004B99DE, e resultado não zero da segunda leva ao aviso de sorteio não realizado 004B92DE; caso contrário ativa tmrSorteio em 004B97F0. Sem implementação MSVBVM60 correspondente ou execução de fixture, ABI semântica permanece candidata. Helper numérico isolado explicitamente Candidato; não substituir contratos brutos já recuperados. Casos sintéticos -1/0/1 segundos e Qt 0/1/2.

## Produtor Qt

004A8C20 rsQtJogadorRodada contém SQL Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null (004A8E0D/12), retorna Recordset. 004B9040 chama binder, 004B9069 Recordset15.get_Fields +54 IID 0000050E (00419CCC), 004B9109 Fields15.get_Item +28 IID 00000506 (00419D9C) com BSTR Qt em 004B90B3, 004B9166 Field20.get_Value +34 IID 0000054C (00419CDC), escreve var_60 por referência. GUIDs relidos no PE, nomes corroborados por catálogo anterior COM_VTABLE_SLOT_MAP.csv e layout ADO. A consulta não tem filtro ID_Rodada. Leitor usa Recordset mock e mantém Variant, inclusive Null e erro de leitura; não inventar conversão nem executar SQL.

## sp_SORTEIO e FimRodada

004D13CF: sete ponteiros empilhados da direita para esquerda (004D13AD..CE). Cruzamento com arg_14/18/1C/20 e conversões de copyback 004A0ABD, 004A0C39, 004A0DB9, 004A0F3A. var_2C = FimRodada Boolean, output 7, conversão __vbaBoolVar em 004A0F31; grava Word no arg_20. Não é retorno EAX da função. 004D1745/4B testa var_2C, se zero reativa Timer 004D1789; senão +7B0 004D17E5. [Matriz de sete argumentos](../../03_CONTRATOS/SP_SORTEIO_CALL_004D13CF.csv). Não inferir persistência ou regra SQL do servidor. Testes com quatro copybacks e FimRodada sintético.

## var_148 de IniciaRodada

004BAC0E chama 004AC310 rsInfoRodadaAtual, SELECT TOP 1 ... ORDER BY ID_Rodada DESC. 004BAC28..38 calcula NOT Word arg_C, guarda Variant BOOL. 004BAC42..4E lê Me+70 em tag interna 8003h; 004BAC6B/004BAD0B/004BAD68 = Fields / Item("ID_Rodada") / Value, produz var_68. 004BADBF __vbaVarCmpEq, 004BADCD __vbaVarAnd, 004BADD4 __vbaBoolVarNull, AX -> var_148. Expressão para Boolean canônico: (Not arg_C) And (rsInfoRodadaAtual.Fields("ID_Rodada").Value = Me.ID_Rodada). Nome de negócio do arg_C não imposto. Igualdade não depende da direção dos operandos; preservar Variant And e coerção de condição, não substituir por avaliação de curto-circuito. Null tratado como falso no modelo VB6 de condição, sem prova independente da ABI para casos excepcionais. var_148 não zero alcança 004BAE5E; zero desvia a 004BB214.

## Aliases

TypeLib pública _VBControlExtender (mesmo gist) declara Enabled ID 8001300D, SetFocus ID 80014000; distintos dos IDs internos 8001000D e 80011000. Ambas as diferenças aritméticas são 3000h, mas isso não prova transformação interna geral ou identidade de Invoke. Não usar a diferença como regra de tradução; 54+4 ocorrências seguem pendentes. Runtime correspondente ainda indisponível; versão de cabeçalho registrada para próxima busca. Pesquisa pública de GUIDs não resolveu identidade, resolvida internamente pelo GuiTable.

## Integração

[Contrato](basPredicadosAdoRecuperados.bas), [testes](../../06_EQUIVALENCIA/basEquivPredicadosAdo.bas). 43 verificações previstas; inclui 10 DefaultIIDs, 5 slots, 7 argumentos, mocks de campo, limites numéricos candidatos, predicado e copyback. Sem compilação ou execução VB6, PE, COM ou SQL. Mantidos status e fontes de negócio das 142 entradas. Evidências anteriores das dez entradas alteradas:

```csv
"SORTEIO","004B4F50","Form_Load","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md","02_CODIGO/SORTEIO/basContratosFormLoadRecuperado.bas"
"SORTEIO","004B8C80","tmrIniSorteio_Timer","parcial","02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004BA3C0","IniciaRodada","parcial","02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004D0750","SortearBola","parcial","02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md","02_CODIGO/SORTEIO/basSequenciaSorteioRecuperada.bas"
"ADO","0049EF10","sp_SORTEIO","parcial","02_CODIGO/ADO/BINDERS_CORPOS_E_ERROS.md","02_CODIGO/ADO/basAdoCopybacksRecuperados.bas"
"ADO","004A8C20","rsQtJogadorRodada","adaptador_caminho_normal","02_CODIGO/ADO/BINDERS_CORPOS_E_ERROS.md","02_CODIGO/ADO/basBindersConsultaRecuperados.bas"
"ADO","004AC310","rsInfoRodadaAtual","adaptador_caminho_normal","02_CODIGO/ADO/BINDERS_CORPOS_E_ERROS.md","02_CODIGO/ADO/basBindersConsultaRecuperados.bas"
"INICIALIZACAO","004ACC40","Main","parcial","02_CODIGO/INICIALIZACAO/MAIN_RECONSTRUCAO.md","02_CODIGO/INICIALIZACAO/basInicializacaoRecuperada.bas"
"modVBGuard.bas","004D89D0","Proc_16_0_4D89D0","parcial","02_CODIGO/ADO/VBGUARD_RECONSTRUCAO.md","02_CODIGO/ADO/basVBGuardRecuperado.bas"
"frmVBGuard.frm","004DA960","cmdImprimir_Click","contrato_slot","02_CODIGO/FORMULARIOS_AUX/REVISAO_OBJECTINFO_COM.md","02_CODIGO/FORMULARIOS_AUX/basFrmVBGuardRecuperado.bas"
```
