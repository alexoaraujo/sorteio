# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 9a235a25a8ac26e05c52816a1a90c73e8af74da8.
Conteúdo desta revisão e marcador publicados no mesmo commit atômico.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 61 módulos BAS, 8 classes, 30 suítes, 1391 sites, 1445 avaliações previstas, 0 executadas em VB6.
- ControlInfo anterior: 122 registros, 119 accessors. 306 candidatos, 305 padrão arg_8, 152 pares tardios. Revisão V2: 94 nomes candidatos (35 anteriores + 59), 58 pendentes (54 ID 8001000D e quatro 80011000).
- TDB inputs: 131 TypeInfos, 999 registros MSFT, 331 funções principais. ITDBDate/Time/Number DISPID 0 Value, Number 44h Text, Date 44h MinDate, Time 44h SelLength. ISSCommand Caption herdado de ISSButtonBase; três membros de ctrlCartela15/ctrlPainel corroborados diretamente.
- 0049E0A0 Habilitar: 22 atribuições ordenadas, quatro VT_BOOL NOT(arg_C), 18 VT_BYREF|VT_BOOL. 004BBFC0: cboProgramacao, ID 8001000D, VT_BOOL True. Enabled e SetFocus (80011000) hipóteses fortes, sem ID exato confirmado; tentativa de obter Sorteio/msvbvm60.dll retornou 404. Não confundir com HRESULT.
- IIDs 0104BAD2... e 00422B7C resolvidos como DefaultIIDs de frmSorteioRandomico e frmVBGuard por GuiTable/ObjectTable; cinco chamadas Form correlacionadas. _Timer.Enabled.put +5C identificado na revisão anterior; 21 valores imediatos recuperados (12 False, 9 True); 20 projeções estáticas em nove procedimentos, predicados locais recuperados; sem prova de satisfatibilidade/efeitos de chamadas. 00422B7C = D49C70ED-68CA-4721-9266-53697EED70A8, duplicado 00423FA5.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md), [TypeInfos](03_CONTRATOS/TDB_INPUT_TYPEINFOS.csv), [membros](03_CONTRATOS/TDB_INPUT_MEMBROS.csv), [pares V2](03_CONTRATOS/COM_LATEID_CORRELACAO_V2.csv), [Habilitar](03_CONTRATOS/HABILITAR_0049E0A0.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TDB_INPUTS_EXTENDER.json).
- Originais preservados. Nenhuma execução VB6/PE, COM, SQL, certificação; testes declarativos.

- Revisão de timers: [relatório](02_CODIGO/SORTEIO/REVISAO_TIMER_VALORES.md), [CSV](03_CONTRATOS/TIMER_ENABLED_VALORES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_VALORES.json). Nove procedimentos, 15 calls anteriores + seis novos. 004D0A2D excluído.

- [Revisão de fluxo](02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md), [20 sequências](03_CONTRATOS/TIMER_FLUXOS.csv), [IIDs](03_CONTRATOS/IID_PENDENTES_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_FLUXOS.json).

- [Predicados/ADO/IIDs](02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md), [GUI](03_CONTRATOS/GUI_DEFAULT_IIDS.csv), [sete argumentos](03_CONTRATOS/SP_SORTEIO_CALL_004D13CF.csv), [slots](03_CONTRATOS/FORM_IID_SLOTS_RESOLVIDOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_PREDICADOS_ADO_IIDS.json). Qt e ID_Rodada resolvidos, var_2C=FimRodada. <1/<2 candidatos; ABI e Null/erro não certificados. Header RuntimeBuild=8988; Enabled/SetFocus públicos 8001300D/80014000, alias interno ainda não comprovado (58).

