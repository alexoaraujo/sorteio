# Revisão do ciclo de rodada e registro de variáveis — 13/12/2026

Análise estática do PE original (main/Sorteio/Sorteio.exe, blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49) e dos exports preservados. Os novos módulos são modelos analíticos, não fontes originais nem substitutos dos eventos. Não executar contra produção.

## 004D7D70 — registro de variáveis do formulário (nome analítico)

Entrada possui prólogo x86, __vbaExceptHandler (004D7D76), __vbaRedim (004D7EF3), rtcArray (004D88E3), restauração de quatro referências de objetos (004D88F8..004D8947), __vbaVarMove para 004DC038 (004D8957/004D895C), limpeza e retn 4 (004D89C8). Não é tabela de dados bruta. Nome de procedimento original não recuperado. Array intermediário de 52 Variants (0..51), com 26 pares alternados: BSTR de nome e Variant de referência. O índice final 0x33 é observado em 004D88C0. A matriz [FORM_VARIAVEIS_NATIVAS.csv](../../03_CONTRATOS/FORM_VARIAVEIS_NATIVAS.csv) contém nomes, offsets e VARTYPEs, conferidos por leitura de BSTR UTF-16LE, displacement e imediato nas instruções do PE. 0x400B=Boolean ByRef, 0x4007=Date ByRef, 0x4003=Long ByRef, 0x4002=Integer ByRef, 0x4008=String ByRef, 0x4009=IDispatch ByRef (via temporário e cast/writeback), 0x6008=array BSTR ByRef. A referência de matBolasSorteadas aponta a +84, enquanto outros acessos ao array podem usar campos do descritor; não reinterpretar como conflito com o acesso +90 do consumidor. Não reproduzir ponteiros ByRef no modelo de catálogo [basMetadadosFormularioRecuperado.bas](basMetadadosFormularioRecuperado.bas).

A varredura de todos os bytes do PE pelo literal little-endian 38 C0 4D 00 encontrou nove ocorrências. Todas são parte de MOV ECX,004DC038 seguido de CALL [00401028], __vbaVarMove. Ver [GLOBAL_004DC038_XREF.csv](../../03_CONTRATOS/GLOBAL_004DC038_XREF.csv). A rotina do DataEnvironment escreve Array("Empty") em 0047B920; frmProgramacao escreve em 0049EEAA; formulário principal em 004D8957. Não foi encontrado consumidor direto por essa busca; leitura indireta, endereços calculados ou uso pelo runtime não estão descartados.

## 004B0730 — CancelarRodada

004B078F rtcIsMissing testa argumento opcional; se ausente, 004B07C0 grava VT_BOOL True no argumento. 004B07DD converte a Boolean, False salta a 004B08AE, True pergunta confirmação. 004B086C MsgBox; somente vbYes (6) passa pelo ramo de confirmação (004B0874), demais respostas seguem ao epílogo 004B102C. 004B08E6 desabilita timer +30C. Há alterações visuais e mensagem de interrupção. Em 004B0CD7..004B0D32 o IIf usa Fl_SorteioEmAndamento e as duas datas +4C e +44; 004B0D68 chama binder de programação com situação 6. 004B0D86 chama slot +7C8 e 004B0D9A chama sp_InterrompeRodada com referência a ID_Rodada. Após essas chamadas, 004B0DA9/004B0DB9/004B0DC9 gravam True em Fl_AguardandoInicio, False em Fl_RodadaEmAndamento e Fl_SorteioEmAndamento. Cinco setters tardios de DISPID 8001000D aparecem a seguir. O adaptador contém somente confirmação e efeitos escalares posteriores, não reproduz persistência, mensagens completas ou handlers. Não confundir este caminho cliente com rollback, cancelamento transacional ou exclusão de registros.

## 004B2140 — cmdPause_Click

004B21B5 grava True em Fl_Pausa; 004B2213 atribui VT_BOOL False a Me+3B0/DISPID 8001000D e 004B227A atribui True a Me+3B4/mesmo DISPID. 004B22C4 escreve Caption "Próx" no accessor +31C; 004B2344 chama +1C8 desse receptor. Nomes dos controles +3B0/+3B4 e semântica de +1C8 ainda não confirmados. O adaptador reproduz os quatro efeitos escalares, não a chamada final ou handler.

## 004B2610 — cmdPlay_Click

