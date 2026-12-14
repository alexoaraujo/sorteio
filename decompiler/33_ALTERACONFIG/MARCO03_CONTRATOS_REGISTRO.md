# Marco 03 — índice e contratos de Registro
Data: 2026-12-14. Readback: commit d3f4cce30633fd540fe046481dc68004cfaa1d2d; workflows 49372715913 e 49372715954 PASS. Artefatos de Marco 02 conferidos novamente, mais contrato MSVBVM60 original 16798509711 (SHA-256 cbaf28fc76cc2102eb725d0cc113bb1e38ebca1d9900ba3ed6390ea63df65c54).
Índice local executado: 3588 registros, 29 chamadas corroboradas em tabela separada; SQLite integrity_check ok. Não representa 3588 funções nem equivalência. Pseudocódigos indexados por caminho e hash, não replicados. CI dedicada pendente.

## Ordinais
MSVBVM60 100 ThunRTMain RVA 357C; 689 rtcGetSetting RVA F69BC; 690 rtcSaveSetting RVA F6B72. Exportações nominais sem forwarder no artefato original. Namespace separado SHA-256/RVA. 004071F0: 18 chamadas SaveSetting, 00408BA0: 11 chamadas GetSetting; concordância Capstone/objdump e função proprietária Ghidra. ThunRTMain: stub em 00401D62, chamado pelo entry 00401D68. ABI completa e retorno de cada chamada ainda pendentes.

## Correção da hipótese INI
Os literais Conexao, EMail e META.INI são argumentos das funções de configurações do runtime VB6; o contrato GetSetting/SaveSetting corresponde ao Registro do Windows, não a uma escrita INI direta. No pseudocódigo 004071F0: cinco chamadas Conexao, oito META.INI em dois ramos e cinco EMail. Em 00408BA0: cinco leituras iniciais sem argumentos recuperados pelo Ghidra, cinco EMail e uma META.INI. O caminho efetivo da chave, nome da aplicação, tipos e valores padrão exigem rastrear argumentos e corpo original do runtime; não excluir outros acessos a arquivos. Não publicar valores históricos de credenciais.

## Fronteira SQL
Nenhuma chamada direta SQL adicional comprovada. ODBC/dbBINGO e correspondência semântica de e-mail CadFranquia continuam como evidência de configuração, não prova de acesso à tabela. Nenhuma execução de EXE ou alteração do banco.

## Continuidade
Validar CI 21-alteraconfig-knowledge; resolver VBHeader 00402404 e as três referências sem proprietário (004081A7, 00408905, 0040A327), recuperar argumentos de configuração e iniciar grafo COM isolado. Preservar stubs até certificação das assinaturas e corpos.
