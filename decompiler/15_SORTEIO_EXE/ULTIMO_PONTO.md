# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 9a235a25a8ac26e05c52816a1a90c73e8af74da8.
Conteúdo desta revisão e marcador publicados no mesmo commit atômico.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 61 módulos BAS, 8 classes, 31 suítes, 1416 sites, 1470 avaliações previstas, 0 executadas em VB6.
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

- [MethodLinks DE e inicialização](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_METHODLINKS_INIT.md), [links](03_CONTRATOS/DE_METHODLINKS_VERIFICADOS.csv), [IIDs](03_CONTRATOS/DE_INIT_IIDS.csv), [14 calls](03_CONTRATOS/DE_INIT_COM_CALLS.csv), [11 descritores](03_CONTRATOS/DE_RECORDSETS_PENDENTES.csv), [9 writes](03_CONTRATOS/DE_GLOBAL_VARIANT_WRITES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_METHODLINKS_INIT.json). 2 destinos confirmados; +6F8/+6FC candidatos; 14 slots, 5 IIDs, 11 backrefs e 9 VarMove; 12 checks estáticos, 23 DSX pendentes, cobertura preservada.

- [MSDERUN e runtime](02_CODIGO/DATAENVIRONMENT/REVISAO_MSDERUN_RUNTIME.md), [TypeLib](03_CONTRATOS/MSDERUN_TYPELIB_ORIGINAL.json), [descritores](03_CONTRATOS/DE_DESCRIPTOR_RUNTIME.csv), [thunks](03_CONTRATOS/DE_EVENT_THUNKS.csv), [helpers](03_CONTRATOS/DE_LATE_HELPERS_RUNTIME.csv), [ErrObject](03_CONTRATOS/VBA_ERROBJECT_ORIGINAL.json), [erros](03_CONTRATOS/DE_INIT_ERROR_SLOTS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_MSDERUN_RUNTIME.json). 7 TypeInfos/15 funções MSDERUN, 19 recordsets com 7 thunks comuns, 13 membros ErrObject/2 slots resolvidos, 12 checks estáticos. Cobertura e 1445 avaliações VB6 preservadas.

- [Dispatchers LateId/LateMem](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_DISPATCHERS.md), [janelas](03_CONTRATOS/DE_DISPATCHER_WINDOWS.csv), [bytes](03_CONTRATOS/DE_DISPATCHER_RAW.txt), [arestas](03_CONTRATOS/DE_DISPATCHER_EDGES.csv), [assinaturas](03_CONTRATOS/DE_DISPATCHER_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_DISPATCHERS.json). 25 CALL rel32, 27 assinaturas, GetIDsOfNames +14/Invoke +18, flags 1/3/4, filtro TLS e tabela de eventos. 23 DSX pendentes; cobertura preservada.

- [Named args, fallback e eventos](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_NAMED_EVENT.md), [bytes](03_CONTRATOS/DE_NAMED_EVENT_RAW.txt), [arestas](03_CONTRATOS/DE_NAMED_EVENT_EDGES.csv), [assinaturas](03_CONTRATOS/DE_NAMED_EVENT_SIGNATURES.csv), [IRecordInfo](03_CONTRATOS/DE_IRECORDINFO_SLOTS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_NAMED_EVENT.json). 2777 bytes em cinco janelas; 107 checks aprovados, named args RET32, fallback condicionado, TLS/EXCEPINFO, 4 sites IRecordInfo, evento RET40. Sem elevar cobertura.

- [ADO 2.5 expandida](02_CODIGO/DATAENVIRONMENT/REVISAO_ADO25_EXPANDIDA.md), [307 métodos](03_CONTRATOS/ADO_25_METODOS_EXPANDIDOS.csv), [parâmetros](03_CONTRATOS/ADO_25_PARAMETROS_EXPANDIDOS.csv), [49 defaults](03_CONTRATOS/ADO_25_DEFAULTS.csv), [8 contratos](03_CONTRATOS/ADO_25_PROPERTY_CONTRATOS.json), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_EXPANDIDA.json). 95 TypeInfos, +162 registros, 145 reconferidos, 8 sites DE promovidos a TypeLib original, 15 checks, SHA-256 revalidado. Nenhum novo DSX/certificação.

- [Correlação ADO expandida](02_CODIGO/DATAENVIRONMENT/REVISAO_ADO25_CORRELACAO_PE.md), [vtable integral](03_CONTRATOS/ADO_25_VTABLE_INTEGRAL.csv), [sites](03_CONTRATOS/ADO_25_CALLS_PE_V2.csv), [rejeições](03_CONTRATOS/ADO_25_CALLS_PE_REJEITADOS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_CORRELACAO_PE.json). 34 interfaces, 817 slots, 1102 sites, 19 sites de registros adicionais; cobertura DSX preservada.

- [Argumentos físicos ADO](03_CONTRATOS/ADO_25_ARGUMENTOS_FISICOS.csv), [bytes](03_CONTRATOS/ADO_25_ARGUMENTOS_FISICOS_RAW.txt), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_ARGUMENTOS_FISICOS.json). 3 Clone LockType=-1; 2 Append FieldValue omitido; 1 Append com tamanho 0 e atributo -1; 14 checks de bytes. Sem novos DSX.

- [Receptores ADO](02_CODIGO/DATAENVIRONMENT/REVISAO_ADO25_RECEPTORES.md), [sufixos](03_CONTRATOS/ADO_25_RECEPTORES_LOCAIS.csv), [janelas 0049BB10](03_CONTRATOS/ADO_25_APPEND_SCHEMA_RAW.txt), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_RECEPTORES.json). 711/1102 sufixos this/vtable compatíveis; 391 não resolvidos; metadados de Fields.Append e três Clone rastreados. Sem novos DSX.

- [Receptores V2 e Abre_rsGrid](02_CODIGO/DATAENVIRONMENT/REVISAO_ADO25_RECEPTORES_V2.md), [sufixos](03_CONTRATOS/ADO_25_RECEPTORES_V2.csv), [stores](03_CONTRATOS/ADO_25_STORES_CANDIDATOS.csv), [janelas](03_CONTRATOS/ADO_25_ABRE_RSGRID_RAW.txt), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_RECEPTORES_V2.json). 1102/1102 locais (+391); 410 stores candidatos; rsGrid e rsProgramacao identificados; dois Open e loop esquema recuperados. Sem novos DSX.

- [Cópia de linhas e def-use](02_CODIGO/DATAENVIRONMENT/REVISAO_ADO25_RSGRID_LINHAS.md), [stores CFG](03_CONTRATOS/ADO_25_STORES_CFG.csv), [retornos](03_CONTRATOS/ADO_25_RETVAL_STACK.csv), [links](03_CONTRATOS/ADO_25_RETVAL_LINKS.csv), [bytes](03_CONTRATOS/ADO_25_RSGRID_LINHAS_RAW.txt), [branches](03_CONTRATOS/ADO_25_RSGRID_LINHAS_BRANCHES.csv), [imports](03_CONTRATOS/ADO_25_RSGRID_RUNTIME_IMPORTS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_RSGRID_LINHAS.json). 734 instruções, 362 stores no mesmo bloco, 417 out/retval, 242 links candidatos; AddNew/Value/Collect/Update/MoveNext, DateDiff em segundos e DoEvents identificados. Sem novos DSX.

- [Finalização Abre_rsGrid](02_CODIGO/PROGRAMACAO/REVISAO_ABRE_RSGRID_FINAL.md), [bytes](03_CONTRATOS/ADO_25_RSGRID_FINAL_RAW.txt), [branches](03_CONTRATOS/ADO_25_RSGRID_FINAL_BRANCHES.csv), [assinaturas](03_CONTRATOS/ADO_25_RSGRID_FINAL_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_ADO25_RSGRID_FINAL.json). 519 instruções, 26 desvios, 31 assinaturas, BOF/EOF, Caption, DataSource, Close e VBGuard 3/4/5. Sem novos DSX.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Consolidar Abre_rsGrid em projeção completa e bancada sintética (incluindo erro, limites Integer, datas e ownership); ampliar def-use de retornos COM multiargumento/aliases ByRef e ciclo de vida rsGrid/rsProgramacao; validar argumentos restantes de Open/CreateParameter/Execute; seguir 660D7B78/660D826C/660D6BD9/660D6474 (evento), 660D9076 (fallback), 660D8F49/660D8D0B (pós-Invoke) e ownership IRecordInfo; resolver tabela de eventos e receptores; rastrear coleções Commands/Recordsets e def-use dos 11 recordsets pendentes; confirmar base absoluta envJogoBingo +6F8/+6FC e fluxo de seleção Resume do handler; analisar os helpers por nome e assinaturas brutas ainda não mapeadas; correlacionar defaults ADO com argumentos omitidos e completar aliases. Compilar ProbeRuntime/ProbeInvokePartial x86 em VM isolada; resolver helpers de mensagens de 660CDEEB e significado de 255 por evidência independente. Três bases MethodLink (frmFundo, frmImgBola, envJogoBingo), predicados 004B4CCA/004D348C, ABI/58 aliases. Consolidar fontes/recursos e compilar bancada isolada (1445 avaliações previstas). Sincronizar código, documentação, manifesto, cobertura, testes e marcador.

## Consolidação posterior — Abre_rsGrid / ADO / DSX

- [Relatório](02_CODIGO/PROGRAMACAO/REVISAO_RSGRID_CONSOLIDACAO.md), [ADO 113 sites](03_CONTRATOS/ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv), [23 pendentes](03_CONTRATOS/DSX_PENDENTES_PRIORIDADE_V2.csv), [validação](06_EQUIVALENCIA/VALIDACAO_RSGRID_CONSOLIDACAO.json). Projeção sintética e 25 novas asserções; 62 BAS, 8 classes, 31 suítes, 1416 sites, 1470 avaliações previstas, 0 executadas. A contagem anterior 1445 permanece histórico. Sem novos DSX ou certificação.

## PRÓXIMO PONTO DE RETOMADA ATUALIZADO

Rastrear as 11 referências de descritor/ControlInfo até chamadas com receptor envJogoBingo (incluindo base +6F8/+6FC), distinguir 03FE e outros DISPIDs coincidentes de ADO, resolver 12 comandos sem recordset e ampliar argumentos físicos dos 113 sites. Validar variantes de saída e ownership de Abre_rsGrid em VM VB6; executar 1470 avaliações e registrar log; não promover cobertura por teste sintético. Demais lacunas da seção anterior permanecem.

## Revisão de receptores e MethodLinks — scan PE integral

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_DESCRIPTOR_SCAN.md), [11 receptores](03_CONTRATOS/DE_DESCRIPTOR_XREF_FULL.csv), [slots](03_CONTRATOS/DE_METHODLINK_SLOT_SCAN.csv), [12 comandos](03_CONTRATOS/DSX_SEM_RECORDSET_V2.csv), [helpers](03_CONTRATOS/DE_LATEID_RAW_SCAN.csv), [coleções](03_CONTRATOS/DE_COLLECTION_LITERAL_SCAN.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_DESCRIPTOR_SCAN.json). 897024 bytes .text, 273 assinaturas LateId, 32/32 controles positivos, zero novos sites; três slots de outros contextos, dois JMP confirmados. +6F8/+6FC continuam candidatos. 23 DSX pendentes; 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Recuperar construção de vtable de designer em MSVBVM60 e consumidor ObjectInfo+68h; resolver dispatch por identificador carregado por registrador/memória e rastrear aliases das coleções/11 descritores. Ampliar rastreamento de 12 comandos sem recordset por contratos de parâmetros; manter binders independentes separados. Preservar demais prioridades e bancada.

## Revisão runtime MethodLinks/evento DE

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_RUNTIME_METHODLINK_EVENT.md), [assinaturas](03_CONTRATOS/DE_RUNTIME_METHODLINK_EVENT_SIGNATURES.csv), [21 eventos](03_CONTRATOS/DE_CONTROLINFO_EVENT_TABLE.csv), [cadeia](03_CONTRATOS/DE_INITIALIZE_EVENT_CHAIN.json), [validação](06_EQUIVALENCIA/VALIDACAO_DE_RUNTIME_METHODLINK_EVENT.json). Consumidor BASIC_CLASS 660CA189 confirmado, slot 1Ch do evento -6/60030000 -> 0040F870 -> 0040F878 -> 0047ACD0. 19 recordsets e conBingo sem eventos locais declarados. +6F8/+6FC continuam candidatos; 23 DSX pendentes; 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Seguir __vbaNew2 660D9CAF -> 660E3763, distinguir criação de designer e BASIC_CLASS; identificar a vtable específica, resolver aliases e DISPIDs por memória/registrador; completar 23 DSX, mantendo a contagem de bancada e estados até prova. Demais pendências anteriores preservadas.

## Revisão __vbaNew2 e fábrica do designer

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_NEW2_FACTORY.md), [16 sites](03_CONTRATOS/DE_NEW2_CREATION_SITES.csv), [edges](03_CONTRATOS/DE_NEW2_RUNTIME_EDGES.csv), [metadados](03_CONTRATOS/DE_NEW2_INTERFACE_METADATA.json), [validação](06_EQUIVALENCIA/VALIDACAO_DE_NEW2_FACTORY.json). Caminho interno e builder BASIC_CLASS condicionais; +1Ch/+20h derivados para a interface interna, não confirmados para a pública; +6F8/+6FC continuam candidatos. 20/20 checks, 23 DSX pendentes, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Seguir seleção de host em 66068D85, lista 66068E44, associação 660CAC71 e resultado 660D8F49; confirmar interface pública e slots absolutos, rastrear aliases de 16 criações e DISPIDs por registrador/memória. Manter demais prioridades e estados até evidência.

## Revisão host/aliases de envJogoBingo

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_HOST_ALIAS.md), [edges](03_CONTRATOS/DE_HOST_RUNTIME_EDGES.csv), [assinaturas](03_CONTRATOS/DE_HOST_RUNTIME_SIGNATURES.csv), [GUID/host](03_CONTRATOS/DE_HOST_INTERFACE_METADATA.json), [16 aliases](03_CONTRATOS/DE_NEW2_ALIAS_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_HOST_ALIAS.json). 17/17 checks. GUID seleciona caminho de lista dinâmica, duas QI IDispatch e saídas base/+1Ch; 16 aliases correlacionados a chamadas já existentes. Sem promoção DSX ou slots públicos. 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear registro da lista de hosts (+2Ch, +44..50, +78), três cópias GUID, 66068EFE/660099B4/6606E3BC; recuperar vtable pública e ownership, confirmar +6F8/+6FC, expandir def-use para os 23 DSX pendentes. Demais prioridades preservadas.

## Revisão fábrica COM e saída de host DE

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_HOST_FACTORY_OUTPUT.md), [30 assinaturas](03_CONTRATOS/DE_HOST_FACTORY_OUTPUT_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_HOST_FACTORY_OUTPUT.json). Corrigido ramo 20h; identificadas fábricas IClassFactory/IClassFactory2, saída objeto+78h e referência de descritor 0040EE58. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear consumidor da tabela 0040EE54 e produtor da lista de hosts (context+2Ch, entry+44..50/+78); recuperar 66009740, 66009DA7 e 6600CAD7, distinguir vtable interna de interface pública; confirmar ownership e slots +6F8/+6FC, resolver 11 receptores e 12 DSX sem recordset. Manter demais prioridades e bancada até evidência.

## Revisão registro de hosts e IUnknown interno

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_HOST_REGISTRATION_IUNKNOWN.md), [validação e 15 assinaturas](06_EQUIVALENCIA/VALIDACAO_DE_HOST_REGISTRATION_IUNKNOWN.json). 15/15 assinaturas, 4/4 verificações agregadas; produtor 66050C2A e remoção 66050BB2 confirmados; cópia de dois GUIDs em 6606E001; IUnknown interno +78h, QI delegado, AddRef/Release no owner+8. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear caller de 6606DF91 e origem do bloco EBP+4/+14h, correlacionar GUID DE, resolver QI delegado em 6604DF52 e descritor 0040F1B4, ownership/falhas; confirmar vtable pública e +6F8/+6FC, resolver os 11 receptores e 12 comandos restantes. Preservar demais prioridades e bancada.

## Revisão registro indireto, QI delegado e EVENT_SINK

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_REGISTRATION_QI_EVENTSINK.md), [7 tabelas](03_CONTRATOS/DE_REGISTRATION_VTABLES.csv), [14 assinaturas](03_CONTRATOS/DE_REGISTRATION_QI_SIGNATURES.csv), [7 imports](03_CONTRATOS/DE_EVENTSINK_IMPORTS.csv), [12 templates](03_CONTRATOS/DE_EVENTSINK_DESCRIPTOR_TEMPLATES.csv), [23 pendentes](03_CONTRATOS/DSX_PENDENTES_EVENTSINK_V3.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_REGISTRATION_QI_EVENTSINK.json). 9/9 checks. 6606DF91 em slot +30h de sete tabelas; 6604DF52 delega por owner+1Ch, tabela inicial contém candidato a placeholder; 0040F1B4 é metadado de sink confirmado por IAT. +6F8/+6FC candidatos; 23 DSX pendentes; 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Localizar dispatch efetiva slot +30h das sete tabelas (66029A80..66029C00) e origem do bloco GUID em 6606DF91; rastrear stores/patches em owner+1Ch, substituição de 6601AD10 e helper 660EA9C1; seguir consumidor EVENT_SINK_Invoke sem confundir com chamadas a comandos. Confirmar vtable pública +6F8/+6FC; def-use de 11 recordsets e 12 comandos sem recordset; preservar bancada e demais prioridades até prova.

## Revisão dispatch de registro e Invoke de sink

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_REGISTRATION_DISPATCH_INVOKE.md), [assinaturas](03_CONTRATOS/DE_REGISTRATION_DISPATCH_INVOKE_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_REGISTRATION_DISPATCH_INVOKE.json). 15/15 assinaturas; 6601F900 dispatch +30h após fábrica; EBX fornece bloco GUID; loop por comprimento prefixado; EVENT_SINK_Invoke encaminha a 0x660C98FE sob gate TLS; placeholder QI ainda sem substituição provada. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear origem EBX no loop 6601F8C0 e layout de registro por comprimento, associar GUID DE; resolver stores calculados de owner+1Ch e helper 0x660D64B3, recuperar argumentos de comandos e MethodLinks +6F8/+6FC. Manter 11 receptores e 12 comandos sem recordset pendentes até prova; preservar bancada e demais prioridades.

## Revisão origem EBX e registro PE do designer

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_DESCRIPTOR_ORIGIN_PE.md), [registros PE](03_CONTRATOS/DE_PE_HOST_RECORDS.csv), [assinaturas](03_CONTRATOS/DE_DESCRIPTOR_ORIGIN_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_DESCRIPTOR_ORIGIN_PE.json). EBX=[ESI+4Ch], contagem WORD [ESI+44h]; 10 registros de 50h, DE 0040D8FC (GUID host, CLSID DataEnvironment, tipo 6). 11/11 assinaturas, 9/9 checks. 23 DSX pendentes, +6F8/+6FC candidatos; 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear estrutura ESI+44/+4Ch até tabela 0040D8AC; resolver tipo 6 em 6606DAF0, campos +48/+4Ch de 0040D8FC, vtable pública/owner+1Ch e 660D64B3. Confirmar MethodLinks +6F8/+6FC, resolver 11 receptores e 12 comandos sem Recordset. Manter demais prioridades e bancada.

## Revisão cabeçalho VB6, normalização de tipo e recurso DSX

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_HEADER_KIND_DSX.md), [assinaturas](03_CONTRATOS/DE_HEADER_KIND_DSX_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_HEADER_KIND_DSX.json). Cabeçalho VB5! 0040CEAC, +44h=10, +4Ch=0040D8AC. Descritor tipo 6 normalizado para fábrica tipo 7; vtable interna 66029B40, +30h=6606DF91. DSX exportado corresponde ao payload PE 00428487 com inserção de 16 zeros; 15324/15324 bytes no trecho restante. 11/11 assinaturas, 13/13 checks. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Seguir entrada VB5!/ThunRTMain até 66007C00 e ESI; recuperar helper classe 7 e campos +40/+4Ch do registro; resolver owner+1Ch e QI delegado, vtable pública +6F8/+6FC, argumentos dos 11 recordsets e 12 comandos sem recordset. Manter demais prioridades e bancada até prova.

