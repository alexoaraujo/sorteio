# P0 — revisão 6: origens do normalizador e direção do IStream

Base f40b76cfb4da5b518c538308c5abd7815392584e. PEs originais recuperados pelo GitHub com blobs esperados; 12 assinaturas conferidas, 3 janelas preservadas, objdump x86 local sobre janelas extraídas. Sem execução de PE ou COM.

## Normalização 660C6334
O alocador em 660C6352 recebe o tamanho DWORD[record]; 660C6363–660C6373 copia todos os bytes, inclusive o DWORD final. 660C6375 recarrega o ponteiro ORIGINAL de [EBP+0Ch]. 660C637A–660C6395 deriva out+00, +24, +04 e +08 de endereços originais; 660C6459 deriva out+28 da base da cópia; 660C6447 publica a base da cópia em out+30. Os dois registros DE, embora quase idênticos, mantêm identidades de ponteiro distintas. Não confundir esta estrutura de saída (34h) com o entry A0h ou objeto 1A0h.
| Registro | out+00 | out+24 | out+04 | out+08 |
|---|---|---|---|---|
| 004131A0 | 004131D8 | 00413270 | 004132AE | 004132C2 |
| 004132D0 | 00413308 | 004133A0 | 004133DE | 004133F2 |

Ambos: out+28 = copy+D0h, out+30 = copy, out+2C = FFFFFFFF; raw+18 e WORD[metadata+92h] zero, portanto o loop de strings não é executado sob estes argumentos. O último DWORD dos registros DE coincide com o deslocamento da própria célula a partir de 004131A0 (12Ch/25Ch). Censo byte a byte de 12 registros: há coincidências próximas do final nos oito primeiros (desalinhadas em alguns casos), mas a regra de DWORD final não é geral. Não atribuir semântica de relocation ou consumidor sem prova adicional.

## IStream temporário: correção de direção
Após attach 6607A065/6608ACEB e operações intermediárias, os wrappers, se o temporário existe e os ramos anteriores não falharam, usam Seek +14h para obter comprimento e reposicionar. CopyTo +1Ch em 6607A0DF tem this=[EBP-4], destino=[EBP+0Ch], comprimento [EBP-8]:[EBP-0Ch]; em 6608AD60 this=[EBP-4], destino=[EBP+08h], comprimento [EBP-0Ch]:[EBP-10h]. Os dois ponteiros de contagem são nulos. Release do temporário em 6607A101/6608AD72. Trata-se de cópia de retorno para o stream externo, não evidência de alimentação do loader pelo recurso 004283EC. Não inferir ausência absoluta de outras rotas.

## Gate
23/34 comandos DSX continuam sem site corroborado (11 com recordset, 12 sem); lista nominal extraída do CSV canônico, zero novos. Próximo: seguir as origens distintas do normalizador até 66008A7E e 6606DA5B, identificar o consumidor da célula relativa se existir, provar contexto/alias de 6605B60F e o argumento efetivo de 6605A11F/6605A310, separar caminhos de leitura de wrappers de escrita e vincular 004283EC a MSDERUN. MethodLinks +6F8/+6FC e objetivos originais 6/7 continuam OPEN. Não alterar VB6 nem mecanismos de autorização. CI v6 PASS — run 49662716881, job 152965408062, artifact 16938195004; logs and metadata verified, ZIP not independently extracted.

