# Recovery R44 — expressão temporal fechada e persistência ADO identificada

## Escopo e fontes

Continuação de R43 usando três artefatos versionados:

- `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`: pseudodisassembly com símbolos de runtime e nomes de temporários.
- `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_2.txt`: bytes, VAs e fluxo de controle.
- `decompiler/sorteio_original/MSVBVM60.DLL`: exportações reais do runtime VB6 usado pelo projeto.

A IAT do PE original já havia resolvido os endereços de chamada; nesta etapa foram lidas as implementações exportadas da DLL e correlacionados os argumentos com os temporários locais.

## 1. ABI dos operadores Variant

A DLL `MSVBVM60.DLL` confirma que os operadores abaixo recebem três argumentos (destino Variant, operando esquerdo, operando direito) e limpam 12 bytes da pilha:

- `__vbaVarCmpGt` — export ordinal 455; retorno `ret 0x0C`.
- `__vbaVarCmpGe` — export ordinal 454; retorno `ret 0x0C`.
- `__vbaVarAnd` — export ordinal 451; retorno `ret 0x0C`.
- `__vbaVarOr` — export ordinal 480; retorno `ret 0x0C`.
- `__vbaBoolVarNull` — export ordinal 176; recebe um ponteiro Variant e retorna o booleano em AX.

A sequência de pushes em `Proc_8_0` deixa o resultado Variant anterior na pilha enquanto o operador seguinte consome os três argumentos superiores. Isso explica os pushes que, isoladamente, pareciam indicar quatro argumentos em R42: não são quatro argumentos de `__vbaVarCmpGe`; um ponteiro de resultado anterior fica reservado para o `__vbaVarAnd` subsequente.

## 2. Identificação dos seis Variants de data

Em `0048C28C–0048C371`:

| Temporário | Conteúdo | Origem |
|---|---|---|
| `var_6C` | mês atual | `Month(arg_10)` |
| `var_7C` | mês armazenado | `Month(var_2C)` |
| `var_9C` | ano atual | `Year(arg_10)` |
| `var_AC` | ano armazenado | `Year(var_2C)` |
| `var_DC` | cópia do ano atual | segunda extração de `Year(arg_10)` |
| `var_EC` | cópia do ano armazenado | segunda extração de `Year(var_2C)` |

`arg_10` é a DATE do `SELECT getDate() AS Dt_Atual` no SQL Server. `var_2C` é a DATE montada com mês/ano recuperados de `ULTIMO`.

## 3. Expressão temporal exata

A ordem dos pushes, os destinos e os operadores são:

1. `0048C386`: `var_8C = (var_7C > var_6C)` → mês armazenado maior que mês atual.
2. `0048C3A2`: `var_BC = (var_AC >= var_9C)` → ano armazenado maior ou igual ao ano atual.
3. `0048C3B0`: `var_CC = var_BC AND var_8C`.
4. `0048C3CC`: `var_FC = (var_EC > var_DC)` → ano armazenado maior que ano atual.
5. `0048C3DA`: `var_10C = var_FC OR var_CC`.
6. `0048C3E1`: `__vbaBoolVarNull(var_10C)` produz o booleano testado em `0048C424–0048C426`.

Portanto, a condição é:

```text
(ano_ULTIMO > ano_atual)
OR
(ano_ULTIMO = ano_atual AND mes_ULTIMO > mes_atual)
```

Isto é, a parte temporal testa se o par (ano, mês) codificado em `ULTIMO` está **à frente** do par (ano, mês) da data atual do SQL Server. O dia não participa dessa condição.

O fluxo confirma a polaridade:

- Condição verdadeira/não zero: `0048C426` não toma o salto e chama `Proc_8_2` em `0048C437`.
- Condição falsa/zero: salta para `0048CEBA`, executando o caminho de saída/limpeza.

Essa conclusão descreve literalmente o predicado do binário; não atribui uma intenção comercial ou de segurança que o código não declara.

## 4. Chamadas ADO: identificação dos slots e do receptor

