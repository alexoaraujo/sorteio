# AUD-956 — Reconciliação entre branches: DSX, parâmetros e binders ADO

Data: 2027-01-01
Branch atual: reconstruction/vb6-source-parser-20261230
Branch de referência: decompiler
Commit da branch de referência: `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`

## 1. Resultado executivo

A branch `decompiler` contém evidência adicional que valida a leitura do DSX e ajuda a separar os comandos DataEnvironment dos comandos ADO criados dinamicamente:

- O blob `envJogoBingo.dsx` da branch tem Git blob SHA `cb29b8f2043ce0500117d80394c4c1df02243f5a`, exatamente igual ao resultado de `git hash-object` sobre o DSX local em `D:\Ghidra_Loto\Nova pasta\envJogoBingo.dsx`.
- Os 34 primeiros offsets UTF-16LE dos nomes de comando em `DSX_COMANDOS_XREF_CANDIDATOS.csv` coincidem com os 34 offsets extraídos em AUD-955: **34/34**.
- `DSX_PARAMETROS_REGISTROS.csv` contém 79 registros em 22 grupos de comandos, com 79 offsets únicos. `VALIDACAO_DSX_PARAMETROS.json` informa zero divergências de releitura dos registros.
- A projeção estática `basQryBingoContratos.bas` contém 16 ramos VA, dos quais 12 constroem arrays de parâmetros e quatro não têm array de parâmetros.
- A comparação DSX versus binder ADO revela divergências de assinatura/procedimento que impedem tratar comandos com nomes parecidos como o mesmo contrato.

Os arquivos de referência da branch foram preservados em `docs/audits/AUD-956-*`. Eles são cópias de evidências de outra branch, não fonte VB6 original.

## 2. Proveniência dos artefatos de referência

| Artefato na branch `decompiler` | Git blob SHA |
|---|---|
| `envJogoBingo.dsx` | `cb29b8f2043ce0500117d80394c4c1df02243f5a` |
| `envJogoBingo.dsr` | `b52f9302fe6d6075eb014c0a453094045d9ea684` |
| `envJogoBingo.comandos.csv` | `10132d020a9ea42e7222bf8ce84951c0c9bf0d75` |
| `DSX_COMANDOS_XREF_CANDIDATOS.csv` | `4a3ed45c976352171fe909f0005ecd7b15264fe9` |
| `DSX_PARAMETROS_REGISTROS.csv` | `7d7b067e3a0990d3b9b0d4372bea0cbfbabdc4bf` |
| `VALIDACAO_DSX_PARAMETROS.json` | `e2fdf2ace404a9b1135daa134f786452d39dd992` |
| `basQryBingoContratos.bas` | `9739f6022c95a2b3e643e7499cd485fd39c36ba3` |
| `envJogoBingo.reconstrucao.md` | `fd3e8510bdad272b2787b04ed8699870b3e07d55` |

Cópias de referência preservadas:

- `AUD-956-DECOMPILER-BRANCH-DSX-COMMAND-XREF-REFERENCE-20270101.csv`
- `AUD-956-DECOMPILER-BRANCH-DSX-PARAMETER-RECORDS-20270101.csv`
- `AUD-956-DECOMPILER-BRANCH-DSX-PARAMETER-VALIDATION-20270101.json`
- `AUD-956-DECOMPILER-BRANCH-ADO-BINDER-CANDIDATE-20270101.bas`

Os quatro arquivos de refer?ncia copiados foram verificados com `git hash-object`: os hashes locais coincidem exatamente com os Git blob SHAs da branch `decompiler` listados acima.

## 3. Comparação binária e de offsets

### 3.1 DSX

- Tamanho local: 15.356 bytes.
- Git blob SHA local: `cb29b8f2043ce0500117d80394c4c1df02243f5a`.
- Git blob SHA da branch `decompiler`: o mesmo valor.
- Conclusão: o DSX usado em AUD-955 e o DSX da branch de referência são byte a byte idênticos.

### 3.2 Nomes de comandos