## Revisão cadeia ThunRTMain e construção classe 7

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_STARTUP_KIND7.md), [edges](03_CONTRATOS/DE_STARTUP_KIND7_EDGES.csv), [assinaturas](03_CONTRATOS/DE_STARTUP_KIND7_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_STARTUP_KIND7.json). 8/8 edges, 13/13 assinaturas, 5/5 checks. Cadeia estática de ThunRTMain até 66008D68 e passagem do cabeçalho; fases 6606DD7E/6606DF64 da classe 7. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Confirmar thunk PE/IAT e gates de inicialização; seguir 6606DF64 e campos +40/+4Ch do registro, patch owner+1Ch, QI delegado e vtable pública +6F8/+6FC; resolver 11 receptores e 12 comandos sem recordset. Preservar fontes, demais prioridades e bancada até prova.

## Revisão thunk PE/IAT e gates de inicialização

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_STARTUP_IAT.md), [gates](03_CONTRATOS/DE_STARTUP_IAT_GATES.csv), [geometria](03_CONTRATOS/DE_HOST_RECORD_GEOMETRY.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_STARTUP_IAT.json). Import ordinal 100 por 004012E0, export ThunRTMain 6600357C, binding em disco antigo 6600DE22 com timestamp divergente. Sete gates rel32, dez campos +4Ch geometricamente correlacionados, helper 6600377F via 6606DF79. 10/10 checks agregados; sem execução. 31 suítes/1416 sites/1470 avaliações previstas, 0 executadas, 0 certificadas. 23 DSX pendentes; +6F8/+6FC candidatos.

## PRÓXIMO PONTO DE RETOMADA

Seguir 6600377F e seu helper, identificar consumidores +40h/+4Ch do registro DE e patch owner+1Ch; resolver QI delegado, vtable pública +6F8/+6FC e 23 DSX. Verificar handlers alternativos dos gates e rebinding real em Windows x86 isolado. Não elevar equivalência sem execução.

## Revisão helper comum e consumidor condicionado do descritor

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_COMMON_CONSTRUCTOR.md), [assinaturas](03_CONTRATOS/DE_COMMON_CONSTRUCTOR_SIGNATURES.csv), [edges](03_CONTRATOS/DE_COMMON_CONSTRUCTOR_EDGES.csv), [vtables](03_CONTRATOS/DE_COMMON_CONSTRUCTOR_VTABLES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_COMMON_CONSTRUCTOR.json). 14/14 assinaturas, 6/6 destinos, 48 DWORDs, 7/7 checks. 6600377F -> 66002E3D; ramo não zero de 6606E2DF usa bloco +40/+48, mas registro DE original +44=0 retorna antes. +4Ch do registro sem consumidor demonstrado. 23 DSX pendentes; +6F8/+6FC candidatos; 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear callers efetivos de 6606E2DF e caminho alternativo +44=0, consumidores +40/+48/+4Ch, patch owner+1Ch, QI delegado e vtable pública +6F8/+6FC. Resolver 11 receptores e 12 comandos sem recordset. Manter demais prioridades e bancada até prova.

## Revisão wrappers do parser e registro tipo 6

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_PARSER_WRAPPERS.md), [wrappers](03_CONTRATOS/DE_PARSER_WRAPPERS.csv), [edges](03_CONTRATOS/DE_PARSER_WRAPPERS_EDGES.csv), [assinaturas](03_CONTRATOS/DE_PARSER_WRAPPERS_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_PARSER_WRAPPERS.json). 12/12 assinaturas, 9/9 edges, 3 células, 9/9 checks. Três callers de 6606E2DF; registro original tipo 6 seleciona 6606E054 e busca CLSID via 6606DA5B, retorno em entry+74h. Classe de fábrica 7 distinta. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear 66008A7E e identidade do retorno 6606DA5B, entry+74h, 6606E3BC e cadeia alternativa +44=0; consumidores +40/+48/+4Ch do registro, owner+1Ch e QI, MethodLinks +6F8/+6FC, 11 receptores e 12 comandos sem recordset. Preservar demais prioridades e bancada até prova.

## Revisão da coleção de hosts e referência de contexto

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_HOST_COLLECTION.md), [edges](03_CONTRATOS/DE_HOST_COLLECTION_EDGES.csv), [assinaturas](03_CONTRATOS/DE_HOST_COLLECTION_SIGNATURES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_HOST_COLLECTION.json). 12/12 assinaturas, 13/13 chamadas, 6/6 checks. Busca GUID+byte 20h em 6606DA5B; associação contexto+0C4h em 66008A7E; publicação/limpeza contexto+EBCh em 6606E525/6606E581 distinta de owner+1Ch. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Identificar produtores da coleção contexto+0C4h, marcador byte +37h e retorno de 6606E3BC; recuperar consumidor alternativo +44=0 e +4Ch do registro, patch owner+1Ch, QI delegado, MethodLinks +6F8/+6FC e 23 DSX. Preservar fontes e bancada até prova.

## Revisão patch owner+1Ch, QI delegado e fábrica COM

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_QI_OWNER_FACTORY.md), [edges](03_CONTRATOS/DE_QI_OWNER_FACTORY_EDGES.csv), [assinaturas](03_CONTRATOS/DE_QI_OWNER_FACTORY_SIGNATURES.csv), [vtables](03_CONTRATOS/DE_QI_OWNER_VTABLES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_QI_OWNER_FACTORY.json). Store final 66009AEB -> 6601AB70, slot +8=6604DF57; ramo IID_IDispatch confirmado. CoGetClassObject e IClassFactory/IClassFactory2 identificados. 17/17 assinaturas, 14/14 edges, 32 DWORDs, 9/9 checks. Identidade owner DE ainda pendente; +6F8/+6FC candidatos, 23 DSX pendentes, 1470 previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear callers 66009A5E e owner efetivo de 66068EFE; expandir IID em 6604DF57 e identificar receptor público do designer. Resolver produtor CLSID DE e consumidores +40/+48/+4Ch, MethodLinks +6F8/+6FC, 11 receptores e 12 comandos sem recordset. Preservar fontes e bancada até prova.

### Complemento de precisão

CreateInstance slot +0Ch em 6606E503. O ramo de 66068EFE que chama 660099B4 passa entry não nulo como segundo argumento, desviando em 660099C1 para 6601BA1E. Não equiparar o caminho direto 660099FE -> 66009A5E ao caminho DE sem seguir o seletor por tipo.

## Revisão seletor 20h e fábrica MSDERUN original

- [Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_MSDERUN_FACTORY.md), [assinaturas](03_CONTRATOS/DE_MSDERUN_FACTORY_SIGNATURES.csv), [edges](03_CONTRATOS/DE_MSDERUN_FACTORY_EDGES.csv), [classes](03_CONTRATOS/DE_MSDERUN_CLASSES.csv), [vtables](03_CONTRATOS/DE_MSDERUN_FACTORY_VTABLE.csv), [exports](03_CONTRATOS/DE_MSDERUN_EXPORTS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_MSDERUN_FACTORY.json). 16/16 assinaturas, 13/13 destinos, 10/10 checks. Marcador 20h seleciona 66068F4D, condicionado a bit1 de arg+28h; não usa 660099B4 nesse ramo. MSDERUN DllGetClassObject 5720815E, CLSID índice 0, fábrica 57212AB8, callback classe 57204458. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 previstas, zero executadas.

## PRÓXIMO PONTO DE RETOMADA

Desmontar callback MSDERUN 57204458 e construtor subsequente; localizar QI/IDispatch públicos e consumidores do recurso DE. Rastrear bit1 de arg+28h, identidade entry+74h e fluxo de argumentos, +40/+48/+4Ch; confirmar MethodLinks +6F8/+6FC e resolver 11 receptores e 12 comandos sem recordset. Preservar fontes, demais prioridades e bancada até prova.


## Revisão construtor MSDERUN e IDispatch

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_MSDERUN_DISPATCH.md), [slots](03_CONTRATOS/DE_MSDERUN_DISPATCH_SLOTS.csv), [layout](03_CONTRATOS/DE_MSDERUN_OBJECT_LAYOUT.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_MSDERUN_DISPATCH.json). 7/7 destinos, 10 vtables finais, GetIDsOfNames e Invoke revisados; coleção +64h/+6Ch com registros 28h. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 5720334A, 57203627, 572056E7, 572010A0, 57201465 e localizar produtores da coleção +64h/+6Ch; cruzar nomes e DISPIDs com DSX, revisar QI 57204A04 e GetTypeInfo 5720285C. Manter demais prioridades do marcador anterior.


## Revisão inicialização ADO MSDERUN

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_MSDERUN_INITIALIZATION.md), [assinaturas](03_CONTRATOS/DE_MSDERUN_INIT_SIGNATURES.csv), [edges](03_CONTRATOS/DE_MSDERUN_INIT_EDGES.csv), [cruzamento DSX](03_CONTRATOS/DE_MSDERUN_DSX_CROSSWALK.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_MSDERUN_INITIALIZATION.json). 5 destinos analisados; 17/17 assinaturas, 9/9 rel32. 5720334A cria Connection, 57203627 cria Command, 572056E7 ActiveConnection get/putref, 572010A0 construtor seis DWORDs, 57201465 GetIDs/Invoke. Coleção: resets identificados, publicação não nula pendente. 23 DSX cruzados sem novos sites, +6F8/+6FC candidatos, 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear 5720A48A/5720A536 e 5720E33D/5720E361, origem da coleção não nula +64/+6C por aliases/cópias em bloco e decoder DSX; desmontar 5720384B, 57203D41, 5720154A; revisar QI 57204A04, GetTypeInfo 5720285C e MethodLinks. Preservar 23 pendentes e demais prioridades até prova.


## Revisão produtor coleção MSDERUN e DSX

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_MSDERUN_COLLECTION.md), [assinaturas](03_CONTRATOS/DE_MSDERUN_COLLECTION_SIGNATURES.csv), [edges](03_CONTRATOS/DE_MSDERUN_COLLECTION_EDGES.csv), [mapa runtime](03_CONTRATOS/DE_MSDERUN_DSX_RUNTIME_LAYOUT.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_MSDERUN_COLLECTION.json). 57204C4C produtor comprovado via this+48h: stores +1C/+24 = base+64/+6C; 572030D7 parser de comandos, 5720306C terceiro grupo. DSX 1/34/0, 79 params, EOF 3BFC, 35 entradas, 23 novos vínculos estruturais sem novos sites PE. 4 candidatos descartados, 3 auxiliares revisados. 1470 VB6 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear caller efetivo de 57204C4C via MSVBVM60 e stream DE; mapear 23 DISPIDs/recepções do PE, MethodLinks +6F8/+6FC, helpers de 57203D41, cleanup 5720154A e QI. Preservar distinção estrutura/call site e fonte funcional até prova.


## Revisão IPersistStreamInit e stream DE

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_PERSIST_STREAM.md), [assinaturas](03_CONTRATOS/DE_PERSIST_STREAM_SIGNATURES.csv), [referências](03_CONTRATOS/DE_PERSIST_STREAM_IID_XREF.csv), [mapa PE](03_CONTRATOS/DE_DSX_EMBEDDED_RUNTIME_MAP.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_PERSIST_STREAM.json). IID resolvido, 57204C4C = Load; 18 xrefs runtime; caminhos Load 6604556F/660751D6/6607CB05/6607CBB9. DSX integral normalizado, 35 entradas mapeadas ao PE. Caller específico, +6F8/+6FC e 23 call sites pendentes; 1470 avaliações/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear origem do buffer e objeto em 6607CD25/6604556F/660751D6 até registro 0040D8FC, seguir builder 660E3763 e confirmar MethodLinks, def-use de 23 DISPIDs e receptores. Preservar fonte funcional até prova.


## Revisão chamadores Load e criação designer

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_LOAD_CALLERS.md), [edges](03_CONTRATOS/DE_LOAD_CALLER_EDGES.csv), [assinaturas](03_CONTRATOS/DE_LOAD_CALLER_SIGNATURES.csv), [scan IDs](03_CONTRATOS/DE_PENDING_PUSH_SCAN.csv), [refs MethodLinks](03_CONTRATOS/DE_METHODLINK_RAW_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_LOAD_CALLERS.json). 9 edges, 15 assinaturas, 8 checks; 660E3763 contém InitNew, não builder MethodLinks comprovado. 34 IDs pendentes sem PUSH imm32 bruto; controles positivos. 23 chamadas e +6F8/+6FC pendentes, 1470/0 VB6.

## PRÓXIMO PONTO DE RETOMADA

Rastrear helper de stream em 66045534, flags/callers 66044A97/66044CA4, origem dos buffers de 66074D25/6607CE8E até 0040D8FC. Localizar builder real do designer, confirmar MethodLinks e def-use dos 23 DSX. Preservar demais prioridades e fontes funcionais até prova.


## Revisão correção helper e aliases DE

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_STREAM_ALIASES.md), [edges](03_CONTRATOS/DE_STREAM_ALIAS_EDGES.csv), [assinaturas](03_CONTRATOS/DE_STREAM_ALIAS_SIGNATURES.csv), [scan](03_CONTRATOS/DE_PENDING_DWORD_SCAN.csv), [slots](03_CONTRATOS/DE_METHODLINK_SLOT_CANDIDATES.csv), [late calls](03_CONTRATOS/DE_LATE_CALL_CANDIDATES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_STREAM_ALIASES.json). Corrigido 66045534 -> 66054389 (AddRef, não cria stream); 66044389 construtor distinto. 9 xrefs helper, 99 coincidências DWORD, 142 candidatos late call, 3 slots (2 outros ObjectInfo). 23 comandos e +6F8/+6FC pendentes, 1470/0 VB6.

## PRÓXIMO PONTO DE RETOMADA

Rastrear origem do IStream por 660454BC/66074D0B, desmontar 660693AC/660CAAD9/660CAC71, resolver receptor 004D9256, analisar 142 late calls e 99 coincidências com decoder alinhado; vincular 0040D8FC e confirmar MethodLinks. Preservar fontes funcionais até prova.


## Revisão construtores e receptor 004D9256

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CONSTRUCTOR_RECEIVER.md), [edges](03_CONTRATOS/DE_CONSTRUCTOR_RECEIVER_EDGES.csv), [assinaturas](03_CONTRATOS/DE_CONSTRUCTOR_RECEIVER_SIGNATURES.csv), [late binding](03_CONTRATOS/DE_LATE_CALL_TRIAGE.csv), [DWORD](03_CONTRATOS/DE_PENDING_DWORD_TRIAGE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CONSTRUCTOR_RECEIVER.json). 004D9256 receptor 0040E73C/004DC298, não DE. 142 sites triados, 99 DWORD verificados, dois Jcc excluídos. 23 DSX e +6F8/+6FC pendentes; 1470/0 VB6.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 66033014, 660CC8BF, 660CA411, 660CA747; rastrear IStream antes de 66044A97/66044CA4 e 66074D25; def-use dos 104 candidatos late binding restantes e 11 descritores Recordset. Manter prioridade de MethodLinks DE e ligação stream a 0040D8FC até prova.


## Revisão auxiliares de construção e Recordset

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CONTROL_MEMBER.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_CONTROL_MEMBER.md), [edges](03_CONTRATOS/DE_CONTROL_MEMBER_EDGES.csv), [assinaturas](03_CONTRATOS/DE_CONTROL_MEMBER_SIGNATURES.csv), [late binding](03_CONTRATOS/DE_LATE_CALL_FLOW_SHAPES.csv), [Recordsets](03_CONTRATOS/DE_RECORDSET_MEMBER_MAP.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CONTROL_MEMBER.json). 660CA20E lê ControlInfo[i-1]+0Ch, 11/11 descritores estruturais confirmados; 85/16/3 formas das 104 chamadas, sem novos sites DSX. 23 pendentes, +6F8/+6FC candidatos, 1470/0 VB6.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 66009740, 6600950D, 660CA22C, 660CC866, 660CC8A1, 66085219; rastrear origem do IStream antes de 66044A56/66074B39; resolver 16 cadeias Variant, 3 casos residuais e 85 formas de controle. Vincular os 11 Recordsets aos receptores e 12 comandos sem Recordset aos sites; MethodLinks DE ainda candidatos. Preservar demais prioridades e fontes funcionais.


## Revisão filtros ControlInfo e cadeias Variant

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CONTROL_FILTERS.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_CONTROL_FILTERS.md), [edges](03_CONTRATOS/DE_CONTROL_FILTER_EDGES.csv), [assinaturas](03_CONTRATOS/DE_CONTROL_FILTER_SIGNATURES.csv), [controles](03_CONTRATOS/DE_AUX_CONTROL_MAP.csv), [cadeias](03_CONTRATOS/DE_VARIANT_CHAIN_MAP.csv), [resíduos](03_CONTRATOS/DE_RESIDUAL_CALLS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CONTROL_FILTERS.json). 24/24 associações nominais novas, total 85/85; 16 cadeias CastObjVar/ObjSet; 3 resíduos parciais; 23 DSX e bases MethodLinks pendentes, 1470/0 VB6.

## PRÓXIMO PONTO DE RETOMADA

Rastrear ramo não zero 6600950D, 660CA381, 6603488A/66084D9A/660516EB e xrefs de 660851EF; recuperar produtor do IStream, argumentos dos 16 casts, 3 resíduos e receptores dos 23 DSX. Manter MethodLinks candidatos e fontes funcionais até prova.


## Revisão getter IDispatch, leitor e cadeias Variant

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_PROPERTY_GET.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_PROPERTY_GET.md), [edges](03_CONTRATOS/DE_PROPERTY_GET_EDGES.csv), [assinaturas](03_CONTRATOS/DE_PROPERTY_GET_SIGNATURES.csv), [cadeias](03_CONTRATOS/DE_VARIANT_MEMBER_CANDIDATES.csv), [xref leitor](03_CONTRATOS/DE_STREAM_READER_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_PROPERTY_GET.json). 660CA381 PROPERTYGET, 660851EF slot +30h tabela 6602AE88; 16 sites Variant com pilha/casts, 15 nomes candidatos. 23 DSX e MethodLinks pendentes, 1470/0 VB6.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 660DA398/6601B1F8, 660D8351/6600E194, consumidor de FindConnectionPoint e Advise, 660850C6 e caller indireto de slot +30h; rastrear produtor IStream, ISSColumn 10h, 3 resíduos, 23 DSX e MethodLinks. Preservar fontes funcionais até prova.

## Revisão descritores, Advise, EXCEPINFO e membros Variant

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_DESCRIPTOR_ADVISE.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_DESCRIPTOR_ADVISE.md), [assinaturas](03_CONTRATOS/DE_DESCRIPTOR_ADVISE_SIGNATURES.csv), [edges](03_CONTRATOS/DE_DESCRIPTOR_ADVISE_EDGES.csv), [cadeias V2](03_CONTRATOS/DE_VARIANT_MEMBER_CANDIDATES_V2.csv), [resíduos V2](03_CONTRATOS/DE_RESIDUAL_CALLS_V2.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_DESCRIPTOR_ADVISE.json). 20/20 assinaturas, 14/14 rel32; Advise 660CA4C1, EnumConnections 660CA5EC; cleanup EXCEPINFO completo, ISSColumn.Value 10h, 16/16 nomes candidatos. 3 resíduos com nomes (MoveNext alias local). 23 DSX e MethodLinks pendentes, 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear callers 66085131, completar tabela 6601B243 e blocos 6602105A/6602106E/66021084, 660DB9A9, enumerador 660CA605/660CA63D e caller do Advise; identificar despacho indireto 6602AE88+30h e produtor IStream até 0040D8FC. Resolver 23 comandos DSX e MethodLinks +6F8/+6FC. Preservar fontes funcionais e bancada até prova.

