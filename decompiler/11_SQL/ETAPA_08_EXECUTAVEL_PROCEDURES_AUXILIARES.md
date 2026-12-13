# Etapa 8 — inventário do executável, procedures auxiliares e fronteira server-side

**Data:** 2026-12-13  
**Branch:** `decompiler`  
**Fonte:** `Sorteio/Sorteio.exe` e listagem `Sorteio/decompile/Sorteio.bas`.  
**Status:** contratos e call sites cliente recuperados; corpos T-SQL não estão no PE.

## 1. Identidade e método

O executável é PE32 x86, VB6 Native Code. O SHA-256 registrado para o binário é
`73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
A listagem VB Decompiler consultada tem 24.574 linhas. Nenhum binário foi
executado nesta etapa; a análise é estática e correlaciona nomes, VAs,
call sites, parâmetros ADO e SQL inline.

## 2. Caminho por bola

- Consumidor: `Proc_15_38_4D0750`, VA `0x004D0750`.
- Binder: `Proc_11_0_49EF10`, VA `0x0049EF10`.
- Call site: `0x004D13CF`.
- `CommandText=sp_SORTEIO`; `CommandType=4` (`adCmdStoredProc`).
- Execute: `0x0049FC95` e `0x004A08EB`.
- Três parâmetros Input e quatro Output; ver
  `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv`.

O cliente incrementa o contador da sequência, lê a bola atual do vetor em
memória e converte o valor para UI1. Não há parâmetro explícito `Chave` ou
`BolaNum` no contrato. A listagem não contém DML direto em `BolasRodada`.

## 3. Inventário de procedures com binder e caller

| CommandText | Binder VA | Caller(s) | Contrato ADO recuperado |
|---|---:|---|---|
| `sp_SORTEIO` | `0x0049EF10` | `0x004D13CF` | 3 Input + 4 Output |
| `sp_FinalizaRodada` | `0x004A3EE0` | `0x004D1F3F` | `ID_Rodada` adInteger Input |
| `sp_NovaRodada` | `0x004A11E0` | `0x004BABF2` | `Cd_Rodada` adInteger; `Dt_IniSorteio` adDBTimeStamp; Input |
| `UPDATE Programacao` (contexto sp_AtualizaSituacaoProgramacao) | `0x004A3230` | `0x004B85DE`, `0x004B894E`, `0x004B9558`, `0x004B9771`, `0x004B0D68`, `0x004BC36C`, `0x004D6B09` | `Situacao` adTinyInt; `Data` adDate; adCmdText |
| `sp_AtuInfoRodada_Config` | `0x004A4860` | `0x004D5F47`, `0x004D6E29` | `Data` adDate; `Id_Programacao` adInteger; `Cd_Rodada` adInteger; todos InputOutput |
| `sp_EfetivaCompraCartelas` (contexto sp_CompraCartelas) | `0x004A5D70` | `0x004BE95A`, `0x004BF158` | quatro adInteger Input: Cd_Jogador, Qt, Fl_VendaAntecipada, Fl_ProcessandoPreReserva |
| `UPDATE Rodadas` (contexto sp_AtuStatusRodada) | `0x004A9530` | `0x004CE92D` | `StatusRodada` adTinyInt; `Fl_Interrompida` adInteger; `ID_Rodada` adInteger; adCmdText |
| `sp_InterrompeRodada` | `0x004AA570` | `0x004B0D9A` | `ID_Rodada` adInteger |
| `sp_RestartaVendaRodada` | `0x004AAF50` | `0x004BBF3B` | `ID_Rodada` adInteger |
| `sp_AtuTempoRodada` | `0x004AB930` | `0x004B9AE4` | `ID_Rodada` adInteger |

`sp_Creditos` aparece como string/CommandText no export, mas nenhum caller foi
recuperado na listagem examinada. `sp_BolaSorteada` aparece na tabela de
strings binárias, sem binder/call site confirmado; não é prova de que seja o
writer do fluxo por bola.

## 4. Finalização observada no cliente

1. O Output `FimRodada` é copiado para a referência ByRef do chamador.
2. O consumidor testa a flag em `0x004D1745`–`0x004D174B`.
3. No ramo não zero, ocorre dispatch indireto em `0x004D17E5` pelo slot
   vtable `+0x7B0`; o thunk `0x00417CA5` encaminha para
   `Proc_15_40_4D1D50` (`0x004D1D50`).
4. A rotina chama o binder `0x004A3EE0` em `0x004D1F3F`, passando
   `Me+0x70` (`ID_Rodada`). O binder executa
   `sp_FinalizaRodada`, `CommandType=4`, com um Input
   `ID_Rodada` `adInteger`; Execute nos ramos `0x004A42EB` e
   `0x004A4569`.
5. Em seguida, o cliente consulta `GanhadoresRodada`, com LEFT JOIN em
   `Jogador` e `CadFranquia`, filtrando `ID_Rodada`.
6. Para cada registro, formata `Vl_Premio` e concatena SQL dinâmico:
   `UPDATE Jogador SET Premios = Premios + <Vl_Premio> WHERE Cd_Jogador = <Cd_Jogador>`.

A consulta não mostra filtro explícito em `Gan.Fl_Cancelada`. Nesse bloco,
o campo atualizado é `Jogador.Premios`, não `PremioLiquido`. Isso demonstra
a ação do cliente, não o corpo ou os efeitos adicionais de
`sp_FinalizaRodada`.

## 5. O que não é recuperável do PE

A busca na listagem de 24.574 linhas não encontrou
`CREATE PROCEDURE`, `ALTER PROCEDURE`, `BolasRodada`, `BolaNum` ou
`Fl_Cancelada`. O PE configura comandos ADO por nome e contém SQL inline
de outras operações do cliente; não contém os corpos server-side de
`sp_SORTEIO`, `sp_FinalizaRodada` ou das procedures auxiliares.

As consultas de leitura de `BolasRodada` mencionadas em outros relatórios
foram recuperadas do Gerencial correlato. Não atribuí-las ao
`Sorteio.exe`: o export deste executável não contém o literal da tabela.

## 6. Matriz de pendências

| Questão | Resultado |
|---|---|
| Call site de `sp_SORTEIO` | Confirmado |
| Parâmetros Input/Output de `sp_SORTEIO` | Recuperados |
| Call site e parâmetro de `sp_FinalizaRodada` | Confirmados |
| Procedures auxiliares e seus call sites | Parcialmente recuperados |
| Corpos T-SQL | Não presentes no PE / não recuperados |
| INSERT/UPDATE em `BolasRodada` | Não localizado |
| Geração de `Chave` / `BolaNum` | Desconhecida |
| Mapeamento `Fl_Cancelar` → `Fl_Cancelada` | Desconhecido |
| Transação, rollback e atomicidade | Não demonstrados |
| Concorrência e idempotência | Não demonstradas |
| Equivalência funcional em runtime | Não testada |

## 7. Próximo artefato necessário

Obter backup `.BAK`, script histórico de implantação/upgrade ou catálogo
extraído de restauração isolada do banco da mesma versão. Priorizar
`sp_SORTEIO`, `sp_FinalizaRodada`, `sp_InterrompeRodada`,
`sp_RestartaVendaRodada`, `sp_AtuStatusRodada`,
`sp_AtuTempoRodada` e `sp_NovaRodada`. Só então reconstruir DML,
transação e regras de cancelamento; não preencher essas lacunas com SQL
hipotético.


Correções comprovadas nos bytes do PE: [consolidação entre branches](CONSOLIDACAO_BRANCHES_20261213.md). A busca por corpos T-SQL continua necessária para as procedures efetivas; os dois UPDATEs já têm texto recuperado no cliente.
