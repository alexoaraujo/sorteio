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