## Revisão leitor, fábrica, SAFEARRAY e produtor IStream

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_READER_STREAM_FACTORY.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_READER_STREAM_FACTORY.md), [assinaturas](03_CONTRATOS/DE_READER_STREAM_FACTORY_SIGNATURES.csv), [edges](03_CONTRATOS/DE_READER_STREAM_FACTORY_EDGES.csv), [tamanhos](03_CONTRATOS/DE_DESCRIPTOR_SIZE_TABLE.csv), [IStream](03_CONTRATOS/DE_ISTREAM_VTABLE.csv), [xref](03_CONTRATOS/DE_READER_FACTORY_XREF.csv), [slot30](03_CONTRATOS/DE_READER_SLOT30_CANDIDATES.csv), [DSX](03_CONTRATOS/DE_DSX_READER_PENDING.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_READER_STREAM_FACTORY.json). 24/24 assinaturas, 17/17 rel32; 11 destinos de tamanho; duas referências .data à fábrica; Unadvise 660CA63A; IStream criado por 66054C60/66053E8B; candidato 6606D4F3 (2Dh), receptor não comprovado. 23 DSX, +6F8/+6FC pendentes; 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 66008109 e 6608526D; resolver consumidor +14h de 6610DCB8/6610DCF8 e cache 6610F080; rastrear arg2 de 6605AF0C e slot +30h em 6606D4F3 até 6602AE88, vincular IStream a 0040D8FC/Load MSDERUN, confirmar 23 comandos DSX e bases MethodLinks +6F8/+6FC. Nomear callbacks 6610ED8C/6610ED94 e revisar demais ramos 6606D477. Preservar fontes funcionais e bancada até prova.

## Revisão fábrica, cache, dispatcher e callbacks SAFEARRAY

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_FACTORY_CACHE_CALLBACKS.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_FACTORY_CACHE_CALLBACKS.md), [assinaturas](03_CONTRATOS/DE_FACTORY_CACHE_CALLBACKS_SIGNATURES.csv), [edges](03_CONTRATOS/DE_FACTORY_CACHE_CALLBACKS_EDGES.csv), [xref](03_CONTRATOS/DE_FACTORY_CACHE_XREF.csv), [callbacks](03_CONTRATOS/DE_SAFEARRAY_CALLBACKS.csv), [receptores](03_CONTRATOS/DE_SLOT30_RECEIVER_TRACE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_FACTORY_CACHE_CALLBACKS.json). 28/28 assinaturas, 15/15 rel32, 2 callbacks nomeados, cache indexado e origem de arg2 rastreada até coleção, corrigida ordem dos PUSHs de 6605AF0C. Consumidor +14h da fábrica e vtable efetiva pendentes; 23 DSX, +6F8/+6FC pendentes, 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Rastrear produtor da coleção +10h/+18h de 660A5D65 e origem [ESI+34h] em 6606484B; seguir 660664C5 e 660674C7, resolver consumidor +14h de 6610DCB8/6610DCF8 e vtable efetiva de 6606D4F3. Completar handlers 66084B25/6605D24D e os ramos de 6606D477, vincular IStream a 0040D8FC/Load MSDERUN, confirmar 23 DSX e MethodLinks +6F8/+6FC. Preservar fontes funcionais e bancada até prova.

## Revisão coleção, dispatcher compartilhado e ramos residuais

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_COLLECTION_DISPATCH.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_COLLECTION_DISPATCH.md), [assinaturas](03_CONTRATOS/DE_COLLECTION_DISPATCH_SIGNATURES.csv), [edges](03_CONTRATOS/DE_COLLECTION_DISPATCH_EDGES.csv), [xref](03_CONTRATOS/DE_COLLECTION_DISPATCH_XREF.csv), [DSX](03_CONTRATOS/DE_DSX_C7_MEMORY_SCAN.csv), [MethodLinks](03_CONTRATOS/DE_METHODLINK_SLOT_RESCAN.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_COLLECTION_DISPATCH.json). 23/23 assinaturas, 19/19 rel32; primeiro/último elegível e snapshot filtrado, 66084B25 invalidação visual, 6605D24D dispatcher de janela. 34 IDs C7 memória: 0 candidatos; 23 DSX e 2 bases pendentes, 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 66063087 e helper anterior à chamada de snapshot, helper de contagem 660A5D35, 6606748E, 660642F7, 6606C74D, 6606CFF3 e slots do dispatcher compartilhado 66065C45; rastrear escrita original +10h/+18h e +34h, consumidor +14h 6610DCB8/6610DCF8, vtable 6606D4F3, IStream 0040D8FC, 23 DSX e MethodLinks +6F8/+6FC. Preservar fontes funcionais e validar dinamicamente somente com ambiente apropriado.

## Sincronização documental VB Decompiler — 14/12/2026

Base 93dbb73468d62a746e00bf6341e78a4bca151588. 32 arquivos históricos preservados, VBP normalizado nos dois diretórios, 18 exports órfãos reintegrados fisicamente; 142/142 VAs cruzadas sem promoção de status. Espelhos integrais 02 e 15 em vb decompiler/REFERENCIAS. [Relatório](00_INVENTARIO/RELATORIO_SINCRONIZACAO_VB_DECOMPILER.md), [diferenças](00_INVENTARIO/DIFERENCAS_VB_DECOMPILER.csv), [mapa 142](00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv), [validação](06_EQUIVALENCIA/VALIDACAO_SINCRONIZACAO_VB_DECOMPILER.json). Sem compilação ou execução VB6; 1470 previstas, zero executadas, 23 DSX pendentes. Próxima revisão técnica permanece integralmente a seção PRÓXIMO PONTO DE RETOMADA imediatamente anterior.

## Revisão layout da coleção e vtables compartilhadas

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_COLLECTION_LAYOUT_VTABLE.md), [pseudocódigo](02_CODIGO/DATAENVIRONMENT/PSEUDOCODIGO_DE_COLLECTION_LAYOUT_VTABLE.md), [assinaturas](03_CONTRATOS/DE_COLLECTION_LAYOUT_VTABLE_SIGNATURES.csv), [edges](03_CONTRATOS/DE_COLLECTION_LAYOUT_VTABLE_EDGES.csv), [vtables](03_CONTRATOS/DE_SHARED_DISPATCH_VTABLES.csv), [layout](03_CONTRATOS/DE_COLLECTION_LAYOUT_WRITES.csv), [xref DE](03_CONTRATOS/DE_DESCRIPTOR_LITERAL_XREF.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_COLLECTION_LAYOUT_VTABLE.json). 27/27 assinaturas, 22/22 rel32, 29/29 tabelas instaladas slot +18h. Corrigidos +10h=capacidade, +18h=vetor, +34h=referência pai do filho. Produtores 660A5B6A/660A5C58/660A5CD0; 23 DSX, 2 MethodLinks pendentes; 1470 previstas/0 executadas. Espelho REFERENCIAS/15_SORTEIO_EXE sincronizado dos arquivos alterados.

## PRÓXIMO PONTO DE RETOMADA

Rastrear 6605A3E8/6605A403 até descriptor 0040D8FC e tipo de filho, 6602D3D8/6602D3C8, completar 6606CAFB/6606C74D e 66050E7C; resolver consumidor +14h dos registros 6610DCB8/6610DCF8, vtable efetiva de 6606D4F3, origem [EBP-130h] em 004D9256, vínculo IStream e 23 DSX/MethodLinks +6F8/+6FC. Preservar fontes VB6 funcionais e histórico; sincronizar espelhos.


## Auditoria de continuidade — host DE

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_HOST_CONTINUIDADE.md), [validação documental](06_EQUIVALENCIA/VALIDACAO_DE_HOST_CONTINUIDADE.json). Corrigida pendência redundante de 004D9256 (frmVBGuard, não DE). Nenhuma nova assinatura binária ou chamada DSX. 1470 previstas/0 executadas.

## PRÓXIMO PONTO DE RETOMADA

Desmontar 6606CAFB/6606C74D/66050E7C, seguir 6605A3E8/6605A403 e 6602D3D8/6602D3C8; consumidor +14h dos registros 6610DCB8/6610DCF8, receptor efetivo 6606D4F3, caller de 6606DF91 e GUID concreto, QI delegado, IStream até 0040D8FC, 23 DSX e MethodLinks +6F8/+6FC. Não reabrir 004D9256 sem evidência contraditória. Preservar fontes funcionais e histórico.


## Revisão recortes de transferência tipada

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_TRANSFER_RAW.md), [bytes](03_CONTRATOS/DE_TRANSFER_RAW.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_TRANSFER_RAW.json). Três recortes originais extraídos; 66050E7C chama 66050E39/660510F8, RET 8. Sem CFG integral, sem novas chamadas DSX.

## PRÓXIMO PONTO DE RETOMADA

Desmontar alinhadamente 6606CAFB/6606C74D e 660510F8, seguir argumentos de snapshot e produtores da coleção, consumidor +14h 6610DCB8/DCF8, vtable 6606D4F3, GUID host, IStream 0040D8FC, 23 DSX e 2 MethodLinks. Manter fontes e equivalência até prova.


## Revisão enumerador auxiliar 66028B40

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_ENUM_AUX.md), [recortes](03_CONTRATOS/DE_ENUM_AUX_RAW.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_ENUM_AUX.json). 7 slots, IID IEnumVARIANT confirmado para 66050E7C; callback 66050EC1 e layout 660510F8 identificados parcialmente. Sem execução VB6.

## PRÓXIMO PONTO DE RETOMADA

Completar modos do callback 66050EC1 e IID 66030710; CFG 6606CAFB/6606C74D; seguir snapshot e 6602D3D8/6602D3C8, consumidor +14h 6610DCB8/DCF8, vtable 6606D4F3, GUID host, IStream 0040D8FC, 23 DSX e MethodLinks. Preservar fontes e equivalência.


## Revisão callback IDispatch e subinterfaces

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_ENUM_COLLECTION_INTERFACES.md), [recortes](03_CONTRATOS/DE_ENUM_COLLECTION_INTERFACES_RAW.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_ENUM_COLLECTION_INTERFACES.json). IID 66030710=IDispatch; 8 slots lidos, 3 adjustor thunks confirmados. 15 recortes. Sem promoção DSX ou equivalência.

## PRÓXIMO PONTO DE RETOMADA

Identificar import 660019E0 e fallback QI do callback; CFG 6606CAFB/6606C74D; completar subinterfaces e consumidor +14h 6610DCB8/DCF8, vtable 6606D4F3, GUID host, IStream 0040D8FC, 23 DSX e MethodLinks. Preservar fontes e histórico.


## Revisão CFG do enumerador, conversão tipada e factory records

[Callback CFG](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_ENUM_CALLBACK_CFG.md), [call sites/branches](03_CONTRATOS/DE_ENUM_CALLBACK_CFG.csv), [imports OLEAUT32](03_CONTRATOS/DE_OLEAUT32_IMPORTS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_ENUM_CALLBACK_CFG.json). Confirmados imports 660019E0=VariantClear, 660019DC=VariantInit, 660019E8=SysFreeString, 660019D4=SysStringLen, 66001A08=SysAllocStringLen e 660019D8=OleTranslateColor. Call sites selectors 0/1/2/3 identificados; CFG 66050EC1 contraditório/sobreposto; mapping de modos retirado e pendente.

[Transferência tipada](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_TRANSFER_CFG.md), [limites e contagens](03_CONTRATOS/DE_TRANSFER_DISASM.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_TRANSFER_CFG.json). Desmontados 6606C74D, 6606CACD e 6606CAFB com limites de função e RET 14h/0Ch/10h; conversão por descriptor+4, tabela via object+28/vtable+1Ch, sentinel 660100A0 -> 800A017C. Sem equivalência dinâmica.

[Dispatcher/factory](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_FACTORY_SELECTOR_DISPATCH.md), [tabela](03_CONTRATOS/DE_FACTORY_SELECTOR_DISPATCH.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_FACTORY_SELECTOR_DISPATCH.json). Pares 6610DCB8/DCF8: +10h=6608526D e +14h=66085131; factory aloca F8h e chama 660850C6. Consumidor do campo +14h ainda não provado; 6608526D não contém chamada direta ao factory.

## PRÓXIMO PONTO DE RETOMADA

Resolver CFG e ABI do callback 66050EC1, validar entradas sobrepostas F12/F04/EE4 e comparar call sites 6605114C/66051183/66051266/660512E2; rastrear def-use do campo +14h 6610DCCC/6610DD0C até seu call indireto; desmontar 6606D4F3 e receptor; seguir 6605A3E8/6605A403 até descriptor 0040D8FC e IStream. Depois continuar 23 comandos DSX e MethodLinks +6F8/+6FC. 1470 avaliações VB6 previstas/0 executadas. Preservar fontes funcionais, binários e histórico.


## Rastreio do cache de MethodLinks e do call site 6606D4F3

[Cache/MethodLinks](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_FACTORY_CACHE_CONSUMER.md), [trace](03_CONTRATOS/DE_FACTORY_CACHE_CONSUMER_TRACE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_FACTORY_CACHE_CONSUMER.json). 66008097 lê registros de 6601A2C0 e cache 6610F080; 6600811E cria objeto 114h e popula array novo+14h via 66008C0A. Isso NÃO prova consumo dos campos estáticos 6610DCCC/6610DD0C; +14h factory ainda pendente.

[Receptor dinâmico](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_DYNAMIC_VTABLE_6606D4F3.md), [cadeia](03_CONTRATOS/DE_DYNAMIC_VTABLE_6606D4F3_TRACE.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_DYNAMIC_VTABLE_6606D4F3.json). Corrigido: 6606D4F3 é CALL [EAX+30h] dentro de 6606D477, não vtable. Companion slot +34h em 6606D4D7. Chamador 6605AF0C -> 6605AE3D -> 6606484B; receptor é retorno de 660A5D65 a partir de [ESI+34h]. IID ainda pendente.

## PRÓXIMO PONTO DE RETOMADA

1. Resolver IID/contrato do objeto retornado por 660A5D65 e slots dinâmicos +30h/+34h.
2. Encontrar o consumidor real dos campos estáticos +14h 6610DCCC/6610DD0C, sem confundir com o array +14h do objeto novo em 6600811E.
3. Desmontar 6605A3E8/6605A403 até descriptor 0040D8FC e completar o vínculo IStream.
4. Retomar 23 comandos DSX e MethodLinks +6F8/+6FC.
5. Validar equivalência VB6: 1470 previstas/0 executadas. Preservar fontes funcionais, binários e histórico; sincronizar os dois espelhos.


## TypeLib MSDERUN original e contrato IStream Load/Init

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_MSDERUN_TYPELIB_LOAD_INIT.md), [interfaces](03_CONTRATOS/DE_MSDERUN_TYPELIB_INTERFACES.csv), [calls IStream](03_CONTRATOS/DE_MSDERUN_STREAM_FACTORY_CALLS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_MSDERUN_TYPELIB.json). Extraído TYPELIB/1/1033 de MSDERUN.DLL para 04_TYPELIBS/MSDERUN_TYPELIB_1_1033.tlb (4792 bytes). TypeLib DERuntimeObjects 1.0; _HDataEnvironment IID C0E45033...; Load(memid12: BSTR path, BSTR filename, VARIANT* pvtIStream out/retval); Init(memid13: VARIANT vtIStream in). Descriptor 0040D8FC+2Ch contém CLSID DataEnvironment 3D5C6BF2... . IATs OLE32 CreateStreamOnHGlobal/ GetHGlobalFromStream e cinco call sites confirmados; vtable IStream compatível 57212778 com 14 slots.

## PRÓXIMO PONTO DE RETOMADA

1. Identificar os thunks/implementações reais de _HDataEnvironment.Load e Init no coclass, sem atribuir call sites por semelhança apenas.
2. Rastrear a VARIANT pvtIStream de Load até vtIStream de Init, confirmando o ownership/Release e fDeleteOnRelease.
3. Vincular o caminho específico ao descriptor 0040D8FC e aos 6605A3E8/6605A403.
4. Resolver consumidor +14h dos registros 6610DCCC/6610DD0C, receptor 6606D4F3 (call site) e IID dinâmico de 660A5D65.
5. Continuar 23 comandos DSX, MethodLinks +6F8/+6FC e 1470 avaliações VB6 (0 executadas). Preservar código funcional, binários e histórico.


## Correção de integridade do artefato TypeLib

Corrigidos tamanho e blob de origem de Sorteio/MSDERUN.DLL na validação: 136194 bytes, blob c5c130af8992bc7558a7863a546f5d4fa3bd965b. O recurso extraído permanece TYPELIB/1/1033, 4792 bytes, blob ea3a650f3a6a9c704f2cbe5da4e64f99b033053b. Nenhuma mudança no binário original.


## Correção final do tamanho PE MSDERUN

O tamanho de arquivo confirmado pelo Git tree é 136192 bytes (blob c5c130af8992bc7558a7863a546f5d4fa3bd965b). Corrigido o relatório/JSON; tamanho do recurso TypeLib continua 4792 bytes.


## Produtores diretos da coleção filha resolvidos

[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CHILD_COLLECTION_PRODUCERS.md), [call graph](03_CONTRATOS/DE_CHILD_COLLECTION_PRODUCERS.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CHILD_COLLECTION_PRODUCERS.json). 6605A3E8/6605A403 são call sites em 6605A11F; 660A5B6A cria filho e 660A5CD0 anexa filho existente. Campos count +10, array +18 e backpointer child+34 confirmados. IID secundário e vínculo específico ao 0040D8FC pendentes.

## PRÓXIMO PONTO DE RETOMADA

1. Identificar IID da segunda interface 6602D3D8/6602D3C8 e significado dos args2/arg3 de 660A5B6A.
2. Provar se o descriptor 0040D8FC entra em 6605A11F e por qual chamador.
3. Mapear implementação Load/Init do _HDataEnvironment na MSDERUN.DLL e fechar VARIANT pvtIStream -> vtIStream com ownership.
4. Resolver consumidor +14h 6610DCCC/6610DD0C e IID do objeto retornado por 660A5D65; 6606D4F3 continua sendo call site slot +30h.
5. Completar 23 DSX, MethodLinks +6F8/+6FC e executar 1470 avaliações VB6 (0 executadas). Preservar fontes, binários e histórico.

## 2026-12-14 — IID secundário e reconciliação P0
[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CHILD_COLLECTION_IID_20261214.md), [evidências](03_CONTRATOS/DE_CHILD_COLLECTION_IID_20261214.csv). ISupportErrorInfo em 6602D3C8 demonstrado por QI, comparação GUID e retorno this+4; slot +0Ch retorna S_OK. 660A5D65 seleciona elemento da coleção com bit 1 de child+26h; IID dinâmico ainda não provado. DSX 03F9 sp_BolaSorteada revalidado nos bytes (3 Input, 1 ReturnValue); call site e corpo SQL pendentes. Copyback de sp_SORTEIO já documentado. Sem alteração de fontes funcionais, cobertura ou equivalência.
## PRÓXIMO PONTO DE RETOMADA
1. Rastrear significado dos argumentos 2/3 de 660A5B6A a partir de 6605A425 e 6605AC87 e vínculo com 0040D8FC.
2. Mapear Load/Init e ownership IStream, consumidor +14h 6610DCCC/6610DD0C e IID do receptor 660A5D65.
3. Continuar 23 DSX, MethodLinks +6F8/+6FC e recuperar corpos SQL históricos, mantendo 1470 avaliações previstas/0 executadas até validação real.

## 2026-12-14 — argumentos da coleção filha e correção de descritor
[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CHILD_COLLECTION_ARGS_20261214.md), [recortes](03_CONTRATOS/DE_CHILD_COLLECTION_ARGS_RAW_20261214.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CHILD_COLLECTION_ARGS_20261214.json). Oito CALL rel32 confirmados; wrapper 6605A425 chama normalizador 6605B589 e 6605A11F pelo site 6605A456. Consumidor de child+20h/+14h provado em 6606752A, vtable 6602D3D8+40h, chamada 66067598. CLSID em 0040D8FC+30h, +2Ch=0; GUID +04h EE42864D-B17A-4963-A5C4-2B75BD3A2894. Vínculo do descritor ao construtor não provado; zero DWORD literal no PE. Nenhum novo site DSX, sem promoção de cobertura.

