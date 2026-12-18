# AUD-37 — Reconciliação paralela: DSX, binders ADO e lacunas de chamada

**Data:** 2026-12-18  
**Escopo:** auditoria estática do inventário DSX e dos adaptadores ADO recuperados de Sorteio.exe; sem execução de comandos, conexão ou manipulação de dados.  
**Base:** artefatos GitHub Actions `recovery-inventory` (ID 17247643382) e `recovery-historical-graph` (ID 17248220598), produzidos a partir do checkout limpo `b28b3433c25c94fffea736aa7d25db0f26793ee6`.  
**SHA-256 do Sorteio.exe:** `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Estado agregado recuperado

O inventário registra:
- 35 binários (36 contando o utilitário auxiliar);
- 142 procedimentos catalogados;
- 34 comandos DSX;
- 79 parâmetros DSX;
- 11 comandos com chamadas corroboradas estaticamente;
- 23 comandos inconclusivos;
- 1.416 locais de assertion;
- checkout de origem limpo, sem alterações pendentes.

O grafo histórico registra 660 relações: 599 com bytes relativos verificados e 61 candidatos indiretos históricos. As 599 relações verificadas são evidência de bytes e alvos relativos, não prova universal de alcance de instrução, fronteira de função ou resolução de chamada COM indireta.

## 2. Dois nomes DSX também aparecem na tabela de binders ADO

O cruzamento por nome exato entre os 34 comandos DSX e a tabela `COMANDOS_ADO.csv` encontrou dois pares:

| DSX | DISPID | Binder nativo | Execuções internas do Command |
|---|---:|---:|---|
| `sp_NovaRodada` | `0x03F3` | `0x004A11E0` | `0x004A1AE8` |
| `sp_AtuInfoRodada_Config` | `0x057A` | `0x004A4860` | `0x004A4FA6`, `0x004A5591` |

Os binders são entradas do módulo lógico ADO reintegradas no mapa VB6. A existência de um binder com o mesmo nome e de chamadas internas a `Command.Execute` prova o caminho de execução do adaptador quando invocado; **não prova ainda que o designer DSX específico invoque esse binder**. Os artefatos de cross-reference classificam as ocorrências de nome e ponteiros como candidatas textuais e mantêm `pending_designer_call`.

## 3. Discrepância de assinatura: sp_NovaRodada

O registro DSX:
- DISPID `0x03F3`;
- texto: `{? = CALL dbo.sp_NovaRodada( ?, ?) }`;
- três placeholders, incluindo ReturnValue;
- parâmetros catalogados: `RETURN_VALUE`, `Dt_IniRodada`, `Dt_IniSorteio`;
- DSX offset `0x0128`, registro de comando em VA `0x0042859F`.

O binder:
- entrada `0x004A11E0`;
- Command.Text = `sp_NovaRodada`;
- CommandType = 4 (StoredProcedure);
- dois parâmetros criados: `Cd_Rodada` e `Dt_IniSorteio`;
- execução em `0x004A1AE8`;
- cache global `0x004DC138 + 0x08` contém o Command; ramo comum de reutilização em `0x004A1739`.

A contagem de parâmetros de entrada coincide (dois), mas o primeiro nome difere: `Dt_IniRodada` no DSX versus `Cd_Rodada` no binder. Não normalizar essa diferença nem declarar equivalência de contrato. Os endereços `0x004A13CE` e `0x004A1B68` são referências literais candidatas ao nome; a fonte de cross-reference explicitamente não confirma uma chamada do designer.

## 4. Discrepância de assinatura: sp_AtuInfoRodada_Config

O registro DSX:
- DISPID `0x057A`;
- texto: `{? = CALL dbo.sp_AtuInfoRodada_Config( ?) }`;
- dois placeholders, ReturnValue e `Dt`;
- parâmetros catalogados: `RETURN_VALUE` e `Dt`;
- DSX offset `0x3940`, registro de comando em VA `0x0042BDB7`.

O binder:
- entrada `0x004A4860`;
- Command.Text = `sp_AtuInfoRodada_Config`;
- CommandType = 4;
- três parâmetros: `Data`, `Id_Programacao`, `Cd_Rodada`;
- execuções em `0x004A4FA6` e `0x004A5591`;
- cache global `0x004DC138 + 0x3C`;
- os três argumentos são tratados como InputOutput e há cópias de retorno nos endereços registrados em `ADO_BYREF_COPYBACK.csv`.

A divergência é material: o DSX descreve um parâmetro de entrada além do ReturnValue; o binder cria três parâmetros de entrada/saída. A ocorrência do mesmo nome não é suficiente para concluir que ambos representam a mesma chamada. Os endereços `0x004A4A5A` e `0x004A5AB4` são candidatos textuais, não uma chamada de designer comprovada.

## 5. Consequência para os 23 itens inconclusivos

O estado `inconclusive` no inventário não deve ser alterado apenas porque um binder homônimo existe. A evidência atual permite três níveis separados:

1. **Metadado DSX confirmado:** nome, DISPID, texto SQL/StoredProcedure, placeholders e descritores de parâmetros.
2. **Binder ADO confirmado:** criação/configuração de Command, parâmetros, cache e Execute em endereços estáticos.
3. **Ligação DSX→binder ainda não confirmada:** falta o callsite ou a resolução da chamada indireta que conecta o objeto designer ao binder.

Para `sp_NovaRodada` e `sp_AtuInfoRodada_Config`, há ainda uma discrepância de assinatura que exige resolução antes de qualquer reconciliação. Não se deve promover nenhum dos dois a `corroborated_static` com a evidência atual.

## 6. Próximas etapas paralelas

1. Rastrear os ponteiros de nome em `0x004A13CE`, `0x004A1B68`, `0x004A4A5A` e `0x004A5AB4` até os objetos de designer, sem usar ocorrências textuais como callsites.
2. Decodificar a estrutura de eventos/despacho VB6 que pode realizar a invocação indireta.
3. Resolver se as divergências de parâmetros refletem versões distintas, DSX obsoleto ou associação incorreta de metadados; manter as três hipóteses abertas.
4. Priorizar os 23 comandos P0 ainda sem receptor/call flow corroborado; preservar os 11 positivos como baseline independente.
5. Cruzar os 61 candidatos indiretos do grafo histórico com instruções e fronteiras de função antes de promovê-los a arestas verificadas.

## 7. Integridade e limites

Os artefatos foram baixados como ZIPs de Actions e inspecionados localmente. O SQLite foi aberto em modo de leitura para extrair os registros. Nenhum binário foi executado; nenhuma query foi enviada; nenhuma base de dados operacional foi acessada ou modificada. Os relatórios distinguem metadado, caminho interno do binder e chamada real do designer.