- [MethodLinks/runtime](02_CODIGO/SORTEIO/REVISAO_METHODLINKS_RUNTIME.md), [81 links](03_CONTRATOS/FORM_METHODLINKS.csv), [seis calls](03_CONTRATOS/FORM_SLOT_CALLS_PRIORITARIOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_METHODLINKS_RUNTIME.json), [fixture independente](06_EQUIVALENCIA/PROBE_RUNTIME/ProbeRuntime.vbp). +75C=IniciaRodada; +768=ProcessaPreReserva; +7B0=FinalizarRodada. 49 destinos principais, 75 nas três tabelas. Imports por nome verificados, ABI/aliases pendentes. IniciaRodada escreve arg_10; caminho 004BABD8 não zera saída. Não linearizar chamadas aninhadas.


- [Agenda e MethodLinks](02_CODIGO/SORTEIO/REVISAO_AGENDA_METHODLINKS.md), [122 links](03_CONTRATOS/FORM_METHODLINKS_V2.csv), [16 chamadas](03_CONTRATOS/FORM_AGENDA_CALLS.csv), [cobertura dos 18 arquivos](00_INVENTARIO/COBERTURA_ARQUIVOS.csv). 104 JMP, 18 acessos de campo; 113/142 parciais ou adaptadores; zero certificados.


- [Propriedades/agenda](02_CODIGO/SORTEIO/REVISAO_PROPRIEDADES_AGENDA.md), [18 acessores](03_CONTRATOS/FORM_PUBLIC_PROPERTIES.csv), [122 links V3](03_CONTRATOS/FORM_METHODLINKS_V3.csv), [validação](06_EQUIVALENCIA/VALIDACAO_PROPRIEDADES_AGENDA.json). 9 propriedades, 5 bases ancoradas, +730 cmdPause_Click e +770 CalcValores; 19 Caption vazios e 10 de venda. 004D64C0 separa UPDATE Rodada_Config e legenda/binder 004A3230; comparação semântica pendente. Cobertura atualizada sem elevar status.


- [Venda/UI/DSX](02_CODIGO/SORTEIO/REVISAO_VENDA_VISUAL_DSX.md), [ControlInfo DE](03_CONTRATOS/DE_CONTROLINFO.csv), [18 pares DSX](03_CONTRATOS/DSX_RECORDSET_COMMANDS.csv), [MethodLinks V4](03_CONTRATOS/FORM_METHODLINKS_V4.csv), [Refresh](03_CONTRATOS/LABEL_REFRESH_CALLS.csv), [LimpaTela](03_CONTRATOS/LIMPA_TELA_EXTRA.csv), [validação](06_EQUIVALENCIA/VALIDACAO_VENDA_VISUAL_DSX.json). 7 bases corroboradas; 3 candidatas. Índices lblBolasRecentes 1..4; _Label.Refresh +1C8; VerValoresVenda usa 052F/0534 e 0434/04FF; gate NOT BOF OR NOT EOF. 18/34 comandos correlacionados; parâmetros complexos não certificados. Fragmentos de declaração não são formulários compiláveis.


- [Catálogo DSX completo](02_CODIGO/DATAENVIRONMENT/REVISAO_DSX_COMPLETO.md), [34 comandos](03_CONTRATOS/DSX_COMANDOS_COMPLETO.csv), [79 parâmetros](03_CONTRATOS/DSX_PARAMETROS_COMPLETO.csv), [15 calls](03_CONTRATOS/DSX_CALLS_CORROBORADOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DSX_COMPLETO.json). 19 recordsets, 15 sem recordset declarado; 34/34 nomes/IDs e 79 registros, não equivalência. 9 comandos com calls diretos corroborados; tamanhos e flags brutos, não garantia do provider. 3 bases MethodLink candidatas preservadas.

- [Prefixos DSX](02_CODIGO/DATAENVIRONMENT/REVISAO_DSX_PREFIXOS.md), [34 blocos](03_CONTRATOS/DSX_PREFIXOS_COMANDO.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DSX_PREFIXOS.json). 34/34 contagens +22h, 19/19 indicadores de recordset +20h/+2Ch, 79/79 descritores conferidos byte a byte. WORD +04 correlacionado com tipo ADO, sem semântica certificada. 35 novas verificações declarativas; cobertura funcional inalterada. 15 sites/9 comandos mantidos.

