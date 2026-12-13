# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 7765dc85ef7b35a04fe53e1e92129de7be9c9889.
Último commit de conteúdo antes deste marcador: 1ff4222286dd6f484e15cb1c40138fd1f9f15ae7.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 53 módulos BAS, 8 classes, 26 suítes, 717 sites, 771 avaliações previstas, 0 executadas em VB6.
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

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Expandir MethodLinkTable para demais objetos visuais e resolver seis links não E9, cruzar slots +7C0 (004D5EC0 ProxSorteio), +7C4 (004D64C0 VerHorarioSorteio), +7C8 (004D6DA0 ProximaProgramacao), +764 e +76C; recuperar produtores e efeitos no grafo interprocedural de IniciaRodada/FinalizarRodada/ProcessaPreReserva. Confirmar ABI via fixture ProbeRuntime em VB6 x86 licenciado, registrar runtime DLL versão/hash e disassembly; fixture OCX Enabled/SetFocus para 58 aliases. Refinar TYPEDESC dos 94 pares, DSX/binders ADO, Form_Load; dez procedimentos sem tradução. Compilar bancada separada (771 avaliações previstas). Atualizar marcador ao final.
