# AUD-649 — Decomposição do fluxo de inicialização Proc_15_19_4BA3C0 (2026-12-30)

## Fonte e escopo

- Fonte: `Sorteio/decompile/Sorteio.bas`
- Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Procedimento: linhas 16947–17528
- VA de entrada: `004BA3E9`
- Call sites conhecidos incluem linhas 14125, 14365, 15927 e 22896.
- Análise somente estática; não executar código legado ou operações de banco.

## Estrutura observável do fluxo

### 1. Preparação e estado visual

- Ativa `On Error Resume Next`.
- Faz chamadas COM indiretas nos slots `+0x54` e `+0x1C8`.
- Consulta lexicalmente `ID_Programacao`, `Cd_Rodada` e `Dt` (linhas 16984–17034).
- Manipula `lblRodada.VtFont`, `Caption`, `AutoSize` e propriedades tardias.
- Os nomes dos campos são evidência lexical; não estabelecem schema físico, tipo, origem ou chave.

### 2. Caminho de falha de inicialização

- Um ramo alcança `loc_004BA9EB` e depois executa beep e prepara a mensagem `"Falha na inicialização da rodada."` com título `"Sorteio Randômico"` (linhas 17165–17176).
- O fluxo desvia para `loc_004BC561`, caminho comum de saída/erro.
- A mensagem não prova qual condição de negócio falhou nem qual operação anterior originou a falha.

### 3. Leitura de metadados e atualização da interface

O bloco entre as linhas 17185 e 17306 referencia, nesta ordem, os identificadores:
- `ID_Rodada`
- `Dt_IniRodada`
- `Cd_Rodada`
- `TipoRodada`
- `Vl_Linha`
- `Vl_Bingo`

Há operações `SaveProp`, acessos a `Forms`, `Caption`, conversões `CLng`/`CInt` e slots COM. Não é seguro converter isso em propriedades VB6 ou atribuições de DTO: a listagem não identifica com precisão o objeto, a direção de cada transferência ou o contrato de cada chamada.

### 4. Preparação da rodada e próxima programação

- O bloco prepara o texto `"Rodada Nº"` e chama `Proc_004872C0` (linhas 17330–17344).
- Usa slots `+0x50`, `+0x7C` e `+0x8C` em ramos condicionais (linhas 17351–17390).
- Chama `Proc_004AAF50` condicionalmente (linha 17395).
- Chama `Proc_15_46_4D6DA0` (linha 17397), analisado em AUD-647, associado à apresentação de próxima programação.
- Prepara `"Próx"`, `"dd/mm"` e `"hh:mm:ss"`; chama `Proc_15_20_4BC830` (linha 17433).
- Chama `Proc_004A3230` e `Proc_15_23_4BF5E0` (linhas 17453–17460).
- Prepara o texto `"Rodada" & ... & "- Aguardando p/início do sorteio"` (linha 17465).
- Habilita explicitamente `tmrIniSorteio.Enabled = True` (linha 17475).

### 5. Dependências ainda não resolvidas

`Proc_15_19_4BA3C0` chama ou referencia:
- `Proc_15_21_4BCDF0`
- `Proc_15_44_4D5EC0`
- `Proc_004A11E0`
- `Proc_004AC310`
- `Proc_15_46_4D6DA0`
- `Proc_15_20_4BC830`
- `Proc_004A3230`
- `Proc_15_23_4BF5E0`
- `Proc_004872C0`
- `Proc_004AAF50`
- `Proc_004ADD10`

Os contratos e efeitos dessas dependências ainda exigem análise separada. Nenhum nome de procedure SQL aparece explicitamente no trecho examinado. Isso não exclui persistência encapsulada por helper/COM.

## Conclusões

- **Alta:** o procedimento representa um fluxo de inicialização/preparação de rodada, com ramo explícito de falha e mensagem de estado aguardando início.
- **Alta:** o fluxo referencia metadados de rodada/programação e valores identificados como `Vl_Linha` e `Vl_Bingo`.
- **Alta:** o procedimento habilita `tmrIniSorteio` em um ramo de sucesso aparente.
- **Média:** a chamada a `Proc_15_46_4D6DA0` integra a preparação da interface de próxima programação.
- **Não demonstrado:** transação de banco, persistência, regra de validação, semântica dos campos, associação de cada campo a um controle ou significado dos slots COM.

## Consequências para os projetos

Nenhuma alteração de código VB6/C#/Python é segura com base somente neste bloco. Não adicionar propriedades ao DTO, SQL, procedures, mapeamentos de colunas, eventos ou inicialização automática de timers. O shell VB6 permanece neutro; os adapters C#/Python existentes continuam limitados aos contratos documentados nas auditorias anteriores.

## Segurança

Nenhum executável/DLL/OCX/ActiveX/typelib carregado; nenhum Registry alterado; nenhum banco consultado; nenhum SQL/procedure executado; nenhum build VB6 alegado.


### Slot +0x7C0 and sp_NovaRodada refinement (AUD-913)

AUD-913 resolves the dependency formerly treated as an unknown contract: `frmSorteioRandomico` slot `+0x7C0` targets `Proc_15_44_4D5EC0` (MethodLinks alias candidate `ProxSorteio`). It refreshes `cboProgramacao` from the future-program query, sets `DataSourceList`, `Bookmark` and `Value`, then returns a Boolean derived from `Trim(Me+0x44) == "Empty"`. When `arg_C==0` and this result is nonzero, `IniciaRodada` calls `qryBINGO.Proc_11_1_4A11E0`, which builds and executes ADO stored procedure `sp_NovaRodada` with input parameters `Cd_Rodada` (adInteger / VT_I2 from `Me+0x64`) and `Dt_IniSorteio` (adDBTimeStamp / VT_DATE from `Me+0x44`). See AUD-913 for VAs, stack order and limits.
