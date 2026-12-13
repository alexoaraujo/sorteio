# Revisão prioritária — formulário principal

Origem: frmSorteioRandomico.frm, export blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840; Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Recortes de código, não substituições do formulário. Os bytes de 28 endereços de estado foram relidos em [PE_ESTADO_REVISAO.csv](../../05_TESTES/PE_ESTADO_REVISAO.csv).

## 004B4F50 — Form_Load

Após ConfiguraFormSQL (004B4FE0), 004B54A8/54B8 gravam -1 em +34/+3A; 004B54C8/54D8/54E8/54F8 zeram +36/+38/+6C/+74. O prefixo 66 nos bytes confirma escrita de 16 bits, não DWORD (o export imprime FFFFFFh para -1). Em seguida chama +764 e cria três objetos Command.

| Campo | CommandText | CommandType | Parâmetros | Evidência |
|---|---|---:|---:|---|
| +B4 | INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?) | 1 | 1 | 004B5535 / 004B56AA |
| +A8 | sp_Creditos | 4 | 6 | 004B5906 / 004B5A67 |
| +A4 | UPDATE Rodadas SET Dt_IniSorteio = ? WHERE ID_Rodada = ? | 1 | 2 | 004B6497 / 004B65F7 |

Os nove CreateParameter tiveram os pushes imediatos e strings UTF-16LE lidos do PE. Ver [matriz](../../03_CONTRATOS/FORM_LOAD_PARAMETROS.csv) e [módulo offline](basContratosFormLoadRecuperado.bas). Em +A8 há Prepared=True candidato, 004B641F (+40, argumento -1). Não confundir criação e configuração com execução. As demais chamadas de controles e handlers permanecem pendentes. A identificação de sp_Creditos como Command de +A8 corrige a ambiguidade de 004D7D70, que é uma tabela de nomes, não seu binder.

## 004B7C50 — tmrHora_Timer

004B7CF3: desabilita timer +2FC (+5C).
004B7D47–004B7D66: se +34 ou +38 não zero, sincroniza relógio pelo binder Dt_Servidor.
004B7D76–004B7D99: se +36 não zero e +38 zero, chama +740; salta para 004B80E7.
Caso contrário, se +38 não zero, testa Second(global) = 0 ou 30, e nesse caso chama 00487650 em 004B7EF1. Predicados isolados no módulo de estado. O trecho posterior inclui transições de programação e sincronização; não traduzido integralmente.

## 004BA3C0 — IniciaRodada

004BA53F zera +34. Valores ID_Programacao, Cd_Rodada e Dt são copiados para +5C, +64 e +44, respectivamente; +44 é copiado a +4C. Em 004BABAE, argumento arg_C não zero pula a criação. No outro ramo, slot +7C0 fornece Word e, se zero, sai; se não zero chama sp_NovaRodada. Em 004BAC01 grava -1 em +36 e consulta rsInfoRodadaAtual. O ramo com falha em 004BAEB2 restaura +3A=-1, +36/+38/+6C=0, antes de ajustes de interface. O caminho de dados copia ID_Rodada (+70), Dt_IniRodada (+3C), Cd_Rodada (+74), TipoRodada (+78); 004BC24A zera o contador +9C em trecho posterior. Não atribuir nomes definitivos aos flags nem reconstruir chamadas de banco sem resolver cada ramo.

## 004D4E40 — AtuInfoRodada

004D51E3, 004D5367 e 004D54EC confirmam respectivamente a atribuição de ID_Rodada (32 bits), Cd_Rodada (16 bits) e TipoRodada (32 bits). Também lê Vl_Linha e Vl_Bingo, mas seu destino COM permanece não resolvido. Adaptador de estado apenas para as três atribuições.

## 004D1D50 — FinalizarRodada

004D1F3F chama o binder sp_FinalizaRodada; seguem consulta de ganhadores (004D215E–004D2191), operação de atualização de prêmios no cliente (004D2586) e referências ao registro de notificação. 004D2C78/004D2C88 zeram +36/+38 depois das operações anteriores. O recorte de estado não chama SQL. O controle de repetição, atomicidade e condições completas de persistência ainda precisam ser verificados. Não foi feita alegação de crédito exatamente uma vez.

## Oito rotinas CalcValores

[CONSTANTES_CALCVALORES.csv](../../03_CONTRATOS/CONSTANTES_CALCVALORES.csv): 56 pares de DWORD imediatos relidos das instruções C7, recompostos em Double IEEE 754 little-endian. Quatro rotinas padrão com oito multiplicações cada; quatro de prêmio garantido com seis cada. As constantes estão ligadas ao endereço de FMUL e aos dois MOV de origem. O CSV não atribui automaticamente cada constante a um campo financeiro: falta seguir a origem do operando Currency, a conversão Double -> Currency e o destino de cada resultado. Não executar nem extrapolar as fórmulas. Os oito procedimentos permanecem rastreados com evidência aritmética, sem corpo traduzido.

Fonte parcial: [basEstadoFormularioRecuperado.bas](basEstadoFormularioRecuperado.bas). A UDT é um modelo analítico de escalares e não uma representação binária do objeto. Nenhum teste de execução VB6 efetuado.


## Revisão seguinte — conclusão aritmética e COM (13/12/2026)

