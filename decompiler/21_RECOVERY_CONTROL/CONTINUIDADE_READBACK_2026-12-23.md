# Continuidade do Sorteio Decompiler — readback 2026-12-23

**Escopo:** auditoria somente leitura do repositório, PRs, CI e fontes históricas da Biblioteca.  
**Branch de integração:** `integration/p0-descriptor-clean-20261222` (PR #22).  
**Base observada:** `decompiler` em `dcb22f40e6eec845847a4fe4577d22752318e218`.  
**HEAD da PR #22 no readback:** `407ae907acca01ce7305a89bef5ed08534b2c232`.

Nenhum executável original foi executado; nenhum banco foi alterado; nenhuma credencial, senha ou valor de `_TabCod.ULTIMO` foi consultado.

## 1. CI e pull requests

### PR #22 — proveniência do descriptor/callback e pacote SQL

- Run v84: `51235726406`, job `audit`, conclusão `success`.
- Artefato: `sorteio-descriptor-provenance-v84`, ID `17622023428`, 8.482.764 bytes; ZIP baixado e `report_v84.json` inspecionado.
- HEAD `407ae907...`: 17 workflows associados, 17 `success`, nenhuma falha.
- A PR permanece aberta; não foi mesclada.

### Resultado específico v84 — `MSVBVM60.DLL!6605B680`

Origem verificada: `decompiler/sorteio_original/MSVBVM60.DLL`, SHA-1 `794c35890febf980e4d86402a72bb58d83139110`.

- Entrada observada: `6605B680 MOV EDI,[ESP+14h]`.
- Epílogo observado: `6605B74C POP EDI; 6605B74D POP ESI; 6605B74E POP EBP; 6605B74F POP EBX; 6605B750 RET 4`.
- `direct_call_xrefs`, `direct_branch_immediate_xrefs`, `raw_absolute_pointer_refs` e `raw_rva_refs`: vazios.
- A auditoria não identificou predecessor alcançável que comprove o owner/entrada do bloco nem quatro saves correspondentes em caminho CFG validado.
- O candidato linear iniciado em `6605B5A0` termina em outro `RET 0Ch`; não comprova a entrada de `6605B680`.

**Conclusão:** PASS para o escopo estático delimitado de v84; a origem real de `[ESP+14h]`, o owner do bloco e a identidade do receptor continuam **não resolvidos**. A ausência de referências diretas não exclui dispatch computado, patch runtime ou caller externo. Próximo gate: recuperar o mecanismo de entrada indireta e provar stack ownership por bytes e CFG alcançável.

### PR #21 — scaffold isolado frmSenhaMes

- Run `51134682995`, job `static-scaffold-check`: `success`.
- O pacote é scaffold estrutural/UI com adaptador mock `smNotConfigured`; não autentica, não gera credenciais, não consulta ADO/SQL e não persiste.
- Não houve compilação VB6 nem equivalência funcional. Os sete procedimentos originais `Proc_8_*) permanecem sem tradução integral; a cadeia `Proc_8_2 -> Proc_8_3/GeraSenhaMetaNEW` tem proveniência estática parcial, sem vetor independente de equivalência.
- PR permanece aberta e mergeable no último readback.

### PR #20 — port Python/Qt

- HEAD `6ee1dc1edc2d576ffafc8e22001d25edeb260c0a`: quatro runs associados, todos `success` (dois workflows em push e pull_request).
- Jobs `unit-tests` e `qt-smoke` concluídos com sucesso.
- Continua sendo protótipo de domínio/orquestração: sem adaptador SQL Server, sem corpos server-side comprovados para `sp_SORTEIO` e `sp_FinalizaRodada`, e sem equivalência funcional homologada.

### Outras PRs abertas observadas

| PR | Estado no readback | Observação |
|---|---|---|
| #2 | aberta, não mergeable | Auditoria separada `dbBingo_Origem_2004`; run histórico PASS; 86 definições SQL classificadas para reexport; 23 DSX pendentes. |
| #3 | aberta, não mergeable | Política/laboratório AWS estático; autenticação Windows, ambiente remoto e MCP não comprovados. |
| #4 | aberta, mergeable | Marco 05 parcial; não promove DSX nem equivalência. |
| #5 | aberta, não mergeable | Auditoria integral de blobs ainda não executada no ambiente cloud; nenhum run associado ao HEAD atual no readback. |
| #6 | aberta, mergeable | Auditoria estática do VB Decompiler; run `49625786738` PASS; não comprova compilação ou equivalência. |

Não foi realizado merge automático de nenhuma PR.

## 2. Inventário SQL e divergências de snapshot

A PR #22 adiciona 226 arquivos SQL:

- 161 tabelas;
- 41 stored procedures;
- 8 views;
- 2 rules;
- 4 tipos definidos pelo usuário;
- 5 funções;
- scripts adicionais de schema/usuário.

O arquivo combinado `schema_dbBingo_2004.sql` confirma 161 `CREATE TABLE`, 41 `CREATE PROCEDURE`, 8 `CREATE VIEW` e 5 `CREATE FUNCTION`.

Comparação com o DDL histórico da Biblioteca:

- `dbBingo.sql`: 177 declarações `CREATE TABLE`.
- `schema_Tables_dbBingo.sql`: 161 declarações `CREATE TABLE`.
- Os oito objetos `view_*) são tabelas em um snapshot e views no outro: `view_UltimaRodada`, `view_QuemJoga`, `view_LogAcaoVBGO`, `view_LogAcaoBGO`, `view_LogAcao`, `view_ComissaoVBGO`, `view_ComissaoBGO`, `view_Comissao`.
- Oito nomes adicionais aparecem apenas em `dbBingo.sql) entre os dois DDLs comparados: `VersaoDB`, `LOGIN`, `AUXTF`, `Associado_LogPagtoComissao`, `Associado_ComissaoPagto`, `_PreReservaAtol`, `_FranquiaZero`, `_Aux_FranquiaZero`.

Essas diferenças são tratadas como snapshots divergentes até reconciliação com o catálogo nativo; não inferir exclusão, migração ou equivalência.

### `dbo._TabCod`

- `dbBingo.sql): `CHAVE varchar(50) NOT NULL`, `ULTIMO varchar(50) NULL`, sem PK explícita no trecho.
- `schema_Tables_dbBingo.sql): mesmos campos e tipos, com `PK__TabCod` clustered em `CHAVE`.

Não consultar nem exportar o valor real de `ULTIMO`. A divergência de PK deve ser reconciliada com a origem correspondente.

## 3. Binários presentes e arquivos não localizados no Git

O tree da branch `decompiler` contém os binários originais relevantes, incluindo:

- `decompiler/sorteio_original/Sorteio.exe` — 909.312 bytes, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- `MSVBVM60.DLL` — 1.386.496 bytes, blob SHA `794c35890febf980e4d86402a72bb58d83139110`.
- `ctrlCartela15.ocx` — 77.824 bytes.
- `ctrlPainel.ocx` — 61.440 bytes.
- Demais DLLs/OCXs/TLBs, incluindo `MSDERUN.DLL`, `MSDERUN_TYPELIB_1_1033.tlb`, `VideoBingo.dll` e controles auxiliares.

Os nomes versionados dos controles são `ctrlCartela15.ocx` e `ctrlPainel.ocx`; não encontrei arquivos com os nomes literais `cartela.ocx` e `painel.ocx`. Não é necessário reenviar `Sorteio.exe) ou esses controles enquanto os blobs e hashes permanecerem íntegros.