Os 34 offsets iniciais em `dsx_name_utf16_raw_offsets` foram comparados com `name_utf16le_offset` em AUD-955. Resultado: **34/34 correspondências**. O CSV consolidado é `AUD-956-DSX-CROSS-BRANCH-RECONCILIATION-20270101.csv`.

### 3.3 DSR

Os arquivos DSR não são byte a byte idênticos:

- Blob da branch `decompiler`: `b52f9302fe6d6075eb014c0a453094045d9ea684`.
- Git blob local: `6884776c39786b4ea6df07511be18f8bc00faf1d`.
- SHA256 local: `893027ee79011d6674ee4c8089c501d878b7f8443b11f6f923840a4433e0e8a7`.

Após normalizar CRLF/LF, remover as colunas de bytes de máquina do listing local e remover o comentário `Offset`, os 863 registros de linha mantêm os mesmos endereços e instruções. As diferenças residuais são:

- o listing local conserva os bytes de máquina;
- o listing local conserva o comentário de offset no cabeçalho;
- dois comentários de strings em `0047B81E` e `0047B92B` aparecem apenas no listing local.

Portanto, a estrutura de instruções recuperada do DSR é equivalente, mas os arquivos textuais não devem ser tratados como idênticos.

## 4. Inventário de parâmetros DSX

`DSX_PARAMETROS_REGISTROS.csv` contém:

- 79 registros;
- 79 offsets de registro únicos;
- 22 grupos de comandos;
- zero divergências na releitura dos registros binários, segundo `VALIDACAO_DSX_PARAMETROS.json`.

O escopo da validação declara expressamente: “All 79 candidate records re-read from DSX; no runtime/provider validation.” Portanto, os campos `direction_candidate`, `type_candidate` e `raw_size` são candidatos extraídos do binário, não assinaturas confirmadas por execução ou documentação do provider.

### 4.1 Divergência na contagem de placeholders

A soma de `question_mark_count` em `DSX_COMANDOS_XREF_CANDIDATOS.csv` é 78. O número de registros de parâmetros é 79. A única diferença por comando é:

- `sp_AtuConfigRodadaEmVenda`: zero `?` no texto do comando, mas um registro `RETURN_VALUE` no inventário de parâmetros.

O JSON de validação apresenta `placeholder_total = 79`, valor igual ao número de registros de parâmetros, não à soma 78 dos `question_mark_count`. O campo `placeholder_total` é, portanto, ambíguo ou rotulado incorretamente no artefato de referência. Não alterar a validação original sem reconstituir seu gerador.

## 5. Reconciliação DSX versus binder ADO estático

`basQryBingoContratos.bas` declara explicitamente ser uma reconstrução offline: nenhum objeto ADO é criado e nenhum SQL é executado. A identidade dos contratos é por VA nativa, não por nomes de erros de export. Existem 16 ramos `Case`; 12 definem arrays de parâmetros e quatro não.

| Comando/contexto | Contrato DSX | Binder ADO candidato | Avaliação |
|---|---|---|---|
| `sp_NovaRodada` | 3 registros: RETURN_VALUE, Dt_IniRodada (type 135), Dt_IniSorteio (type 135); 3 placeholders | 2 entradas: Cd_Rodada (type 3, input), Dt_IniSorteio (type 135, input) | Divergência de nome/tipo no primeiro input; não é o mesmo contrato demonstrado |
| `sp_AtuInfoRodada_Config` | 2 registros: RETURN_VALUE e Dt (type 135, input/output); 2 placeholders | 3 parâmetros input/output: Data (type 7), Id_Programacao (type 3), Cd_Rodada (type 3) | Divergência de quantidade e tipos; associação DSX ainda não resolvida |
| `sp_VenderCartelasPreVenda` | `? = CALL dbo.sp_CompraCartelas(?,?)`; RETURN_VALUE, Cd_Jogador, Qt | Contexto `sp_CompraCartelas`, mas texto nativo `sp_EfetivaCompraCartelas`; quatro inputs, incluindo Fl_VendaAntecipada e Fl_ProcessandoPreReserva | Procedimento e assinatura divergentes |
| `qryVerStatusRodada` | Consulta de StatusRodada por ID_Rodada; um parâmetro | Consulta retorna StatusRodada e `getDate() as Dt`; um parâmetro ID_Rodada | Mesmo input, formato de resultado diferente |
| `qryAtuStatusRodada` | UPDATE de StatusRodada, Fl_Interrompida e ID_Rodada | UPDATE com a mesma estrutura SQL e três parâmetros | Texto SQL coincide; tipos ADO candidatos diferem e precisam ser reconciliados |

