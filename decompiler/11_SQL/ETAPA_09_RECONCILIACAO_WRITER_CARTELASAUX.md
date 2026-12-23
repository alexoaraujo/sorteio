# Etapa 09 — reconciliação do writer de sorteio e origem de CartelasAUX

**Data da revisão:** 2026-12-22  
**Base examinada:** `7c45d9326eb41e6732e578a57a1ba4f45de79e43`  
**Branch de trabalho:** `integration/p0-descriptor-clean-20261222`  
**Escopo:** leitura estática dos scripts SQL versionados e correlação com os contratos/call sites VB6 já recuperados. Nenhum banco foi conectado ou alterado.

## 1. Correção importante da conclusão anterior

A revisão direta de `dbo.sp_SORTEIO.StoredProcedure.sql` confirma que o próprio procedimento **contém o writer de `BolasRodada`**:

- calcula `@BolaNum = COUNT(*)` das bolas não canceladas da rodada e soma 1;
- no ramo `@Cancelar = 0`, atualiza `Cartelas` e executa `INSERT INTO BolasRodada (ID_Rodada, BolaNum, BolaSorteada, Fl_Cancelada) VALUES (..., 0)`;
- no ramo de cancelamento, atualiza os contadores/máscara das cartelas e marca como cancelados os registros com a mesma rodada e `BolaSorteada`;
- ao final, chama `sp_SORTEIO_Ganhadores` e retorna os quatro parâmetros de saída.

Portanto, para a cópia versionada de `sp_SORTEIO`, não procede a afirmação genérica de que o writer de `BolasRodada` está ausente do conjunto de scripts. O writer está recuperado no SQL. A pendência correta passa a ser verificar se esse script corresponde exatamente à versão implantada que acompanha o executável auditado e testar seus efeitos em ambiente descartável.

## 2. Relação com sp_BolaSorteada

O script `dbo.sp_BolaSorteada` contém a mesma estrutura de atualização de cartelas, inserção/cancelamento em `BolasRodada` e cálculo de `@BolaNum`, mas não chama `sp_SORTEIO_Ganhadores` e não possui os parâmetros de saída do contrato de `sp_SORTEIO`.

A existência de ambos os procedimentos não demonstra que o executável invoque ambos. O contrato ADO recuperado do executável identifica `sp_SORTEIO` como CommandText no caminho por bola. Não foi localizado caller confirmado de `sp_BolaSorteada` no inventário VB6 consultado. Assim, não substituir um pelo outro nem fundir seus contratos.

## 3. Rastreamento de Qt_BolasTotal

No corpo de `sp_SORTEIO` e de `sp_BolaSorteada`:

- são atualizados `Sorteado`, `Qt_BolasLinha1/2/3`, `Qt_BolasLinhaProvavel` e `Qt_LinhasFechadas`;
- não há atribuição a `Qt_BolasTotal`.

Já `sp_SORTEIO_Ganhadores` consulta `Cartelas.Qt_BolasTotal` para ordenar cartelas, detectar Bingo e determinar o prêmio acumulado. O DDL declara `Cartelas.Qt_BolasTotal` como `tinyint NULL`, sem default no script individual da tabela.

A cópia histórica `schema_dbBingo_2004.sql` também declara `CartelasAUX.Qt_BolasTotal` como `int NOT NULL`, com default 0. Isso é um campo distinto, em outra tabela, e não demonstra que o campo de `Cartelas` seja inicializado ou atualizado por default.

## 4. Origem de CartelasAUX — resultado negativo delimitado

A varredura integral do arquivo versionado `schema_dbBingo_2004.sql` encontrou referências a `CartelasAUX` apenas em:

- declaração da tabela e definição de default;
- `sp_ProvaveisAUX`, que faz SELECT;
- `sp_BolasFaltantesAUX), que faz SELECT.

Não foi encontrado `INSERT`, `UPDATE), `DELETE` ou `SELECT INTO` que povoe `CartelasAUX` nesse arquivo. Isso não exclui writers em outra versão do banco, aplicação externa, job, trigger não exportada ou procedimento ausente do conjunto versionado.

## 5. Ciclo de vida e transições observadas

