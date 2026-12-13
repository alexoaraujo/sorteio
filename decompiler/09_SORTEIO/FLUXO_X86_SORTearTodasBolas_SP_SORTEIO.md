# Fluxo x86 — geração da sequência até o comando ADO

## Proveniência e escopo

- Binário: `Sorteio/Sorteio.exe`.
- SHA-256: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- Formato: PE32 x86, VB6 nativo.
- Export de descompilação VB6 já existente: `Sorteio/decompile/Sorteio.bas`, `Sorteio.txt` e `Sorteio.vdd`.
- Desmontagem usada nesta análise: GNU `objdump -D -Mintel`; nenhum binário foi executado.

## Identidade das rotinas

| Rotina exportada | VA | Papel observado |
|---|---:|---|
| `Proc_15_20_4BC830` | `0x004BC830` | Preenche e embaralha a matriz de bolas |
| `Proc_15_38_4D0750` | `0x004D0750` | Consome a próxima posição da matriz e prepara a bola atual |
| `Proc_11_0_49EF10` | `0x0049EF10` | Configura/reutiliza `ADODB.Command` e executa `sp_SORTEIO` |
| `tmrSorteio_Timer` | `0x004B9E10` | Evento de timer listado no mapa de objetos |
| `Proc_15_40_4D1D50` | `0x004D1D50` | Rotina de finalização chamada quando `FimRodada` é verdadeiro |

A string `SortearTodasBolas` está preservada no VDD como contexto de erro em `0x00420FEC`. O mapa de objetos, porém, nomeia o corpo nativo como `Proc_15_20_4BC830`. Portanto, a associação entre esse corpo e `SortearTodasBolas` é forte, mas o nome original da procedure não foi restaurado como símbolo nativo.

## 1. Geração da matriz — `0x004BC830`

### Estado e registradores

- `[EBP+0x08]`: referência ao objeto `Me`.
- `Me+0x90`: campo que contém a matriz de BSTRs; mapeado como `matBolasSorteadas` no material de auditoria.
- `[EBP-0x2C]`: contador do loop; usado primeiro de 1 a 90 e depois de 90 a 1.
- `[EBP-0x24]`: índice aleatório `j`.
- `[EBP-0x28]`: valor temporário da troca.
- `[EBP-0xC0]`: valor aleatório em ponto flutuante.
- `[EBP-0x104]`: conversão de `i` para ponto flutuante.
- `EAX/ECX/EDX`: base da matriz, índice e ponteiro BSTR durante as leituras/escritas.
- `ST(0)`: resultado de `rtcRandomNext` e intermediários da multiplicação.

Os nomes `i`, `j`, `temp` e `random_value` usados na explicação são rótulos analíticos, não nomes locais recuperados.

### Inicialização

A desmontagem mostra:
1. Limite superior `0x5A` (90), limite inferior 1 e incremento 1.
2. Loop que converte cada inteiro de 1 a 90 em BSTR por `__vbaStrI2`.
3. Escrita do BSTR no vetor em `Me+0x90` por `__vbaStrCopy`.

Assim, a matriz é inicializada com os valores textuais `"1"` a `"90"`, indexados de 1 a 90.

### Semente e Fisher–Yates

O código chama `rtcRandomize` no IAT `0x004010E8` e `rtcRandomNext` no IAT `0x004010D8`. O argumento opcional é representado por `VT_ERROR / DISP_E_PARAMNOTFOUND`; o valor decimal 10 visto no pseudocódigo exportado é o VARTYPE `VT_ERROR`, não uma semente explícita 10.

No loop descendente:
- `i` começa em 90 e decrementa até 1.
- `rtcRandomNext` fornece um valor de ponto flutuante.
- O código multiplica `i` pelo aleatório, aplica `__vbaFPFix` (IAT `0x0040112C`), soma 1 e converte para inteiro de 16 bits por `__vbaFpI2` (IAT `0x0040131C`).
- O resultado é `j = Fix(i * Rnd()) + 1`.
- O código troca os BSTRs `A[i]` e `A[j]` usando `__vbaI2Str`, `__vbaStrCopy` e rotinas de movimentação/liberação de BSTR.

Pseudocódigo reconstruído:

```text
para i = 1 até 90:
    A[i] = CStr(i)

Randomize()   // sem argumento explícito

para i = 90 até 1 passo -1:
    j = Fix(i * Rnd()) + 1
    temp = A[i]
    A[i] = A[j]
    A[j] = temp
```

