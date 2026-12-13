# Revisão — MethodLinkTable, slots de ciclo e ABI do runtime

Base 7765dc85ef7b35a04fe53e1e92129de7be9c9889. PE original blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49 e listing frmSorteioRandomico.frm blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840. Nenhuma execução do original. Preserva [predicados](REVISAO_PREDICADOS_ADO_IIDS.md), [fluxos](REVISAO_TIMER_FLUXOS.md).

## Método e escopo

ObjectInfo+38h = OptionalObjectInfo, count WORD em +28h (ObjectInfo+60h), MethodLinkTable em +30h (ObjectInfo+68h). Referência: https://sandsprite.com/vbdec/VB6_FileFormat_Spec.html (OptionalObjectInfo, PrivateObj, FuncTypeDesc). Leitura de cada ponteiro DWORD, se opcode E9 calcula destino thunk+5+rel32 assinado. As seis entradas iniciais de frmSorteioRandomico não são E9, preservadas sem destino. Não confundir índice de tabela com endereço de vtable viva: slot inferido 6F8h + 4*i, corroborado pelos descritores de AchaJogoRodadaAtual e AtuInfoRodada em 004798AC/004798F4 (vOff 0711h/0715h, flag baixa limpa) e pelos dois primeiros links de frmVBGuard (SetProgrammerData/ErrDetails, vOff 06F9h/06FDh). Para frmProgramacao, base comum candidata, sem âncora pública independente. Tabela não afirma que todos os slots podem ser invocados externamente. Nenhuma memória de processo lida.
- frmSorteioRandomico: 004151B0 -> 00415CF8, 55 entradas, 49 E9, 6 não E9.
- frmVBGuard: 0040E73C -> 0040E988, 7 E9.
- frmProgramacao: 00411288 -> 004119C0, 19 E9.
- Total 81 entradas, 75 destinos JMP (75 VAs de procedimentos das três tabelas); 49 do formulário principal expostos em contrato puro. Nomes vêm do manifesto existente, não recuperados automaticamente dos thunks.
[Inventário](../../03_CONTRATOS/FORM_METHODLINKS.csv).

## Três slots

| slot | índice | link VA | thunk VA | destino | contrato observado |
|---|---:|---|---|---|---|
| 75C | 25 | 00415D5C | 00417B87 | 004BA3C0 IniciaRodada | Me + arg_C Word ByRef + arg_10 ponteiro de saída Word; RET 0Ch |
| 768 | 28 | 00415D68 | 00417BAE | 004BE0F0 ProcessaPreReserva | Me; RET 4 |
| 7B0 | 46 | 00415DB0 | 00417CA5 | 004D1D50 FinalizarRodada | Me; RET 4 |

IniciaRodada 004BA9F2 define var_24=-1; 004BAE20 zera no ramo de falha explícita (var_148 não zero). 004BC806/09/0D grava var_24 em arg_10, 004BC810 xor eax,eax, RET 0Ch 004BC822. Saída lógica via ponteiro, não EAX. Atenção: caminho 004BABD8 (slot +7C0 retorna zero) sai sem zerar var_24, portanto saída -1 nesse caminho direto após 004BA9F2; não reinterpretar automaticamente como inicialização efetiva. Outros caminhos de erro/Resume não modelados. +7C0 corresponde a 004D5EC0 ProxSorteio pela tabela (índice 50); +7C4 004D64C0 VerHorarioSorteio; +7C8 004D6DA0 ProximaProgramacao. +7A8 004D0750 SortearBola; +724 004B0730 CancelarRodada. 004B9F7B não testa a saída antes de 004B9FB9, diferentemente de 004B35C3, 004B959A e 004D348C. Os 20 caminhos anteriores são locais, não linearizar os setters aninhados. [Seis call sites](../../03_CONTRATOS/FORM_SLOT_CALLS_PRIORITARIOS.csv).

ProcessaPreReserva: 004BE3DE/3F9 forma consulta PreReserva por Dt_Sorteio, ordenada por Chave; Open 004BE519, EOF branch 004BE658, compra 004BE95A chama 004A5D70, MoveNext 004BE9A7, Close 004BEA09. Segunda consulta PreVenda Cd_Prevenda=0 em 004BEB24/BD4; Open 004BED17, EOF branch 004BEE56, compra 004BF158, MoveNext 004BF1A5, Delete From PreVenda Where Cd_PreVenda=0 004BF256, Execute 004BF26A, Close 004BF2E3 (receptor var_24, não presumir identidade com var_100). Handler 004BF376. Não reproduz transações ou chamadas reais. No timer 004B959A -> se saída não zero, 004B95BB chama ProcessaPreReserva. 

