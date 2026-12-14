# Cadeia de inicialização do cabeçalho e construção da classe 7

Base b955531fd66a21d4966ee016322b4c6dd5eea20b. Runtime 794c35890febf980e4d86402a72bb58d83139110; PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Leitura de bytes e interpretação manual, análise estática sem execução.

## Cadeia de inicialização
0040CC20 PUSH 0040CEAC (cabeçalho VB5!). Export ThunRTMain 6600357C recebe o ponteiro em [EBP+8]; 660035A4 carrega ESI, grava global 6610E76C, e encaminha ESI para 66003634 (call 660035D3). 66003634 lê primeiro argumento em EDI; 660036CD passa EDI para 6600386D. Esta também lê EDI do primeiro argumento; no recorte até 66003954 não há redefinição direta de EDI, preservação pelos callees é inferida da ABI. 66003954 passa EDI a 660079C3 (segundo argumento também derivado do cabeçalho). 660079EC encaminha primeiro e segundo argumentos a 66007A6B; esta carrega ESI do primeiro argumento e passa ESI em 66007ABC para 66007BDA. 66007BDA encaminha o primeiro argumento em 66007C00 para 66008D68. A rotina lê ESI=[EBP+8], e [ESI+44h]/[ESI+4Ch] alimentam a contagem e ponteiro de descritores.

Os oito rel32 (seis da inicialização e dois de construção) foram relidos. A cadeia e passagem do ponteiro são sustentadas pelo caminho normal estático, condicionado aos gates de erro/estado; não se afirma execução efetiva. A ligação do thunk do PE ao export e o fluxo alternativo integral ainda devem ser verificados.

## Classe 7
6606DB57 chama 6606DD7E, que testa o argumento de flag, instala vtable auxiliar 66029BB8 se não zero, chama 6606DF64 em 6606DD97 com argumento zero e o argumento seguinte, e instala vtable 66029B80. 6606DF64 instala auxiliares e 66029C40, grava argumento em +10h. O chamador 6606DB62 posteriormente substitui a vtable principal por 66029B40 e registra +24h=7. Esse encadeamento demonstra fases distintas de inicialização; as vtables intermediárias não são a interface pública do designer. A subinterface +1Ch do owner publicado por 66068EFE é outro objeto e continua não resolvida.

## Estado
8/8 edges, 13/13 assinaturas, 5/5 verificações agregadas. 23 DSX pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas. Nenhum novo site de comando, corpo VB6 ou equivalência promovidos. Próximo: confirmar IAT do thunk PE e gates de inicialização; seguir helper comum 6606DF64, campos +40/+4Ch do registro, patch owner+1Ch, vtable pública, argumentos DSX. Preservar demais prioridades.