Não há arquivos `.mdf`, `.ldf`, `.bak` ou relatórios `.rpt` no tree Git atual. A documentação histórica registra dois conjuntos distintos, que não devem ser confundidos:

1. `dbBingo.mdf`: 2.359.296 bytes, SHA-256 `4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af`; relatório de metadados registra 177 tabelas/1.279 colunas, zero páginas de dados de usuário e referência a log separado não fornecido.
2. Cópia de trabalho pareada `dbBingo_AUDIT.mdf` / `dbBingo_AUDIT.ldf): MDF 5.505.024 bytes, SHA-256 `cb528e299e715b4993a6c038c6b9dc891fb68c342b362541ae54b7d433717b65`; LDF 2.424.832 bytes, SHA-256 `16bda68709687aa4b80c7078d1b21a082f15a708e8b12f5f4414b958671f723f`. Os relatórios dizem que as cópias foram recebidas e o catálogo extraído anteriormente, mas os arquivos brutos não estão versionados.

## 4. Transferência necessária

Para tornar a reconciliação do SQL reproduzível, anexar novamente:

1. `catalago_dbBingo_AUDIT.rpt` (nome preservado como recebido);
2. `CHECKDB_dbBingo_AUDIT.rpt), preferencialmente com saída completa e sem `NO_INFOMSGS);
3. se disponíveis, somente cópias de trabalho do par `dbBingo_AUDIT.mdf` e `dbBingo_AUDIT.ldf`, conferindo os SHA-256 acima.

Alternativa se os arquivos não estiverem disponíveis: exportação metadata-only das views `sys.tables`, `sys.columns`, `sys.types`, `sys.indexes`, `sys.key_constraints`, `sys.foreign_keys`, `sys.check_constraints` e `sys.default_constraints`.

Não enviar linhas de negócio, senhas, PII, segredos de conexão ou valores de `_TabCod.ULTIMO`.

## 5. Pendências globais preservadas

O roadmap-base consultado é datado de 2026-12-19 e deve ser tratado como baseline histórico, não como estado atualizado automaticamente pelos novos PRs:

- 23 comandos DSX ainda pendentes; zero novas chamadas DSX confirmadas.
- Objetivos P0 6 e 7 continuam abertos: receptor/instância runtime e cadeia de stream ainda não provados.
- 0/1.470 avaliações de equivalência executadas e zero arquivos certificados no checkpoint consultado.
- VB6 nativo permanece bloqueado até VM licenciada/runner isolado verificável.
- SQL permanece parcial: o catálogo MDF é metadata-only; corpos e efeitos server-side exigem fonte correspondente e validação.
- O port Python/Qt e o scaffold frmSenhaMes não são substitutos homologados do executável legado.

## 6. Próximas ações técnicas

1. Reconciliar o catálogo de 177 objetos com os 161 scripts de tabela, 8 views e os oito objetos exclusivos do outro DDL.
2. Reexportar/validar os relatórios SQL e confirmar o resultado completo de DBCC na cópia de trabalho.
3. Prosseguir a recuperação de entrada indireta/stack ownership em `6605B680`, sem atribuir semântica a `[ESP+14h]` antes de CFG alcançável e bytes.
4. Manter as PRs separadas até revisar conflitos e dependências; não mesclar checks verdes como se fossem prova de equivalência.
5. Continuar as frentes de SENHA apenas com proveniência estática e testes autorizados/sintéticos; não transformar o scaffold em autenticador.

**Estado deste readback:** documentação e validações estáticas concluídas; integração funcional e equivalência total ainda não concluídas.