- `sp_NovaRodada`: obtém configuração de `Rodada_Config`, aplica regras de tipo de rodada, insere em `Rodadas` e marca programações passadas como não ocorridas.
- `sp_FinalizaRodada`: marca jogadas diferentes de 255 como realizadas, define `Dt_FimRodada) e marca a programação como efetuada.
- `sp_CancelaRodada`: define `StatusRodada=254` e insere o motivo em `Rodadas_Canceladas`.
- `sp_InterrompeRodada`: define `StatusRodada=255`, `Fl_Interrompida=-1), data final, desabilita pré-venda e marca jogadas diferentes de 255 como realizadas.
- `sp_RestartaVendaRodada`: retorna status para 1, limpa `Fl_Interrompida) e reabre jogadas 10 e 12.

Os scripts acima não incluem transação explícita. A ausência de `BEGIN TRANSACTION`/COMMIT no corpo individual não demonstra ausência de transação ambiente ou configuração transacional no chamador; atomicidade permanece não provada.

## 6. Riscos e casos de teste derivados do SQL efetivo

1. **Cancelamento por valor repetido:** o UPDATE de `BolasRodada` cancela todos os registros da rodada com a mesma `BolaSorteada`, não apenas uma ocorrência ordinal.
2. **Repetição de cancelamento:** `Sorteado = Sorteado ^ POWER(...)` alterna o bit. Repetir a operação pode reativá-lo; testar sem alterar a regra original.
3. **Ordinal da bola:** `@BolaNum` é COUNT de registros ativos + 1. Cancelar uma bola reduz a contagem ativa e pode reutilizar um ordinal em uma chamada posterior.
4. **Histórico:** cancelamento mantém a linha em `BolasRodada` e muda `Fl_Cancelada) para -1; não é exclusão física.
5. **Contador total:** `Qt_BolasTotal` é usado em decisões de Bingo/acumulado, mas não é atualizado pelos dois writers examinados.
6. **Elegibilidade:** filtros de `Cd_Jogador` diferem entre os ramos Bingo e Linha; testar NULL, string convertida vazia e jogador válido.
7. **Divisão de prêmio:** os divisores são contagens de cartelas elegíveis. Testar conjuntos vazios, múltiplos ganhadores e divergência entre cartelas com 3 linhas fechadas e cartelas com 15 bolas.
8. **Concorrência:** o padrão COUNT+1 seguido de INSERT pode gerar colisão de ordinal em chamadas simultâneas; verificar índices/constraints e isolamento da versão implantada.
9. **Falha parcial:** testar erro entre UPDATE Cartelas, INSERT/UPDATE BolasRodada e execução de `sp_SORTEIO_Ganhadores`; transação e rollback não foram demonstrados.
10. **Retomada:** validar interação entre interrupção (status 255), reinício de venda (status 1) e histórico de bolas sem pressupor reset de cartelas.

## 7. Próxima evidência necessária

Para fechar a proveniência de `Qt_BolasTotal` e de `CartelasAUX`, procurar no restante do repositório e em artefatos de instalação:

- SQL dinâmico em módulos VB6/ADO que escreva nas duas tabelas;
- scripts de carga, manutenção, cópia de cartelas e rotinas do Gerencial;
- procedures ausentes da versão exportada, jobs e triggers do banco efetivamente implantado;
- histórico de versões e hashes que vinculem o script SQL à instalação auditada.

Para validar a semântica de execução, executar somente em banco descartável restaurado de backup compatível, com dados sintéticos e snapshot anterior/posterior. Não usar o banco de produção.

## 8. Estado

| Item | Estado |
|---|---|
| Writer de `BolasRodada` em `sp_SORTEIO` | Recuperado no script versionado |
| Writer de `BolasRodada` em `sp_BolaSorteada` | Recuperado no script versionado |
| Relação do executável com `sp_SORTEIO` | Confirmada estaticamente pelo contrato ADO anterior |
| Caller do executável para `sp_BolaSorteada` | Não confirmado |
| Origem de `Cartelas.Qt_BolasTotal` | Pendente |
| Writer de `CartelasAUX` no schema exportado | Não localizado |
| Transação/rollback/concorrência | Não demonstrados |
| Equivalência de runtime | Pendente de ambiente VB6/SQL descartável |

**Conclusão:** a persistência em `BolasRodada` está descrita no SQL versionado; o bloqueio passa a ser a validação de versão implantada e runtime. O cálculo/manutenção de `Qt_BolasTotal` e a carga de `CartelasAUX` continuam sem origem demonstrada.
