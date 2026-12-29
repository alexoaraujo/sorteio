# AUD-283 — Referências dos procedimentos envJogoBingo a propriedades de conexão e SQL de rodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário decompilado:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo e limites de janela

Continuação da AUD-282. Foram examinadas as janelas iniciadas em:
- `0047ACD0`, inventariada como `envJogoBingo.Proc_1_0_47ACD0`, até o próximo entrypoint listado em `0047B890`;
- `0047B890`, inventariada como `envJogoBingo.Proc_1_1_47B890`, até o próximo entrypoint listado em `0047D770`.

As janelas foram usadas para localizar referências DWORD absolutas a dados da imagem. A delimitação por entrypoints do inventário não substitui uma disassembly completa de todos os limites básicos. Foram conferidos os bytes nos locais de referência selecionados.

## 2. Proc_1_0 — propriedades nominais de conexão

A janela de `0047ACD0` contém referências a cadeias UTF-16LE:

| VA da cadeia | Texto |
|---|---|
| 00418E04 | `DataEnvironment_Initialize` |
| 00418E9C | `Data Source` |
| 00418EF8 | `Initial Catalog` |
| 00418F1C | `User ID` |
| 00418F30 | `Password` |

Referências de código observadas incluem:
- `0047ADD7` → `00418E9C` (`Data Source`);
- `0047AFB9` → `00418EF8` (`Initial Catalog`);
- `0047B19A` → `00418F1C` (`User ID`);
- `0047B37C` → `00418F30` (`Password`);
- `0047B623` → `00418E04` (`DataEnvironment_Initialize`).

A janela também referencia blocos de 16 bytes em `00418EB4`, `00418EC4`, `00418ED4`, `00418EE4` e `00418F44`. Os valores foram mantidos como identificadores binários não resolvidos; não se atribui a eles nome de propriedade, IID ou CLSID por semelhança.

A presença e referência dos nomes das propriedades indicam que o procedimento trata metadados de configuração de conexão. Não foram encontrados, por esse achado, valores efetivos de servidor, catálogo, usuário ou senha. Os textos são nomes de propriedades, não credenciais.

## 3. Proc_1_1 — textos de configuração da rodada

A janela de `0047B890` referencia cadeias UTF-16LE relacionadas a controles, mensagens e composição de texto:

| VA | Texto |
|---|---|
| 00419314 | `cboTipoRodada_KeyPress` |
| 00419348 | `cmdAtualizar_Click` |
| 00419374 | `Update Rodada_Config  Set Vl_Cartela = ` |
| 004193E4 | `Vl_Serie = ` |
| 00419400 | `Vl_Linha = ` |
| 0041941C | `Vl_Bingo = ` |
| 00419438 | `Vl_Acumulado = ` |
| 0041945C | `Vl_SuperBingo = ` |
| 00419484 | `Qt_BolaMaxima = ` |
| 004194BC | `TipoSerie = ` |
| 004194FC | `Qt_CartJogador = ` |
| 00419524 | `Fl_ValorPremioFixo = ` |
| 00419554 | `TipoRodada = ` |
| 00419574 | `Fl_HabilitarPreVenda = ` |
| 004195A8 | `Dt_ProxTurno = Null ` |
| 004195D8 | `Dt_ProxTurno = '` |
| 00419600 | `dd/mm/yyyy` |
| 00419624 | `hh:mm:ss` |
| 00419674 | `Configuração atualizada !` |
| 004196AC | `CONFIGURAÇÃO DA RODADA` |
| 00419B98 | `Alterar Configuração para a Rodada que está em Venda` |
| 00419C08 | `Alterar Configuração da Rodada` |
| 00419C4C | `cmdFechar_Click` |

A string de prefixo `Update Rodada_Config  Set Vl_Cartela = ` é referenciada em `0047BE67`. Outros fragmentos de campo aparecem referenciados em pontos sucessivos da janela, por exemplo:
- `0047BF2A` → `004193E4` (`Vl_Serie = `);
- `0047C003` → `00419400` (`Vl_Linha = `);
- `0047C0DC` → `0041941C` (`Vl_Bingo = `);
- `0047C1B5` → `00419438` (`Vl_Acumulado = `);
- `0047C28E` → `0041945C` (`Vl_SuperBingo = `);
- `0047C33A` → `00419484` (`Qt_BolaMaxima = `);
- `0047C3F0` → `004194BC` (`TipoSerie = `);
- `0047C566` → `004194FC` (`Qt_CartJogador = `);
- `0047C64D` → `00419524` (`Fl_ValorPremioFixo = `);
- `0047C782` → `00419554` (`TipoRodada = `);
- `0047C83E` → `00419574` (`Fl_HabilitarPreVenda = `);
- `0047C95A` → `004195A8` (`Dt_ProxTurno = Null `);
- `0047C9E0` → `004195D8` (`Dt_ProxTurno = '`).

Os endereços de código contêm referências absolutas às cadeias; isso demonstra que os textos fazem parte dos dados usados pela janela. Não demonstra, sem resolver as chamadas que consomem os fragmentos, que o comando SQL tenha sido executado ou que tenha ocorrido alteração no banco.

## 4. Interpretação limitada

1. `Proc_1_0` referencia os nomes de propriedades `Data Source`, `Initial Catalog`, `User ID` e `Password`, além de `DataEnvironment_Initialize`.
2. `Proc_1_1` referencia um prefixo textual de `UPDATE Rodada_Config SET` e fragmentos de atribuição para campos de configuração da rodada.
3. Os fragmentos são evidência estática de SQL-like text e de campos nominais; não comprovam o esquema real do banco, tipos, parâmetros, valores finais ou execução.
4. Os nomes `cmdAtualizar_Click` e `cboTipoRodada_KeyPress` são strings presentes na região; não foram usados para renomear os procedimentos genéricos `Proc_1_0` ou `Proc_1_1`.
5. Não foram encontrados valores de credenciais nesses textos. Não se deve inferir que exista senha embutida no binário a partir da cadeia literal `Password`.

## 5. Próxima sequência prioritária

- Examinar os blocos de instruções em torno de `0047BE67` e das referências dos fragmentos para identificar, com decodificação de instruções, se os textos são concatenados e qual chamada recebe o resultado.
- Separar os campos e valores de `Rodada_Config` das mensagens e rótulos de interface, mantendo SQL recuperado distinto de SQL apenas fragmentário.
- Inspecionar `Proc_1_0` para distinguir atribuição de propriedades de conexão de uma eventual abertura de conexão, sem executar o aplicativo.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado, nenhuma conexão foi aberta, nenhum banco foi acessado e nenhum DML foi realizado. Não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
