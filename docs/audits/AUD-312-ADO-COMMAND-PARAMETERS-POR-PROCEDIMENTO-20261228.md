# AUD-312 — Padrão ADO Command/Parameters e distribuição por procedimento

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Base:** AUD-309 (inventário global ADO), AUD-311 (pontos Execute).

## 1. Contagens globais confirmadas

| Interface/método | Contagem |
|---|---:|
| `Command15.put_CommandText` | 19 |
| `Command15.put_CommandType` | 19 |
| `Command15.put_ActiveConnection` | 19 |
| `Command15.put_Prepared` | 11 |
| `Command15.CreateParameter` | 47 |
| `_ADODynaCollection.Append` | 47 |
| `Command15.get_Parameters` | 97 |
| `Parameters.get_Item` | 50 |
| `_Parameter.put_Value` | 43 |
| `_Parameter.get_Value` | 7 |
| `Command15.Execute` | 23 |

A correspondência de 47 chamadas `CreateParameter` e 47 chamadas `Append`, distribuídas pelos mesmos procedimentos, é compatível com criação e inclusão de parâmetros ADO. A identidade de cada objeto entre chamadas ainda deve ser seguida individualmente.

## 2. Procedimentos que criam e adicionam parâmetros

| Procedimento | CreateParameter | Append |
|---|---:|---:|
| `frmProgramacao.Form_Load` | 11 | 11 |
| `qryBINGO.Proc_11_0_49EF10` | 7 | 7 |
| `basCONST.Proc_12_0_4A11E0` | 2 | 2 |
| `Rotinas.Proc_14_0_4A25E0` | 1 | 1 |
| `Rotinas.Proc_14_1_4A3230` | 2 | 2 |
| `Rotinas.Proc_14_2_4A3EE0` | 1 | 1 |
| `Rotinas.Proc_14_3_4A4860` | 3 | 3 |
| `Rotinas.Proc_14_4_4A5D70` | 4 | 4 |
| `Rotinas.Proc_14_6_4A7BA0` | 1 | 1 |
| `Rotinas.Proc_14_8_4A9530` | 3 | 3 |
| `Rotinas.Proc_14_9_4AA570` | 1 | 1 |
| `Rotinas.Proc_14_10_4AAF50` | 1 | 1 |
| `Rotinas.Proc_14_11_4AB930` | 1 | 1 |
| `frmSorteioRandomico.Form_Load` | 9 | 9 |
| **Total** | **47** | **47** |

## 3. Procedimentos que definem CommandText

Cada ocorrência abaixo é uma chamada a `Command15.put_CommandText`:

- `frmProgramacao.Form_Load` — 1;
- `qryBINGO.Proc_11_0` — 1;
- `basCONST.Proc_12_0` — 1;
- `Rotinas.Proc_14_0` a `Proc_14_12` — 1 em cada uma das 13 rotinas;
- `frmSorteioRandomico.Form_Load` — 3.

Total: 19.

## 4. Procedimentos com Command.Execute

| Procedimento | Execute |
|---|---:|
| `frmProgramacao.cmdAtualizar_UnknownEvent_9` | 1 |
| `qryBINGO.Proc_11_0_49EF10` | 2 |
| `basCONST.Proc_12_0_4A11E0` | 1 |
| `Rotinas.Proc_14_1_4A3230` | 2 |
| `Rotinas.Proc_14_2_4A3EE0` | 2 |
| `Rotinas.Proc_14_3_4A4860` | 2 |
| `Rotinas.Proc_14_4_4A5D70` | 2 |
| `Rotinas.Proc_14_8_4A9530` | 2 |
| `Rotinas.Proc_14_9_4AA570` | 2 |
| `Rotinas.Proc_14_10_4AAF50` | 2 |
| `Rotinas.Proc_14_11_4AB930` | 2 |
| `frmSorteioRandomico.cmdDt_UnknownEvent_9` | 1 |
| `frmSorteioRandomico.cmdProgramacao_UnknownEvent_9` | 1 |
| `frmSorteioRandomico.Proc_15_40_4D1D50` | 1 |
| **Total** | **23** |

## 5. Reuso e atribuição de valores

A distribuição das chamadas mostra:
- `frmProgramacao.Form_Load` cria e adiciona 11 parâmetros;
- `frmProgramacao.cmdAtualizar` posteriormente recupera 11 itens de `Parameters` e atribui 11 valores;
- `frmSorteioRandomico.Form_Load` cria/adiciona 9 parâmetros; eventos `cmdDt` e `cmdProgramacao` recuperam parâmetros e atribuem valores;
- as rotinas `Rotinas.Proc_14_1` a `Proc_14_11` criam e adicionam parâmetros, recuperam a coleção e executam Commands.

Essa distribuição é compatível com configuração de Commands/Parameters em carga de formulário ou em rotinas utilitárias e posterior atribuição dos valores de execução em eventos. A relação exata entre cada parâmetro, placeholder SQL e valor ainda precisa ser confirmada por rastreamento de BSTR/Variant e índice.

## 6. Implicações para auditoria SQL

1. Há uso extensivo de ADO `Command` e `Parameters`, não apenas concatenação de strings.
2. O executável também contém caminhos de `Connection.Execute` e SQL construído por concatenação (AUD-299/AUD-305/AUD-311); ambos os padrões devem ser auditados.
3. O padrão de parâmetros é um indício favorável de parametrização, mas não basta para provar que todo dado externo é parametrizado ou que os tipos/tamanhos são corretos.
4. O inventário não prova execução em runtime nem sucesso de qualquer comando.

## 7. Próxima sequência prioritária

- Reconstruir `CommandText` por procedimento e alinhar cada `?` com os índices de `Parameters.get_Item`.
- Recuperar tipo, tamanho e direção de cada `CreateParameter`.
- Correlacionar os 11 parâmetros de `frmProgramacao.Form_Load` com os 11 valores atribuídos em `cmdAtualizar`.
- Repetir a análise para `frmSorteioRandomico.Form_Load` e seus eventos.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