**Conclusão:** a lógica de geração da sequência está reconstruída com alta confiança como Fisher–Yates descendente sobre 1..90. O corpo original em VB6, com nomes e comentários do autor, não foi recuperado.

## 2. Consumo por posição — `0x004D0750`

O consumidor é uma procedure separada. Não existe chamada direta observada de `Proc_15_20` para `Proc_15_38`; a relação é por estado compartilhado e fluxo dirigido por eventos/timer.

A desmontagem de `Proc_15_38_4D0750` mostra:
1. Incremento de `Me+0x9C` em 1.
2. Uso do valor atualizado como índice na matriz em `Me+0x90`.
3. Cópia do BSTR encontrado para `Me+0xA0`, associado a `NBolaAtual`.
4. Conversão do valor atual para o byte usado no parâmetro `BolaSorteada`.
5. Preparação dos demais argumentos e chamada ao binder em `0x004D13CF`.

O mapeamento de `Me+0x9C` como contador de bolas e `Me+0xA0` como bola atual é sustentado pelos nomes/estado do export VB6 e pelos acessos x86; os offsets são evidência direta.

## 3. Chamada ao binder — `0x004D13CF`

O chamador prepara sete referências ByRef e executa `call 0x0049EF10`. A ordem lógica é:

1. `ID_Rodada` — `Me+0x70`
2. `BolaSorteada` — valor atual convertido para UI1
3. `Fl_Cancelar` — flag local inicializada em zero
4. `Cd_Jogada` — saída
5. `Qt_JogadoresParaBater` — saída
6. `Cartela` — saída BSTR
7. `FimRodada` — saída booleana

A pilha x86 recebe esses argumentos na ordem inversa, como esperado para a convenção de chamada observada. O endereço do call é `0x004D13CF`.

## 4. Configuração ADO e execução — `0x0049EF10`

O binder cria/reutiliza um `ADODB.Command`, configura conexão e parâmetros, e define:
- `CommandText = "sp_SORTEIO"`.
- `CommandType = 4`, isto é, `adCmdStoredProc`.
- `Prepared = True` no caminho de inicialização.
- Sete parâmetros por `Command.CreateParameter`, seguidos de `Parameters.Append`.
- `Command.Execute` nos endereços `0x0049FC95` (caminho de inicialização) e `0x004A08EB` (caminho de reutilização).

Os slots de vtable usados são compatíveis com a interface ADO `_Command`: `put_ActiveConnection` +0x28, `put_CommandText` +0x30, `get_Parameters` +0x4C, `CreateParameter` +0x48, `put_CommandType` +0x50 e `Execute` +0x44. A coleção `Parameters.Append` é chamada pelo slot +0x28 do objeto coleção.

A documentação Microsoft confirma a assinatura `CreateParameter(Name, Type, Direction, Size, Value)` e os valores das enumerações ADO. Ver `SP_SORTEIO_ADO_PARAMETERS.csv` e as referências no relatório final.

## 5. Copyback dos quatro parâmetros Output

A leitura de `Parameters.Item(...).Value` após `Execute` e a cópia de volta para os argumentos do chamador estão visíveis na desmontagem:

| Saída | Conversão e gravação x86 | Destino ByRef |
|---|---|---|
| `Cd_Jogada` | `__vbaI2Var` em `0x004A0AB4`; grava WORD em `0x004A0ABD` | `arg_14` / `[EBP+0x14]` |
| `Qt_JogadoresParaBater` | `__vbaI2Var` em `0x004A0C30`; grava WORD em `0x004A0C39` | `arg_18` / `[EBP+0x18]` |
| `Cartela` | `__vbaStrVarMove` em `0x004A0DAE`; `__vbaStrMove` grava BSTR em `0x004A0DB9` | `arg_1C` / `[EBP+0x1C]` |
| `FimRodada` | `__vbaBoolVar` em `0x004A0F31`; grava WORD em `0x004A0F3A` | `arg_20` / `[EBP+0x20]` |

Isso fecha o gate de marshalling/copyback que constava como pendente na auditoria. A conversão e escrita no chamador estão confirmadas; o significado de negócio dos valores retornados ainda depende do corpo T-SQL.