### 5.1 Census dos 16 ramos do binder

O cruzamento de todos os 16 VAs do arquivo candidate com os 34 nomes/textos DSX encontrou cinco rela??es diretas por nome ou texto e 11 ramos sem correspond?ncia direta:

- `004A11E0` `sp_NovaRodada`: nome de contexto igual ao comando DSX.
- `004A4860` `sp_AtuInfoRodada_Config`: nome de contexto igual ao comando DSX.
- `004A5D70` `sp_CompraCartelas`: o contexto aparece como nome de stored procedure no texto DSX de `sp_VenderCartelasPreVenda`, mas o texto do binder usa `sp_EfetivaCompraCartelas`; n?o ? equival?ncia de procedimento.
- `004A7BA0` `VerStatusRodada`: SQL do binder cont?m a consulta DSX `qryVerStatusRodada` como subexpress?o, acrescentando `getDate() as Dt`.
- `004A9530` `sp_AtuStatusRodada`: SQL do binder coincide exatamente com o texto DSX `qryAtuStatusRodada`, embora os nomes de contexto sejam diferentes.

Os outros 11 ramos n?o t?m correspond?ncia direta de nome, procedure ou texto SQL no conjunto de 34 comandos. Isso n?o prova que sejam de outro aplicativo; apenas que o mapeamento para este DataEnvironment n?o est? demonstrado. O CSV completo ? `AUD-956-ADO-BINDER-TO-DSX-COMMAND-CROSSWALK-20270101.csv`.

Outros pontos:

- `sp_AtuConfigRodadaEmVenda` tem um registro `RETURN_VALUE` no inventário de parâmetros, mas zero placeholders e nenhum ramo correspondente no binder candidate. Permanece pendente.
- `sp_ProvaveisCartelas_OLD` tem RETURN_VALUE, StatusRodada e Cd_Jogador no inventário DSX; AUD-955 extrai `CommDispId 0x4F7` e `RsDispId 0x58E`, sem callsite nativo encontrado. Permanece pendente.
- Os tipos/direções do binder ADO são projeções estáticas dos callsites; não são prova da assinatura SQL server-side.

## 6. Referências de strings versus chamadas DataEnvironment

O XREF da branch `decompiler` classifica `sp_NovaRodada` e `sp_AtuInfoRodada_Config` como “text occurrence only; no verified designer call”. As referências absolutas candidatas são:

- `sp_NovaRodada`: `004A13CE`, `004A1B68`.
- `sp_AtuInfoRodada_Config`: `004A4A5A`, `004A5AB4`.

Esses endereços ficam um byte depois dos VAs das instruções de push identificadas em AUD-942/AUD-943 (`004A13CD`, `004A1B67`, `004A4A59`, `004A5AB3`). A correlação é compatível com referências aos literais CommandText no caminho ADO dinâmico; não demonstra lookup de `DataEnvironment.Commands`.

Isso concorda com AUD-955: os CommDispIds DSX `0x3F3` e `0x57A` não têm callsite numérico encontrado no corpus, embora os mesmos nomes sejam usados como CommandText em objetos ADO dinâmicos.

### 6.1 Busca por referencias aos VAs dos nomes PE

Foram pesquisados os 47 VAs unicos de `pe_name_utf16_va_candidates` das 34 entradas em 23 arquivos de listagem. Apenas **dois nomes de comando** tiveram referencias de codigo, quatro referencias no total:

