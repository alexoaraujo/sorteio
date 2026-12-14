# P0 — revisão DSX, rotas ADO e IStream

Base dcc8b91d02f1cee40c737198bad5efedcb2a44cc; leitura estática dos blobs originais, sem executar PE, VB6, COM ou SQL. Snapshot V6 preservado. 34/34 registros do catálogo conferidos contra DSX e janela PE (payload 00428487, ajuste de 16 bytes); 23/23 pendentes têm nome e DISPIDs confirmados. Layout de comprimentos: SQL [nome, SQL, 0]; SP [nome, procedure, SQL]. 11/11 ControlInfo, offset, descriptor, backref e owner 0040EDDC verificados. Metadados não são execução.

## Duas rotas SQL independentes exatas
- 0509 qrySeleJogadorPreVenda: BSTR 00421178 + 004211BC formam literalmente o SQL do DSX. Proc 004BE0F0: Recordset15 Source put 004BEB38, Source get 004BEB93, concat 004BEBF7, Source put 004BEC18, Open 004BED17. IID Recordset15 em 00419CCC; slots +70h/+74h/+A0h da TypeLib ADO original. Não demonstra identidade de cursor/lock/lifetime com DSX.
- 0513 qryExcluirJogadorPreVenda: BSTR 00421208 idêntico ao SQL DSX; PUSH 004BF256 -> Connection15.Execute +40h 004BF26A; IID 00418F44 no check HRESULT 004BF280. Mesmo procedimento 004BE0F0. Não executar SQL nem classificar como chamada de envJogoBingo.

## Associações adicionais
0478: binder 004A7BA0 inclui getDate; outra rota SQL com ID interpolado Source 004D0012/Open 004D0108. 0528: Source 004C1E02/004C1F19, coluna adicional Vl_Acumulado e ID interpolado. 04E8: prefixo UPDATE Rodada_Config em 0047BE66 e Execute em 0047CC08, mesmo procedimento, concatenação completa ainda pendente. 03F3/046F/057A binders independentes já conhecidos com diferenças. 0510 CommandText sp_EfetivaCompraCartelas, quatro parâmetros vs dois inputs DSX. 03F9 e 04F7 apenas literais sem uso demonstrado. DSX_23_STATUS.csv contém as 23 linhas, das quais 12 permanecem somente metadados, duas somente literais, nove com rota ou candidato relacionado. Não tratar SQL semelhante como equivalência.

## Varredura dos DISPIDs
34 DWORDs pendentes (23 comandos, 11 recordsets); padrões brutos de imediato PUSH/MOV/CMP/ADD/SUB/TEST/C7/81 em .text: zero. Não é decoder completo nem análise exaustiva de registradores/aliases. Intervalo 0047ACD0..004DC000: duas ocorrências brutas (004A8C93, 004D2425), ambas deslocamentos Jcc rel32, excluídas. 32/32 controles positivos anteriores conferidos por PUSH id e IAT Call/CallLd. Nenhuma nova chamada designer; 11/34 comandos e 32 sites mantidos. 23 pendentes. Não afirmar código morto.

## Continuidade — IStream
MSDERUN original: 3 CALL reais a CreateStreamOnHGlobal IAT 572121D4. PE mapeado por seção, .text RVA 1000, raw 400. 5720518D -> [EBP-10h] -> IStream SetSize +18h 572051AE -> GetHGlobalFromStream 572051C2. 572052DD -> [EBP-18h] -> CopyTo +1Ch 57205307 -> escreve VARIANT VT_UNKNOWN=13 em 57205319 e ponteiro +8 em 5720531E, zera local para transferência. Confirmado produtor de stream em Variant, consumidor final ainda não demonstrado. 57205643 recebe HGLOBAL obtido em 57205623, cria stream em [EBP+18h], slot +14h compatível com Seek 57205661 e passa stream a consumidor +14h 57205676. Identidade do consumidor e conexão com Load/Init/tabela de 28h pendentes.

## MethodLinks e validação
DWORD/JMP 0040F1A8 -> 0040F878 -> 0047ACD0 e 0040F1AC -> 0040F885 -> 0047B890 conferidos. Bases +6F8/+6FC continuam candidatas, evento +1Ch distinto. 15/15 checks agregados estáticos, 1470 avaliações históricas previstas, 0 executadas, 0 certificadas. BAS incremental é projeção não compilada. Próximo: def-use saída VT_UNKNOWN de 572052DD e receptor +14h 57205676, provar vínculo com Load/Init e produtor base+64/base+6C, depois 23 chamadas designer e MethodLinks. Manter pendências anteriores (Advise, ISSColumn 10h, chamador 660851EF, residuais).
