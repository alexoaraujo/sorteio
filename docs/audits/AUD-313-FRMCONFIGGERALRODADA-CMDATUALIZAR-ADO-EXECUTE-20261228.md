# AUD-313 — frmConfigGeralRodada.cmdAtualizar: SQL de Rodada_Config executado via Connection.Execute

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Procedimento:** `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`, VA `0047BCB0`.

## 1. Chamada ADO efetiva no código

- CALL virtual: `0047CC08`, `call [vtable+0x40]`.
- Interface: `Connection15`, GUID `00000515-0000-0010-8000-00AA006D2EA4`.
- Método: `Connection15.Execute`.
- HRESULT check: `0047CC31`, `__vbaHresultCheckObj`, método `0x40`.
- Objeto de conexão global carregado em `004DC094`.
- O primeiro argumento de comando é a string local `[EBP-B4]`; opções passadas incluem `-1`.

Isto confirma que a string montada pelo evento é entregue ao método ADO `Connection.Execute`, e não apenas armazenada como texto.

## 2. SQL recuperado

A montagem começa com:
- `00419374`: `Update Rodada_Config Set Vl_Cartela = `.

Os fragmentos de atribuição recuperados são:

| Campo | String de SQL |
|---|---|
| `Vl_Cartela` | prefixo inicial em `00419374` |
| `Vl_Serie` | `Vl_Serie = ` em `004193E4` |
| `Vl_Linha` | `Vl_Linha = ` em `00419404` |
| `Vl_Bingo` | `Vl_Bingo = ` em `00419420` |
| `Vl_Acumulado` | `Vl_Acumulado = ` em `0041943C` |
| `Vl_SuperBingo` | `Vl_SuperBingo = ` em `00419460` |
| `Qt_BolaMaxima` | `Qt_BolaMaxima = ` em `00419488` |
| `TipoSerie` | `TipoSerie = ` em `004194AC` |
| `Qt_CartJogador` | `Qt_CartJogador = ` em `004194C4` |
| `Fl_ValorPremioFixo` | `Fl_ValorPremioFixo = ` em `004194E8` |
| `TipoRodada` | `TipoRodada = ` em `00419510` |
| `Fl_HabilitarPreVenda` | `Fl_HabilitarPreVenda = ` em `00419528` |
| `Dt_ProxTurno` | ramo `Dt_ProxTurno = Null` em `00419558` ou ramo `Dt_ProxTurno = '` em `00419580` |

Separadores:
- `, ` em `004193D8`;
- fechamento de literal em `004195B8` e `004195D4`.

No ramo com data, o código usa os formatos `dd/mm/yyyy` (`004195A0`) e `hh:mm:ss` (`004195C0`). No ramo alternativo, atribui `Dt_ProxTurno = Null`.

O evento também referencia:
- `CONFIGURAÇÃO DA RODADA` (`00419328`);
- `Configuração atualizada !` (`00419354`);
- `cmdAtualizar_Click` (`0041930C`).

## 3. Estrutura SQL recuperável

A estrutura confirmada é:

```sql
UPDATE Rodada_Config
SET
  Vl_Cartela = <valor>,
  Vl_Serie = <valor>,
  Vl_Linha = <valor>,
  Vl_Bingo = <valor>,
  Vl_Acumulado = <valor>,
  Vl_SuperBingo = <valor>,
  Qt_BolaMaxima = <valor>,
  TipoSerie = <valor>,
  Qt_CartJogador = <valor>,
  Fl_ValorPremioFixo = <valor>,
  TipoRodada = <valor>,
  Fl_HabilitarPreVenda = <valor>,
  Dt_ProxTurno = NULL | '<data> <hora>'
```

Os valores são concatenados ao BSTR do comando antes da chamada ADO. Não é um `Command15` com parâmetros nesta rotina.

## 4. Revisão de escopo do UPDATE

Nenhum fragmento literal `WHERE` foi encontrado entre as referências de string atribuídas a este procedimento. Isso não basta para concluir que a operação atualiza todas as linhas: pode haver um sufixo dinâmico, valor global ou uma tabela concebida como configuração singleton. O SQL final completo e o esquema de `Rodada_Config` precisam ser conferidos antes de classificar o escopo.

Ponto prioritário de auditoria: confirmar se `Rodada_Config` contém uma única linha de configuração ou se o comando precisa restringir por identificador.

## 5. Observações de integridade dos dados

- O SQL é construído por concatenação de strings/valores do formulário e executado por `Connection.Execute`.
- Não foi demonstrado sanitização, conversão tipada ou validação de todos os valores de entrada.
- A data/hora é formatada como `dd/mm/yyyy hh:mm:ss`; a interpretação pelo SQL Server pode depender das configurações de idioma/DATEFORMAT. Não foi testada em runtime.
- O texto de sucesso está presente no fluxo, mas não comprova que uma execução real ocorreu ou foi persistida.

## 6. Conclusão

O evento `frmConfigGeralRodada.cmdAtualizar` monta um UPDATE de configuração com 13 campos e o entrega a `ADODB.Connection.Execute`. A atualização não usa `Command15.Parameters` neste caminho. O escopo por linha permanece não confirmado porque não foi recuperado um fragmento WHERE literal associado ao procedimento.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata binária — endereços UTF-16 dos fragmentos (AUD-464)

A reextração do blob do executável `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` mostrou que vários VAs da tabela da seção 2 deste relatório não são o início dos literais correspondentes. Com o mapeamento PE validado (`.text` RVA/RawPointer `0x1000`), as strings UTF-16LE e suas referências no handler são:

| Literal | VA do início UTF-16LE | VA da referência no handler |
|---|---:|---:|
| Prefixo `Update Rodada_Config Set Vl_Cartela =` | `00419374` | `0047BE67` |
| `Vl_Serie =` | `004193E4` | `0047BF2A` |
| `Vl_Linha =` | `00419400` | `0047C003` |
| `Vl_Bingo =` | `0041941C` | `0047C0DC` |
| `Vl_Acumulado =` | `00419438` | `0047C1B5` |
| `Vl_SuperBingo =` | `0041945C` | `0047C28E` |
| `Qt_BolaMaxima =` | `00419484` | `0047C33A` |
| `TipoSerie =` | `004194BC` | `0047C3F0` |
| `Qt_CartJogador =` | `004194FC` | `0047C566` |
| `Fl_ValorPremioFixo =` | `00419524` | `0047C64D` |
| `TipoRodada =` | `00419554` | `0047C782` |
| `Fl_HabilitarPreVenda =` | `00419574` | `0047C83E` |
| `Dt_ProxTurno = Null` | `004195A8` | `0047C95A` |
| `Dt_ProxTurno = '` | `004195D8` | `0047C9E0` |

A referência `0047C64D` aponta diretamente para `00419524`, e o CALL `0047C651` usa o helper `__vbaStrCat` conforme AUD-299. O endereço `004194E8` anteriormente atribuído a `Fl_ValorPremioFixo` não inicia essa string; a leitura UTF-16LE correta começa em `00419524`. Esta errata corrige somente os endereços de dados, sem alterar a conclusão de que o valor dinâmico concatenado não teve sua origem no controle/propriedade identificada.
