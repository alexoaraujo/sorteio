# Etapa 5 — correlação entre interrupção, retomada e `BolasRodada`

**Data da revisão:** 2026-12-13  
**Branch:** `decompiler`  
**Status:** relação do cliente com o comando por bola identificada; preservação e não duplicação não demonstradas.

## 1. Evidências do caminho de sorteio

A documentação `docs/audit/P0-BALL-CONSUMER-AND-SP-SORTEIO.md` e `decompiler/11_SQL/BOLASRODADA_E_PROCEDURES.md` registra:

- `Proc_15_38_4D0750` incrementa `QtBolaSorteada`, lê a matriz `matBolasSorteadas`, atualiza `NBolaAtual` e chama o binder `Proc_11_0_49EF10`.
- O binder configura e executa `sp_SORTEIO` por ADO no fluxo de consumo de cada bola.
- `sp_SORTEIO` recebe `ID_Rodada`, `BolaSorteada` e `Fl_Cancelar` como Inputs e retorna quatro Outputs.
- Não existe parâmetro explícito `BolaNum` nem `Chave` no contrato recuperado.
- O corpo T-SQL de `sp_SORTEIO` não foi localizado.

O DDL exportado documenta `BolasRodada` com `Chave int`, `ID_Rodada int`, `BolaNum tinyint`, `BolaSorteada tinyint` e `Fl_Cancelada int`, todos NOT NULL. O export não declara IDENTITY, DEFAULT, PK, FK ou índice para a tabela.

## 2. Leituras relacionadas a bolas

As consultas de leitura conhecidas em `BolasRodada`:
- selecionam registros por `ID_Rodada`;
- filtram `Fl_Cancelada = 0`;
- usam `BolaNum` para localizar a última posição ou ordenar a sequência;
- também verificam a existência de uma bola sorteada específica.

Isso dá suporte à interpretação de `BolaNum` como posição/ordem e `BolaSorteada` como valor da bola, mas não identifica o mecanismo que grava os campos.

## 3. Evidências dos fluxos de interrupção/retomada

| Caminho | Ação cliente comprovada | Relação direta com `BolasRodada` |
|---|---|---|
| `Proc_14_9_4AA570` | Executa `sp_InterrompeRodada(ID_Rodada)` | Nenhuma escrita/leitura de `BolasRodada` demonstrada |
| `Proc_14_10_4AAF50` | Executa `sp_RestartaVendaRodada(ID_Rodada)` | Nenhuma escrita/leitura de `BolasRodada` demonstrada |
| `Proc_14_8_4A9530` | Executa `sp_AtuStatusRodada(2, arg_C Boolean, ID_Rodada)` | Nenhuma escrita/leitura de `BolasRodada` demonstrada |
| `tmrIniSorteio_Timer` | Em um ramo, executa SQL inline que define `Rodadas.Fl_Interrompida=-1` | Nenhuma escrita/leitura de `BolasRodada` demonstrada |
| `Proc_15_38_4D0750` | Consome uma bola e chama `sp_SORTEIO` | Caminho provável de persistência server-side; DML não recuperado |

O fluxo de interrupção trabalha com `ID_Rodada` e campos/rotinas de `Rodadas`. O fluxo de sorteio por bola usa `sp_SORTEIO`. A falta dos corpos SQL impede saber se essas procedures consultam ou alteram as mesmas linhas de `BolasRodada`.

## 4. Perguntas de preservação e duplicidade

Com a evidência atual, não é possível responder afirmativamente a nenhuma destas propriedades:

- a interrupção preserva integralmente as bolas já gravadas;
- a retomada continua em `MAX(BolaNum)+1`;
- o contador em memória é sincronizado com o último registro persistido;
- chamadas repetidas de `sp_SORTEIO` para o mesmo número são rejeitadas;
- existe constraint/índice único que impeça duplicidade;
- a retomada limpa ou regrava linhas;
- o cancelamento marca `Fl_Cancelada` sem apagar histórico.

O contrato de `sp_SORTEIO` não recebe `BolaNum`/ `Chave`, e o DDL exportado não documenta chave/índice que possa ser invocado como garantia de unicidade. A ausência no export não exclui objetos existentes no banco original.

## 5. Conclusão da etapa 5

**Resultado: PARCIAL / GARANTIAS DE PERSISTÊNCIA NÃO DEMONSTRADAS.**

Está comprovado o caminho cliente por bola até `sp_SORTEIO` e os campos usados nas leituras de sequência. Não há evidência server-side para demonstrar preservação durante interrupção, retomada do ordinal correto ou prevenção de duplicatas. A etapa 6 deverá permanecer bloqueada quanto à atomicidade até obter procedure/banco consultável; é possível, entretanto, registrar as transações explícitas que aparecem (ou não) no cliente.