A análise das oito rotinas CalcValores foi concluída em nível aritmético: 56 FMUL com DWORDs conferidos, bases e destinos locais correlacionados, Currency convertido entre cada multiplicação e acumulado atualizado por CyAdd. Ver [CALCVALORES_ANALISE.md](CALCVALORES_ANALISE.md), [CALCVALORES_FLUXO.csv](../../03_CONTRATOS/CALCVALORES_FLUXO.csv) e [basCalcValoresRecuperado.bas](basCalcValoresRecuperado.bas). Os pisos de prêmio garantido usam os valores de Rodada_Config. Os dois primeiros produtos de cada caminho garantido não têm leitura subsequente demonstrada.

A revisão COM resolveu os receptores e métodos dos quatro timers e dos binders ADO. Ver [COM_VTABLE_SLOTS.md](COM_VTABLE_SLOTS.md). Foram mapeadas 373 chamadas dos timers/binders e 129 chamadas em Form_Load, IniciaRodada e FinalizarRodada. Duas chamadas da IID 0104BAD2… permanecem sem TypeLib. O slot +44 de VBA._ErrObject é Raise: o handler passa Err.Number e quatro argumentos Missing. 004D89D0 continua sem corpo.

Form_Load lê App.Major/Minor/Revision e cria três Commands com nove parâmetros. IniciaRodada chama sp_NovaRodada somente quando arg_C=0 e o slot +7C0 retorna True. FinalizarRodada chama sp_FinalizaRodada, percorre GanhadoresRodada e atualiza Jogador.Premios por jogador; a fila de email reutiliza o Command +B4 quando o membro tardio +3AC / DISPID 0x2F retorna não zero. Ver [INICIA_FINALIZA_RODADA.md](INICIA_FINALIZA_RODADA.md).

O binder sp_SORTEIO tem dois ramos de Execute (criação/reutilização) e quatro copybacks Output; sp_AtuInfoRodada_Config tem três copybacks InputOutput. Ver [ADO_BYREF_COPYBACK.csv](../../03_CONTRATOS/ADO_BYREF_COPYBACK.csv) e [BINDER_CACHE_AND_ERRORS.md](../ADO/BINDER_CACHE_AND_ERRORS.md).

O manifesto atualizado registra 24 procedimentos parciais, 8 adaptadores, 5 caminhos sem corpo de negócio, 4 contratos de slot, 11 contratos ADO e 42 procedimentos aguardando tradução. Os testes novos de fórmulas e finalização foram criados, mas não executados em VB6.

## Retomada após interrupção — revisão de cache e VBGuard

Os 16 testes de cache ADO de 004DC138 foram verificados no PE, incluindo 15 campos Command, 6 Recordset, MOV e deslocamento de JZ. Ver [ADO_CACHE_LAYOUT.csv](../../03_CONTRATOS/ADO_CACHE_LAYOUT.csv), [BINDER_CACHE_AND_ERRORS.md](../ADO/BINDER_CACHE_AND_ERRORS.md) e [basAdoCacheRecuperado.bas](../ADO/basAdoCacheRecuperado.bas). Novos adaptadores de caminho normal: sp_NovaRodada, sp_InterrompeRodada, sp_RestartaVendaRodada, sp_AtuTempoRodada. A data retornada por VerStatusRodada é escrita em arg_C por DateVar em 004A869B; caller cmdVerVenda_Click passa 004DC284 em 004B4B12.

O corpo do decisor de erros 004D89D0 foi localizado em modVBGuard.bas. O formulário frmVBGuard.cmdAcao_Click grava o Long 004DC024: 3 sair, 4 tentar, 5 ignorar. 004D9483 lê o retorno. Ver [VBGUARD_RECONSTRUCAO.md](../ADO/VBGUARD_RECONSTRUCAO.md). A afirmação histórica de que o corpo não havia sido localizado está superada; não há tradução completa do diálogo.

### Cinco eventos adicionais do formulário principal

- 004AFC20 cboProgramacao_CloseUp: acessa Recordset no campo +68; se Not EOF Or Not BOF, lê o membro +3A0 (DISPID 9, 004AFDA7) e atribui Recordset.Bookmark (+3C, 004AFDE3); caso ambos True, não atribui. Nome do membro tardio não confirmado.
- 004B00D0 cboProgramacao_KeyPress: atribui Variant Boolean True ao DISPID 0F do membro +3A0 (004B0190). O nome do membro e seu efeito visual não estão confirmados.
- 004B12A0 cmdConfRodada_Click: inicializa instância padrão em 004DC0E8 se ausente, chama slot +2B0 com I2=1 e Missing em 004B13D2 (Show modal candidato).
- 004B46B0 cmdProgramaDia_Click: mesmo padrão com global 004DC1B0 e 004B47E2 (Show modal candidato).
- 004B4AA0 cmdVerVenda_Click: chama VerStatusRodada(+70, 004DC284 ByRef). Status -1: dois Beep e aviso de rodada inexistente; status >=10: dois Beep e aviso de jogo iniciado; caso contrário chama slot +76C (004B4CCA). Título VER VALORES VENDA e estilo de MsgBox 0x40. Nome do slot ainda não confirmado nesta revisão.

Adaptadores isolados: [basEventosFormularioRecuperados.bas](basEventosFormularioRecuperados.bas); testes [basTesteCacheVBGuard.bas](../../05_TESTES/basTesteCacheVBGuard.bas). Nenhum teste VB6 foi executado; o export original não foi alterado.

Inventário de escopo anterior (94 entradas): parcial=29, contrato_slot=4, rastreado_sem_traducao=37, adaptador_caminho_normal=12, caminho_normal_sem_corpo=5, contrato_ADO=7. Os procedimentos VBGuard estão documentados à parte nesta revisão, sem inflar as 94 entradas originais.