## PRÓXIMO PONTO DE RETOMADA
1. Rastrear os wrappers 66032935/6605A483/6605AEB8 e produtores de objeto+38h em 6605A390/6605A3CD, completar 6605B589 e ligar ao descritor 0040D8FC por def-use.
2. Mapear Load/Init e ownership IStream, consumidor estático +14h 6610DCCC/6610DD0C, IID do receptor 660A5D65 e destino de 6606D4F3.
3. Continuar 23 DSX, MethodLinks +6F8/+6FC e corpos SQL históricos. 1470 avaliações VB6 previstas/0 executadas. Preservar código funcional, binários e histórico e sincronizar espelho.

## 2026-12-14 — chamadores, produtores +38h e normalizador
[Relatório](02_CODIGO/DATAENVIRONMENT/REVISAO_DE_CHILD_METADATA_NORMALIZER_20261214.md), [recortes](03_CONTRATOS/DE_CHILD_METADATA_NORMALIZER_RAW_20261214.csv), [arestas](03_CONTRATOS/DE_CHILD_METADATA_NORMALIZER_EDGES_20261214.csv), [validação](06_EQUIVALENCIA/VALIDACAO_DE_CHILD_METADATA_NORMALIZER_20261214.json). 17 CALL rel32, 4 assinaturas locais, 13 recortes e 2 IATs confirmados. Chamadores 66032935/6605A483/6605AEB8 rastreados; stores +38h em 6605A392/6605A3CD/6605A228. 6605B589 busca por tabela ou IIDFromString -> 6606DA5B (GUID e tipo 20h/13h); 8 saltos curtos revalidados: classificador/GUID publicam EAX, tabela publica [EAX+0Ch], HIWORD zero segue diretamente a IIDFromString. Tipos nominais/CFG residual e vínculo DE não comprovados.

## PRÓXIMO PONTO DE RETOMADA
1. Rastrear população de contexto+24h/+0C4h, registro de 660327D8 e tipo 6 em 6606DAF0; provar def-use dos GUIDs em 0040D8FC+04h/+30h até wrapper 6605A425. Completar casos residuais de 6605B589.
2. Mapear Load/Init/ownership IStream, consumidor estático +14h 6610DCCC/6610DD0C, IID do receptor 660A5D65 e destino 6606D4F3.
3. Continuar 23 DSX, MethodLinks +6F8/+6FC e corpos SQL históricos. 1470 avaliações VB6 previstas/0 executadas. Preservar código funcional, binários e histórico e sincronizar espelho.

## 2026-12-14 — Recovery Engine / Marco 01
Base 8792e0a: inventário central e CI estática em `decompiler/16_AUTOMACAO`. Preservar todos os pontos anteriores; nenhuma tradução ou equivalência promovida. Snapshot: 142 procedimentos, 34 DSX/79 parâmetros, 11 corroborados/23 inconclusivos, 1470 avaliações previstas/0 executadas. Próximo marco: verificar execução do workflow 01-inventory, corrigir eventuais falhas de ingestão e integrar desmontagem em lote; provisionar bancada VB6 em paralelo.

## 2026-12-14 — Correção CI do Marco 01
Run 49281491274: três testes unitários aprovados; validação estrutural interrompida em 004CE2B0 por referência de evidência incorreta. Auditoria dos 142 endereços nos 34 relatórios associados identificou seis referências sem o VA literal. Corrigidas no inventário canônico e espelho: 004CE2B0 → REVISAO_EVENTOS_VISUAIS_BINDERS.md; 0047ACD0 → REVISAO_DE_METHODLINKS_INIT.md; 004D9B60, 004DA2B0, 004DA8A0, 004DA9F0 → REVISAO_FRM_VBGUARD.md. Os relatórios de destino contêm os respectivos endereços; nenhum status, corpo ou contagem foi alterado. Actions checkout v5, setup-python v6 e upload-artifact v6 usam Node24. Validador preservado. Próximo passo: verificar nova execução integral e artefatos SQLite/JSON; não contabilizar testes VB6. Pendências anteriores mantidas.

## 2026-12-14 — Marco 02: desmontagem em lote
Marco 01 validado no run 49283138039: 35 binários, 413 arquivos, 19.534 registros, 142 procedimentos; artefato 16750900618. Toolchain estável fixada em Node 26.15.0, Python 3.15.3, Java 25, Ghidra 12.2, Capstone 5.0.9, GNU binutils 2.47 e pefile 2024.8.26. Novo workflow 02-disassembly: lote P0 de seis PEs, verificador histórico, Capstone/objdump, Ghidra Headless, exportação de arestas candidatas e SQLite. Não promover equivalência nem classificar chamadas indiretas como resolvidas. A execução integral deve ser confirmada no Actions. Próximo: validar artefatos, normalizar grafo COM/DSX e continuar pendências anteriores; 23 DSX inconclusivos e 1.470 avaliações VB6 não executadas.

## 2026-12-14 — Correção da verificação de dependências do Marco 02
Run 49284495804: instalação das dependências, hashes Ghidra/binutils e cinco testes aprovados; objdump 2.47.20260726 compilado. Falha anterior à desmontagem por comparação de cs.__version__ com a versão de distribuição 5.0.9, confirmada pelo log pip. Gate corrigido: importlib.metadata.version para pins de distribuição, cs_version para ABI nativa, registro separado de versões internas. Incluído teste de regressão para pacote divergente. MDAC run 49284690612 aprovado, 155 arquivos e cinco CABs verificados. Aguardar confirmação da nova CI antes de declarar desmontagem concluída; nenhuma equivalência VB6 ou pendência DSX promovida.

## 2026-12-14 — Marco 04/05: índice COM e DSX
Grafo histórico run 49285778575 aprovado: 660 registros, 599 relativos verificados, 550 arestas únicas, 61 indiretos candidatos. Nova etapa com_dsx_graph.py correlaciona 34 comandos e 23 pendentes, 32 sites corroborados, 122 MethodLinks e registros COM por IID/slot, verificando bytes e ponteiros originais. Os slots +6F8/+6FC de envJogoBingo continuam candidatos; três chamadas com outros receptores não ancoram a base. Não promover equivalência ou novas chamadas DSX por mera correspondência de contrato. Próximo: confirmar CI e consolidar resultados Ghidra/Capstone/objdump, integrar arestas e resolver receptores. Pendências originais preservadas.
 
## 2026-12-14 — migração dos originais e retomada dos marcos 01/02
Base 2bf7f8e. Diretório canônico: decompiler/sorteio_original. Transferência preservou os 36 blobs do pai fd23cfe e a árvore Git cf051365ff75e106e57c3fa9b6408104a48e8ccf. Run 49307118251: inventário aprovado e artifact 16761048595. Run 49307118290: 13 alvos aprovados, Ghidra do MSVBVM60 com falha observada; não declarar conclusão integral. Após migração, runs 49308729544/49308729733/49308729546/49308729841 falharam. Corrigir referências ativas, manter hashes/pins históricos e adicionar índice de imports PE com resolução local explícita. Três arquivos derivados de decompile (Sorteio.bas/.txt/.vdd) já haviam saído da árvore antes da migração; custódia histórica permite apenas essa exceção e o ajuste do extractor MDAC, sem liberar mudanças nos binários. Próximo: confirmar CI no novo caminho, checkpoints, reutilização de artifacts e revisão seletiva MSVBVM60; preservar pendências COM/DSX, MethodLinks, SQL e VB6. Nenhum nível de equivalência promovido.

## 2026-12-14 — controle de marcos e custódia de artifacts
Base e87db71. Inventário, grafo histórico e COM/DSX aprovados (runs 49310943001/49310943010/49310943083). 35 binários, 413 arquivos de evidências, 19.534 linhas CSV, 550 arestas relativas únicas verificadas, 122 ponteiros MethodLinks correspondentes; 23 DSX inconclusivos. Batch 49310943113: 13/14 jobs aprovados, MSVBVM60 cancelado no Ghidra; custódia final HOLD. Runs MSVBVM60 segmentado/retomada/delta mantêm HOLD por recuperação incompleta; não mesclar snapshots. Corrigido comparador MDAC para aceitar exclusivamente caminho histórico equivalente, preservando manifesto e hashes. Catálogo de artifacts fixados por ID/hash e workflow de auditoria histórica criados. Próximo: confirmar auditoria, identificar fases faltantes, recuperar MSVBVM60 seletivamente; provisionar VB6 e manter metas de equivalência em aberto.

## 2026-12-14 — custódia histórica aprovada / integração residual
Base 257207e. Run 49323765681: 49/49 archives verificados e 41/42 checkpoints, artifact 16772113419 SHA-256 9e24529d3d589faacc4ebe045c66481fb3b457ba50c6524f7ac906661914a7d7. Inventário e MDAC aprovados. Única fase ausente: MSVBVM60 decompilation. Novo workflow 09 usa projeto histórico fixado para RVAs fd05d/103c99, estilos decompile/normalize em jobs separados; valida bytes PE das instruções e preserva status de candidato. Integração de SQLite e grafos COM/DSX usa apenas artifacts auditados e verifica hashes locais; snapshots runtime permanecem separados. 23 DSX inconclusivos; não promover resolução nem equivalência. Próximo: verificar execução, resultados residuais e resolver def-use de receptores COM/DSX e MethodLinks +6F8/+6FC. Não repetir fases aprovadas.

## 2026-12-14 — validação residual e revisão de receptores
Base b293900. Run 49325059793: cinco jobs aprovados; SQLite integrado artifact 16774104126, 1416 registros tipados (502 COM, 660 histórico, 122 MethodLinks, 95 imports, 34 DSX, 3 slots). ProcCallEngine RVA fd05d: 166 instruções verificadas; MethCallEngine RVA 103c99: 3. Ambos decompile/normalize timeout 120s, sem pseudocódigo; manter checkpoint 41/42 HOLD. Novo workflow 10 fixa os cinco ZIPs por SHA-256, reconcilia estilos do mesmo snapshot, decodifica instruções/transferências com Capstone e cruza SQLite com 2 MethodLinks env, 3 candidatos de outros receptores, 11 descritores Recordset e 12 command-only. Não confundir metadata com def-use; 23 DSX permanecem inconclusivos. Próximo: validar relatório CFG, seguir destinos fora do corpo, rastrear 6606D4F3 e produtor 0040D8FC, confirmar bases +6F8/+6FC. Nenhuma equivalência promovida.


## 2026-12-14 — Marco 05: proveniência local e janela IStream
[Relatório](../34_P0_RECEIVER_PROVENANCE/README.md), [checkpoint](../21_RECOVERY_CONTROL/p0_receiver_provenance_checkpoint.json). Recortes originais desassemblados por objdump. 66006E4D e 660C7FFE chamam 66006E9E; wrapper 660C7FC2 raiz local arg1+18h, tabela candidata 6601A0B4. Janela 6607CBDE estendida até 6607CD99, blocos de cópia 2/4 bytes identificados; QI IID_IDispatch, slot 6606D4F3 raiz arg2. Workflow 32 pendente de readback. 23 DSX, identidade dos receptores, ownership, 0040D8FC e MethodLinks +6F8/+6FC continuam abertos. Próximo: rastrear chamadores/writers de +1Ch, tabela 6601A0B4, produtor contexto+28h e argumento 2 de 6606D4F3. Sem promoção de equivalência.

## 2026-12-14 — Marco 05: confirmação CFG e produtor +1Ch
Workflow 32 PASS (49399132125 / artifact 16811972110): 177 instruções, 201 arestas, zero stops em 6607CBDE. Nova revisão objdump: 660069A0 instala 6601A098 em objeto+4 no site 660069AA, slot +1Ch -> 660C7FC2; inicializa campo +1Ch em zero; 66006A6A escreve arg2 após call +4, 66006A6D publica objeto. Fábrica 66006944 chamada em 660068E8 com segundo argumento [EBP+0Ch]. Nova CI pendente; identidade dinâmica, MethodLinks, produtor HGLOBAL, receptor +30h e 23 DSX ainda pendentes. Próximo: rastrear origem arg2 e demais writers, ownership, descritor e chamadas indiretas. [Relatório](../34_P0_RECEIVER_PROVENANCE/README.md).

## 2026-12-14 — readback do workflow 32 (revisão 2)
PASS 49399465100 / job 152044986589 / artifact 16812068040, 9821 bytes, SHA-256 publicado 15114912620651b1e2fa53393fa66be8a29dac2ed71ec33ed34aa751e3ca57be (ZIP não recalculado). 16 locks, 11 CALLs, 33 candidatos rel32, inicializador 0 stops, CFG IStream 177 instruções/201 arestas/0 stops. 122 ponteiros MethodLinks, 23 DSX pendentes. Proveniência local melhorada, identidade/ownership global, bases MethodLinks e produtor HGLOBAL não certificados. Checkpoint oficial atualizado; sem alteração de status funcional. Próximo: origem do arg2 de 66006944 e 6606D4F3, QI do objeto publicado, writers alternativos +1Ch e vínculo com 0040D8FC.

## 2026-12-14 — Marco 05: cadeia de criação e SAFEARRAY
[Relatório](../34_P0_RECEIVER_PROVENANCE/README.md). Original PE: 660067AC instala 6601A020; 660067CC -> 66006880 -> 66006892 -> 66006944 -> writer 66006A6A. Para este caminho de criação o receptor tem slot +14h -> 6600749B (RET 10h), ainda sem prova de chegada ao call residual 6601FC19. 6605AF0C chama 6606D477 (6606D4F3 usa arg2, que vem de [EBP+8] do caller 6605AE3D). 6607D117 estendido até 6607D272; quatro imports SAFEARRAY correlacionados com exports originais OLEAUT32. CI revisão 3 pendente; 23 DSX, MethodLinks, ownership e HGLOBAL ainda abertos. Próximo: provar publicação/consumo da instância e caminho alternativo de 6600672E; rastrear 66064895 e 6602A444; identificar produtor [contexto+28h] e ligação 0040D8FC.

## 2026-12-14 — readback revisão 3 e produtor HGLOBAL local
PASS 49401841919 / artifact 16811429399: 27 locks, 16 CALLs, 130 instruções/0 stops no leitor 6607D117, quatro exports SAFEARRAY. Erro anterior de escape NUL corrigido. Revisão 4: 6607C43C instala 6602A438, attach 6607C459 publica stream +4; 6607CDDC -> 6607C97B, GlobalAlloc 6607CA2C, writer +28h 6607CA34, Read +0Ch em 6607CA4A, buffer +18h em 6607CA58. GlobalFree 6607CA6F/6607C4A1, ownership local do buffer identificado; descritor 0040D8FC e stream fonte +4 não ligados. CI revisão 4 pendente. 23 DSX/MethodLinks/receptores globais continuam pendentes. [Relatório](../34_P0_RECEIVER_PROVENANCE/README.md). Próximo: rastrear chamadores 66079FD2/6608AC44, attach 6607C459 e produtor da interface +4 até 0040D8FC; confirmar 6601FC19 e 6606D4F3, MethodLinks e DSX.

## 2026-12-14 — Readback revisão 4
PASS 49402229833 / job 152054861378 / artifact 16814360844, 15915 bytes, SHA-256 publicado f58b8cd648892955392b91b5da2f011fe6fcf255a1c44d593f9c0b70964a8007 (sem recálculo independente do ZIP). 33 locks, 21 chamadas diretas, 90 instruções/zero stops no produtor HGLOBAL 6607C97B; 177/201/0 no CFG IStream, 130/0 no leitor SAFEARRAY, três imports nominais. Produtor local confirmado, vínculo com descritor 0040D8FC não comprovado. Observação adicional bruta para próxima revisão: 66079FCA/6608AC3C chamam attach 6607C459 com segundo parâmetro 0, primeiro [EBP+0Ch] e contexto local; entradas 66079FB4 (ponteiro 6602A404) e 6608AC26 (ponteiros 6602B5BC/6602B914/6602C31C; CALL 66088AA5), sem promoção ou CI destes novos recortes. Próximo: rastrear produtores do argumento de stream, confirmar 6601FC19 e 6606D4F3, descritor 0040D8FC e bases MethodLinks +6F8/+6FC. 23 DSX permanecem pendentes; sem execução VB6 ou equivalência.


## 2026-12-14 — Marco 05: origem do descritor e storage externo
[Relatório](../35_P0_STARTUP_STORAGE/README.md), [checkpoint](../21_RECOVERY_CONTROL/p0_startup_storage_checkpoint.json). Entry 0040CC20 -> ThunRTMain (ordinal100), header 0040CEAC -> 6600357C/66003634/6600386D/660079C3/66007A6B/66007BDA/66008D68; header+44h=10, +4Ch=0040D8AC, segundo descritor 0040D8FC. Tipo6 seleciona 7, fábrica 6606DAF0 instala 66029B40, +30h -> 6606DF91; descritor guardado +20h, case6 6606E054 consulta CLSID+30h e publica child+74h. Storage externo 66088A41: StgOpenStorage e OpenStream CONTENTS -> 6608AC26; cinco tabelas e instaladores. Child 660A5D65 -> 6605AE3D -> arg2 6606D477; identidade vtable pendente. Workflow33 pendente. Próximo: consumidores child+74h e descritor+20h, +48h até MSDERUN Load, coleção +34h, MethodLinks +6F8/+6FC e 23 DSX. Sem promoção de equivalência.

## 2026-12-14 — readback workflow33 e fechamento seletivo
PASS 49407440985 / artifact 16816740542, 32 locks, 27 CALLs, 5 instaladores; raiz 0040D8FC e CONTENTS externo confirmados. Revisão 2: correção da polaridade de 660A5D65, bit1 child+26h SETADO seleciona, nulo/bit limpo pula; corpo até 660A5D94. Ramo tipo6 inclui bloco comum e epílogo. 6606DA5B percorre lista contexto+0C4h, GUID +84h..+90h e tipo byte[registro[0]+37h] = 20h; 66008A7E consulta/associa registros. CI revisão 2 pendente, não promove identidade do receptor, vínculo IStream/0040D8FC, MethodLinks ou DSX. Próximo: writers de registros do tipo 20h, consumidores child+74h e descritor+20h, produtor +48h e ligação MSDERUN.

## 2026-12-14 — readback revisão 2 startup/storage

## Readback revisão 2 — PASS
Workflow 49407748569, job 152074414809, artifact 16817160633, 12242 bytes, SHA-256 publicado 5fc7f80b19b6feb0e96aba05f236d5b9e402985087cd4ac772901421e34c6147 (ZIP não recalculado). 33 locks, 35 CALLs, cinco instaladores. CFGs tipo6 52 instruções/51 arestas/zero stops, child 19/22/0, lookup GUID 55/62/0; prefixo 66008A7E 49/52/3 saídas frias 6601DE80/6601DE88/6601DE92. 122 MethodLinks, 23 DSX. Reconciliação histórica: a cadeia de startup já estava documentada em REVISAO_DE_STARTUP_KIND7.md; esta revisão consolida e automatiza sua validação, confirma import ordinal/export do thunk, enumeração dos dez registros, célula do switch e caminhos de storage externo. Não contabilizar como recuperação funcional nova de todo startup. Observação adicional de bytes, fora do gate desta CI: 6606E185/6606E20C/6606E28A chamam 6606E2DF. Este retorna antes de ler payload quando [descriptor+44h]==0, valor do registro original 0040D8FC (já documentado em REVISAO_DE_COMMON_CONSTRUCTOR.md). Priorizar consumidores alternativos: 66068E7B->66068EFE, 66068F65->6606E3BC, 66008A3F/6600899A, producers de registro tipo20h e campo child+74h, ramo não nulo de 660099B4. Provar ligação +48h até MSDERUN::Load, não inferir destino de 6606D4F3, MethodLinks +6F8/+6FC ou DSX por semelhança de estrutura. Sem promoção de equivalência.


## 2026-12-14 — Marco 05: associação, fábrica tipo20h e auditoria DSX
[Relatório](../36_P0_ASSOCIATION_FACTORY/README.md) e checkpoint p0_association_factory_checkpoint.json. Três ramos frios 6601DE80/88/92, busca 66008A3F e inserção 6600899A relidos. 66068EFE tipo20h converge a 6606E3BC e 660099B4; arg2 não nulo tag20h seleciona 6601BA84->6604DE99, subinterface +1Ch final 660289D0, slot0 6604F2D3 e +8 6604DF57. Prova condicional, não identidade global. Gate 6606E2DF exclui payload DE para +44h=0; MSDERUN Load ainda sem produtor, MethodLinks públicos candidatos. Nova auditoria DSX por CFG/constantes sem promover candidatos; workflow34 pendente. 23 DSX intactos.

