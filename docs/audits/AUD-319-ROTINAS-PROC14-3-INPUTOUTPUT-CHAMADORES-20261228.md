# AUD-319 — Rotinas.Proc_14_3: parâmetros InputOutput e quatro argumentos dos chamadores

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Wrapper:** `Rotinas.Proc_14_3_4A4860`.

## 1. Command e parâmetros ADO

O wrapper configura:
- `CommandType=4` (`adCmdStoredProc`) em `004A4A11`;
- `CommandText=sp_AtuInfoRodada_Config`;
- três parâmetros `adParamInputOutput` (`Direction=3`):
  - `Data`, `adDate`;
  - `Id_Programacao`, `adInteger`;
  - `Cd_Rodada`, `adInteger`.

Depois de executar o Command, o código recupera os valores dos três parâmetros via `_Parameter.get_Value` (offset `0x28`), nos HRESULT checks `004A574D`, `004A58D7` e `004A5A63`. Portanto, os parâmetros são tratados como valores de entrada/saída, não apenas entrada.

## 2. Sites de execução

- `Command15.Execute` CALL virtual `004A4FA6`, HRESULT check `004A4FCF`;
- `Command15.Execute` CALL virtual `004A5591`, HRESULT check `004A55BA`.

O primeiro site precede as atribuições explícitas dos três parâmetros no layout linear; o segundo vem após as atribuições. O procedimento contém desvios, portanto não se conclui que ambos ocorram na mesma passagem nem se atribui sem mais análise um conjunto de valores a cada execução.

## 3. Chamadores diretos

### `frmSorteioRandomico.Proc_15_44_4D5EC0`

- CALL rel32 para o wrapper: `004D5F47`.
- Quatro argumentos são empilhados: endereços de duas variáveis locais e endereços dos campos do objeto em offsets `+0x60` e `+0x66`.
- Após a chamada, o chamador copia valores locais para os campos `+0x44` e `+0x48), e copia o campo de 16 bits `+0x66` para `+0x64`.

### `frmSorteioRandomico.Proc_15_46_4D6DA0`

- CALL rel32 para o wrapper: `004D6E29`.
- Também passa quatro argumentos: duas variáveis locais e os endereços dos campos `+0x60` e `+0x66`.
- Antes da chamada, inicializa as variáveis locais com os globais `004DC284` e `004DC288`; após a chamada, grava resultados nos campos `+0x44` e `+0x48`.

## 4. Limite da correlação de argumentos

O wrapper termina com `ret 0x10`, confirmando quatro argumentos de stack. O corpo lê os argumentos em `[EBP+0x0C]`, `[EBP+0x10]` e `[EBP+0x14]` ao preparar os parâmetros ADO `Data`, `Id_Programacao` e `Cd_Rodada`, e depois lê os três valores de saída do Command.

O argumento em `[EBP+0x08]` ainda não foi semanticamente identificado. Também não está concluída a equivalência dos campos de objeto `+0x60`/`+0x66` com os nomes SQL. Por isso, o relatório não atribui significado de negócio aos campos sem uma referência nominal adicional.

## 5. Conclusão

`Proc_14_3` é um wrapper de stored procedure com três parâmetros ADO InputOutput e dois chamadores diretos na lógica de `frmSorteioRandomico`. O código lê os valores de saída dos parâmetros e os devolve ao chamador por meio de variáveis/estruturas locais. A semântica final de cada campo e do quarto argumento exige rastreamento adicional.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