- [Grafo DE](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CALL_GRAPH.md), [xref](03_CONTRATOS/DE_GLOBAL_XREF.csv), [arestas](03_CONTRATOS/DE_CALL_GRAPH.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CALL_GRAPH.json). 64 ocorrências, seis procedimentos, 302 arestas, caminhos indiretos Form_Load e FinalizarRodada corroborados estruturalmente; não prova de execução. 057A e 004A4860 têm contratos diferentes. 17 novas asserções, 6 evidências do manifesto atualizadas, cobertura inalterada. 15 sites/9 comandos, 25 pendentes.

- [Aliases DE](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_ALIASES.md), [32 calls V2](03_CONTRATOS/DSX_CALLS_CORROBORADOS_V2.csv), [17 aliases](03_CONTRATOS/DE_ALIAS_CALLS.csv), [cobertura DSX](03_CONTRATOS/DSX_CALL_COVERAGE.csv), [conBingo](03_CONTRATOS/DE_CONNECTION_CALLS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_ALIASES.json). 11/34 comandos com site, 23 pendentes; 6 getters conBingo separados. 24 novas asserções declarativas. Cobertura de procedimentos preservada.

- [AchaJogoRodadaAtual](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_ARGUMENTOS.md), [argumentos](03_CONTRATOS/ACHA_JOGO_ARGUMENTOS.csv), [47 instruções](03_CONTRATOS/ACHA_JOGO_BYTES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_ARGUMENTOS.json). Quatro argumentos em três chamadas: 04D6/04F1 ID VT_BYREF|VT_I4, 04F1/04DC código VT_I4; retorno VT_BOOL copiado por ponteiro. 13 novas asserções, sem elevar cobertura. 32 sites/11 comandos DSX, 23 pendentes.

- [Fluxo AchaJogo](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_FLUXO.md), [89 desvios](03_CONTRATOS/ACHA_JOGO_BRANCHES.csv), [bytes PE](03_CONTRATOS/ACHA_JOGO_FLUXO_PE.csv), [8 strings](03_CONTRATOS/ACHA_JOGO_STRINGS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_FLUXO.json). 255 -> False; Sem Jogo -> True; RET 0Ch; binder 004A9530 e despacho VBGuard 3/4/5 corroborados. 16 novas asserções. Sem elevar cobertura, 23 comandos DSX pendentes.

- [CFG AchaJogo](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_CFG.md), [blocos](03_CONTRATOS/ACHA_JOGO_CFG_BLOCKS.csv), [arestas](03_CONTRATOS/ACHA_JOGO_CFG_EDGES.csv), [estados](03_CONTRATOS/ACHA_JOGO_STATES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_CFG.json). 1702 instruções/6807 bytes, 135 blocos/176 arestas diretas, 83 destinos de estado e 32 stores coerentes. Ret contextual separado. 20 asserções novas; 23 comandos DSX pendentes, cobertura inalterada.

- [State/Close e auxiliar](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_STATE_RESUME.md), [slots](03_CONTRATOS/ACHA_JOGO_RECORDSET_STATE_CLOSE.csv), [83 WORDs](03_CONTRATOS/ACHA_JOGO_STATE_AUX.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_STATE_RESUME.json). 4 sites Recordset15 +DC/+80 corroborados, teste DWORD<>0; tabela auxiliar 83 WORDs, interpretação linha candidata. 26 novos sites declarativos, mock State/Close. Sem elevar cobertura.

- [Resume/Erl](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_RESUME_ERL.md), [matriz](03_CONTRATOS/ACHA_JOGO_RESUME_ERL.csv), [runtime bytes](03_CONTRATOS/ACHA_JOGO_RESUME_DLL_BYTES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_RESUME_ERL.json). Frame +18 estado salvo, +1C corrente; -2 atual/-1 seguinte; Erl índice corrigido +2+2*s (estados 1/2 zero, 3..83 104..151). 32 asserções declarativas. Sem elevar cobertura.