FinalizarRodada: 004D17E5 chega quando FimRodada output de sp_SORTEIO não zero. 004D1DCB aviso, 004D1EE7 Timer False, 004D1F3F sp_FinalizaRodada, consulta ganhadores e loop de atualização cliente (004D284F), flags +36/+38 zero (004D2C78/88); +6C=0 em 004D33ED permite novo ciclo; 004D348C chama IniciaRodada, saída não zero permite setter 004D34D9. Não executar SQL, não inferir efeitos no servidor. O contrato puro só projeta destinos e continuação local.

## ABI e runtime

PE import directory: MSVBVM60.DLL, 237 imports. Os seis helpers seguintes são imports por nome, não por ordinal no PE:
00401138 __vbaVarTstLt; 0040113C __vbaBoolVarNull; 00401204 __vbaVarAnd; 004012F0 __vbaVarCmpEq; 00401044 __vbaLateIdCall; 0040137C __vbaLateIdSt. Referência externa lista ordinal 507 para __vbaVarTstLt (https://strontic.github.io/xcyclopedia/library/msvbvm60.dll-9618E4752B19CE24EFD729C662C8DB1E.html); não é o mecanismo usado aqui. RuntimeBuild 8988 (231Ch) no VBHeader não é versão da DLL: Microsoft KB Q290887 (arquivo https://jeffpar.github.io/kbarchive/kb/290/Q290887/) lista 6.0.89.64 para SP5; suporte Microsoft https://learn.microsoft.com/en-us/previous-versions/visualstudio/visual-basic-6/visual-basic-6-support-policy confirma runtime distribuído com Windows. Não atribuir SP5/SP6 exato nem DLL 6.0.89.88 sem evidência. Nenhuma DLL correspondente obtida nesta etapa. ABI física do caller preservada; ordem semântica e Null não certificados. Fixture independente [ProbeRuntime.vbp](../../06_EQUIVALENCIA/PROBE_RUNTIME/ProbeRuntime.vbp) e basProbeRuntime.bas: compilar x86 Native Code, sem otimizações; registrar hash/versão e assinatura do runtime e comparar disassembly de ProbeLt e ProbeLtReverso com 004B8F89/004B91C6 (ordem dos dois ponteiros), executar só fixture sintética, registrar resultados e Err.Number de Lt, comparação inversa e Eq/And/BoolVarNull. Não chamar helpers diretamente de Declare sem ABI validada. Não executado/compilado, não integra as 771 avaliações da bancada.

## Aliases

Os quatro call sites 80011000 têm zero argumentos explícitos e limpeza caller de 0Ch; 00495258 após recusa de gerar programação com valor zerado (txtVl_Cartela); 0049ABA2 após validação de Qt_BolaMaxima (LostFocus), 00496F32 txtVl_Cartela e 004972D4 txtDataInicio em cmdVisualizar. Corroboração contextual de SetFocus, não identidade de DISPID. 54 sites 8001000D LateIdSt permanecem hipótese Enabled. TypeLib pública https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a indica 8001300D/80014000; diferença 3000h não permite inferir remapeamento geral. Próxima prova: compilar fixture com um OCX licenciado do mesmo tipo (TDBNumber/TDBDate) com Enabled e SetFocus; confrontar imediatos e helper, sem executar o original. 58 pendentes; nenhuma mudança no CSV V2.

## Integração

[Contrato](basMethodLinksRecuperados.bas), [testes](../../06_EQUIVALENCIA/basEquivMethodLinks.bas): 49 destinos + 1 negativo, 6 calls + 1 negativo, 2 resultados locais de IniciaRodada + 8 continuações = 67 avaliações previstas. 142 entradas e status preservados, sete evidências atualizadas. Não compilado/executado. Evidências anteriores:
```csv
"SORTEIO","004B2610","cmdPlay_Click","parcial","02_CODIGO/SORTEIO/REVISAO_CICLO_METADADOS.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004B8C80","tmrIniSorteio_Timer","parcial","02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004B9E10","tmrSorteio_Timer","parcial","02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004BA3C0","IniciaRodada","parcial","02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004BE0F0","ProcessaPreReserva","parcial","02_CODIGO/SORTEIO/REVISAO_CICLO_METADADOS.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004D0750","SortearBola","parcial","02_CODIGO/SORTEIO/REVISAO_PREDICADOS_ADO_IIDS.md","02_CODIGO/SORTEIO/basSequenciaSorteioRecuperada.bas"
"SORTEIO","004D1D50","FinalizarRodada","parcial","02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md","02_CODIGO/SORTEIO/basFinalizaRodadaClienteRecuperado.bas"
```