O chamador testa `FimRodada`: se diferente de zero, chama `Proc_15_40_4D1D50`; caso contrário, habilita novamente `tmrSorteio`.

## 6. `sp_BolaSorteada` versus `sp_SORTEIO`

**Correção importante do grafo de chamadas:** o caminho x86 efetivamente reconstruído chama `sp_SORTEIO`, não `sp_BolaSorteada`.

- `sp_SORTEIO`: CommandText e CommandType configurados em `Proc_11_0_49EF10`; Execute confirmado em dois endereços.
- `sp_BolaSorteada`: string UTF-16LE encontrada no binário (offset de arquivo `0x1D964)); a matriz SQL classifica-a como referência binária sem binder recuperado em `Sorteio.bas`.

Não há evidência suficiente para inserir `sp_BolaSorteada` entre `SortearTodasBolas` e `BolasRodada`. Referências homônimas em assemblies .NET de VideoBingo pertencem a outro modelo e não demonstram equivalência com o VB6.

## 7. O que está e não está provado

**Provado estaticamente:** inicialização 1..90, Fisher–Yates descendente, consumo sequencial da matriz, chamada ADO para `sp_SORTEIO`, sete parâmetros, três Input, quatro Output e copyback dos quatro Outputs.

**Ainda não provado:** corpo de `sp_SORTEIO`, DML em `BolasRodada`, geração de `Chave` e `BolaNum`, transação, cancelamento/rollback, idempotência e equivalência runtime.


## Referências ADO usadas para interpretar constantes

- [CreateParameter Method (ADO)](https://learn.microsoft.com/pt-br/office/client-developer/access/desktop-database-reference/createparameter-method-ado): ordem dos argumentos `Name, Type, Direction, Size, Value`.
- [DataTypeEnum](https://learn.microsoft.com/pt-br/office/client-developer/access/desktop-database-reference/datatypeenum): `3=adInteger`, `17=adUnsignedTinyInt`, `200=adVarChar`.
- [ParameterDirectionEnum](https://learn.microsoft.com/en-us/office/client-developer/access/desktop-database-reference/parameterdirectionenum): `1=adParamInput`, `2=adParamOutput`.
- [CommandTypeEnum](https://learn.microsoft.com/pt-br/office/client-developer/access/desktop-database-reference/commandtypeenum): `4=adCmdStoredProc`.



## Finalização da rodada — revisão 2026-12-13

O fluxo de finalização foi detalhado após reexaminar o consumidor e o binder:

1. Em Proc_15_38_4D0750, o sétimo argumento ByRef enviado em 0x004D13CF é var_2C, correspondente a FimRodada.
2. O consumidor testa var_2C em 0x004D1745–0x004D1749; a instrução JNE em 0x004D174B leva ao ramo não zero e o dispatch indireto ocorre em 0x004D17E5 (slot vtable + 0x7B0). O thunk 0x00417CA5 salta para o handler Proc_15_40_4D1D50 em 0x004D1D50; não há near-call direto no consumidor.
3. Proc_15_40 chama 0x004A3EE0 em 0x004D1F3F, passando Me+0x70 (ID_Rodada).
4. A rotina em 0x004A3EE0 configura CommandText="sp_FinalizaRodada", CommandType=4 (adCmdStoredProc) e um parâmetro Input ID_Rodada (adInteger). Executa nos ramos 0x004A42EB e 0x004A4569.
5. Depois, o handler consulta GanhadoresRodada com LEFT JOIN em Jogador e CadFranquia, filtrando ID_Rodada. Para cada vencedor, formata Vl_Premio e concatena SQL dinâmico não parametrizado: UPDATE Jogador SET Premios = Premios + <Vl_Premio> WHERE Cd_Jogador = <Cd_Jogador>.

Limites: o corpo de sp_FinalizaRodada não está recuperado; a consulta de vencedores não contém filtro explícito Fl_Cancelada; o cliente atualiza Premios, não PremioLiquido, nesse bloco. Não há transação explícita identificada no cliente; a atomicidade da procedure permanece desconhecida.

O export qryBINGO.bas rotula o VA 0x004A3EE0 como Proc_11_5, enquanto a matriz/inventário da auditoria o chama Proc_14_2. Usar VA e comportamento como identidade; o prefixo de objeto do export é inconsistente.


### Trechos corroborados com GNU objdump

Executável analisado: Sorteio.exe, PE32 x86, SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.

```asm
004d1745  movsx eax, WORD PTR [ebp-0x2c]  ; FimRodada
004d1749  test  eax, eax
004d174b  jne   0x4d17d5                  ; FimRodada != 0
004d17e5  call  DWORD PTR [edx+0x7b0]     ; dispatch indireto do formulário
00417ca5  jmp   0x4d1d50                  ; thunk para Proc_15_40
004d1f3f  call  0x4a3ee0                  ; binder sp_FinalizaRodada
```

No binder em 0x004A3EE0, o comando usa CommandType=4 (adCmdStoredProc), CommandText aponta para sp_FinalizaRodada e o parâmetro ID_Rodada é adInteger/Input. Command.Execute ocorre em 0x004A42EB e 0x004A4569 nos ramos de criação/reutilização.


## Revisao do PE: procedures auxiliares e limite da recuperacao — 2026-12-13

A listagem `Sorteio/decompile/Sorteio.bas` contem os CommandText abaixo.
Os enderecos sao VAs dos binders; os call sites sao instrucoes do consumidor
ou de rotinas de estado do formulario.

| Procedure | Binder VA | Call site(s) recuperados | Parametros ADO observados |
|---|---:|---|---|
| `sp_SORTEIO` | `0x0049EF10` | `0x004D13CF` | 3 Input + 4 Output; ver CSV |
| `sp_FinalizaRodada` | `0x004A3EE0` | `0x004D1F3F` | `ID_Rodada` adInteger Input |
| `sp_NovaRodada` | `0x004A11E0` | `0x004BABF2` | `Cd_Rodada` adInteger; `Dt_IniSorteio` adDBTimeStamp |
| `UPDATE Rodadas` (contexto sp_AtuStatusRodada) | `0x004A9530` | `0x004CE92D` | `StatusRodada` adTinyInt; `Fl_Interrompida` e `ID_Rodada` adInteger; adCmdText |
| `sp_InterrompeRodada` | `0x004AA570` | `0x004B0D9A` | `ID_Rodada` adInteger |
| `sp_RestartaVendaRodada` | `0x004AAF50` | `0x004BBF3B` | `ID_Rodada` adInteger |
| `sp_AtuTempoRodada` | `0x004AB930` | `0x004B9AE4` | `ID_Rodada` adInteger |
| `sp_AtuInfoRodada_Config` | `0x004A4860` | `0x004D5F47`, `0x004D6E29` | `Data` adDate; `Id_Programacao` e `Cd_Rodada` adInteger; todos InputOutput |
| `UPDATE Programacao` (contexto sp_AtualizaSituacaoProgramacao) | `0x004A3230` | diversos; ver relatório | `Situacao` adTinyInt; `Data` adDate; adCmdText |
| `sp_EfetivaCompraCartelas` (contexto sp_CompraCartelas) | `0x004A5D70` | `0x004BE95A`, `0x004BF158` | quatro adInteger Input |
| `sp_Creditos` | `0x004D7D70` (mapa de propriedades, não binder comprovado) | nenhum caller recuperado | não consolidado |

A string `sp_BolaSorteada` aparece na tabela de strings do PE, mas não
há binder/call site correspondente na listagem VB6 examinada. Não tratá-la
como implementação alternativa de `sp_SORTEIO`.

### Ausência dos corpos T-SQL no executável

A busca na listagem VB6 de 24.574 linhas não encontrou
`CREATE PROCEDURE`, `ALTER PROCEDURE`, `BolasRodada`,
`BolaNum` ou `Fl_Cancelada`. O executável configura comandos ADO e
invoca nomes de procedures; os corpos server-side residem no SQL Server
ou em scripts de implantação/backup não presentes no PE.

A listagem também mostra SQL inline para `GanhadoresRodada` e
`UPDATE Jogador.Premios` na finalização. Isso é código cliente e não
revela o corpo de `sp_FinalizaRodada`.

O identificador `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` citado em
inventários Git é o blob SHA do Git, não hash criptográfico do PE.
O SHA-256 do executável registrado na auditoria é
`73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.


Revisão dos contratos auxiliares: [consolidação entre branches](../11_SQL/CONSOLIDACAO_BRANCHES_20261213.md). Os dois UPDATEs inline foram confirmados diretamente no PE. O texto das procedures server-side permanece ausente.