- `sp_NovaRodada`: `qryBINGO.bas:004A13CD` (push de `0041D988h`) e `004A1B67` (mov de `0041D988h`).
- `sp_AtuInfoRodada_Config`: `qryBINGO.bas:004A4A59` (push de `0041DFA0h`) e `004A5AB3` (mov de `0041DFA0h`).

Nenhum dos outros 32 nomes apresentou referencia de codigo ao VA da string no corpus pesquisado. Esses quatro usos coincidem com os setters CommandText dinamicos de AUD-943/AUD-954; nao sao evidencia de chamada DataEnvironment.Commands. Ausencia de referencia direta a string nao prova que o comando DSX seja inutilizado, pois o acesso pode ser indireto ou estar em codigo/listings ausentes. Os resultados por comando estao nas colunas `pe_name_code_reference_count` e `pe_name_code_references` do CSV AUD-956.

## 7. Impacto na reconstrução

- O inventário de nomes/offsets DSX está validado entre branches: 34/34.
- Os IDs CommDispId/RsDispId estão extraídos em AUD-955: 34/34 pares; 11 CommDispIds têm callsites nativos e 23 permanecem sem callsite no corpus.
- A validacao direta de `Sorteio.exe` encontrou os mesmos 32 callsites (11 Comm + 21 Rs) do AUD-955, sem matches adicionais no padrao `push imm32` + helper late-bound; ver CSV de validacao binaria AUD-955.
- A busca de operandos imediatos para os 34 IDs pendentes encontrou apenas dois falsos positivos de fluxo de controle (`retf 0x4F7` e `ljmp 0x4D5:...`), sem helper late-bound; os outros 32 IDs nao aparecem como operandos imediatos decodificados. Ver `AUD-955-DSX-PENDING-ID-IMMEDIATE-SCAN-20270101.csv`.
- A matriz de cobertura de 34 comandos classifica 11 com callsite Comm DataEnvironment (oito tambem tem Rs e tres sao Comm-only), dois como referencias de CommandText ADO dinamico, tres com relacao ao binder ADO sem CommDispId e 18 sem referencia direta no corpus pesquisado. Os 18 nao devem ser rotulados como inutilizados. Ver `AUD-956-DSX-COMMAND-COVERAGE-MATRIX-20270101.csv`.
- AUD-958 confirmou pela TypeLib ADO 6.1 e pelos IIDs nativos os slots CommandText, CommandType, ActiveConnection, Parameters, CreateParameter, Append, Parameter.Value get/put e Command.Execute. Os dois binders dinamicos foram reconstuidos ate a execucao: `sp_NovaRodada` executa uma vez; `sp_AtuInfoRodada_Config` executa duas vezes com tres atribuicoes Value entre as execucoes e tres leituras de copyback.
- Os registros de parâmetros DSX estão validados quanto à releitura de bytes e offsets: 79/79; os tipos/direções permanecem candidatos.
- A equivalência de nomes não prova equivalência de assinatura entre DataEnvironment DSX e ADO dinâmico.
- Os comandos `sp_NovaRodada`, `sp_AtuInfoRodada_Config` e `sp_VenderCartelasPreVenda` precisam ser tratados como contratos distintos ou divergentes até evidência adicional.
- A branch `decompiler` não foi mesclada. Apenas artefatos de referência foram copiados para `docs/audits`.

## 8. Próximas etapas

1. Resolver os 23 CommDispIds sem callsite usando módulos/formulários ainda ausentes, P-code e referências de objetos.
2. Investigar a associação de parâmetros de `sp_AtuInfoRodada_Config` e a diferença `sp_CompraCartelas` versus `sp_EfetivaCompraCartelas`.
3. Rastrear o `RETURN_VALUE` sem placeholder de `sp_AtuConfigRodadaEmVenda` e corrigir a semântica do campo `placeholder_total` somente após localizar o gerador do JSON.
4. Obter documentação/TypeLib ADO para confirmar os nomes e tipos dos membros dos objetos Command/Parameter.
5. Não promover `basQryBingoContratos.bas` a fonte VB6 original: mantê-lo como projeção candidate.

Nenhuma conexão com banco foi aberta, nenhum SQL foi executado e nenhuma branch foi mesclada.
