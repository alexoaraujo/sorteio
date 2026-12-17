# REV19 — Proveniência do global de ConnectionString

Data: 2026-12-17  
Branch: decompiler  
Escopo: leitura estática cruzada de `basRotinasBingo.bas` e `qryBINGO.bas`; nenhuma execução do executável, alteração do Registro ou conexão SQL.

## 1. Conclusão

Foi confirmada a proveniência imediata do global `0x004DC0AC` consumido por Main: em `IniVarConexao`, o valor é carregado da chave `StrConexao` do Registro para esse global. Se estiver vazio, a rotina monta uma string, grava o resultado novamente no mesmo global e persiste o valor no Registro. Main passa exatamente esse global ao slot COM `+0x24` do objeto `var_D4`.

Isso fecha o elo de dados entre a configuração do Registro e a chamada COM em Main; não fecha ainda a semântica formal do slot nem a compatibilidade do formato da string com o provider.

## 2. Evidência em IniVarConexao

Arquivo: `decompiler/02_CODIGO_RECUPERADO/basRotinasBingo.bas`  
Procedimento: `Proc_5_0_485DD0`  
VA: `0x00485DD0`

- `0x00486450–0x00486461`: prepara a chave `StrConexao`, seção `Conexao`, AppName em `0x004DC0C4`, e chama `rtcGetSetting`.
- `0x00486469–0x0048646E`: move o retorno para `0x004DC0AC`.
- `0x0048647B–0x00486487`: testa o comprimento do global.
- Se vazio, a rotina constrói a string iniciando pelo literal `driver={SQL SERVER};server=`, usa o servidor `0x004DC0B0`, acrescenta UID e credencial processada via rotina `0x004AE070`, e demais campos.
- `0x00486548–0x00486555`: move a string construída para `0x004DC0AC`.
- `0x00486589–0x004865A0`: chama `rtcSaveSetting` com Key=`StrConexao`, Section=`Conexao` e AppName em `0x004DC0C4`.

A rotina também contém caminho de leitura/normalização de strings já existentes, incluindo busca por marcadores UID/PWD e processamento via `0x004AE070`. Não publicar credenciais ou conteúdo completo da string.

## 3. Consumidor em Main

Arquivo: `decompiler/02_CODIGO_RECUPERADO/qryBINGO.bas`  
Procedimento: `Proc_11_16_4ACC40`  
VA: `0x004ACC40`

- `0x004ACCF7`: chama `IniVarConexao`.
- `0x004ACD03–0x004ACD17`: passa `SQLOLEDB` ao slot `+0x84` do objeto `var_D4`.
- `0x004ACD65`: carrega `[0x004DC0AC]`.
- `0x004ACD6B`: passa esse valor como argumento.
- `0x004ACD7B`: chama o slot `+0x24` do mesmo objeto `var_D4`.

A identidade do dado é inequívoca: o global preenchido a partir de `GetSetting(..., "Conexao", "StrConexao", ...)` é o mesmo endereço lido imediatamente antes da chamada COM de Main.

## 4. O que está e não está fechado

| Questão | Estado |
|---|---|
| `0x004DC0AC` recebe o retorno de GetSetting da chave StrConexao | Confirmado |
| Se vazio, `0x004DC0AC` recebe a string montada | Confirmado |
| A string montada é persistida em StrConexao | Confirmado |
| Main passa `0x004DC0AC` ao objeto `var_D4` | Confirmado |
| `SQLOLEDB` é passado ao mesmo objeto em chamada separada | Confirmado |
| Nome formal do slot `+0x24` e GUID da interface | Pendente de TypeLib/IID |
| Compatibilidade de `driver={SQL SERVER}` com Provider `SQLOLEDB` | Pendente |
| Conexão efetiva com SQL Server | Não verificada |

## 5. Próxima investigação P0

1. Resolver o endereço de referência `0x00419654` usado na instanciação do objeto global `0x004DC0A8`, identificando CLSID/IID e interface efetiva.
2. Correlacionar slots `+0x24`, `+0x50`, `+0x84`, `+0x88` com a interface por TypeLib ou metadata COM recuperada.
3. Analisar o contrato de `ConnectionString` para determinar se a string ODBC montada é aceita, transformada ou sobrescrita no setter ADO.
4. Rastrear os pontos de inicialização do AppName `0x004DC0C4`; no caminho local examinado, fallback é `LOTO`.

## 6. Proveniência e cautelas

O arquivo físico `meta.ini` do repositório é artificial e não é evidência. As evidências desta revisão são exclusivamente as chamadas VB6 `rtcGetSetting`/`rtcSaveSetting` e os movimentos de dados no código recuperado. Não foi acessado nem alterado Registro real ou banco de dados.