## 2026-12-14 — readback workflow34 e vínculo do owner
PASS 49416066667 / artifact 16820086622: 31 locks, 22 CALLs, 4 JMPs, 10 CFGs sem stops. 142 roots, 309 helpers, 15/15 controles positivos, zero IDs pendentes no filtro; 23 DSX não resolvidos. Gate 6606E2EC corrigido. Correção semântica 6601DE80: restaura ESI nulo, pula criação, EDI chave original. Revisão2: 66009BF6 -> 6601BB32 salva entry, 6601BB75 lookup, 6601BB8D salva antigo +1Ch, 6601BB92 grava owner ajustado (condicionado). 66078009 consulta tag13h e cria registro condicional. CI pendente, identidade global e vínculo 004283EC permanecem abertos. Próximo: 66009675, 66078674, relação +1Ch, produtores do stream DE, MethodLinks e DSX. [Relatório](../36_P0_ASSOCIATION_FACTORY/README.md).

## 2026-12-14 — readback revisão 2 association/factory

## Readback revisão 2 — PASS
Run 49416527052, job 152105422052, artifact 16821700511, 18396 bytes, SHA-256 publicado b44fb97e22a602fc1594dc5ae421d1a81ad33bc080291201a4fe06f5e2e19b1f (ZIP não recalculado independentemente). 37 locks, 35 CALLs, 4 JMPs; 12 CFGs, 844 instruções e 916 arestas agregadas, zero stops (contagens por função, não total global deduplicado). Inicializador 66009BF6 91/101/0, helper 66078009 80/86/0. Patch do vínculo +1Ch validado nos bytes, identidade do registro efetivo não demonstrada. DSX: 142 raízes, 309 sites, 15/15 controles, zero observações dos pendentes no filtro, 23 mantidos. Próximo: 66050CA9->6600965C->66009675 (seleção por arg &7, busca via slot +10h, comparação +14h; corpo frio ainda a validar), 66078674, consumidores do backlink 6601BB92, stream fonte do recurso 004283EC, MethodLinks públicos, 23 DSX. 1–5 fechados estaticamente; 6–8 caminhos condicionais; 9–11 pendentes sem promoção funcional. Nenhum PE/COM/VB6 executado.


## 2026-12-14 — sequência P0 ordenada: registro de thread e QI
[Relatório](../37_P0_THREAD_REGISTRY_QI/README.md), [checkpoint](../21_RECOVERY_CONTROL/p0_thread_registry_qi_checkpoint.json). 66050CA9->6600965C->66009675: GetCurrentThreadId, oito buckets, produtor 66050CB5/66007F35, inserção 66007E51, vtables 66019340/66028AE8 slot10->6600355B. 66078674 layout e registro tag13h; 14 candidatos CALL 66050CA9 classificados e consumidores diretos +1Ch rastreados. QI 6604DF57 onze IIDs fixos; se tag20h, fallback rejeita _HDataEnvironment. Instância/identidade efetiva ainda não demonstrada. CI pendente. Objetivos1–5 tratados estaticamente, 6 parcial; não avançar 7–11 até resolver 6. Fila 23 DSX, MethodLinks e equivalência sem promoção. Próximo: rastrear QI da instância externa publicada pela fábrica 6606E3BC, confirmar a interface real e sua relação com a entrada DE antes de prosseguir.

## Readback workflow 35 — PASS
Run 49420802917, job 152120397326, artifact 16824471285, 12321 bytes, SHA-256 publicado 1efe110c8e60e75a76e67730162201ad5dfa337ba4a8015c391c046972068a58 (ZIP não recalculado). 32 locks, 22 âncoras semânticas, 34 CALLs, seis células de tabela, 14 candidatos de chamador direto, 14 CFGs com 597 instruções e 673 arestas agregadas, zero stops e sem esgotamento de orçamento. QI 6604DF57: 251/311/0, onze IIDs. Objetivos 1–5 tratados no escopo estático documentado, 6 parcial: identidade da interface na instância Sorteio não verificada; 7–11 não avançados em respeito ao gate sequencial. Nenhum PE/COM executado, sem equivalência; 122 MethodLinks e 23 DSX preservados. Próxima fronteira: provar o objeto COM externo retornado pela fábrica 6606E3BC, suas interfaces e vínculo com a entrada DE, incluindo QI delegado 6604E1AC quando aplicável. As revisões históricas de MSDERUN descrevem a fábrica original e o construtor; não substituem prova da instância efetivamente usada.

## 2026-12-14 — objetivo 6: fábrica e QI do MSDERUN original
Cadeia condicional classe original: CLSID 0040D8FC+30h == 57212540; callback 57204458 -> construtor 572044AF, IUnknown não delegante base+0Ch 57212998, IDispatch base+3Ch 57212740, IPersistStreamInit base+48h 572126A0. Correção: 57204C4C é IPersistStreamInit::Load, não _HDataEnvironment::Load; 57212778 é tabela principal, não IStream. _HDataEnvironment direto rejeitado por 57204A04->5720797B->572073F5->57207F5C. 6606E3BC usa CLSID em registro+84h ou [registro+4]+84h; identidade efetiva do alias e servidor COM ainda sem prova. Objetivo6 continua parcial, 7–11 não avançados. CI pendente. Próximo: rastrear [registro+4], produtores da lista de GUID/tag20h, e comprovar qual classe é efetivamente pedida.

## Readback MSDERUN revisão 2 — PASS; ajuste revisão 3
Run 49421895725, job 152124196469, artifact 16824722114, 21588 bytes, SHA-256 publicado 566d3dc9cc27af0daaf80694990b86ff9c354f0ccb19af7bdd404c9f73f23966 (ZIP não recalculado). 18 locks, 10 edges, oito células, sete âncoras; 13/14 CFGs sem stops. QI classe 130 instruções/151 arestas/zero stops; não delegante 31/32/0. Única fronteira artificial em 57208878, limite de construtor fábrica corrigido para 5720887C. Novo CFG do construtor não delegante 572072FF e store 57207314; scan bruto de todas as seções do runtime não encontrou CLSID DataEnvironment, o que não exclui obtenção de TypeLib/registro ou construção dinâmica. Revisão3 exige zero stops de todos os CFGs e repete a verificação; CI pendente. Objetivo6 segue aberto: alias e servidor real não comprovados. Não avançar 7–11.

## Readback revisão 3 — PASS; revisão 4: proveniência do receptor IDispatch
Run 49422124478, job 152124988481, artifact 16825222257, 21789 bytes, digest publicado f32122a280ec65d9caf49c3f6b474d8d3eb91f442215bc80f1df2150763be474 (ZIP não recalculado). 19 locks, 10 edges, oito células e oito âncoras; 15/15 CFGs, 572 instruções, 610 arestas e zero stops. Construtor 572072FF instala IUnknown em 57207314.

Nova desmontagem objdump do runtime: 660CAA2C/35 escreve &local[EBP-8] em request+18h e &local[EBP-0Ch] em request+1Ch. 660CAA50 chama 66068D85; match de host 66068E7B -> 66068EFE, e ramo tipo20h -> 6606E3BC. No caminho GUID request+8 não zero e sucesso, 66068FCD publica host interno +78h via request+1Ch; 66068FD5 publica ponteiro externo da fábrica via request+18h. 660CAAA2/5 repassa os dois locais como arg4/arg3 para 660CAC71 (CALL 660CAAAE). 660CACD1..DD faz QI(IID_IDispatch 66030710) de arg3, grava resultado em objeto associado+10h; 660CACFD..660CAD09 faz QI de arg4 se não nulo, grava em +18h. Portanto o receptor externo condicional é rastreável até a interface IDispatch publicada, separado do host interno. A classe concreta do receptor ainda depende de [registro+4] e do servidor COM efetivamente carregado. CI rev4 pendente; não promove objetivo6 nem 7–11. Próximo: provar alias [registro+4] e produtor dos registros tipo20h.

## Readback revisão 4 — PASS
Workflow 49422417448, job 152126006246, artifact 16825212497, 21824 bytes, SHA-256 publicado adb6487810fb1ec1caf556b0029427ff665cdb43fc8d6e6230bd1de01e34c6a5 (ZIP não recalculado). 22 locks, 10 CALLs MSDERUN + quatro CALLs MSVBVM60, oito células, oito âncoras MSDERUN + cinco âncoras runtime. 15/15 CFGs, 572 instruções/610 arestas/zero stops, agregadas por função. Publicação condicional de IDispatch externo +10h corroborada; classe concreta permanece dependente do registro+4 e servidor efetivo. Para preservar a custódia, o relatório histórico de TypeLib foi restaurado byte a byte; sua errata permanece documentada neste relatório corrente. Objetivos1–5 preservados; 6 parcial, 7–11 não avançados, 23 DSX, 122 MethodLinks preservados. Nenhuma execução do PE/COM, sem equivalência.

## 2026-12-14 — objetivo 6: origem dos registros externos e cache
Header+46h=12, +50h=004131A0. Dois registros DE 004131A0/004132D0, normalized +38h, CLSID original, 6610E410/tag20h, 6605BADB copia GUID ao +84h. Alocação zero inicial, não prova alias +4h no uso. Cache 6600C165/6600C194/6605BD62 usa pares de chave ponteiro/valor e não modifica alias do metadado. 6606E455 seleciona CLSID original se alias nulo; 6606E3EE seleciona alias+84h caso contrário. Próximo: prova do alias no ponto de uso e identificação do servidor COM efetivo. Objetivo6 parcial, 7–11 não avançados, CI pendente.

## Readback revisão 5 — PASS
Run 49425859051, job 152137911816, artifact 16826288023, 28222 bytes, SHA-256 publicado 7a8eebcd558d8383242700b89875daadc083ee01ecf1334bb2de3e4688a3177e (ZIP não recalculado). 22 locks, 16 chamadas diretas, 17 âncoras, seis CFGs 346 instruções/365 arestas/zero stops. 12 registros externos, dois com CLSID DE, ambos 130h bytes; cópia de GUID+84h e template 6610E410/tag20h. Cache de fábrica por identidade de ponteiro comprovado. O cabeçalho e caminho original do DLL são evidência de configuração de compilação, não confirmação do módulo carregado pelo Windows. Nenhum registro Windows ativo, dump de processo ou VM VB6 disponível nesta revisão. Não promover ausência de alias após a inicialização; primeiro objetivo aberto 6, objetivos 7–11 não avançados, 23 DSX e 122 MethodLinks preservados.

## Revisão 6 — bancada dinâmica isolada (objetivo 6)
Adicionados probe x86 do DllGetClassObject/CreateInstance/QI e observador do processo original por eventos de debug. Os três blobs originais são fixados; o observador instala breakpoints apenas no runtime com blob correspondente: 6606E3D1 (alias e CLSID), 66068FD5 (publicação), 660CACDD/DF (QI e retorno). Gate exige mesma thread, mesma publicação/receptor, IID_IDispatch, HRESULT S_OK e vtable rebased 57212740 no MSDERUN original efetivamente carregado. A execução é em runner descartável, sem credenciais de banco e com bloqueio de saída dos processos de teste; não registra os demais controles legados. A bancada não certifica instalações de terceiros e pode não alcançar os alvos por dependências ausentes. CI e evidência dinâmica pendentes; objetivo6 segue aberto, 7–11 preservados. Nenhum dado de banco foi incluído no repositório público.

## Readback bancada Windows x86 revisão 1 — PASS de infraestrutura, prova semântica parcial
Workflow 49429249161 / job 152149755012 / artifact 16827693332, 1027 bytes, SHA-256 publicado cdf1a46d4d456e8cb11234a1244206075aac56d879d80d77cc6cbf255b33b7e5 (ZIP não recalculado). Probe direto do MSDERUN original: CoInitializeEx, DllGetClassObject, CreateInstance S_OK; IUnknown 57212998, IDispatch 57212740 (delta 30h), IPersistStreamInit 572126A0 (delta 3Ch), _HDataEnvironment E_NOINTERFACE. Execução real Sorteio.exe e MSVBVM60 originais confirmada pelos blobs dos módulos. Um QI em 660CACDD retornou S_OK com IID_IDispatch, receptor vtable 6601ACF0 e saída dinâmica 02BA21A8. Nenhuma observação do módulo MSDERUN nem dos breakpoints alias/publicação externa; timeout 45s. Não atribuir essa passagem ao DE.
Objdump dos bytes originais: construtor 66009A5E instala 6601ACF0 no objeto+78h em 66009A9F. Vtable slots 0/4/8 = 6604DEFD/66009DA7/6600CAD7; QI 6604DEFD compara IID_IUnknown em 6601A0F0 e delega os demais IIDs a [[this+4]+1Ch] slot+8 em 6604DF52. 66068EFE seleciona tag20h em 66068F10/14 e chama fábrica 6606E3BC em 66068F65; quando request GUID coincide com 6601AB38 (comparar bytes antes de classificar como zero), 66069002 publica host+78h em request+18h, sem usar a saída externa. Essa é uma hipótese específica para explicar a observação, ainda não um vínculo dinâmico. Revisão2 adiciona breakpoints nesses pontos, captura os sete slots da vtable retornada e enumera janelas do processo isolado para diagnosticar a fronteira de inicialização. Não altera registros do banco nem publica informações do banco. CI rev2 pendente. Objetivo6 parcial, 7–11 não avançados.

## Readback bancada Windows x86 revisão 2 — PASS de infraestrutura, rota interna comprovada
Run 49429604795 / job 152150995156 / artifact 16827863480, 1588 bytes, SHA-256 publicado 309e57e3c302b6cd6659ec2f0b5d39eff25d4918b1fa5b64f1b42ccd9a761af3 (ZIP não recalculado). Probe MSDERUN PASS repetido. Trace de 21 eventos: 6606E054 observou CLSID DataEnvironment; 66068F10 observou tag0Ah, request GUID zero e flags2. 66009A9F instalou 6601ACF0 no host+78h; 66069002 publicou exatamente esse subobjeto, 660CACDD consumiu o mesmo endereço, 6604DF52 delegou a 6604DF57 através de 6601AB70, 660CACDF retornou S_OK e host base (diferença -78h). Vtable dinâmica observada 02C321A8 (endereço não reutilizável), sete slots 6604F3AE/66009D91/6600CAC1/660653E8/66065499/660657F7/66066E6F. 6601AB38 contém 16 bytes zero nos originais; rota interna confirmada, não confundir com objeto externo DataEnvironment. Nenhuma passagem pelos breakpoints 66068F65, 6606E3D1 ou 66068FD5; MSDERUN não observado no processo Sorteio. Ao timeout, janela visível ThunderRT6FormDC intitulada OCORREU UM ERRO INESPERADO!!!, além de Sorteio. Causa ainda não comprovada. Revisão3 observa retorno da busca em 6606E065, registro associado em 6606E088/8D e textos de controles não-editáveis na janela de erro, sem dispensar a janela ou alterar dados. Objetivo6 permanece aberto e sem promoção dos objetivos7–11.

## Readback bancada Windows x86 revisão 3 — PASS de infraestrutura, alias inicial observado
Run 49429958484 / job 152152186612 / artifact 16827589000, 1867 bytes, SHA-256 publicado 47b8d5c7ba40914ec4aafbb9ab89a560597603e9ebf9794a98d5327d2dbf4908 (ZIP não recalculado). 24 eventos. 6606E065 observou retorno não nulo 02DB8258, tag20h, CLSID DE exato, alias+4h = 0; 6606E088 consumiu o mesmo ponteiro, 6606E08D retornou 1 e preservou o registro no entry 02DBC71C. Esses endereços heap são observações de uma execução, não constantes. A rota seguinte observada é tag0Ah/GUID zero, não DE. Ainda não houve passagem pela fábrica externa nem carregamento observado de MSDERUN no processo Sorteio. A janela de erro contém duas caixas de texto e botões; nenhuma interação feita. Revisão4 captura somente números de erro rotulados e categorias pré-definidas, nunca conteúdo bruto das caixas, usando o mesmo isolamento sem credenciais. Não confundir alias zero no lookup com prova no ponto de uso 6606E3D1. Objetivo6 continua aberto, 7–11 não avançados.

## Readback bancada Windows revisão 4 — PASS de infraestrutura, diagnóstico inconclusivo
Run 49430171040 / job 152152926817 / artifact 16828058408, 1182 bytes, SHA-256 publicado 9cd8f5ba3d916854df4c267719bee8272aef25eac8b7eaa1252c705aa4f0d8f8 (ZIP não recalculado). Probe COM PASS repetido. Cinco eventos de processo: registro DE não nulo, tag20h, alias zero, associação 1 e instalação de vtable interna. Timeout de 12s encerrou antes da janela de erro, logo não houve diagnóstico e não se infere ausência de erro. Revisão5 restaura 60s, observa exports originais __vbaError 660CE3D5, __vbaHresultCheck 660D9CDE, __vbaHresultCheckObj 660D9CEC, __vbaHresultCheckNonvirt 660D9D31 (endereços resolvidos pela EAT do blob original), registra somente número, retorno, slot e IID. Adiciona anchors do PE original Main 004ACC40, chamada 004ACCF7 -> 00485DD0, handler Main 004ADB0E e DE 0047B720. Nenhum dado de conexão, nenhuma alteração do banco; não executar contorno de erro. Objetivo6 parcial, 7–11 preservados.

## Readback bancada Windows revisão 5 — falha ADO localizada
Run 49430540035 / job 152154222434 / artifact 16829491393, 1985 bytes, SHA-256 publicado 05bc8dedf707a6502a40c1de731d303bfe6908dbf226f67512ee78996fde4ded (ZIP não recalculado). Probe MSDERUN PASS. Trace 28 eventos: 004ACC40 Main, 004ACCF7 -> 00485DD0; 660D9CEC registra HRESULT 80004005, retorno 004ACE12, IID 00000515-0000-0010-8000-00AA006D2EA4 e slot 50h. Cruzamento com ADO_25_VTABLE_INTEGRAL.csv/ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv identifica Connection15.Open em 004ACDE3 (4 parâmetros, registro 52788). 0041DEB0 é BSTR SQLOLEDB; 004ACD7B configura ConnectionString a partir de 004DC0AC, que recebe GetSetting 00486461/0048646E (Conexao/StrConexao). Literal LOTO em 0041BC08 atribuído condicionalmente ao global 004DC0C4 em 00485EBB. E_FAIL não distingue servidor/configuração/autenticação/provider. Rev6 observa aplicação efetiva e formato da string sem emitir valores, e tenta somente se disponível LocalDB novo no runner, named pipe local, uma linha sintética CadFranquia; exige preflight ADO x86, recusa sobrescrever registro preexistente, limpa configuração/instância de teste. Sem dados reais, sem credenciais, sem conexão Neon/SQL remota; não falsifica licença, versão ou retorno do programa. Não assume disponibilidade do LocalDB nem sucesso da abertura. Objetivo6 parcial; 7–11 preservados.

## Readback bancada Windows revisão 6 — ADO Open local confirmado
Run 49431241906 / job 152156642868 / artifact 16828677085, 3608 bytes, SHA-256 publicado b6714ff94d8031ef10b9fde6bfba2f79030f4ce1eac9a9e30c57ae90bad33119 (ZIP não recalculado). Baseline 13 eventos: GetSetting LOTO/Conexao/StrConexao retorna BSTR vazio, fallback 76 caracteres, Open 80004005. Fixture LocalDB/named pipe x86 preflight PASS, GetSetting/ConnectionString 140 caracteres de teste, Open S_OK em 004ACDE6 e 004ACF65 alcançado. 34 eventos; novo HRESULT 80040E37 em Recordset15.Open 00489EE4, retorno 00489F19, IID 0000050E-0000-0010-8000-00AA006D2EA4 slot A0h, procedimento basSenhaMes. BSTRs originais 0041CAD0 _TabCod, 0041CAE4 SELECT * FROM, 0041CB08 WHERE Chave = 'Cd_Meta'; consulta ao catálogo (somente leitura) confirmou estrutura CHAVE varchar(50) NOT NULL, ULTIMO varchar(50) NULL. Nenhuma linha/valor de autorização consultado, copiado ou criado. Rev7 acrescenta somente tabela vazia em LocalDB descartável e encerra trace no retorno de Recordset.Open antes da avaliação da autorização; não falsifica senha, licença ou Cd_Meta. A prova independente da classe agregada usa CoGetClassObject e IUnknown externo de teste, sem executar a proteção da aplicação; não equivale ao receptor concreto do Sorteio. Objetivo6 parcial; 7–11 preservados.