- [Efeitos visuais](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_VISUAL.md), [setters](03_CONTRATOS/ACHA_JOGO_VISUAL_SETTERS.csv), [imports](03_CONTRATOS/ACHA_JOGO_VISUAL_IMPORTS.csv), [bytes](03_CONTRATOS/ACHA_JOGO_VISUAL_PE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_VISUAL.json). 4 setters de Caption, duas origens Descricao, 4 caminhos normais projetados em VB6, 18 asserções. Sem elevar cobertura.

- [Integração AchaJogo](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_INTEGRADO.md), [ordem](03_CONTRATOS/ACHA_JOGO_INTEGRADO_ORDEM.csv), [fixtures](03_CONTRATOS/ACHA_JOGO_INTEGRADO_FIXTURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_INTEGRADO.json). Adaptador mock dos quatro caminhos normais, cinco leituras Cd_Jogada, 30 novas asserções; basEquivMain corrigido (total 1306, suíte DSX 362). Sem elevar cobertura.

- [Coerção AchaJogo](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_COERCAO.md), [DLL](03_CONTRATOS/ACHA_JOGO_COERCAO_DLL.csv), [PE](03_CONTRATOS/ACHA_JOGO_COERCAO_PE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_COERCAO.json). Left Variant preserva caminho VT_NULL, conversão final separada; DISPID 0 Field.Value corroborado. 12 asserções novas, executor e manifesto sincronizados. ProbeRuntime expandido, não executado. Cobertura inalterada.

- [Reaquisição AchaJogo](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_REAQUISICAO.md), [15 getters](03_CONTRATOS/ACHA_JOGO_REAQUISICAO.csv), [SQL](03_CONTRATOS/ACHA_JOGO_SQL_EFEITOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_REAQUISICAO.json). 04F1 usa global fresco, binder cache +68 independente; 04F1 altera filtro Fl_Jogou de 04D6. Identidade/refresh real não demonstrados. Roteiro de fixtures por getter, 28 asserções. Cobertura inalterada.

- [Invoke ABI](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_INVOKE.md), [bytes](03_CONTRATOS/ACHA_JOGO_INVOKE_DLL.csv), [ABI](03_CONTRATOS/ACHA_JOGO_INVOKE_ABI.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_INVOKE.json). Invoke +18/RET24, DISPPARAMS zeros, DISPID0/flags3/IID_NULL, LCID contextual, HRESULT e cópia 16 bytes. Probe default member/identidade sintética preparado; 12 asserções de metadados. Sem elevar cobertura.

- [Limpeza Variant/COM](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_FREEVAR.md), [tabela](03_CONTRATOS/ACHA_JOGO_FREEVAR_TIPOS.csv), [DLL](03_CONTRATOS/ACHA_JOGO_FREEVAR_DLL.csv), [call sites](03_CONTRATOS/ACHA_JOGO_FREEVAR_CALLS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_FREEVAR.json). FreeVar ordinal 131, tabela de 18 tipos, BYREF, BSTR, Release, SAFEARRAY, VariantClear; ObjSet/Addref modo 1/0. 62 sites PE, 27 asserções; probe lifetime sintético. Cobertura preservada.

- [EXCEPINFO/Invoke/ADO](02_CODIGO/SORTEIO/REVISAO_ACHA_JOGO_EXCEPINFO_ADO.md), [DLL](03_CONTRATOS/ACHA_JOGO_EXCEPINFO_DLL.csv), [layout](03_CONTRATOS/ACHA_JOGO_EXCEPINFO_LAYOUT.csv), [IIDs](03_CONTRATOS/ACHA_JOGO_ADO_REFERENCIA_PE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ACHA_JOGO_EXCEPINFO_ADO.json). Limpeza 3 BSTR/32 bytes, transferência TLS+78, deferred callback e erro Invoke; LIBID ADODB 2.5 candidato forte e oito IIDs originais confirmados. TypeLib binária ausente, 18 asserções declarativas. Cobertura inalterada.

