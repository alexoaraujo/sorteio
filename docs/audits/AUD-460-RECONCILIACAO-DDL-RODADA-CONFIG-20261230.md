# AUD-460 — Reconciliação DDL de dbo.Rodada_Config com cmdAtualizar

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da criação:** `0311ed7b6c9ebfcc3b326b07c29c6eceab411690`

## 1. Objetivo

Investigar se há fonte independente do pseudocódigo decompilado que confirme os campos e os tipos de `dbo.Rodada_Config` referenciados por `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`, sem conectar ao banco, executar SQL ou inferir regras funcionais.

## 2. Fontes e integridade

### DDL de tabelas

Arquivo local lido offline no dispositivo autorizado:

`D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql`

- Total: 3.638 linhas.
- SHA-256 recalculado por `Get-FileHash -Algorithm SHA256`:  
  `f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50`
- O hash coincide com `source_schema_sql_sha256` do manifesto versionado `reconstruction/dbBingo-schema-manifest.json`.
- Comentários do script identificam exportação datada de 2026-12-16; o manifesto registra snapshot em 2026-12-24 e fonte de metadados ODBC somente leitura mais exportação schema-only local.
- Seção da tabela: linhas 2350–2370 (numeração exibida pela leitura local; bloco `CREATE TABLE [dbo].[Rodada_Config]`).
- Defaults: linhas 3513–3520.

### Tipo definido pelo usuário

Arquivo local:

`D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tipos_dbBingo.sql`

- Total: 14 linhas.
- SHA-256 recalculado: `e0c316dd6c478363d5685daaa19022fb120186dd810f5038eb0c4b8d67f5954a`.
- Linha 9: `CREATE TYPE [dbo].[TP_FLAG] FROM [smallint] NOT NULL`.

### Evidência decompilada do UPDATE

