# Etapa 7 — recuperação de `sp_SORTEIO` e fechamento da persistência

**Data da revisão:** 2026-12-13  
**Branch:** `decompiler`  
**Status:** caminho ADO por bola e contrato de parâmetros recuperados; corpo T-SQL não recuperado.

## 1. Evidência do cliente

Arquivo: `Sorteio/decompile/Sorteio.bas`  
Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`

O texto do arquivo contém uma configuração de comando com:
- CommandText `sp_SORTEIO`, no bloco em torno de `0x004A0F6D`;
- objeto `qryBINGO`;
- CommandType `4` (`adCmdStoredProc`);
- configuração e execução do comando ADO.

O consumidor `Proc_15_38_4D0750` chama o binder `Proc_11_0_49EF10` por bola, no call site nativo `0x004D13CF`. O binder possui dois call sites de Execute documentados: `0x0049FC95` e `0x004A08EB`.

## 2. Contrato ADO recuperado

| Parâmetro | Tipo ADO | Direção | Size | Observação |
|---|---|---|---:|---|
| `ID_Rodada` | `adInteger` (3) | Input | 0 | identificador da rodada |
| `BolaSorteada` | `adUnsignedTinyInt` (17) | Input | 0 | valor atual convertido para UI1 |
| `Fl_Cancelar` | `adInteger` (3) | Input | 0 | valor inicial VARIANT Boolean false no fluxo normal |
| `Cd_Jogada` | `adInteger` (3) | Output | 0 | lido após Execute |
| `Qt_JogadoresParaBater` | `adInteger` (3) | Output | 0 | lido após Execute |
| `Cartela` | `adVarChar` (200) | Output | 255 | lido após Execute |
| `FimRodada` | `adInteger` (3) | Output | 0 | lido após Execute; usado pelo cliente como flag |

A matriz completa está em `docs/audit/SP-SORTEIO-ADO-PARAMETERS.csv` na branch `audit/sorteio-readonly-20261212` e em `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv` nesta branch.

## 3. O que o contrato não demonstra

- O corpo T-SQL de `sp_SORTEIO` não aparece no arquivo VB6.
- Não há parâmetro explícito `Chave` nem `BolaNum`.
- A presença de `BolaSorteada` como Input não prova qual tabela/linha é escrita.
- `Fl_Cancelar` como `adInteger` com VARTYPE inicial Boolean não demonstra o mapeamento para `BolasRodada.Fl_Cancelada int`.
- Os Outputs não revelam a regra de negócio que produz cada valor.
- A existência do call site e de Command.Execute é evidência estática do caminho de chamada, não prova de execução bem-sucedida em runtime.

Busca textual no arquivo VB6 desta branch encontrou uma referência de CommandText a `sp_SORTEIO`, mas não encontrou `CREATE PROCEDURE`, `ALTER PROCEDURE`, `INSERT INTO BolasRodada`, `UPDATE BolasRodada` ou `DELETE FROM BolasRodada`.

## 4. Estado das fontes SQL e do banco

A documentação anterior `11_SQL/RECUPERACAO_SP_SORTEIO_STATUS.md` registra:
- o arquivo `dbBingo.sql` anexado era um script que criava `Projeto_Auditoria`, com DDL parcial de tabelas, não um backup lógico de `dbBingo`;
- o script continha 177 `CREATE TABLE` e não continha corpos de procedures;
- o `dbBingo.mdf` analisado tinha 8 MiB e metadados compatíveis com SQL Server 2016;
- o `dbBingo_log.ldf` correspondente não foi fornecido;
- não havia SQL Server/sqlcmd/LocalDB disponível para anexar e consultar uma cópia;
- a busca expandida em branches/histórico Git não encontrou backup `.BAK` nem script com corpo de `sp_SORTEIO`.

A varredura de strings do MDF foi classificada como triagem, não como leitura do catálogo. A ausência de nomes na varredura não prova que o banco não contenha os objetos.

## 5. Reconstrução da persistência — resultado

| Elemento | Estado |
|---|---|
| Call site por bola para `sp_SORTEIO` | Confirmado estaticamente |
| Parâmetros ADO | Recuperados |
| DML efetivo em `BolasRodada` | Não demonstrado |
| Geração de `Chave` | Desconhecida |
| Derivação de `BolaNum` | Desconhecida |
| Mapeamento `Fl_Cancelar` → `Fl_Cancelada` | Desconhecido |
| Atualização/leitura de ganhadores dentro da procedure | Desconhecida |
| Transação/rollback | Desconhecidos |
| Idempotência/concorrência | Não demonstradas |
| Preservação de sequência na interrupção/retomada | Não demonstrada |

A conclusão tecnicamente válida é que o cliente chama `sp_SORTEIO` uma vez no fluxo de consumo de cada bola, mas não se recuperou a implementação server-side que determina a persistência. Portanto, não é possível declarar a persistência reconstruída.

## 6. Artefato necessário para desbloquear

Enviar uma destas fontes, preferencialmente:
1. backup `.BAK` integral e correspondente ao build;
2. `dbBingo.mdf` junto com o `dbBingo_log.ldf` correspondente, ou cópia consistente dos arquivos;
3. scripts de instalação/upgrade SQL da mesma versão contendo `CREATE/ALTER PROCEDURE`;
4. export de catálogo SQL Server obtido de uma restauração/cópia isolada.

Se forem reenviados MDF/LDF, não executar attach/rebuild nos originais. Fazer cópias e consultar em VM/instância descartável SQL Server 2016+.

## 7. Conclusão da etapa 7

**Resultado: BLOQUEADA POR AUSÊNCIA DO CORPO T-SQL E DE UMA CÓPIA CONSULTÁVEL DO BANCO.**

O caminho ADO e os parâmetros de `sp_SORTEIO` estão reconstruídos. A persistência em `BolasRodada`, incluindo `Chave`, `BolaNum`, cancelamento, atomicidade e recuperação, continua sem prova. A auditoria deve manter status HOLD/PARTIAL até obtenção da fonte server-side e testes reproduzíveis em ambiente descartável.


## 8. Revisao direta do executavel e fronteira client/server

A listagem `Sorteio/decompile/Sorteio.bas` confirma que o binder
`Proc_11_0_49EF10` configura e executa `sp_SORTEIO` no call site
`0x004D13CF`. O cliente recebe quatro Outputs, incluindo `FimRodada`,
e usa a flag para decidir entre continuar o timer e entrar na finalizacao.

O caminho de finalizacao confirmado e:
`FimRodada != 0` -> dispatch indireto do formulario
(`0x004D17E5`, slot vtable `+0x7B0`, thunk `0x00417CA5`) ->
`Proc_15_40_4D1D50` -> binder `0x004A3EE0` /
`sp_FinalizaRodada(ID_Rodada)` -> SELECT de `GanhadoresRodada` ->
UPDATE individual de `Jogador.Premios`.

O binder de `sp_FinalizaRodada` usa `CommandType=4` e um parametro
`ID_Rodada` `adInteger` Input; Execute ocorre em
`0x004A42EB` e `0x004A4569`. A consulta de ganhadores faz LEFT JOIN
com `Jogador` e `CadFranquia`, sem filtro explicito
`Gan.Fl_Cancelada`. O cliente atualiza `Premios`, nao
`PremioLiquido`, nesse bloco.

A busca de texto na listagem de 24.574 linhas nao encontrou
`CREATE PROCEDURE`, `ALTER PROCEDURE`, `BolasRodada`,
`BolaNum` ou `Fl_Cancelada`. Logo, o executavel nao fornece os corpos
T-SQL nem o DML de persistencia das bolas. O binder nao recebe
`Chave`/`BolaNum`; a origem desses campos continua sendo questao
server-side pendente.

Procedures auxiliares confirmadas no cliente incluem
`sp_NovaRodada`, `sp_AtuStatusRodada`, `sp_InterrompeRodada`,
`sp_RestartaVendaRodada`, `sp_AtuTempoRodada`,
`sp_AtuInfoRodada_Config` e `sp_AtualizaSituacaoProgramacao`.
Seus parâmetros ADO e call sites foram consolidados em
`11_SQL/ETAPA_08_EXECUTAVEL_PROCEDURES_AUXILIARES.md`.
