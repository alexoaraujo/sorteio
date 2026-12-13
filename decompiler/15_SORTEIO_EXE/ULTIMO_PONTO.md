# ÚLTIMO PONTO — Sorteio Decompiler

Data: 13/12/2026. Branch: decompiler.
Base da revisão: 49372ceec5eb6d661ee8096fe572e6a4de2db94d.
Último commit de conteúdo antes deste marcador: d8fc59270a0cd8ef03bb82fb5364d0d2271ff3d6.
O commit do próprio marcador é consultável no histórico da branch.

## Estado verificado

- 142 VAs únicas; 93 parciais, 20 adaptadores, 14 contratos, 5 caminhos sem corpo, 10 rastreados sem tradução (inventário estrutural); 132 abordados, 0 certificados.
- 45 módulos BAS, 8 classes, 22 suítes, 544 sites, 598 avaliações previstas, 0 executadas em VB6.
- ControlInfo anterior: 122 registros, 119 accessors. 306 candidatos, 305 padrão arg_8, 152 pares tardios. Revisão V2: 94 nomes candidatos (35 anteriores + 59), 58 pendentes (54 ID 8001000D e quatro 80011000).
- TDB inputs: 131 TypeInfos, 999 registros MSFT, 331 funções principais. ITDBDate/Time/Number DISPID 0 Value, Number 44h Text, Date 44h MinDate, Time 44h SelLength. ISSCommand Caption herdado de ISSButtonBase; três membros de ctrlCartela15/ctrlPainel corroborados diretamente.
- 0049E0A0 Habilitar: 22 atribuições ordenadas, quatro VT_BOOL NOT(arg_C), 18 VT_BYREF|VT_BOOL. 004BBFC0: cboProgramacao, ID 8001000D, VT_BOOL True. Enabled e SetFocus (80011000) hipóteses fortes, sem ID exato confirmado; tentativa de obter Sorteio/msvbvm60.dll retornou 404. Não confundir com HRESULT.
- IIDs 0104BAD2... e 00422B7C permanecem pendentes. _Timer.Enabled.put +5C identificado na revisão anterior; valores por fluxo pendentes.
- [Relatório](02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md), [TypeInfos](03_CONTRATOS/TDB_INPUT_TYPEINFOS.csv), [membros](03_CONTRATOS/TDB_INPUT_MEMBROS.csv), [pares V2](03_CONTRATOS/COM_LATEID_CORRELACAO_V2.csv), [Habilitar](03_CONTRATOS/HABILITAR_0049E0A0.csv), [validação](06_EQUIVALENCIA/VALIDACAO_TDB_INPUTS_EXTENDER.json).
- Originais preservados. Nenhuma execução VB6/PE, COM, SQL, certificação; testes declarativos.

## PRÓXIMO PONTO DE RETOMADA — prioridade 1

Resolver aliases internos 8001000D e 80011000 por runtime VB6 de versão correspondente, licenciado, ou trace IDispatch em fixture isolada (não produção). Começar por Habilitar 0049E0A0 e 00495258/0049ABA2, comparar com propriedades e métodos públicos do extender. Se não houver runtime, registrar bloqueio e avançar na recuperação dos valores e ordem das 15 chamadas _Timer.Enabled.put da revisão anterior, nos IIDs 004196DC/00422B7C e nas cadeias COM após os getters. Refinar TYPEDESC e flags efetivas dos 94 pares; DSX/binders ADO, Form_Load/IniciaRodada/FinalizarRodada, revisão de tipos/ByRef e compilação isolada VB6 quando disponível (598 avaliações previstas). Dez procedimentos de autenticação permanecem inventariados estruturalmente sem tradução. Atualizar este marcador ao final.
