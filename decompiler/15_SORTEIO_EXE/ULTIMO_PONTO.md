# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 47993cc44c0dff5e567ce4575ddc0c7ddfb22b4e.
Último commit de conteúdo antes deste marcador: aa9b164dfbe1af6ac1176377b88769e65907d8f5.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 57 módulos BAS, 8 classes, 28 suítes, 829 sites, 883 avaliações previstas, 0 executadas em VB6.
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

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Conferir cinco bases MethodLink candidatas (envJogoBingo, frmConfigGeralRodada, frmFundo, frmImgBola, frmProgramacao); recuperar slots +1C8 de _Label e setters de geometria/imagem de LimpaTela, índices de lblBolasRecentes, cadeia ADO do DataEnvironment em VerValoresVenda, consolidar declarações públicas com os formulários reconstruídos. Completar DSX/ADO e corpos de Form_Load/IniciaRodada/FinalizarRodada. Compilar fixture ProbeRuntime e bancada VB6 (883 previstas) em ambiente isolado, resolver ABI/58 aliases. Dez corpos sem tradução; atualizar marcador e cobertura.
