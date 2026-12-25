# Reconciliação histórica Top Bola — 2002 a 2004

Data: 2026-12-25  
Base: `dbBingo_Origem_2004`, somente SELECT e metadata.  
Escopo: 820 registros `GanhadoresRodada.Cd_Jogada=91` em 817 rodadas.

## 1. Partição temporal observada

| Grupo | Período de `Dt_IniSorteio` | Rodadas | Registros 91 |
|---|---|---:|---:|
| Com registro em `TOPBola` | 2002-03-16 a 2003-01-28 | 336 | 339 |
| Sem registro em `TOPBola` | 2003-01-29 a 2004-04-11 | 481 | 481 |
| Total | 2002-03-16 a 2004-04-11 | 817 | 820 |

A tabela `TOPBola` tem 337 linhas e 260 datas. 336 linhas correspondem a rodadas com `Cd_Jogada=91`; uma linha (rodada 27) não tem prêmio 91. As outras 481 rodadas premiadas não têm linha em `TOPBola`.

## 2. Evidência da regra diária anterior a 29/01/2003

Esquema de `TOPBola`: `Data`, `ID_Rodada`, `QtGanhadorDia`. A consulta read-only confirmou que, nas 337 linhas, `QtGanhadorDia` é igual à quantidade de linhas de `TOPBola` naquela data. A tabela `auxtopbola` tem 260 linhas diárias e coincide exatamente com a agregação `COUNT(*)` de `TOPBola` por data (0 divergências).

Para as 339 linhas 91 associadas a `TOPBola`, o produto `Vl_Premio × QtGanhadorDia`, arredondado ao inteiro, produz somente três totais inferidos:

| Total inferido | Registros 91 |
|---:|---:|
| 200 | 282 |
| 198 | 48 |
| 196 | 9 |
| **Total** | **339** |

Para todas as 339 linhas, o valor registrado coincide com a divisão Currency de um desses totais por `QtGanhadorDia`:
- pool 200 dividido pelo número diário de rodadas;
- pool 198 dividido pelo número diário de rodadas;
- pool 196 dividido pelo número diário de rodadas.

Exemplos sintéticos compatíveis: 200/3 = 66,6667; 198/9 = 22,0000; 196/7 = 28,0000. Esta é uma reconstrução baseada nos dados e na tabela diária; o executável que implementava a regra anterior não foi localizado. Os totais 198 e 196 são inferidos dos registros, não recuperados de histórico de configuração.

## 3. Regra Gerencial 2.04 a partir de 29/01/2003

A análise nativa de `D:\Loto\Gerencial.exe` (versão 2.04, SHA-256 `6F344F525F51D8CDBF7A91868670B05E320C847BE385D76726A88B35A5A71233`) recuperou `frmTopBola.cmdLiberar_Click`. O código lê `Rodada_Config.Vl_SuperBingo`, obtém o RecordCount da fonte ADO de candidatos e calcula:

```
Vl_Premio = CCur(Rodada_Config.Vl_SuperBingo / RecordCount)
```

A conversão `__vbaCyVar` reproduz Currency VB6 em quatro casas. O mesmo share é acrescentado a `Jogador.Premios` e inserido em `GanhadoresRodada` com `Cd_Jogada=91`. A verificação de duplicidade usa (ID_Rodada, Cd_Jogador), sem incluir Cd_Cartela.

As 481 linhas posteriores a 28/01/2003 estão integralmente alinhadas com pool 200 e divisores 1 a 4:

| `Vl_Premio` | Divisor inferido | Registros |
|---:|---:|---:|
| 200,0000 | 1 | 342 |
| 100,0000 | 2 | 104 |
| 66,6667 | 3 | 27 |
| 50,0000 | 4 | 8 |
| **Total** | | **481** |

Todos os 481 registros coincidem com `CCur(200 / divisor)`. O divisor é o RecordCount da lista de candidatos selecionada pelo operador, não necessariamente o número de ganhadores de cada rodada.

## 4. Por que a comparação anterior por rodada falhava

A comparação anterior encontrou 550/820 linhas iguais a `Rodadas.Vl_SuperBingo / quantidade de registros 91 na rodada`. As outras 270 não são falhas aleatórias:
- 139 linhas da era Gerencial 2.04 correspondem a pool 200 dividido por RecordCount 2, 3 ou 4;
- 70 linhas da era TOPBola anterior correspondem ao divisor diário `QtGanhadorDia`, e não ao número de ganhadores 91 da rodada;
- as 61 linhas restantes da era anterior também se alinham com os pools inferidos 198/196 divididos por `QtGanhadorDia`, embora não coincidam com o snapshot de `Rodadas.Vl_SuperBingo`.

Portanto, **820/820 registros estão alinhados com uma das duas regras históricas observadas**: divisor diário `QtGanhadorDia` na era anterior e RecordCount ADO na era Gerencial 2.04. Isto é uma reconciliação aritmética dos dados, não prova que o binário anterior tenha sido identificado.

## 5. Snapshot de configuração e limites históricos

A trigger histórica `tr_NovaRodada` copia `Rodada_Config.Vl_SuperBingo` para `Rodadas.Vl_SuperBingo` quando a rodada é criada. O Gerencial 2.04, porém, lê a configuração atual ao liberar o prêmio, em vez do valor snapshot da rodada. Isso permite divergência quando a configuração muda entre criação e liberação.

Na base consultada:
- `Rodada_Config` tem uma linha atual com `Vl_SuperBingo=200.0000`;
- não há trigger em `Rodada_Config`;
- `sp_AtuInfoRodada_Config` atualiza outros campos da configuração, mas não `Vl_SuperBingo`;
- `sp_AtuConfigRodadaEmVenda` lê o valor, mas não o copia para a rodada no UPDATE analisado;
- `sp_NovaRodada` depende da trigger para preencher o snapshot.

Não foi encontrado histórico/auditoria que registre quando os pools 198 e 196 estiveram configurados. O executável Gerencial 2.04 não contém referências às tabelas `TOPBola`, `auxtopbola` ou ao campo `QtGanhadorDia`; logo, a regra diária anterior pertence a uma geração diferente ou a outro componente ainda não identificado.

## 6. Impacto no novo engine

- O helper `top_bola_legacy.py` modela o cálculo Currency genérico e a semântica de duplicidade do Gerencial 2.04.
- O helper não escolhe vencedores, não executa UPDATE/INSERT e não escreve no ledger.
- A regra diária anterior está documentada como evidência histórica, mas não foi integrada como writer operacional por falta do executável/código que a implementava.
- Não promover Top Bola a produção até decidir qual política histórica deve ser preservada e definir explicitamente a fonte do pool e do divisor.
- Nenhuma tabela legada, `Sorteio.exe`, `Gerencial.exe` ou Registro foi alterado.
