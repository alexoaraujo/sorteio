# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 1cac374ad19357fca13c1aa3c4f3a025f49fe2c7.
Último commit de conteúdo antes deste marcador: 58db0d73e62300d6023a8c3b1f398479330d0a28.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 47 módulos BAS, 8 classes, 23 suítes, 567 sites, 621 avaliações previstas, 0 executadas em VB6.
- ControlInfo anterior: 122 registros, 119 accessors. 306 candidatos, 305 padrão arg_8, 152 pares tardios. Revisão V2: 94 nomes candidatos (35 anteriores + 59), 58 pendentes (54 ID 8001000D e quatro 80011000).
- TDB inputs: 131 TypeInfos, 999 registros MSFT, 331 funções principais. ITDBDate/Time/Number DISPID 0 Value, Number 44h Text, Date 44h MinDate, Time 44h SelLength. ISSCommand Caption herdado de ISSButtonBase; três membros de ctrlCartela15/ctrlPainel corroborados diretamente.
- 0049E0A0 Habilitar: 22 atribuições ordenadas, quatro VT_BOOL NOT(arg_C), 18 VT_BYREF|VT_BOOL. 004BBFC0: cboProgramacao, ID 8001000D, VT_BOOL True. Enabled e SetFocus (80011000) hipóteses fortes, sem ID exato confirmado; tentativa de obter Sorteio/msvbvm60.dll retornou 404. Não confundir com HRESULT.
- IIDs 0104BAD2... e 00422B7C permanecem pendentes. _Timer.Enabled.put +5C identificado na revisão anterior; 21 valores imediatos recuperados (12 False, 9 True); predicados por fluxo pendentes.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md), [TypeInfos](03_CONTRATOS/TDB_INPUT_TYPEINFOS.csv), [membros](03_CONTRATOS/TDB_INPUT_MEMBROS.csv), [pares V2](03_CONTRATOS/COM_LATEID_CORRELACAO_V2.csv), [Habilitar](03_CONTRATOS/HABILITAR_0049E0A0.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TDB_INPUTS_EXTENDER.json).
- Originais preservados. Nenhuma execução VB6/PE, COM, SQL, certificação; testes declarativos.

- Revisão de timers: [relatório](02_CODIGO/SORTEIO/REVISAO_TIMER_VALORES.md), [CSV](03_CONTRATOS/TIMER_ENABLED_VALORES.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TIMER_VALORES.json). Nove procedimentos, 15 calls anteriores + seis novos. 004D0A2D excluído.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Reconstruir predicados e caminhos normais dos 21 setters, começar por 004B8C80 (004B93E0/004B95FE/004B97F0/004B9B21), 004B6F90 e 004D0750; mapear saltos e retornos, sem linearizar branches. Resolver 8001000D/80011000 com runtime VB6 licenciado correspondente ou fixture isolada; IIDs 004196DC/00422B7C e cadeias COM após getters. Refinar TYPEDESC e flags efetivas dos 94 pares, DSX/binders ADO e Form_Load/IniciaRodada/FinalizarRodada. Dez procedimentos de autenticação seguem inventariados sem tradução. Compilação isolada VB6 quando disponível (621 avaliações previstas). Atualizar marcador ao final.
