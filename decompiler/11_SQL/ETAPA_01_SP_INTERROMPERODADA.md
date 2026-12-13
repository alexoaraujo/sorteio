# Etapa 1 — recuperação de `sp_InterrompeRodada`

**Data da revisão:** 2026-12-13  
**Branch de documentação:** `decompiler`  
**Status:** corpo T-SQL não recuperado; contrato de chamada do cliente confirmado.

## 1. Objetivo

Identificar o corpo SQL de `sp_InterrompeRodada` e todas as alterações realizadas pela procedure, sem executar o legado nem alterar banco de dados.

## 2. Evidência primária no cliente VB6

Arquivo: `Sorteio/decompile/Sorteio.bas`  
Branch: `decompiler`  
Blob SHA consultado: `633dd994a7db6d281533b3d517be53262a5ba8e3`

Rotina: `Proc_14_9_4AA570`, endereço nativo `0x004AA570`.

O trecho de configuração do comando contém:

- `CommandText = "sp_InterrompeRodada"` (string observada no bloco em torno de `0x004AACD8`);
- referência ao objeto `qryBINGO`;
- criação de parâmetro com nome `ID_Rodada`;
- tipo ADO `adInteger` (código 3);
- direção `adParamInput` (código 1);
- execução do comando via chamadas COM/ADO.

O inventário de parâmetros da branch `audit/sorteio-readonly-20261212`, arquivo `docs/audit/SQL-PARAMETERS.csv`, também registra `sp_InterrompeRodada` com um único parâmetro Input `ID_Rodada`, inferido do binder em `Proc_14_9_4AA570`.

## 3. Resultado da busca do corpo T-SQL

Não foi localizado `CREATE PROCEDURE`/`ALTER PROCEDURE` nem corpo SQL de `sp_InterrompeRodada` nos materiais consultados para esta etapa.

A documentação de recuperação SQL `11_SQL/RECUPERACAO_SP_SORTEIO_STATUS.md` registra a busca histórica ampliada em branches, arquivos SQL e histórico Git, sem scripts com corpos de procedures. O export `dbBingo.sql` documentado ali contém DDL parcial de tabelas e não contém stored procedures. O MDF citado nessa documentação não pôde ser consultado sem o log correspondente e sem instância SQL Server disponível.

## 4. O que está comprovado

1. O cliente chama uma stored procedure denominada `sp_InterrompeRodada`.
2. O identificador da rodada é o único parâmetro ADO documentado nessa chamada.
3. O parâmetro é Input, tipo ADO `adInteger`.
4. A rotina cliente configura e executa o comando; o corpo do procedimento é executado no servidor e não está presente no trecho VB6.

## 5. O que permanece desconhecido

Sem o corpo T-SQL ou catálogo SQL consultável, não é possível determinar se a procedure:

- atualiza `Rodadas.StatusRodada` ou `Rodadas.Fl_Interrompida`;
- insere, atualiza ou remove linhas em `Rodadas_Pausadas`;
- altera estado de venda, temporizadores ou outras tabelas;
- altera `BolasRodada` ou qualquer dado de sorteio;
- inicia/encerra transação, executa rollback ou usa locks;
- é idempotente ou como trata chamadas repetidas/concorrentes.

Esses itens são perguntas de investigação, não conclusões.

## 6. Evidência necessária para fechar a etapa

Prioridade de aquisição:

1. backup `.BAK` correspondente à versão do banco;
2. `dbBingo_log.ldf` correspondente ao `dbBingo.mdf` já identificado, ou uma cópia restaurável do banco;
3. scripts de instalação/upgrade SQL da mesma versão;
4. catálogo de procedures obtido de uma cópia isolada do banco, usando `11_SQL/INSPECIONAR_DB_BINGO_READONLY.sql`.

Não executar `ATTACH`, rebuild de log ou consultas no banco original. Qualquer tentativa futura deve usar cópia isolada e manter a origem intacta.

## 7. Conclusão da etapa 1

**Resultado: PARCIAL / BLOQUEADA POR AUSÊNCIA DO CORPO SQL.**

Contrato ADO do cliente recuperado. DML, efeitos colaterais, semântica de interrupção e transação não demonstrados. A etapa 2 (`sp_RestartaVendaRodada`) pode avançar pela análise estática do cliente, mas não deve inferir o comportamento interno da procedure a partir do nome.