## Readback bancada Windows revisão 7 — agregação COM e consulta SQL aprovadas
Run 49432628680 / job 152161377559 / artifact 16829567533, 3474 bytes, SHA-256 publicado 2d85d47c9cedf96acbcbf30b878e52f48393c62e66e6b1c79d0b539d6b5cb53c (ZIP não recalculado). CoGetClassObject e CreateInstance agregado S_OK; módulo carregado corresponde ao blob MSDERUN original, IUnknown interno 57212998; IDispatch 57212740 e IPersistStreamInit 572126A0 retornam exatamente o controlling IUnknown externo no QI(IUnknown); _HDataEnvironment E_NOINTERFACE; contadores outer QI=2/AddRef=2/Release=4, referência final 1. Prova independente, não a instância Sorteio. Baseline 13 eventos, Open 80004005; fixture 16 eventos, Connection15.Open S_OK, 004ACF65 alcançado, 00489EE4 Source VT_BSTR=8 com 45 caracteres corresponde à consulta _TabCod por Cd_Meta; Recordset15.Open retorna S_OK em 00489EEA. Tabela criada vazia apenas em LocalDB (0 linhas), schema confirmado por catálogo Neon em transação read-only. O trace terminou deliberadamente no retorno antes da avaliação de autorização; nenhuma senha, licença ou registro de autorização foi obtido, criado ou alterado; nenhum banco de produção usado. Objetivo6 permanece parcial: para observar 66068F65/6606E3D1/66068FD5/660CACDD na rota externa do próprio Sorteio, é necessário ambiente de teste devidamente autorizado que conclua a inicialização normal. Objetivos7–11 não avançados; 23 DSX permanecem pendentes.


## dbBingo MDF original — auditoria de catálogo e cruzamento Neon (14/12/2026)
Arquivo fornecido pelo usuário: dbBingo.mdf, 2.359.296 bytes, SHA-256 4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af. SQL Server 2008 R2 (versão interna 661), 288 páginas de 8 KiB, 177 tabelas e 1.279 colunas (527 NOT NULL / 752 nullable). Fingerprint normalizado completo 0fbb925807214ee58777e5afb6c0614a; comparação read-only com Neon main dbbingo resultou em correspondência exata de nomes, ordem, tipos, dimensões, precisão/escala e nullability. O catálogo sysrowsets/sysallocunits aponta 177 rowsets de usuário, estimativa total de linhas 0 e 0 páginas de dados de usuário; portanto o MDF é evidência de schema, não fonte de registros operacionais. O catálogo lista um arquivo de log separado dbBingo_log (104 páginas), mas somente o MDF foi fornecido; não foi tentado attach/recovery/DBCC CHECKDB. Objetos de usuário são 177 U; não há P/V no catálogo, portanto não se recuperam corpos de procedures/views desse arquivo. Os nomes iniciados por view_ são objetos U (tabelas), não views. Neon possui 788 CHECK guards (527 nullability emulation, 261 numeric-range); preservá-los e classificar a semântica, sem tratá-los automaticamente como regras originais. Nenhuma linha de usuário, senha, PII ou segredo foi exportado; nenhuma escrita foi feita no Neon.

Crosswalk DSX adicionado: subset de 9 tabelas/109 colunas, script e workflow CI. Esperado: 23 pendentes (11 com Recordset, 12 command-only), 18 SQL a confrontar com schema e 5 chamadas a procedures sem corpo no MDF. Status de CI PENDENTE neste commit; schema-match não prova receptor COM nem promove DSX a resolvido. MétodoLinks +6F8/+6FC, produtor IStream 0040D8FC e receptor externo permanecem pendentes. Primeiro objetivo P0 não fechado: 6.


## Correção do inventário DSX — classificação confirmada pelo CSV original
A primeira execução do crosswalk leu os 23 IDs pendentes diretamente de DSX_CALL_COVERAGE.csv, DSX_COMANDOS_COMPLETO.csv e DSX_PENDENTES_PRIORIDADE_V2.csv. A distribuição real é 17 comandos SQL e 6 chamadas a stored procedures (não 18/5), mantendo 11 Recordsets declarados e 12 command-only. A primeira execução encontrou 17/17 SQL compatíveis com o subset do MDF, zero tabela/coluna ausente e zero divergência de placeholders; falhou somente na asserção de distribuição esperada, agora corrigida para 17/6. CI de confirmação pendente. Os 23 continuam sem promoção runtime.


## Readback CI crosswalk MDF × DSX — PASS_SCHEMA_ONLY
Workflow 49441556070 concluído PASS; job schema-crosswalk; artefato 16833189487, 1.680 bytes, SHA-256 2588fd73dbfeaff02489c298e0a6c9e1da92236560785368e69d49fe3e8c06a2. CSVs originais reconciliados: 23 IDs pendentes = 11 com Recordset + 12 command-only; distribuição correta = 17 SQL + 6 stored procedures. Os 17 SQL foram confrontados com o schema original do MDF (9 tabelas/109 colunas): 17/17 compatíveis; 0 tabelas ausentes, 0 colunas qualificadas/DML ausentes e 0 divergências de placeholders. O MDF contém 0 corpos de stored procedures; as 6 chamadas mantêm apenas assinatura DSX. A prova é estrutural: 0 novas chamadas DSX confirmadas, 0 receptores runtime confirmados e 23 pendentes permanecem sem promoção. Próxima fronteira: rastrear callsites/receptores e recuperar corpos SQL fora do MDF.


## MSVBVM60 — revisão de orçamento 3
A execução 49441018140 preservou a custódia histórica (PASS), mas a etapa Ghidra terminou com exit 124 exatamente no limite externo de 260s, antes de salvar o projeto; shards foram corretamente ignorados. Revisão 3 amplia a análise por arquivo para 600s e timeout externo para 620s, mantendo 16 shards/120s. Não há promoção sem projeto persistido e readback dos artefatos.


## MSDERUN / recurso embutido — vínculo estático de persistência confirmado
Batch disassembly run 49441450622: artefato MSDERUN disassembly 16834495467 (1.729.304 bytes; SHA-256 0dafbc9df6eeca8398c7ff477e65fc07648ed8300cd1c0f93fd40938119bb54d), funções/CFG 16834820379 (30.697 bytes; SHA-256 5d76a6f7af7c177dc1f024fc59ca6ff08c09d085eee9dcfdede4bfd03e6f4b85). Vtable +4C 57212678: _HDataEnvironment.Load=57204EA7 e Init=57204F62. Vtable +48 572126A0: IPersistStreamInit.Load=57204C4C. O loader oculto abre IStorage::OpenStream no slot +10 com nome UTF-16 RuntimeSaveStream e modo 10h (57204EBF), chama IPersistStreamInit::Load no slot +14 (57204ED3) e libera o stream (57204EDE). O parser IPersistStreamInit::Load lê 12 bytes por IStream::Read (57204C63), compara magic 27083417 (57204C6E) e versão 00020001 (57204C77). No Sorteio.exe, descriptor 0040D8FC aponta por 0040D944 para recurso 004283EC; cabeçalho em 0042848F contém magic 27083417, versão 00020001 e tamanho 00003BD8; conBingo começa em 004284AB. Vínculo de formato estático confirmado, não callsite runtime. TypeLib argc de Load=3/Init=1 diverge dos destinos (ret8/ret0C); não corrigir por inferência. Workflow Ghidra focado criado para decompilar os três alvos. Primeiro objetivo não encerrado continua 6; 23 DSX continuam pendentes.


## Retomada — auditoria MethodLinks e persistência
Workflow 49451349599 / job 152225343709: etapa estática PASS_STATIC_RESOURCE_STREAM_FORMAT, artefato 16838047305 (1889 bytes, SHA-256 publicado 366bd2c93738d409de69ccc4664702b59e41b348816abdd90e117aecd94590f6; ZIP não rehashado). Ghidra não iniciou por diretório de projeto ausente; corrigido mkdir, nova execução pendente. MSVBVM60 run 49441848909: exit 124 no limite 620s; não promover recuperação semântica. MethodLinks: ObjectInfo 0040EDDC+68 aponta 0040F1A8; os dois thunks 0040F878/0040F885 saltam para 0047ACD0/0047B890. Base aritmética candidata 0040EAB0, zero referências DWORD literais. Busca FF /2 com disp32 +6F8/+6FC retorna três candidatos em 0048D845 (+6FC, IID literal 0041CBC0), 004D9256 (+6F8, IID literal 00422BAC), 004D930C (+6FC, IID literal 00422BAC). Nenhum usa o IID default de envJogoBingo (00428401); isso não exclui chamadas por registrador nem QI delegado. Auditoria automatizada preparada, CI pendente; não promove base nem receptor. Objetivo6 permanece parcial; 23 DSX pendentes. Nenhuma alteração de autorização, banco ou binário original.


## 15/12/2026 — correção de identidade COM e readback CI
A vtable 57212678 é IPersistStorage (IID 0000010A-0000-0000-C000-000000000046), não _HDataEnvironment. Prova independente dos slots: bytes originais em 57213060 = 0A01000000000000C000000000000046; QI 57204B63 = 390D60302157751B6A10BF603021575933DBF3A6750D8BCA83C24C compara o GUID e seleciona objeto+4C; construtor 57204517 = C7464C78262157 instala a tabela. Dez slots confirmados nos bytes, incluindo +24 HandsOffStorage. Load +18=57204EA7 ret8 (this,IStorage*); Save +1C=57204F62 ret0C (this,IStorage*,BOOL) retorna E_NOTIMPL. InitNew +14=57204E9C ret8; SaveCompleted +20=57204F6A ret8/E_NOTIMPL; HandsOffStorage +24=57204C31 ret4. A aparente divergência de ABI era atribuição indevida da TypeLib de outra interface. O IID oculto permanece documentado, mas seu destino nativo não está provado. Ver DE_MSDERUN_IPERSISTSTORAGE_VTABLE.csv; CSV HIDDEN anterior é hipótese refutada. Referência de ABI: https://learn.microsoft.com/en-us/windows/win32/api/objidl/nn-objidl-ipersiststorage. O vínculo estático RuntimeSaveStream -> IPersistStreamInit::Load e cabeçalho do recurso permanece válido; produtor efetivo e instância do Sorteio não observados.

CI 49451609428/job 152226177845: 29/29 verificações do validador anterior PASS, Ghidra e arquivos obrigatórios PASS, artefato 16838342012, 6635 bytes, SHA-256 publicado fac3a6ce3714f8dbbfbe18764f9be46c317aa93c348b18d77a1b41b2a5ac322f; não implica identidade da interface (os antigos testes de slots eram tautológicos). CI 49451609503/job 152226178245: 122 ponteiros/10 objetos PASS; 3 candidatos FF /2 disp32, nenhum com IID default de envJogoBingo; base 0040EAB0 não demonstrada. Artefato 16837509855, 730 bytes, SHA-256 publicado 7608d530494a645f5848dec5a7284b401d4fe3b5b0091c97a867a34bf3e9f383. ZIPs não rehashados. Validador corrigido nesta revisão, CI nova pendente. Primeiro objetivo não encerrado 6; 23 DSX pendentes; nenhuma promoção runtime ou alteração dos binários/banco/autorização.


## 15/12/2026 — readback corrigido e reparo da custódia COM
Run 49456281299/job 152241992817 PASS, 30/30 verificações estáticas; artefato 16839779956 (6694 bytes, SHA-256 20bf8e0dae7477980398344e2064c1c67506c8d35fea4976782cf7ff838c5207 recalculado do ZIP). Ghidra decompilou 57204EA7 (65 bytes), 57204F62 (8) e 57204C4C (592) com rótulos corrigidos IPersistStorage/IPersistStreamInit. 49456281315/job 152241992563 PASS, artefato 16838559785 (730 bytes, SHA-256 4c86107f66ad0e86526a42fbb533e1cd4dece667266f310d0dfa5cf48e5cfbbf recalculado), 122 ponteiros/10 objetos, 3 candidatos disp32 e zero IID default DE; base permanece não confirmada. Grafo COM 49456254666/job 152241904244 falhou em historical evidence changed. Artefato histórico 16774104126 rehashado e SQLite contém hash original e4f2a4aa551fe3b1d04d8a7935f24d0e86abc8e602b91fa76939f02387c74a4b para REVISAO_DE_METHODLINKS_INIT.md. Restaurado blob histórico 871bfbd9c36dacbc42ec9287d8b7f786934d35f9, revisão integral preservada em REVISAO_DE_METHODLINKS_INIT_REV2.md; sem afrouxar validação de custódia. Nova CI do grafo pendente. Objetivo6 permanece primeira fronteira aberta; nenhuma promoção de receptores, DSX, base MethodLinks ou callsite runtime.


## 15/12/2026 — grafo COM revalidado e prólogo do payload MSDERUN
Run 49461054634, job 152257923397, PASS após restauração do documento histórico em cc4f8e8; artefato 16841054219, 33.996.552 bytes, SHA-256 publicado 5b12732b6f8b277844de582a1e98f72b973da33a4bfa763b823abe84aa441af6 (ZIP ainda não recalculado). 124.538 chamadas, 19.656 candidatos de slots, 505 sobreposições históricas, 42 checkpoints, 0 novos receptores/DSX. Readback do Ghidra 16839779956, hash recalculado, confirma em 57204C4C leitura de 12 bytes, alocação do tamanho declarado, segunda leitura, quatro DWORDs iniciais e três grupos de contagem. Bytes originais de Sorteio.exe blob 5019e05: prólogo 0042849B = 00000000/00000001/00000022/00000000; payload declarado 3BD8h, fim exclusivo 0042C073. Inventário DE_DSX_EMBEDDED_RUNTIME_MAP.csv: 35 entradas (conBingo + 34 comandos), primeira 004284AB, última 0042BF2D. A concordância suporta 1 entrada de conexão e 34 de comandos; terceira contagem zero (sem inferir tipo do grupo). Parser chama 572030D7 para segundo grupo e 5720306C para terceiro. Adicionadas cinco verificações de prólogo e inventário ao validador original; CI pendente. Não há prova de desserialização bem-sucedida em execução, MethodLinks base continua candidata, objetivo6 permanece aberto e DSX 11/34. Nenhum dado operacional ou autorização alterado.


## 15/12/2026 — readback independente do grafo COM restaurado
Artifact 16841054219 (33.996.552 bytes), SHA-256 5b12732b6f8b277844de582a1e98f72b973da33a4bfa763b823abe84aa441af6 recalculado; CRC integral PASS; PRAGMA integrity_check=ok; 413 evidence_files, 124538 com_global_calls, 19656 com_global_slot_candidates, zero linhas receiver_confirmed=true. Jobs global 152257923397 e graph 152257923719 concluídos com sucesso. Custódia restaurada sem alteração de binários. Objetivo6 continua parcial; 23 DSX pendentes, sem promoção semântica.


## 15/12/2026 — objetivo 6: prova nativa de identidade da persistência
Readback CI 49461257180/job 152258602587 PASS para prólogo estático do payload; artifact 16841873644 (7067 bytes, SHA-256 publicado d99ba5f2f6be91523027a10d27c3817931e6ae9225782340f764734cc4b4e846, ZIP ainda não rehashado). 1 conexão e 34 comandos no inventário; não equivale a desserialização em execução. Nova bancada Windows x86 workflow38 usa somente DLL original MSDERUN, DllGetClassObject e CreateInstance independente (agregado/não agregado). Exige IDispatch 57212740, IPersistStreamInit 572126A0, IPersistStorage 57212678, identidade controlling IUnknown, 10 slots originais de IPersistStorage, nove cross-QI no objeto não agregado, E_NOINTERFACE para IID oculto e balanço de referência outer. Sem execução do Sorteio, sem acesso ao banco, sem alteração de registro/autorizações, sem chamadas de persistência. CI pendente; primeiro objetivo não encerrado permanece 6. 23 DSX pendentes.


## 15/12/2026 — objetivo 6: readback da identidade nativa de persistência
Workflow 38 run 49465174424/job 152271727144 PASS, commit d00567e3c549dd6f581323b9bf40d5293c610167; artefato 16845125368, 768 bytes, SHA-256 71bca58de284981c42ab734a052a9d39df6edf4be83a03159681da2663f0a70d recalculado, CRC PASS. MSDERUN original blob c5c130af8992bc7558a7863a546f5d4fa3bd965b; DllGetClassObject e CreateInstance agregado/não agregado S_OK. IUnknown interno RVA12998; IDispatch RVA12740 (delta 30h), IPersistStreamInit RVA126A0 (delta 3Ch) e IPersistStorage RVA12678 (delta 40h); os três QI(IUnknown) retornam exatamente o controlling IUnknown em cada modo (6/6). Os 10 slots IPersistStorage coincidem nos dois modos (20/20), 9/9 cross-QI não agregadas retornam o mesmo subobjeto, IID oculto E_NOINTERFACE nos dois modos. Outer QI=3/AddRef=3/Release=6; referência final 1. Prova exclusivamente da classe independente, sem executar Sorteio ou banco e sem chamar Load/Save. A instância efetiva no processo Sorteio permanece não comprovada. Artefato 16841873644 do prólogo também rehashado: 7067 bytes, SHA-256 d99ba5f2f6be91523027a10d27c3817931e6ae9225782340f764734cc4b4e846, CRC PASS, 35/35 checks e 3 funções descompiladas. Objetivo 6 continua primeira fronteira; 7–11 não promovidos, DSX 11/34.


## Continuidade em nuvem — 15/12/2026

Codex Cloud preflight PASS 49569502465; ambiente Codex ainda não publicado e AWS sem autenticação. Workflow40 PASS 49580824581 / job 152671415849 / artifact 16899219322. [Auditoria de ramos](../38_P0_OBJECTIVE7_FACTORY/factory_branch_readback.json): bit1 seleciona [EBX+0Ch] ou zero, ambos convergem na chamada 66068F65; cache hit em 6606E3F9 desvia de CoGetClassObject. CFG fábrica 142/154/0. Sem execução original nem prova do receptor efetivo, primeiro aberto objetivo6, objetivo8 retido, 23 DSX pendentes. Próxima validação reforça locks dos ramos; não promover equivalência. O último rerun da bancada Windows 49560926947 falhou na inicialização LocalDB; run anterior 49552858600 PASS estático. Investigar LocalDB separadamente.


## Revisão P0 ordenada 1–8 — 15/12/2026