004B2685 testa Fl_RodadaEmAndamento. Se True, 004B269B limpa Fl_Pausa e os setters tardios em 004B270B/004B2784/004B27FD escrevem False em +3B4, True em +3B0/+3C0. 004B2833 formata legenda de próxima data, depois sai (004B2933). Caso contrário, testa BOF/EOF de rsProgramacao (004B2955, 004B29AC) e avisa que não há programação apenas se ambos True (004B29ED..004B2A09). Com registro, compara Situacao com 1,6,2 por OR (004B2F0E..004B2F66). O ramo correspondente pergunta sobre venda interrompida e o alternativo sobre iniciar rodada (004B3250, 004B3513). Somente resposta 6 segue ao ponto comum 004B3598; o local var_24 distingue os caminhos. 004B35A2 grava Fl_PrimeiraRodada=True, 004B35C3 chama slot +75C com local Word ByRef e recebe Word; se retorno zero sai. Se não zero, 004B35E2 limpa Fl_Pausa e segue setters de controles. Não recuperar integração operacional por suposição.

## 004BE0F0 — ProcessaPreReserva

Consulta histórica lê Cd_Jogador, Qt_Cartela em PreReserva com Dt_Sorteio e ORDER BY Chave (004BE3DE/004BE3F9); laço de leitura/conversão e chamada do binder em 004BE95A. Segundo trecho consulta PreVenda com Cd_Prevenda=0 (004BEBD4) e chama o mesmo binder em 004BF158. Conversões I2 para quantidade e I4 para jogador em 004BE91D/004BE92E e 004BF11B/004BF12C. Após cada chamada, o Variant de retorno é liberado; Recordset.MoveNext (+90) segue (004BE9A7, 004BF1A5), e há referência a DELETE de PreVenda (004BF256). A fonte contém apenas conversões escalares. As condições completas de processamento, os flags de compra, a atomicidade, tratamento de falhas e persistência não são traduzidos para execução.

## 004CD2C0 — FinalizarVenda

004CD437 exibe "Venda de Bilhetes Finalizada !!!". 004CD509..004CD5CA contêm montagem de INSERT/SELECT sobre Rodada_Jogadas; depois slot +76C (004CD719). 004CD729/004CD732 classificam TipoRodada 2 ou 3 para o ramo que contém atualização de Vl_Acumulado em Rodada_Config (004CD743). Há chamadas +7C de objeto global antes e depois, ainda sem nome comprovado. O adaptador apenas recupera o texto e a classificação de tipo; não executa DML, cálculo, mudança de venda ou reprodução de efeitos externos.

## 004CDC20 — IniciarJogo

004CDD26 chama +7C no receptor derivado do global 004DCB20, com argumento 11. 004CDD97 exibe "Aguarde...Iniciando Jogo". 004CDE96 chama Me+710 com ID_Rodada ByRef e ponteiro de Variant retorno. NOT do resultado e __vbaBoolVarNull (004CDEE0/004CDEE7) controlam desvio: se resultado Boolean True, chega a +7A4 em 004CDF31; se False, pula a 004CDF40. A função isolada limita a entrada a Boolean; demais subtipos e Null ainda não modelados. Não executa o início do jogo. Rótulos dos slots e métodos globais ainda precisam de correlação de interface.

## Retorno de 004A5D70 — sp_EfetivaCompraCartelas

Revisão das referências locais na faixa 004A5D70..004A7190: var_30 aparece em limpeza excepcional (004A70F3) e na cópia final a arg_8 (004A7162), seguida dos três DWORDs restantes em 004A7167/004A716D/004A7173. Não foi localizada atribuição explícita a esses quatro locais no listing, nem passagem explícita por referência do primeiro; os dois caminhos normais descartam objeto retornado por Execute. Os call sites de ProcessaPreReserva também descartam o Variant. Hipótese: retorno Variant default Empty inicializado pelo runtime. Não certificada, pois a inicialização por descritor de frame e possíveis aliases ainda não foram analisados. Handler 004A6F01 chama 004D89D0; resultado 3 reemite Err.Number em 004A7048; 4/5 passam -2/-1 a __vbaResume (004A70C5/004A70D6). Preservar os valores brutos, não presumir sintaxe Resume correspondente. O binder permanece parcial.

## Entregas e limites

[basCicloRodadaRecuperado.bas](basCicloRodadaRecuperado.bas) e catálogo de campos são recortes offline. Todas as sete entradas anteriormente somente rastreadas agora possuem recorte ou catálogo com fonte; nenhuma recebe classificação de equivalência integral. Não foi feita compilação VB6, execução do PE, acesso a banco ou testes COM. A TypeLib Sheridan e o consumidor indireto de 004DC038 continuam pendentes. A publicação preserva os exports e Project.vbp.