O objeto `var_19C` é o Recordset criado em `Proc_8_0` e configurado com os membros já identificados no mapa: `put_ActiveConnection` (`0x2C`), `put_CursorType` (`0x4C`), `put_LockType` (`0x5C`), `Open` (`0xA0`), `get_Fields` (`0x54)), entre outros. O receptor das chamadas finais é esse mesmo `var_19C`.

O mapeamento de `ADODB.Recordset15` é:

- `0x100` = `put_Collect(Index, Value)`.
- `0xAC` = `Update(Fields, Values)`; o binário passa dois Variants `VT_ERROR` (`0x80020004`, `DISP_E_PARAMNOTFOUND`), isto é, omite os dois argumentos opcionais.

O padrão dos blocos confirma a ordem dos parâmetros: são preparados dois Variants de 16 bytes (índice e valor), depois o ponteiro `this` do Recordset é empilhado e a chamada é feita em `[vtable+0x100]`. Os índices literais visíveis incluem `"Chave"` e `"ULTIMO"`. No caminho de inicialização, o par é `Index="Chave"`, `Value="Cd_Meta"`; nos caminhos de manutenção, o índice é `"ULTIMO"` e o valor é a cadeia calculada/criptografada pelo fluxo. Em seguida, `[vtable+0xAC]` chama `Update()` para gravar as alterações da linha atual.

Chamadas mapeadas no procedimento:

- `put_Collect` (`0x100`): 13 call sites, de `0048A1BB` até `0048CD3D`.
- `Update` (`0xAC`): `0048B406`, `0048C233` e `0048CE64`.

O mapeamento local `COM_VTABLE_SLOT_MAP.csv` foi atualizado com as duas entradas e os call sites observados. O contrato da interface `Recordset15` confirma IID `0000050E-0000-0010-8000-00AA006D2EA4`; contando os métodos herdados de `IUnknown`/`IDispatch` e os membros de `Recordset15`, os offsets são `Update=0xAC` e `put_Collect=0x100`.

## 5. Resultado funcional desta etapa

O caminho de persistência não usa um setter de `Field.Value` nesses pontos finais. Ele usa o membro padrão `Collect` do Recordset para atribuir o valor pelo nome da coluna e depois chama `Update`. Isso fecha a lacuna que havia entre a leitura de `ULTIMO`, a preparação da cadeia e a gravação no registro.

## 6. O que continua pendente

- Determinar o valor efetivo final de cada Variant de `ULTIMO` em uma execução concreta, incluindo a data de SQL Server daquela execução.
- Terminar a reprodução exata de `GeraSenhaMetaNEW`, inclusive coerções VB6 e operações matriciais.
- A senha digitável resultante ainda não foi calculada. Não há resultado de brute force validado.

## Referências externas de semântica ADO

A documentação ADO confirma que `Recordset.Update` grava as alterações da linha atual e que o Recordset expõe os campos por sua coleção padrão. A interface Recordset15 também declara `get_Collect`/`put_Collect`.

- Microsoft Learn — Recordset object (ADO): https://learn.microsoft.com/en-us/office/client-developer/access/desktop-database-reference/recordset-object-ado
- MinGW ADO compatibility header — Recordset15 vtable, `get_Collect`/`put_Collect`: https://third-party-mirror.googlesource.com/mingw-w64/%2B/1f56b42e08fb513ad1bb3b0fbb12c64700966de3/mingw-w64-headers/include/adoint_backcompat.h


## Correção ABI do método Update

A assinatura da interface `Recordset15` é `Update(VARIANT Fields, VARIANT Values)`, não um método sem parâmetros na ABI COM. Antes das chamadas em `0048B406`, `0048C233` e `0048CE64`, o código prepara dois Variants `VT_ERROR` com valor `0x80020004` (`DISP_E_PARAMNOTFOUND`) e então invoca o slot `0xAC`. Portanto, os dois argumentos opcionais são explicitamente omitidos pelo padrão Automation, e a atualização aplica as alterações já pendentes na linha atual. A interface e a ordem dos membros podem ser conferidas no cabeçalho ADO compatível, linhas 2085–2145: https://third-party-mirror.googlesource.com/mingw-w64/%2B/1f56b42e08fb513ad1bb3b0fbb12c64700966de3/mingw-w64-headers/include/adoint_backcompat.h.