Workflow43 [49588234041](https://github.com/alexoaraujo/sorteio/actions/runs/49588234041), job 152698020571, artifact 16904950088 (27489 bytes, SHA256 publicado 9fd20a86e67bc52ab589f26890be5c11daa6a0ed1610aeacef773549bc7d9bd1; ZIP não reextraído). 8/8 auditorias estáticas passaram. Cache get 19/20, find 23/25, put 62/67; pós-junção fábrica 60 instruções. 6606E525 escreve contexto+EBCh; 6606E55D lê, 6606E568 publica no out, 6606E56F chama slot+4 se não nulo; accessor 6606E544 CFG 26/27/0. Candidato rel32 6604B0C1. MethodLinks: 0040EE44 = ObjectInfo+68h, 0040F1A8/AC células da tabela; 122 ponteiros, 3 candidatos de slot de outros IIDs, base efetiva não comprovada. IStream 35/35 formato estático; 11 pares DSX recíprocos descriptor/controlinfo, 22 refs na janela de metadados, 17 SQL schema-only, 6 SP sem corpo no MDF. Sem nova chamada DSX confirmada. Próxima fronteira: 6604B0C1, 66005887/6610E470, 660CACDD. Primeiro objetivo original aberto6; Marco05 PARTIAL, 23 pendentes. [Readback](../40_P0_CACHE_RECEIVER/ordered_audit_readback.json).


## Prontidão 05–12 — 15/12/2026

Workflow44 PASS 49591049852 / job 152708252232 / artifact 16904688518. 10: 31 suites, 1416 assertion sites, 1470 evaluations planned, 28/28 manifest hashes match; 0 executed. 11: 18 source files compared, 2 exact blob matches; 16 differences retained as historical variants, not overwritten. 12: Workflow44 generates readiness JSON and Markdown dashboard; no live status service. 05: Caller rel32 6604B0C1->6606E544 and context helper 66005887, IAT TlsGetValue, CFG 19/20/0; static only; 23 pending. 06: Two Project.cloud.vbp variants fix STDOLE2.TLB/MSDERUN.DLL relative paths, all four references exist. Compiler license and OCX registration not verified. 07: Equivalence VBP 62 modules/8 classes, source paths present; no compilation or translation promotion. 08: 9 FRM, 184 FRX references in bounds; no visual runtime proof. 09: Historical SQL audit snapshot integrated; no live restore.

Próximo: rastrear inicialização do índice TLS em 6610E474 (campo +4 do seletor 6610E470), contexto efetivo e ownership. Os estados semânticos do roadmap foram preservados. Análise estática sem AWS, sem execução de PE ou SQL, sem certificação. ZIP não reextraído.


## Recuperação paralela — 15/12/2026

Workflow45 [49593242378](https://github.com/alexoaraujo/sorteio/actions/runs/49593242378), 2/2 jobs PASS. 10: 31 suite entry/count pairs match harness and manifest; 1470 planned, zero executed. 11: 18 pairs, 2 equal/16 distinct; both preserved. 12: Parallel workflow emits TLS and contract JSON metrics; dashboard updated from verified result. 05: TLS selector conditional static chain 66003125/6600313C/6600313E -> 660034BE -> TlsAlloc -> 660034CA writes selector+4; actual thread index and receiver not observed, 23 DSX pending. 06: 8/8 required OCX files identified by Git blob; license, registration and compilation unverified. 07: 142 mapped routines; 132 existing source references, 114 mapped into equivalence VBP; 10 no existing source reference; no semantic promotion. 08: Name-only comparison: 42/43, 68/69, 9/10 catalog names matched for frmProgramacao, frmSorteioRandomico and frmVBGuard, unmatched literal form; 6 forms lack catalog rows in this CSV. Dynamic unverified. 09: Historical snapshots agree on 177 tables/1279 columns; no restore.

Próxima fronteira: rastrear TlsSetValue e campo +2C do bloco TLS; validar contexto efetivo e ownership. ZIPs não reextraídos; sem alteração de estados semânticos.


## Continuidade paralela — 15/12/2026

Workflow45 [49600507735](https://github.com/alexoaraujo/sorteio/actions/runs/49600507735), 4/4 jobs PASS. 11: 16 divergent VB source pairs audited by declaration inventory: 116 shared occurrences, 21 only in each variant; both preserved, no source changes. 12: Four parallel jobs PASS, new JSON readback synchronized. 05: 11 exact FF15 IAT TlsSetValue encodings in executable sections; predecessor boundaries and runtime context unproven; 23 DSX pending. 07: 10 routine entries without source references remain traced without translation; no semantic promotion.

Próxima fronteira: 66003835 e demais candidatos TlsSetValue; confirmar origem dos argumentos e campo +2C. ZIPs não reextraídos, sem execução original, sem alteração de status semântico, sem provisionamento AWS.


## TLS argumentos e metadados visuais — 15/12/2026

[Workflow46 49602776442](https://github.com/alexoaraujo/sorteio/actions/runs/49602776442), 2/2 jobs PASS. 05: Workflow46 PASS: 11/11 bounded local TLS argument sequences, 66003810 CFG 23/22/0, three raw direct caller candidates, bounded restore sequence 66072D52/66072D5D/66072D66. Actual index, context+2C writer and receiver unproven; 23 DSX pending. 08: Workflow46 PASS: three Form/-1 rows with FFFFFFFF raw_0c and no getter slot classified separately; 119/119 unique named controls matched in three catalog-covered forms; six forms not covered; no dynamic equivalence.

Próxima fronteira: 660036BE, 66072A50, 66072D5D; separar os índices globais TLS; resolver escritor +2C. Sem execução original, sem equivalência certificada; ZIPs não reextraídos independentemente. Readback: decompiler/43_P0_TLS_ARGUMENTS/readback.json.


## Chamadores TLS e catálogo visual completo em nomes — 15/12/2026

[Workflow47 49603686041](https://github.com/alexoaraujo/sorteio/actions/runs/49603686041), 2/2 jobs PASS. 12: Workflow47 two jobs approved; dashboard/readback updated. 05: Workflow47 PASS: 3 local direct-caller argument contracts and 3 distinct global TlsAlloc writes and reset cells; actual selector identity and context+2C writer unproven, 23 DSX pending. 08: Workflow47 PASS: all nine FRM now have original ControlInfo evidence, 179 records including 9 form-self and 170 named controls; 170/170 name matches; 57 additional records, 122 revalidated. Getter slot is a candidate; dynamic visual equivalence unverified.

Próxima fronteira: definições anteriores dos registradores nos três chamadores; escritor TLS+2C e receptor COM. Marco08 prossegue para tipos, propriedades, arrays e execução. Sem certificação dinâmica, ZIPs não reextraídos. Readback: decompiler/44_P0_TLS_CALLERS/readback.json.


## Proveniência TLS e hierarquia declarativa — 15/12/2026

[Workflow48 49605376366](https://github.com/alexoaraujo/sorteio/actions/runs/49605376366), 2/2 jobs PASS. 12: Workflow48 two jobs approved; dashboard/readback updated. 05: Workflow48 PASS: three bounded wrapper paths share direct constructor 660036F0; startup literal selector 6610E470 at 660035CB reaches wrapper call 660035D3; five decoded windows have no +2C write candidate. Conditional local provenance only, actual context writer/receiver unproven, 23 DSX pending. 08: Workflow48 PASS: nine recovered FRM cross-joined to 170 original names; 266 declared instances, 18 designer types, 3 array names/97 indexed instances, 158 nested instances, 2319 declared property assignments. Two designer-only lines; 20 opaque descriptor prefix groups, none mapped to multiple declared types. Not original serialized-property or runtime equivalence.

Próxima fronteira: CFG integral de 660036F0, inicialização 660036AB, chamadores 66093AB4/66072E1C, escritor +2C com prova de alias; Marco08 validar recursos serializados, tipos de descritor e eventos sem confundir FRM recuperado com binário. Sem certificação dinâmica; ZIPs não reextraídos. Readback: decompiler/45_P0_TLS_PROVENANCE/readback.json.


## Escritor TLS e âncoras de recursos — 15/12/2026

[Workflow49 49609097777](https://github.com/alexoaraujo/sorteio/actions/runs/49609097777), 2/2 jobs PASS após correção do hash FRX. 12: Workflow49 corrected FRX hashing error; rerun 2/2 jobs approved and readback synchronized. 05: Workflow49 PASS: constructor 660036F0 CFG 37/37/0, initializer 660037A6 CFG 30/31 with cold stop 6601E684. HeapAlloc at 660037CF, local store 660037FA to [ESI+2C], conditional startup path to TLS publication and read. Actual COM instance unobserved, 23 DSX pending. 08: Workflow49 PASS: 184 referenced FRX offset intervals hashed, 104 original MethodLink native jump anchors match manifest targets and objects, 50 name-based event candidates. Serialized values and dynamic event dispatch not verified.

Próxima fronteira: ramo frio 6601E684; callee 6600377F; consumidores da alocação +2C, receptor COM, MethodLinks/IStream e DSX. Sem certificação dinâmica; ZIPs não reextraídos. Readback: decompiler/46_P0_TLS_CONTEXT_WRITER/readback.json.


## Fronteiras TLS — workflow 51 (15/12/2026)

[49614110211](https://github.com/alexoaraujo/sorteio/actions/runs/49614110211) PASS, job 152791166479: 6601E684 `xor eax,eax`; 6601E686 `jmp 660037FA`, convergindo para escrita `[ESI+2C]` com zero. Inicializador 660037A6: 32 instruções / 33 arestas / 0 stops. Callee 6600377F: 12/12/1, ramo frio 6601B84E pendente, chamada 66002E3D em 66003791, escrita da tabela 66019508 em 6600379A. Sem prova de receptor efetivo ou equivalência. 23 DSX pendentes. Próxima revisão: ampliar 6601B84E e analisar 66002E3D, mantendo fronteiras explícitas. Readback de logs, sem reextração independente do ZIP.


## Fronteiras TLS — workflow 51 revisão 2 (15/12/2026)

[49614328951](https://github.com/alexoaraujo/sorteio/actions/runs/49614328951) PASS, job 152791942446. 6600377F CFG ampliado 14 instruções / 14 arestas / 0 stops; ramo frio 6601B84E escreve tabela 660289B8 em [ESI+4], retorna por JMP 6601B855 -> 6600378D. Helper 66002E3D 7/7/0, retorno 66002E57 `ret 4`; ECX -> EAX, escrita condicional 66019368 em +4 quando argumento não zero, zera +8 e instala 66019340 em +0. Chamada observada 66003791 precedida por push 0; portanto escrita condicional do helper não ocorre nessa chamada. Inicializador 660037A6 mantém 32/33/0. Fechamento estrutural dos destinos, não certificação de valor em runtime. Próxima fronteira: consumidores da alocação HeapAlloc e campo +2C, chamadores 66093AB4/66072E1C e identidade do receptor; MethodLinks, IStream e 23 DSX pendentes. Artefato 16913713971; ZIP não reextraído independentemente.


## Alocação TLS — workflow 52 (15/12/2026)

[49615144793](https://github.com/alexoaraujo/sorteio/actions/runs/49615144793) PASS, job 152794903776. HeapAlloc 660037CF: heap [6610E6C8], flags 8, tamanho EC4h; escreve handle em bloco+0, soma 4, escreve ESI em payload+0, zera payload+A8/C4 e publica payload em objeto+2C (660037FA); ramo frio publica zero. Reader 66005887 usa TlsGetValue em 66005890, lê +2C em 6600589E e escreve ponteiro de saída 660058A3. 206 candidatos rel32 ao reader (não todos comprovados). Três alocações de objeto de 104h em startup 66003671, wrapper A 660729EA e B 66072CF3, distintas do bloco EC4h. CFGs initializer 32/33/0, startup 62/67/4, A 70/78/0, B 68/71/1, setter 23/22/0. A chama 660724AD, B chama 660723CA, ambos não confundidos com inicializador de startup. Próximas fronteiras: quatro destinos frios startup 6601E9DB/E2/E9/EA2D, extensão B 66072D88, helpers 660724AD/660723CA/660034EB. Receptor COM e identidade TLS global não provados; 23 DSX pendentes. Artefato 16915787559; readback de logs/metadados, sem reextração ZIP.


## Alocação TLS — workflow 52 revisão 2 (15/12/2026)

[49615364610](https://github.com/alexoaraujo/sorteio/actions/runs/49615364610) PASS, job 152795710820: três produtores locais do payload EC4h: 660037A6 (tag +30=1, writer 660037FA), 660724AD (+30=3, writer 660724F9), 660723CA (+30=2, writer 66072488). Todos usam cabeçalho de heap e backlink, zeros payload+A8/C4; tag 2 também prepara recursos antes de alocar. Semântica dos tags não nomeada. Startup 90/98/0 e wrapper B 75/79/0; A 70/78/0; helpers A 32/33/0, B 90/98/0; getter 660034EB 27/28/1 (6601EB7A), reader 19/20/0. Reader retorna 1 e publica +2C se contexto TLS não nulo, senão retorna 0 e zera out; isso não garante +2C não nulo. B publica EDI no out em 66072D93 após sucesso; caminho local não demonstra identidade de COM. Próxima fronteira: ramo 6601EB7A, cleanup 6600EDD0/6600EE63, consumidores do reader e alias entre registro de threads/TLS. 23 DSX pendentes; MethodLinks/IStream/receptor não resolvidos. Artefato 16916102094, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 3 (15/12/2026)

[49615622147](https://github.com/alexoaraujo/sorteio/actions/runs/49615622147) PASS, job 152796634490. Getter 660034EB CFG 30/31/0; ramo 6601EB7A carrega [ESI] em EAX, ECX=ESI e retorna ao dispatch slot+10 em 6600350C (nova busca se thread diverge). Cleanup 6600EE63 confirma leitura de +2C em 6600EEAD, subtração de 4 em 6600EEB4, HeapFree( [payload-4], 0, payload-4 ) em 6600EEBB, zeragem +2C em 6600EEC1, +28 em 6600EEC5 e +30 em 6600EEC8. Cleanup 6600EDD0 compara valor TLS com EDI (6600EE37) e zera TLS condicionalmente em 6600EE3F. Ambas rotinas leem tag +30; tratamento especial tag2 ainda incompleto. CFG cleanup A 55/61/3, B 42/46/3; 206/206 candidatos rel32 do reader são bytes E8 (CALL), fronteiras/owners não provados. Nove CFGs anteriores sem stops; total do lote 558 instruções/599 arestas/6 stops. Próximas fronteiras 6601EB83/6601EB8B/6601EBCC e 6601E68B/6601E695/6601E6F0; classificar consumidores do reader e rastrear alias até 6606E525/+EBC e 6604B0C1. 23 DSX pendentes, COM/MethodLinks/IStream não resolvidos. Artefato 16916680258, sem reextração ZIP independente.


## Alocação TLS — workflow 52 revisão 4 (15/12/2026)

[49616445697](https://github.com/alexoaraujo/sorteio/actions/runs/49616445697) PASS, job 152799591911. Seis ramos frios de cleanup recuperados: 6601EB83/6601EB8B/6601EBCC e 6601E68B/6601E695/6601E6F0. Cleanup A 87/98/0, B 78/86/0; tag 2 tem tratamento condicional de evento e liberação de recursos. Total 13 CFGs, 794 instruções/857 arestas/0 stops (escopo estrutural, exclui corpos de callee não analisados). Reader: 206 candidatos E8, 147 alcançados por CFG (2 em raízes já revisadas, 145 apenas raízes candidatas), 59 sem hit, 547 raízes candidatas examinadas; ownership não provado. Payload EC0h, campo EBC ocupa últimos 4 bytes; factory 6606E517 -> reader e 6606E525 store; accessor 6606E551 -> reader e 6606E55D load, ambos seletor 6610E470. Aresta direta 6604B0C1 -> 6606E544 validada; identidade do objeto efetivo não comprovada. Próxima fronteira: função proprietária do chamador 6604B0C1, 6606E581, 66044F4B, raízes residuais e alias. MethodLinks/IStream/23 DSX ainda pendentes. Artefato 16916626625, logs e metadados; ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 5 (15/12/2026)

[49616722173](https://github.com/alexoaraujo/sorteio/actions/runs/49616722173) PASS, job 152800583786. Entrada candidata 6604B0AA (célula alinhada, 23/23/0) alcança 6604B0C1 e 6604B0C8; out em objeto+128h, fallback 66044F4B se out nulo. 6606E581 20/21/0, chama reader com seletor 6610E470, limpa payload+EBC e chama slot+8 do ponteiro anterior se não nulo. Factory GUID 660307C0 IClassFactory2 e 6601A0F0 IUnknown. Fallback 92/103/4 ainda parcial (66045049, 6604504F, 660450C5, 6604511C). Reader 147/206 alcançados estruturalmente, agora 3 em raízes do lote, 59 sem hit. Arestas brutas factory 66068F65, followup 6604B0C8/6606E3C6. Receptor COM efetivo, alias global, MethodLinks, IStream e 23 DSX não resolvidos. Artefato 16916216583; ZIP não reextraído independentemente. Próxima fronteira: ampliar fallback, localizar células do owner e rastrear chamador da fábrica.


## Alocação TLS — workflow 52 revisão 6 (15/12/2026)

[49616967606](https://github.com/alexoaraujo/sorteio/actions/runs/49616967606) PASS, job 152801470488. Fallback 66044F4B ampliado 175 instruções/195 arestas/0 stops, retorno 660450C4; lookup 6600C165 e chamada 6606FF18, criação condicional com IUnknown, out +128h, publicação opcional no cache e release. Célula alinhada 660288FC = 6604B0AA; vizinhança de ponteiros registrada, vtable/instalador/identidade ainda não demonstrados. Factory call 66068F65 -> 6606E3BC, root candidata 66068EFE com 101/107/0, preparação local arg/out EBP-4, slot +4 em 66068F74, chamada 660099B4 em 66068F27. 32 novos candidatos reader entre 59 residuais, 179/206 com hit estrutural, 27 sem hit; 373 entradas adicionais avaliadas. 15 CFGs do lote 989 instruções/1073 arestas/0 stops, excluindo CFGs de roots candidatas. Não comprova igualdade de instâncias, receiver COM efetivo, MethodLinks ou IStream; 23 DSX pendentes. Artefato 16917160678, conferido por logs/metadados, ZIP não reextraído. Próxima fronteira: tabela/célula 660288FC, instalador e receptor, origem 66068EFE e 660099B4, 27 candidatos restantes; preservar estados semânticos.


## Alocação TLS — workflow 52 revisão 7 (15/12/2026)

[49618010851](https://github.com/alexoaraujo/sorteio/actions/runs/49618010851) PASS, job 152805214188. Run contíguo 66028858–660289AC: 86 ponteiros para região executável, não equivale a uma única vtable. Cinco MOV mem,imm alcançados a partir da raiz candidata 6604A263 (20 instruções, 0 stops): 6604A275 [ESI]=660288A0; 6604A27B [ESI+4]=66028890; 6604A282 [ESI+C]=66028880; 6604A289 [ESI+10]=66028870; 6604A290 [ESI+14]=66028858. Para base principal 660288A0, célula 660288FC é slot+5C, destino 6604B0AA. Limite lógico e instância efetiva ainda não demonstrados. Revalidação de associação: host 66068EFE 101/107/0; alocador 660099B4 141/162/0; ctor tipo20 6604DE99 13/12/0; init 6604F2D3 19/19/0. São evidências anteriores da etapa 36, não novas identidades. Busca ampliada de 27 sites sem novos hits (179/206 mantidos). Próxima fronteira: chamador de 6604A263, tipo do descritor, limites de tabela, consumidores +5C e fragmentos residuais. 23 DSX pendentes. Artefato 16918290252, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 8 (15/12/2026)

[49618298902](https://github.com/alexoaraujo/sorteio/actions/runs/49618298902) PASS, job 152806253453. Ctor 6604A263 20/19/0, ECX->ESI, chama 66044389 em 6604A26E, instala dez tabelas (as cinco da rev7 e +18=66028840, +1C=66028830, +20=66028820, +D0=66028800, +D4=660287E8), chama 6604A218 em 6604A2C0 e retorna ESI, RET 8. A única referência rel32 bruta é 6604A313; raiz candidata 6604A2DC 34/37/0 alcançada, com células 6610E3E4 e 6610E424. HeapAlloc 1A0h em 6604A2F9, flags8, cabeçalho heap, ECX=alocação+4, chama ctor e publica out em 6604A32E; E_OUTOFMEMORY no caminho nulo. Nenhum hit em CFGs de associação tipo20 anteriores, não confundir alocadores. 27 sites residuais: 22 alcançáveis a partir de fragmentos candidatos com seeds de branches brutos, 5 sem fragmento; cobertura por raízes de função candidatas continua 179/206. 660 seeds de fragmentos avaliadas. Próximo: células 6610E3E4/E424, seu contexto e consumidores, helpers 66044389/6604A218. Receptor/alias/MethodLinks/IStream/23 DSX continuam abertos. Artefato 16917567335, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 9 (15/12/2026)

[49618592785](https://github.com/alexoaraujo/sorteio/actions/runs/49618592785) PASS, job 152807310199. Alocador 6604A2DC revalidado 34/37/0, publicação out 6604A32E, alocação 1A0h com cabeçalho. Células 6610E3E4 e 6610E424 contêm 6604A2DC; hipótese de registros de 40h com bases 6610E3D0/E410, callback+14h e referências literais às bases 6605B94C/6605B93D; referências 66002D2E/66002D39 a campos +38h. Em ambas as janelas +10=6604A455, +14=6604A2DC, +18=6604A334, +2C=0500019C. Os primeiros 16 bytes NÃO coincidem com CLSID DE, e não há prova de que sejam GUIDs. Layout/dispatch não certificados. Helper base 66044389: 27/26/0, chama 660693AC, 66044423, 66044324; instala tabela principal 66028318 em 660443D4 antes da substituição pelo derivado 660288A0. Helper derivado 6604A218: 22/21/0, zera +174..+180, +188/+18C/+194, modifica flags +184/+24 (sem atribuir significado funcional). Próxima fronteira: 6605B93D/6605B94C, 66002D2E/66002D39, 6604A455/6604A334 e consumidores do callback +14; confirmar ligação condicional ao descritor sem inventar identidade. Cobertura de roots 179/206, 22/27 residuais com fragmentos candidatos, 5 sem fragmento. Receptor COM efetivo, MethodLinks, IStream e 23 DSX continuam pendentes. Artefato 16916312706; logs/metadados conferidos, ZIP não reextraído independentemente. Nenhum binário executado ou modificado.


## Alocação TLS — workflow 52 revisão 10 (15/12/2026)

[49620538490](https://github.com/alexoaraujo/sorteio/actions/runs/49620538490) PASS, job 152814288770. Raiz candidata 6605B922 (15 instruções, 0 stops) lê WORD [[arg1]+84h], testa bit11 e seleciona 6610E410 se setado ou 6610E3D0 caso contrário, ambos convergem a CALL 6600811E em 6605B943, com cinco argumentos físicos. 66002D28 copia DWORD 6610E3C8->6610E408; 66002D33 copia 6610E3CC->6610E448; raízes referenciadas por 6610C730/C734, descartar decode alternativo WORD sem raiz. Callback +10 6604A455 318/377/3, selector arg3, RET 14h, fallback 6605D24D; APIs User32 corroboram tratamento de janelas, sem identidade nominal. Callback +18 6604A334 5/4/0, encaminha três argumentos a 6604A348, RET 0Ch. Tabela indexada 6601A2C0[26h]=6610DCB8, nenhum dos outros três registros nessa tabela de 43 células. 6600811E recebe registro, não prova dispatch +14. Cinco candidatos TLS sem fragmento: 66033C3D,66061D25,6606F6A9,660B75F3,660BC145. Próxima revisão: fechar três stops do dispatcher, 6604A348, 6600811E e chamador de 6605B922; prova de consumidor +14 segue aberta. 23 DSX pendentes; artefato 16918610920, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 11 (15/12/2026)

[49620794843](https://github.com/alexoaraujo/sorteio/actions/runs/49620794843) PASS, job 152815201117. Dispatcher 6604A455 ampliado 369/437/3 (6604A8FF boundary, 6604A909/931 outside). Callback 6604A348 86/101/0: usa flags objeto+184h, testa +84h, calcula duas máscaras e escreve nos ponteiros arg2/arg3 em 6604A40C/411; não confundir com alocador. Selector 6605B922 15/15/0; única referência rel32 bruta 6601F88E, owner ainda sem hit. Builder 6600811E 639/716/7, destinos frios 6601C675/689/6A6/6B5/6BD/6C9/6DC. Loads/stores +14h do objeto em 66008770/660088AA não demonstram consumo de callback do registro. Próxima revisão amplia dispatcher, regiões frias do builder e fragmento do chamador. 23 DSX pendentes. Artefato 16916863699, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 12 (15/12/2026)

[49621010820](https://github.com/alexoaraujo/sorteio/actions/runs/49621010820) PASS, job 152815971033. Builder 6600811E 676/758/0; sete destinos frios anteriores fechados estruturalmente, incluindo leitura bit15 de WORD +88h em 6601C675, HeapFree condicional em 6601C699, erro/cleanup 6601C6B5, valor FF em +3Ch, WORD +38h=1/2 conforme AX==200h e decremento condicional de WORD +32h. Selector caller 6601F88E CALL 6605B922, dois fragmentos candidatos 6601F86C/870, convergem para 66008D93/DB8; bit7 de byte +86h escolhe 6605B922 ou 6605B909, depois associação 66008A7E em 6601F89B. Fragmentos não comprovam owner. Dispatcher 6604A455 446/529/4; novos stops 6604A9FB (boundary), 6604AB0B/AB18/AB32 (outside); não afirmar fechamento. 6604A348 86/101/0, 6605B922 15/15/0. Próximo: localizar função proprietária do fragmento pelo hot path 66008D98, resolver alternativa 6605B909 e origem 660C6334, ampliar dispatcher e provar consumidor +14h. 179/206 candidatos alcançados por roots, 22 fragmentos adicionais, 5 sem caminho. Receptor COM, MethodLinks, IStream e 23 DSX continuam pendentes; nenhuma execução original. Artefato 16918556437, ZIP não reextraído independentemente.


## Alocação TLS — workflow 52 revisão 13 (15/12/2026)

[49621770865](https://github.com/alexoaraujo/sorteio/actions/runs/49621770865) PASS, job 152818736734. Dispatcher 6604A455 570/668/0, quatro stops da rev12 fechados; chamadas indiretas ainda sem resolução geral. Entre 15 sementes, raiz 66008D68 (já referida na etapa 33) alcança 66008D98 -> 6601F86C e ambas alternativas: 61/67/2, destinos 6601F8C0/950 pendentes. Selector alternativo 6605B909 7/6/0, literal 6610F600 e CALL 6600811E, RET8. Metadata source 660C6334 118/127/0: zera 13 DWORDs de out, aloca tamanho [arg2], copia bytes e normaliza campos, out+30h recebe alocação; não prova identidade de instância. Association 66008A7E prefix 49/52/3, três stops já recuperados na etapa36; reconciliar ranges. Próximo: fechar 66008D68, comparar 6610F600, verificar argumento de registro e referências a +14. 23 DSX pendentes. Artefato 16916499887; logs/metadados, ZIP não reextraído.


## Alocação TLS — workflow 52 revisão 14 (15/12/2026)

[49622065408](https://github.com/alexoaraujo/sorteio/actions/runs/49622065408) PASS, job 152819747300. Startup 66008D68 120/137/0, única referência CALL bruta 66007C00 (cadeia já comprovada na etapa35); fecha destinos 6601F8C0 e 6601F950, laço descritores, seleção tipo6/7, chamada 6606DAF0, dispatch +30h em 6601F900, associação 6606D972, avanço pelo tamanho do registro 6601F91C, cleanup condicional +20h em 6601F96B. Não contabilizar cadeia de tipo6 já documentada como nova identidade. Association 66008A7E 59/63/0 com ranges da etapa36. Builder 6600811E 676/758/0, selector alternativo 6605B909 7/6/0, metadata source 660C6334 118/127/0, dispatcher 6604A455 570/668/0. Registro alternativo 6610F600: +10h=660498A6, +14h=660444E9, +18h=0, +2Ch=0500016C, distinto de E3D0/E410. Leitura de logs confirma MOV ESI,[EBP+0Ch] em 66008157/66008232, MOV [EBX],ESI em 66008239, retorno de EBX em EAX 66008833 e CALL associação 6601F89B após teste de EAX e PUSH EAX. Contrato local de armazenamento/retorno e repasse condicional de metadados; não prova dispatch do callback+14 nem alias global. 179/206 roots, 22 fragmentos adicionais, cinco sem caminho. Próximo: seguir retorno de metadados e registro+0 por 66008AF9/6600899A, helper 6605BADB, comparar factory alternativa 660444E9 e callback+14 por def-use. COM efetivo, MethodLinks, IStream e 23 DSX continuam abertos. Artefato 16919385413, logs/metadados; ZIP não reextraído. Nenhum original executado ou alterado.


## Alocação TLS — workflow 52 revisão 15 (15/12/2026)

[49625635329](https://github.com/alexoaraujo/sorteio/actions/runs/49625635329) PASS, job 152832524891. Revalidado store de registro 66008239 e retorno 66008833; 66008AF9 24/24/0 chama 66008B38 e em sucesso grava campos +10h/+0Ch e bit2 de +14h (campo de flags, não callback comprovado), RET18h. 6600899A 67/71/0, revalidação da inserção histórica e HeapReAlloc/HeapAlloc. 6605BADB 109/111/0 copia blocos de 16 bytes do descritor para metadados+84h/+50h/+60h/+9Ch, entre outros, e importa OLEAUT32 ordinal150; não identificar nome sem cruzar export original. 660444E9 27/29/0, callback alternativo em 6610F614, HeapAlloc 170h (368 bytes incluindo cabeçalho), chama 66044389 em 66044515, publica out em 6604452F, RET0Ch, erro 8007000E. Distinto de 1A0h/6604A2DC. Quatro CFGs 227/235/0. Nenhuma resolução efetiva do callback+14 ou COM/MethodLinks/IStream; 23 DSX pendentes. Próximo: 66008B38, rastrear publicação de registro em coleção e consumidores de [[metadata]+0]+14h por def-use. Artefato 16919697657; logs/metadados, ZIP não reextraído. Auditoria separada da branch ci/sorteio-codex-aws no PR #6 (não misturar históricos).


## Workflow 52 revisão 16

[49629754434](https://github.com/alexoaraujo/sorteio/actions/runs/49629754434) PASS, job 152847302375. 66008B38 65/70/4 (6601DA1E/2B/3C/4B). Store metadados+4 em 66008BA0, contexto+8 em 66008BAE e publicação 66008BC0. Campo +14h do nó é flags, não callback. Scan conservador de CALL [reg+14h]: 253 codificações brutas, 244 alcançadas por raízes candidatas, 222 expressões com >=2 loads. Nenhuma identidade de callback demonstrada. Inclui muitos slots COM genéricos e não cobre todas as formas de dispatch. 23 DSX pendentes. Artefato 16922567064 por logs/metadados, sem extração ZIP independente.


## Workflow 52 revisão 17 — produtor de registros e chaves

[49630011265](https://github.com/alexoaraujo/sorteio/actions/runs/49630011265) PASS, job 152848216733. 66008B38 82/88/0; os quatro destinos frios foram fechados. Corrige a interpretação de +4h: chave arg2, não necessariamente metadados. Arg3 não nulo: 15h bytes alocados, +4h recebe arg2; arg3 zero: 6601DA2E lstrlenA(arg2), tamanho comprimento+16h, 6601DA52 lstrcpyA(node+15h,arg2), +4h recebe node+15h. 66008BAE grava contexto em +8h, 66008BB8 modifica os dois bits inferiores de +14h, 66008BC0 publica nó. 6601DA1E trata saída do percurso de colisões; 6601DA3C libera guard e retorna zero na falha. 66008BF0 9/8/0, reduz o retorno de callback global 6610EC38 por XOR dos quatro bytes a índice de 8 bits. 66008D09 6/6/1, destino 6601E610 pendente; 66008C0A 32/35/1, destino 6601C1B0 pendente. Segunda chamada direta 6607B4FC: raiz candidata 6607B370 162/176/0, célula 6602A5CC. Passa arg3=0, chave de [EBP-4], contexto [arg1+14h], grava resultado auxiliar em nó+0Ch em 6607B50F; ramo textual não comprova relação com registro de metadados de 6600811E. Busca de slot14 permanece 253/244/222 candidatos; não prova callback. Contagens por rotina não equivalem a instruções globais únicas. Próximo: 6601E610/6601C1B0, resolver identidade do callback global 6610EC38, distinguir chaves textuais e metadados via 66008A7E e buscar loads de +14h seguidos de CALL reg; preservar 23 DSX e pendências COM/MethodLinks/IStream. Artefato 16920799514, logs/metadados conferidos, sem extração ZIP independente. PR #6 permanece separado, sem alteração de export ou lógica de autorização.


## Workflow 52 revisão 18 — comparador, resolver e callback global

[49634030222](https://github.com/alexoaraujo/sorteio/actions/runs/49634030222) PASS, job 152862665454. Comparador 66008D09 17/17/0, ramo 6601E610 CompareStringA com LCID WORD[6610E9BC], flags 30001h, retorno menos dois; outro ramo lstrcmpiA. Resolver 66008C0A 34/37/0, 6601C1B0 retorna zero. Global 6610EC38 inicial 0, dois MOV mem,imm alcançados pela raiz candidata 66004838: 6600487B=66063D9D e 66004887=6600490E. Valor em execução não provado. Global 6610E738 tem stores 660034A3/660040FE. Associação 66008AC8: context=[this+24h], key=[metadata+24h], value=metadata, mode=1; confirmação de bytes, não alias global. Busca MOV reg,[base+14] seguida em até 48 bytes de CALL reg: 1133 loads brutos, 53 calls próximas, zero expressões alcançadas no filtro; não conclui ausência global. 253/244/222 do scan memória permanecem. 23 DSX e COM/MethodLinks/IStream pendentes. Artefato 16924013724 por logs/metadados, ZIP não reextraído.


## Workflow 52 revisão 19 — inicialização e hash textual

[49634281271](https://github.com/alexoaraujo/sorteio/actions/runs/49634281271) PASS, job 152863533222. Instalador 66004838 79/86/0; fecha 6601DB5D/71/8B/A5. Guard 6610EC3C; se zero, GetUserDefaultLCID, máscara 3FFh, IDs de idioma primário 4/11h/12h levam a caminhos com helper 66063D28; erro não nulo retorna antes da instalação. No caminho de sucesso, escreve 66063D9D em 6600487B e substitui por 6600490E em 66004887 quando EBX=0. Guard publicado em 66004891; sete chamadas por 6610EC38 calculam valores para 6610EC1C/20/30/34/24/2C/28. 66063D9D 27/30/0 (normaliza bytes, tratamento de pares via 661108B4/661106B0 e tabela 66019738, ROL2+ADD); 6600490E 14/15/0 (normalização por 66019738, ROL2+ADD); ambos RET4. Não confundir hash textual com callback de construção +14h; escolha em execução não medida. Única referência rel32 candidata ao instalador 66003D32. 120 instruções/131 arestas nos três CFGs, zero stops. Próximo: helper 66063D28 e origem das tabelas, verificar chamador 66003D32; retomar proveniência dos registros estáticos, restringir scan de +14h por receptor e cruzar MethodLinks/IStream. 23 DSX continuam pendentes. Artefato 16924772594, logs/metadados, ZIP não reextraído. Nenhum original executado/modificado.


## Workflow 52 revisão 20 — inicialização regional (ordem 1–5)

[49635525103](https://github.com/alexoaraujo/sorteio/actions/runs/49635525103) PASS. 66063D28 39/41/0; LCMapStringA flags 600100h, cada chamada bem-sucedida escreve um byte por índice no laço de 256 iterações, incrementa contador 661108B8; falha passa por 66051F7A/6605170F. 66003D32 chama 66004838, alcançada da raiz candidata 66003A8C 229/274/20; 20 destinos frios não impedem a prova local do CALL, mas CFG completo pendente. 66063D39 escreve byte de arg2 em 661108B4+contador; 66063D6F escreve 661106B0+contador*256+índice. As tabelas de 2/512 bytes no arquivo estão zeradas, preenchimento depende de LCMapStringA em execução. 66019738: leitura MOVSX e acesso indexado, janela de 256 bytes inclui região anterior à base; não atribuir todo o intervalo a uma tabela de normalização nem tratar bytes negativos como ASCII. Próximo: confirmar intervalos, mapeamento ASCII e callers; em seguida registros 6610DCB8/DCF8. 23 DSX pendentes. Artefato 16925365356; logs/metadados, ZIP não reextraído.


## Workflow 52 revisão 21 — contratos regionais e registros específicos

[49635877733](https://github.com/alexoaraujo/sorteio/actions/runs/49635877733) PASS. 66003A8C 304/351/0, CALL 66003D32->66004838 confirmado. 66063D28 39/41/0, stores 66063D39/66063D6F e contador 66063D7F comprovados. 661106B0 duas linhas de 256 bytes no arquivo zeradas; preenchimento por LCMapStringA depende de execução. 66019738: 128 bytes de índices não negativos extraídos, letras A-Z -> a-z, a-z identidade; modelo sintético ABC/abc=2043, vazio=0; não representa equivalência nativa, nem tabela negativa/DBCS. Objetivos 1–5 contratos estáticos recuperados, valores regionais vivos não medidos. Objetivo 6: ambos registros têm +10=6608526D e +14=66085131; única referência literal encontrada a 6610DCB8 é 6601A358, índice 26h; nenhuma literal ao segundo ou às células de callbacks. Cache 66008097 31/37/3, wrapper 66008109 8/7/0, getter 6604430A 7/7/0 com caller 6605B598, fábrica 66085131 27/29/0, alocação F8h, chamada 660850C6, out 66085177. Dados revalidados, não identidade efetiva. A fila de 23 DSX permanece intacta. Próximo: fechar cache e rastrear caller do getter, investigar formas calculadas de selecionar 6610DCF8. Artefato 16925360672 por logs/metadados; ZIP não reextraído.


## Workflow 52 revisão 22 — objetivo 6, cache e lookup específico

[49636103688](https://github.com/alexoaraujo/sorteio/actions/runs/49636103688) PASS. Fragmento 66008097 incluindo 66008091/6601B6BE/D2: 51/58/0. Root do cache 66008035 identificado pelas referências indexadas. Getter caller 6605B589 (79/85/0), lê byte de arg2, chama 6604430A em 6605B598; fallback 66062D15 e valor [node+0Ch], publica out em 6605B5BA. Ambos registros compartilham dispatcher/factory mas só primeiro aparece na tabela 6601A2C0, segunda janela 6610DCF8 difere nos campos +4/+8/+1C/+20/+24/+34. Não assumir stride por adjacência. Cinco sites indexados de tabela/cache alcançados: 66008097, 660080B9, 660080DD, 6600D6AA, 66044316. Não demonstrada seleção efetiva de 6610DCF8. Próximo: fechar raiz 66008035, conferir os 3 chamadores do lookup e examinar refs a campos internos e à vizinhança. Objetivo 6 parcial; 7–12 não certificados. Artefato 16925506108, logs/metadados, ZIP não reextraído.


## Workflow 52 revisões 23–25 — prova do dispatch genérico de fábrica

- [49636338214](https://github.com/alexoaraujo/sorteio/actions/runs/49636338214) PASS: cache 66008035 82/93/0; três chamadores de 6605B589, dois com raiz alcançável. Referências internas dos dois registros em +38h (operandos 66002B29/66002B34). Artefato 16923653974.
- [49636610436](https://github.com/alexoaraujo/sorteio/actions/runs/49636610436) PASS: 66002B23/28 copia DWORD 6610DCB0->6610DCF0; 66002B2E/33 copia 6610DCB4->6610DD30. Células 6610C674/678 apontam para os inicializadores; CFGs 3/2/0 cada. Ativação 6605A11F 254/286/0; caller 660325B2 191/211/0; descriptor lookup 660327D8 48/49/0; dois fragmentos candidatos para 6601F2DA. Artefato 16925082956.
- [49636905375](https://github.com/alexoaraujo/sorteio/actions/runs/49636905375) PASS: análise de definições alcançáveis prova que EAX no load 6605A166 vem exclusivamente de 6605A15B (arg5 [EBP+18h]), e EDX no CALL 6605A310 vem exclusivamente de 6605A166. Alvo = DWORD[DWORD[DWORD[EBP+18h]]+14h]. Pushs 6605A30D/30E/30F formam três argumentos físicos em ordem inversa: metadados, EBX/contexto, out &arg3. Destinos condicionais conforme registro: DCB8/DCF8->66085131; E3D0/E410->6604A2DC; F600->660444E9. Prova do dispatch genérico, não da instância DE efetiva. Artefato 16925651037.

Sequência solicitada: 1–5 recuperados no escopo estático (tabelas regionais em execução e equivalência não medidas); 6 parcial (6610DCB8 indexado em 26h e inicializadores dos dois registros, seleção específica de 6610DCF8 e alias vivo não demonstrados); 7 dispatch genérico comprovado com destino condicional, receptor efetivo pendente; 8–12 não certificados. Nenhum dos 23 DSX promovido. Próximo: provar identidade do argumento de metadados em 6605A425/6605A11F no caminho concreto do descritor 0040D8FC; reconciliar registro e receptor, só então MethodLinks/IStream/DSX e tradução VB6. Artefatos conferidos por logs/metadados, sem reextração independente de ZIP. Nenhum original executado ou alterado.