- `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- Procedimento: `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`, VA `0047BCB0`.
- AUD-313 documenta o texto SQL e a chamada ADO `Connection15.Execute`, offset vtable `0x40`, com a string local como primeiro argumento.
- AUD-295 corrige os limites do procedimento; AUD-297/AUD-299 separam a concatenação SQL-like da estrutura de saída passada a `RotinasSQL.Proc_3_1`.

## 3. Reconciliação dos campos

| Campo | DDL dbBingo | Evidência no UPDATE |
|---|---|---|
| `Vl_Cartela` | `money NULL` | presente |
| `Vl_Serie` | `money NULL` | presente |
| `Vl_Linha` | `money NULL` | presente |
| `Vl_Bingo` | `money NULL` | presente |
| `Vl_Acumulado` | `money NULL` | presente |
| `Vl_SuperBingo` | `money NULL` | presente |
| `Qt_BolaMaxima` | `smallint NULL` | presente |
| `TipoSerie` | `tinyint NULL` | presente |
| `Qt_CartJogador` | `int NULL` | presente |
| `Fl_ValorPremioFixo` | `dbo.TP_FLAG NOT NULL` (base `smallint NOT NULL`) | presente |
| `TipoRodada` | `tinyint NOT NULL` | presente |
| `Fl_HabilitarPreVenda` | `dbo.TP_FLAG NOT NULL` (base `smallint NOT NULL`) | presente |
| `Dt_ProxTurno` | `datetime NULL` | presente |

Todos os 13 nomes de campo identificados no UPDATE de AUD-313 aparecem no DDL de `dbo.Rodada_Config` do snapshot examinado.

O DDL contém ainda `Dt_IniProxSorteio datetime NULL`, que não consta na lista de atribuições do UPDATE de AUD-313. A diferença é apenas registrada; não se interpreta como omissão funcional ou erro.

## 4. Defaults confirmados

O DDL registra:

- `DF_Rodada_Config_Fl_ValorPremioFixo`: default `0`.
- `DF_Rodada_Config_TipoRodada`: default `0`.
- `DF_Rodada_Config_Fl_HabilitarPreVenda`: default `0`.

Não foram inferidos defaults para os demais campos.

## 5. Limites e riscos ainda abertos

1. A reconciliação prova correspondência de nomes, tipos e nulabilidade entre a listagem decompilada e o snapshot schema-only dbBingo. Não prova que esse snapshot seja o schema efetivamente utilizado pelo executável no ambiente atual.
2. O tipo `TP_FLAG` foi reduzido somente ao tipo-base `smallint NOT NULL`; não foi inferido domínio de valores ou regra booleana.
3. O bloco `CREATE TABLE` recuperado não declara PK/unique key inline. O manifesto traz contagens globais de chaves, mas o material lido nesta etapa não fornece confirmação independente de chave específica para `Rodada_Config`.
4. AUD-313 não recuperou fragmento literal `WHERE` associado ao comando completo. Sem chave/escopo confirmado, não é possível determinar se o UPDATE se destina a uma linha singleton ou a múltiplas linhas.
5. Tipos SQL não definem limites funcionais, arredondamento, validação de entrada, autorização, transação, regras de alteração em venda ou semântica dos controles.
6. O texto SQL legado usa concatenação. Não copiá-lo como padrão de implementação; qualquer implementação futura deverá usar parâmetros tipados após contrato e requisitos aprovados.

## 6. Decisão de reconstrução

- Nenhuma lógica de negócio foi adicionada a VB6, C# ou Python.
- Nenhum CRUD ou SQL administrativo foi implementado.
- Os três READMEs receberam somente a evidência DDL, o mapeamento de tipos e os limites desta auditoria.
- Manter pendente a identificação da chave/escopo do UPDATE, a confirmação do snapshot contra o banco-alvo e as regras de validação/autorização.
- Próxima atividade: recuperar metadados específicos de índices/PK de `Rodada_Config` e evidência independente do formulário/contrato de validação, mantendo o banco offline.

## 7. Arquivos atualizados e readback

| Arquivo | Commit | Blob SHA | Linhas |
|---|---|---|---:|
| `reconstruction/sorteio_vb6/README.md` | `5d48c7c651aa8662a907e5ab06a751203c3611ae` | `73c3c4833ed4dc46d64c0f05fb4099b0b813f25f` | 56 |
| `reconstruction/sorteio_csharp/README.md` | `56b2f8279cae6d01b369caa71e00ffe563de43cd` | `f477d3c6434d6f8b17470c575951fcc8b7b1c9e2` | 43 |
| `reconstruction/sorteio_python/README.md` | `0311ed7b6c9ebfcc3b326b07c29c6eceab411690` | `5f456b76c9d26ab1f65afd564481c3a56ec835d6` | 49 |

Readback remoto foi realizado imediatamente após cada gravação. Em cada arquivo, o blob SHA retornado pelo readback coincide com o blob SHA da gravação, e a seção AUD-460 está presente.

## 8. Testes e segurança

- Build VB6/C#/Python: não executado nesta auditoria.
- Testes unitários/integração: não executados nesta auditoria.
- `Sorteio.exe`: não executado.
- `MSVBVM60.DLL`, OCX e ActiveX: não carregados.
- Registro do Windows: não alterado.
- Banco de dados/Neon: nenhuma conexão aberta; nenhuma consulta SQL executada; nenhum DML.
- O DDL e o tipo foram lidos como arquivos locais offline. A verificação SHA-256 foi feita por leitura de arquivo, não por conexão de banco.
- Nenhuma alteração em `main`; nenhum merge, reset, promoção ou force-push.

## 9. Conclusão

AUD-460 confirma que os 13 campos nominais do UPDATE de `cmdAtualizar` possuem correspondência no DDL schema-only dbBingo recuperado, com tipos e nulabilidade documentados. Isso eleva a confiança do inventário de campos, mas não fecha o contrato operacional da tabela: chave, escopo do UPDATE, schema efetivamente ativo e regras de validação/autorização permanecem pendentes.