- [ADO 2.5 original, callback e pVarResult](02_CODIGO/SORTEIO/REVISAO_ADO25_CALLBACK_PVARRESULT.md), [TypeLib](03_CONTRATOS/ADO_25_ORIGINAL.json), [métodos](03_CONTRATOS/ADO_25_METODOS.csv), [slots](03_CONTRATOS/ADO_25_SLOT_COMPARACAO.csv), [callback](03_CONTRATOS/ACHA_JOGO_DEFERRED_CALLBACK_HEX.txt), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_CALLBACK_PVARRESULT.json). MDAC original extraído estaticamente; MSADO15.DLL 2.50.4403.9/TypeLib 2.5, 95 TypeInfos, 145 métodos, 24 slots/316 sites corroborados, 405 checksums CAB e checksum PE aprovados. Callback 1156 bytes/404 instruções; aresta negativa pVarResult sem FreeVar explícito. ProbeInvokePartial separado, 37 asserções declarativas. Cobertura preservada.

- [Verificação ADO original × online](02_CODIGO/SORTEIO/REVISAO_ADO25_ONLINE_CONCORDANCIA.md), [145 métodos](03_CONTRATOS/ADO_25_ONLINE_COMPARACAO.csv), [217 slots online](03_CONTRATOS/ADO_ONLINE_VTABLE.csv), [validação independente](06_EQUIVALENCIA/VALIDACAO_ADO25_ONLINE_CONCORDANCIA.json). 145/145 slots/nome/INVOKEKIND; 38 DISPIDs diferentes: preservar os da TypeLib original. 1156 bytes callback reconferidos, IID ITypeInfo2 localizado, aresta pVarResult negativa confirmada. Contagens preservadas; sem duplicar testes.

- [Assinaturas e herança ADO](02_CODIGO/SORTEIO/REVISAO_ADO25_ASSINATURAS.md), [parâmetros](03_CONTRATOS/ADO_25_PARAMETROS.csv), [assinaturas](03_CONTRATOS/ADO_25_ASSINATURAS.csv), [vtable original](03_CONTRATOS/ADO_25_VTABLE_EXPANDIDA.csv), [DSX rescan](03_CONTRATOS/DSX_RESCAN_DISPID_CANDIDATOS.csv). 173 parâmetros, 92 descritores, 145 assinaturas e 217 slots com herdados; 23 DSX pendentes, nenhum novo site corroborado. 5 asserções; cobertura inalterada.

- [DSX indiretas por nome e rotas independentes](02_CODIGO/DATAENVIRONMENT/REVISAO_DSX_INDIRETAS.md), [23 pendentes](03_CONTRATOS/DSX_INDIRETAS_NOMES.csv), [calls](03_CONTRATOS/DSX_INDIRETAS_HELPERS.csv), [raw](03_CONTRATOS/DSX_INDIRETAS_RAW.csv), [binders](03_CONTRATOS/DSX_INDIRETAS_BINDERS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DSX_INDIRETAS.json). 36 sites por nome validados no PE, 5 arestas rel32 independentes, 4 contratos distintos, nenhum novo site do designer. 7 checks estáticos, 1445 avaliações VB6 previstas preservadas.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Confirmar base candidata envJogoBingo +6F8/+6FC e recuperar receptores por alias/offset dos 11 recordsets pendentes; analisar os helpers por nome e assinaturas brutas ainda não mapeadas; decodificar defaults brutos ADO e ampliar interfaces além das oito prioritárias. Compilar ProbeRuntime/ProbeInvokePartial x86 em VM isolada; resolver helpers de mensagens de 660CDEEB e significado de 255 por evidência independente. Três bases MethodLink (frmFundo, frmImgBola, envJogoBingo), predicados 004B4CCA/004D348C, ABI/58 aliases. Consolidar fontes/recursos e compilar bancada isolada (1445 avaliações previstas). Sincronizar código, documentação, manifesto, cobertura, testes e marcador.
