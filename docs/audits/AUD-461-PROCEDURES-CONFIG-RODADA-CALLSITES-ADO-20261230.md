# AUD-461 — Procedures de configuração, dependências e divergência do binder ADO

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da criação:** `1e2667505f2fa7e5d7308420af2d90bcb28399c6`

## 1. Objetivo

Correlacionar as rotinas SQL que usam `dbo.Rodada_Config` com o handler decompilado `frmConfigGeralRodada.cmdAtualizar`, identificar callsites ADO independentes e registrar divergências sem presumir que procedimentos de nome semelhante pertencem ao mesmo fluxo.

## 2. Fontes e integridade

### Código VB6 decompilado

- Arquivo: `Sorteio/decompile/Sorteio.bas`.
- Blob: `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- `Rotinas.Proc_14_3_4A4860`: linhas 10.507–10.824.
- `frmSorteioRandomico.Proc_15_44_4D5EC0`: linhas 23.348–23.441.
- `frmSorteioRandomico.Proc_15_46_4D6DA0`: linhas 23.594–23.794.

### Inventário ADO versionado

- Arquivo: `python_qt/ado_inventory.py`.
- Blob: `2d6e887ada10675d5bb65942d238bdec4358df31`.
- Total: 84 linhas.
- Entrada `sp_AtuInfoRodada_Config`: linha 45; `CommandType=4`, endereço `0x004A4860`.

### Schema e dependências SQL offline

- `data/schema_Procedures_dbBingo.sql`: 1.793 linhas; SHA-256 `3a7db06437687ce8a0d0178b2a84a822e745cc8a7a123b3788d1b1cd5a68a91d`.
- `data/schema_Tables_dbBingo.sql`: 3.638 linhas; SHA-256 `f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50`.
- `scripts/dbo.Rodada_Config.Table.sql`: 30 linhas; SHA-256 `8495bc94eaf9224a2ec8c1e3ccf1c00b728200c4adffae37048558f88cab1872`.
- `data/schema_Tipos_dbBingo.sql`: 14 linhas; SHA-256 `e0c316dd6c478363d5685daaa19022fb120186dd810f5038eb0c4b8d67f5954a`.
- `03_DICIONARIO_DADOS_DDL.csv`: 1.200 linhas; SHA-256 `ea6486bc5618a04ed365d432e4ff60c1f8e062bf62922896fe9dc5d2d3c80d99`.
- `03_DICIONARIO_DADOS_LIVE.csv`: 2.399 linhas; SHA-256 `a9d57df9cd50028a0828ea3a6611719d7a4c788516fa85016c41789e28b0e747`.
- `03_CATALOGO_LIVE_SQL.csv`: 3.065 linhas; SHA-256 `b36df5c3080bf1411a7fbe2beab0a05d3728898efc304378ff27451540100335`.
- `03_DEPENDENCIAS_LIVE_SQL.csv`: inventário de dependências de objetos; consultado offline.

As leituras foram feitas sobre arquivos locais exportados anteriormente. Nenhuma conexão com SQL Server/Neon foi aberta nesta auditoria.

## 3. Reconciliação independente da tabela

O DDL completo e o script individual da tabela concordam na definição de `dbo.Rodada_Config`. Os dicionários DDL e live e o catálogo live também listam os mesmos 14 campos para `dbBingo`; o dicionário live lista os mesmos 14 campos para `dbBingo_Origem_2004`.

A reconciliação dos 13 nomes presentes no UPDATE de `cmdAtualizar` com tipos/nulabilidade permanece conforme AUD-460. O campo adicional `Dt_IniProxSorteio datetime NULL` também aparece nos dois dicionários live. Essa concordância aumenta a confiança no snapshot, mas não prova que ele seja o schema efetivamente usado em produção.

## 4. Procedure sp_AtuInfoRodada_Config

### Definição SQL exportada

Local: `schema_Procedures_dbBingo.sql`, linhas 647–690.

Assinatura declarada:

- `@Dt smalldatetime OUTPUT`
- `@ID_Programacao int OUTPUT`
- `@Cd_RodadaProgramacao int OUTPUT`

Corpo observado:

1. Declara variáveis para valores, quantidade de bolas, tipo de rodada/série e habilitação de pré-venda.
2. Executa `SELECT TOP 1` sobre `Programacao`, com `Data >= @Dt` e `ORDER BY Data`.
3. Se a data auxiliar não for NULL, copia os valores selecionados para os parâmetros de saída.
4. Atualiza `Rodada_Config` com `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Qt_BolaMaxima`, `Qt_CartJogador`, `TipoRodada`, `TipoSerie` e `Fl_HabilitarPreVenda`.

### Callsite VB6/ADO

Em `Sorteio.bas`, `Rotinas.Proc_14_3_4A4860` cria a chamada identificada pelo texto `sp_AtuInfoRodada_Config` e referência ao objeto `qryBINGO`. O inventário ADO registra `CommandType=4` e três parâmetros `InputOutput`.

Chamadores diretos identificados na listagem:

- `frmSorteioRandomico.Proc_15_44_4D5EC0`, CALL em VA `004D5F47`.
- `frmSorteioRandomico.Proc_15_46_4D6DA0`, CALL em VA `004D6E29`.

Isso vincula a procedure a dois procedimentos do formulário `frmSorteioRandomico`. Não estabelece ligação com `frmConfigGeralRodada.cmdAtualizar`.

### Divergência do binder

A entrada do inventário ADO na linha 45 registra:

| Nome no inventário ADO | Tipo ADO | Direção |
|---|---|---|
| `Data` | `adDate` | InputOutput |
| `Id_Programacao` | `adInteger` | InputOutput |
| `Cd_Rodada` | `adInteger` | InputOutput |

A assinatura SQL exportada usa `@Dt smalldatetime`, `@ID_Programacao int` e `@Cd_RodadaProgramacao int`, todos OUTPUT.

A quantidade e a direção são compatíveis, mas os nomes diferem e o primeiro tipo ADO (`adDate`) não é idêntico ao tipo SQL (`smalldatetime`). Não foi presumida equivalência nominal, ordinal ou de conversão. A coleção ADO completa e o binder precisam ser recuperados antes de qualquer correção ou implementação.

## 5. Procedure sp_AtuConfigRodadaEmVenda

Local: `schema_Procedures_dbBingo.sql`, linhas 691–733.

O corpo exportado:

1. Não declara parâmetros formais.
2. Lê valores de `Rodada_Config` para variáveis locais.
3. Se `@TipoRodada = 0`, define determinados valores financeiros e `@Qt_BolaMaxima` como zero.
4. Se `@TipoRodada = 1`, define outro subconjunto de valores como zero.
5. Atualiza `Rodadas` com valores de configuração.
6. Restringe o UPDATE a `ID_Rodada = (Select Max(ID_Rodada) From Rodadas)`.

Diferença de tipo a preservar: a variável local `@Qt_BolaMaxima` é declarada como `tinyint`, enquanto `Rodada_Config.Qt_BolaMaxima` está definida como `smallint`. Não inferir limites de negócio a partir dessa conversão.

O catálogo e a matriz de dependências listam essa procedure tanto em `dbBingo` quanto em `dbBingo_Origem_2004`, com dependências de `Rodada_Config` e `Rodadas`. O corpo analisado é o exportado para `dbBingo`; não foi feita comparação de corpo com a base de origem.

Nenhum callsite VB6 para `sp_AtuConfigRodadaEmVenda` foi estabelecido nesta auditoria. A existência no catálogo e suas dependências não provam que `cmdAtualizar` a invoque.

## 6. Separação do handler cmdAtualizar

A evidência de AUD-313/AUD-295/AUD-297/AUD-299 permanece:

- `cmdAtualizar` contém montagem textual de um UPDATE de `Rodada_Config`.
- A rotina foi identificada com `ADODB.Connection15.Execute` no caminho documentado por AUD-313.
- Os fragmentos são concatenados por helpers VB6; AUD-299 não demonstrou que a chamada a `RotinasSQL.Proc_3_1` execute esse texto.
- AUD-297 mostra que `Proc_3_1` recebe um ponteiro para estrutura de saída e grava quatro DWORDs; não recebe diretamente o endereço da string SQL-like.

Portanto, as duas procedures de banco acima são fluxos separados. Não se deve substituir o UPDATE do handler por uma chamada a qualquer uma delas sem um callsite independente.

## 7. Decisão e arquivos atualizados

Nenhuma implementação funcional foi adicionada. Os READMEs dos três projetos receberam documentação da evidência de procedures, callsites e divergência do binder.

| Arquivo | Commit | Blob SHA | Linhas |
|---|---|---|---:|
| `reconstruction/sorteio_vb6/README.md` | `38327b088ef15ff74223508f094b6ceaa276b998` | `56ba3d9e9bd6f8a2921584978a084a35017722e8` | 69 |
| `reconstruction/sorteio_csharp/README.md` | `36b03e621ee0fbda45e2f8d678353b4441f55683` | `29301ff360b9251b241d0fad9fa468b64e058b21` | 56 |
| `reconstruction/sorteio_python/README.md` | `1e2667505f2fa7e5d7308420af2d90bcb28399c6` | `a750d782a47fc60f7a46ae4438f2ac5f2cd3eeeb` | 62 |

Readback remoto realizado após cada gravação. O blob SHA de cada readback coincide com o blob SHA retornado pela gravação.

## 8. Pendências e próxima etapa

1. Recuperar a coleção ADO completa e o binder de `sp_AtuInfoRodada_Config` para resolver os nomes/tipos divergentes.
2. Determinar se existe callsite VB6 para `sp_AtuConfigRodadaEmVenda`; não inferir a partir do catálogo.
3. Recuperar metadados específicos de PK/índices de `Rodada_Config` e resolver o escopo do UPDATE sem `WHERE` observado em AUD-313.
4. Identificar o designer original e os handlers reais de `frmConfigGeralRodada`.
5. Manter VB6, C# e Python sem CRUD/validação especulativa até fechar essas dependências.

## 9. Testes e segurança

- Builds VB6/C#/Python: não executados nesta auditoria.
- Testes unitários/integração: não executados nesta auditoria.
- `Sorteio.exe`: não executado.
- `MSVBVM60.DLL`, OCX e ActiveX: não carregados.
- Registro do Windows: não alterado.
- Banco/Neon: nenhuma conexão; nenhum SQL executado; nenhum DML.
- Apenas arquivos exportados e versionados foram lidos offline.
- Nenhuma alteração em `main`; nenhum merge, reset, promoção ou force-push.

## 10. Conclusão

A evidência de banco independente confirma dois fluxos SQL distintos que atualizam `Rodada_Config`. Um deles possui callsites ADO identificados em `frmSorteioRandomico`, com divergência entre nomes/tipo ADO e assinatura SQL. O outro aparece nos catálogos e dependências, mas sem callsite VB6 estabelecido. Nenhum dos dois foi associado ao handler `cmdAtualizar`; os três projetos permanecem sem novas chamadas ou regras administrativas até a resolução das pendências.


## Suplemento de varredura negativa — callsite de sp_AtuConfigRodadaEmVenda

Após a redação inicial, foi feita busca literal em todo `Sorteio/decompile/Sorteio.bas` (24.574 linhas; blob `633dd994a7db6d281533b3d517be53262a5ba8e3`) e em `python_qt/ado_inventory.py` (84 linhas; blob `2d6e887ada10675d5bb65942d238bdec4358df31`). O nome `sp_AtuConfigRodadaEmVenda` teve zero ocorrências nos dois arquivos. O inventário ADO contém `sp_AtuInfoRodada_Config`, mas não a procedure de atualização em venda. A busca não exclui invocação indireta por nome dinâmico ou caminho não representado nesses artefatos; portanto a conclusão continua limitada a “nenhum callsite explícito recuperado”, não a “procedure nunca chamada”.
