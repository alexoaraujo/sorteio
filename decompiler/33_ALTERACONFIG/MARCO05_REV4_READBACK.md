# Marco 05 — revisão 4

CI 25 aprovada; ZIP 16801619158 verificado localmente, SHA-256 2a946b5d74760731adc4a436a2b7cccd11d91a90f22ce5b56ecb293782546a06. Resumo confirma 62 instruções, 10 pares, seis ponteiros e rtcArray; zero destinos definitivos.

Varredura integral de DWORDs não alinhados no blob original: 0040E038 aparece somente em offset B58A (atribuição já conhecida); 00406ED4 aparece em 7078; 00406EDC e 0040B130 não aparecem literalmente. Ausência literal não exclui referências calculadas, relativas ou runtime. Registrados 32 DWORDs dos dois descritores, sem atribuir semântica aos campos desconhecidos. Próximo passo: análise de relocations, def-use e inicialização runtime. Nenhuma nova equivalência ou associação SQL certificada.
