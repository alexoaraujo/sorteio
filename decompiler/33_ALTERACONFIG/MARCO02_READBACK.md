# Marco 02 — AlteraConfig: readback independente

Run 49369328843, job 151937565988, commit e859c1a26e7e2466d6ceca9af21fb94707e9fc20. Todos os passos da CI concluídos com sucesso, inclusive preservação dos originais. Quatro ZIPs baixados e verificados localmente: SHA-256 externo coincide com API; três manifestos conferidos, conjunto exato de arquivos, tamanhos e hashes de 33 payloads; hashes dos três checkpoint.json coincidem com custody/report.json. Identidade alvo/commit/SHA-256 consistente. Equivalência não certificada.

## Métricas
116 imports, 0 exports, 5 recursos; 18.779 instruções lineares, 16.161 limites/bytes coincidentes com objdump, 2.618 divergentes/ausentes, 255 bytes skipdata. 2.380 arestas lineares (1.190 diretas internas, 859 IAT candidatas, 297 indiretas não resolvidas, 34 diretas externas). Ghidra: 24 funções reconhecidas, 1.038 fluxos, análise reportada complete, cinco pseudocódigos candidatos. Inventário anexo: 35 binários históricos + 1 utilitário, 413 evidências, 19.534 registros CSV históricos; 23 DSX históricos inconclusivos, sem alteração.

## Revisão de pseudocódigo
| RVA | VA | Evidência | Limite |
|---|---|---|---|
| 1D68 | 00401D68 | push VBHeader 00402404, chamada Ordinal_100 no candidato | Ghidra interpreta bytes após chamada como código; delimitar startup/noreturn |
| 71F0 | 004071F0 | 18 chamadas Ordinal_690 no candidato: Conexao (5), META.INI (8 em dois ramos), EMail (5); composição de strings, mensagem de sucesso referenciada | classificação gravação candidata; ABI e destino de persistência não certificados |
| 8BA0 | 00408BA0 | 11 chamadas Ordinal_689 no candidato, buscas UID=/PWD=, controles slot A4h; referências META.INI, EMail e dbBINGO | classificação leitura candidata; parser e defaults não certificados |
| CE80 | 0040CE80 | literal Erros.txt e chamadas __vbaFileOpen, __vbaPrintFile e __vbaFileClose | fluxo de arquivo confirmado no pseudocódigo candidato; modo/caminho e erros pendentes |
| D5C0 | 0040D5C0 | WIN.INI, MAPI, MAIL, conversão ANSI, chamada 00404E38 | resolver wrapper/ABI |
 
Nota de contagem: 71F0 contém 18 ocorrências textuais de Ordinal_690 (5+8+5); 8BA0 contém 11 de Ordinal_689 (5 sem argumentos recuperados pelo decompilador, 6 com argumentos). Não equivalem a chamadas executadas.

## 17 referências
14 têm proprietário candidato: 71F0 (5), 8BA0 (7), CE80 (1), D5C0 (1). As três restantes: ponteiros RVA 81A7 (cmdOk_Click), 8905 (Form_Load), A327 (RecuperaRegistro), instruções candidatas 81A6/8904/A326 sem proprietário. Nomes de eventos não vinculados definitivamente a entradas. O arquivo ghidra_focus.tsv é fonte canônica desta revisão.

## dbBingo
O candidato 8BA0 contém processamento de conexão ODBC e referência ao nome do banco histórico. Nenhuma nova chamada SQL direta certificada. Correspondência CadFranquia e-mail continua sem prova de acesso à tabela; não equiparar credenciais ODBC a dbo.USUARIOS. O export histórico não substitui instância ativa. Não publicar valores de credenciais extraídos, nem pseudocódigo bruto que possa contê-los.

## Próximo gate
Marco 03: indexar arquivos de funções, fluxos e arestas por SHA-256/RVA em namespace independente; validar metadados VB6 e resolver ordinais 689/690 pela DLL original. Recuperar outros candidatos 8430, A5B0, AB30, AE30, B130, 4E38 e a ligação dos três eventos. Preservar stubs até assinatura e corpo comprovados. Nenhum binário executado, nenhum SQL alterado.
