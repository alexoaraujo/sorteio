# P0 — DataEnvironment, ADO e fronteira de persistência

## Escopo e método

Esta evidência aprofunda a ligação entre `Sorteio.exe`, o código descompilado, o DataEnvironment VB6, o objeto `qryBINGO` e a tabela `BolasRodada`.

- Repositório de origem: `alexoaraujo/sorteio`.
- Branch de auditoria: `audit/sorteio-readonly-20261212`.
- Baseline original: `main@6d71e2628338a35b9429853f365157162c76d6c9`.
- Executável: `Sorteio/Sorteio.exe`, 909.312 bytes, Git blob SHA-1 `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- Descompilado: `Sorteio/decompile/Sorteio.bas`, Git blob SHA-1 `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- Inventário de procedimentos: `Sorteio/decompile/Sorteio.txt`, Git blob SHA-1 `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`.

A análise foi estática. Nenhum executável foi iniciado, nenhum componente COM foi registrado/instanciado, nenhuma conexão foi aberta e nenhum banco foi alterado.

## 1. Cabeçalho PE e imports do executável

| Campo | Valor |
|---|---|
| Formato | PE32 |
| Machine | `0x014c` (x86) |
| ImageBase | `0x00400000` |
| AddressOfEntryPoint | RVA `0x0000CC20`; VA `0x0040CC20` |
| Seções | `.text`, `.data`, `.rsrc` |
| Import directory | RVA `0x000DABD4`, tamanho 40 bytes |
| Descritores de import | 1 |
| DLL importada estaticamente | `MSVBVM60.DLL` |
| Entradas no descritor | 237 |

Detalhes das seções:

| Seção | RVA | Virtual size | Raw size | Raw pointer |
|---|---:|---:|---:|---:|
| `.text` | `0x001000` | 895.816 | 897.024 | 4.096 |
| `.data` | `0x0DC000` | 19.812 | 4.096 | 901.120 |
| `.rsrc` | `0x0E1000` | 2.244 | 4.096 | 905.216 |

A única DLL observada na import table estática é o runtime VB6. Isso não significa que o executável não use ADO/OLE DB/COM: componentes COM podem ser instanciados dinamicamente por IDispatch/ProgID ou carregados pelo runtime, sem aparecer como import estático direto. O inventário de instalação contém MSDERUN.DLL, OLEAUT32.DLL, OLEPRO32.DLL e MDAC_TYP.EXE, mas a presença no pacote não prova a instanciação de cada componente em execução.

## 2. Objeto DataEnvironment `envJogoBingo`

O inventário `Sorteio.txt` lista `Object: envJogoBingo`, com `Proc_1_0_47ACD0` e `Proc_1_1_47B890`.

Em `Sorteio.bas`, `Proc_1_0_47ACD0` ocupa as linhas 227–428 e manipula propriedades do property bag:

| Propriedade | Linha aproximada | Observação |
|---|---:|---|
| `Data Source` | 248 | Nome da propriedade recuperado |
| `Initial Catalog` | 279 | Nome da propriedade recuperado |
| `User ID` | 310 | Nome da propriedade recuperado |
| `Password` | 341 | Nome da propriedade recuperado |

O contexto de erro da rotina identifica `DataEnvironment_Initialize` e `envJogoBingo` nas linhas 382–384.

**Limite:** os nomes das propriedades são observados; seus valores efetivos não foram recuperados. Não há evidência suficiente para afirmar host, banco, usuário, senha, autenticação ou provider. Nenhum valor de credencial foi inferido ou reproduzido.

## 3. Objeto de comando `qryBINGO` e binder `sp_SORTEIO`

O inventário `Sorteio.txt` lista `Object: qryBINGO` com `Proc_11_0_49EF10`.

O procedimento descompilado ocupa as linhas 9.078–9.602 de `Sorteio.bas`. Ele cria um objeto COM, executa uma sequência de chamadas de vtable e monta parâmetros. No tratamento de erro, as linhas 9.560–9.564 registram os textos `sp_SORTEIO` e `qryBINGO`.

### Parâmetros únicos recuperados

| Ordem observada | Nome | Código | Tipo ADO compatível |
|---:|---|---:|---|
| 1 | `ID_Rodada` | 3 | `adInteger` |
| 2 | `BolaSorteada` | 17 | `adUnsignedTinyInt` |
| 3 | `Fl_Cancelar` | 11 | `adBoolean` |
| 4 | `Cd_Jogada` | 2 | `adSmallInt` |
| 5 | `Qt_JogadoresParaBater` | 2 | `adSmallInt` |
| 6 | `Cartela` | 8 | `adBSTR` |
| 7 | `FimRodada` | 11 | `adBoolean` |

Um segundo bloco repete `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela` e `FimRodada` sem códigos de tipo recuperáveis. Portanto, há sete nomes únicos e onze ocorrências de binding nos dois blocos. A finalidade do segundo bloco não foi determinada.

Os códigos são compatíveis com `DataTypeEnum` do ADO. A compatibilidade de `ID_Rodada/adInteger` com `ID_Rodada int` e de `BolaSorteada/adUnsignedTinyInt` com `BolaSorteada tinyint` em `dbBingo.sql` é uma correspondência estrutural, não uma prova de persistência.

### Call site localizado em SortearBola

`Proc_15_38_4D0750` (contexto `SortearBola`) chama diretamente `Proc_0049EF10`, alvo VA `0x0049EF10`, em `Sorteio.bas` linha 22.384 / VA do chamador `0x004D13CF` (offset de arquivo `0x000D13CF`). O alvo corresponde a `Proc_11_0_49EF10` do objeto `qryBINGO`.

O chamador passa sete referências:
- `ID_Rodada`: endereço de `Me+0x70`; o binder dereferencia o primeiro argumento e o associa ao parâmetro inteiro.
- `BolaSorteada`: `var_EC`, obtido de `NBolaAtual` BSTR e convertido para `UI1`.
- `Fl_Cancelar`: `var_F0`, inicializado em zero no fluxo normal observado.
- `Cd_Jogada`: `var_30`.
- `Qt_JogadoresParaBater`: `var_28`.
- `Cartela`: `var_24`.
- `FimRodada`: `var_2C`, verificado depois da chamada para decidir a finalização.

Os seis argumentos explícitos são passados por referência. A direção ADO de cada parâmetro (Input/Output/InputOutput) e os valores efetivamente alterados pelo binder ainda não foram resolvidos.

**Ainda não comprovado:** corpo T-SQL de sp_SORTEIO, DML em BolasRodada, geração de Chave, derivação de BolaNum, transação e valores/direções de saída dos parâmetros.


## 4. Referências binárias relevantes para a bola sorteada

| Offset | Codificação | Texto |
|---:|---|---|
| 101.328 | ASCII | `rsqryVerBolaSorteada` |
| 120.988 | UTF-16LE | `sp_SORTEIO` |
| 121.188 | UTF-16LE | `sp_BolaSorteada` |
| 121.624 | UTF-16LE | `rsAcompanhaRodada` |
| 121.664 | UTF-16LE | início do SQL de acompanhamento |

Os nomes identificam referências incorporadas no executável. Não fornecem, isoladamente, assinatura, parâmetros, corpo SQL ou prova de chamada.

### Consulta de leitura recuperada

```sql
SELECT TOP 1 *
FROM BolasRodada
WHERE ID_Rodada = ?
  AND Fl_Cancelada = 0
  AND BolaNum > ?
ORDER BY BolaNum DESC;
```

Esta consulta é leitura. Filtra por rodada, exclui registros cancelados e busca o maior `BolaNum` acima do cursor posicional informado. Não prova INSERT/UPDATE nem identifica o mecanismo de gravação.

`sp_SORTEIO` é o comando com call site confirmado no fluxo `SortearBola`; o corpo e o DML continuam ausentes. `sp_BolaSorteada` e `rsqryVerBolaSorteada` permanecem referências binárias sem call site identificado. Não os declarar writers.

## 5. Relação com o estado e o gerador

`Proc_15_48_4D7D70` (linhas 23.855–24.172) mapeia:

- `matBolasSorteadas`: flag `0x6008`, compatível com `VT_ARRAY | VT_BYREF | VT_BSTR`.
- `QtBolaSorteada`: flag `0x4002`, compatível com `VT_BYREF | VT_I2`.
- `NBolaAtual`: flag `0x4008`, compatível com `VT_BYREF | VT_BSTR`.

`Proc_15_20_4BC830` (linhas 17.529–17.653; VA `0x004BC830`) foi desmontado estaticamente. O código inicializa uma matriz BSTR em `Me+0x90` com 1..90 e executa Fisher–Yates descendente, calculando `j=Fix(i*Rnd())+1` para `i=90..1`, seguido de troca BSTR entre as posições. A associação do campo `Me+0x90` à propriedade `matBolasSorteadas` é consistente com o VARTYPE `0x6008`, mas ainda requer confirmação de layout/typeinfo. As chamadas aleatórias resolvem para `rtcRandomize` e `rtcRandomNext` sem argumentos explícitos; a saída `Randomize(10)`/`Rnd(10)` do BAS é artefato do descompilador. O corpo não contém chamada ADO nem write SQL.



### Execução ADO confirmada

O binder cria e configura um objeto ADO Command:
- vtable +0x28: put_ActiveConnection;
- vtable +0x50: put_CommandType recebe 4 (adCmdStoredProc);
- vtable +0x30: put_CommandText recebe sp_SORTEIO, string em VA 0x0041D89C;
- vtable +0x4C: obtém Parameters;
- vtable +0x44: Command.Execute em VA 0x004A08EB (raw offset 0x000A08EB).

A ordem da interface foi confrontada com https://fossies.org/linux/wine/dlls/msado15/command.c; o valor adCmdStoredProc=4 é documentado em https://learn.microsoft.com/en-us/office/client-developer/access/desktop-database-reference/commandtypeenum.

### Correlação com o DDL de BolasRodada

dbBingo.sql, linhas 2412–2418, define:
- Chave int NOT NULL;
- ID_Rodada int NOT NULL;
- BolaNum tinyint NOT NULL;
- BolaSorteada tinyint NOT NULL;
- Fl_Cancelada int NOT NULL.

O export não declara IDENTITY, DEFAULT, PK, FK ou índice para a tabela. ID_Rodada/adInteger e BolaSorteada/adUnsignedTinyInt têm correspondência direta de tipo. Fl_Cancelar/adBoolean precisa ser reconciliado com Fl_Cancelada/int. Chave e BolaNum não aparecem entre os sete parâmetros do binder; geração e derivação precisam ser demonstradas no corpo SQL ou em mecanismo externo.

### Consumidor da matriz

`Proc_15_38_4D0750` incrementa `QtBolaSorteada` em `Me+0x9C`, lê a posição correspondente do array em `Me+0x90` e copia o BSTR para `NBolaAtual` em `Me+0xA0`. A matriz é consumida em ordem crescente A[1], A[2], ... . O valor BSTR de `NBolaAtual` é convertido para `UI1` e enviado como `BolaSorteada` ao binder `qryBINGO/sp_SORTEIO`.

Quando `FimRodada` está ativo, o fluxo chama `Proc_15_40_4D1D50`, que consulta `GanhadoresRodada` com junções a `Jogador` e `CadFranquia`, e constrói atualização de `Jogador.Premios`. Esse efeito de finalização é distinto da persistência da bola em `BolasRodada`.

Detalhamento: [P0-BALL-CONSUMER-AND-SP-SORTEIO.md](P0-BALL-CONSUMER-AND-SP-SORTEIO.md).

O call site em `Proc_15_19` (linha 17.433) é impresso como:

```vb
frmSorteioRandomico.Proc_15_20_4BC830(Me, var_C8, var_54, Format(8, 9))
```

O contexto anterior mostra `var_C8` construído a partir de valores de formatação de data/hora e `var_54` definido como objeto de controle, seguido de `.AutoSize`. Esses nomes/valores são artefatos do descompilador e não permitem atribuir com segurança a assinatura real. Não inferir limites, quantidade de bolas ou semente a partir desses argumentos.

## 6. Conclusões classificadas

### Observado
- PE32 x86, ImageBase, entry point, três seções e import estático para MSVBVM60.DLL.
- Objeto `envJogoBingo` e nomes de propriedades de conexão.
- Objeto `qryBINGO`, binder parcial e sete nomes únicos de parâmetros.
- Referências binárias `sp_BolaSorteada` e `rsqryVerBolaSorteada`.
- Consulta de leitura `rsAcompanhaRodada` em `BolasRodada`.
- Estado de formulário com array BSTR, contador I2 e bola atual BSTR.

### Não comprovado
- Valores de conexão e provider.
- Identidade exata das interfaces COM/ADO chamadas.
- Execução do comando `sp_SORTEIO`.
- Corpo/assinatura/call site de `sp_BolaSorteada`.
- Qual rotina efetivamente grava em `BolasRodada`.
- Corpo T-SQL e DML de `sp_SORTEIO`; a execução ADO já está confirmada.
- DML, transação e derivação de `BolaNum` em `BolasRodada`.
- Direção e valores de saída dos parâmetros por referência.
- Ordem de consumo da permutação, quantidade efetivamente utilizada por tipo de rodada e filtros externos.
- Estado interno/qualidade estatística do PRNG e associação formal do campo Me+0x90 à propriedade matBolasSorteadas.

Detalhamento da reconstrução: [P0-SHUFFLE-RECONSTRUCTION.md](P0-SHUFFLE-RECONSTRUCTION.md).

## 7. Próximos passos P0

1. Recuperar o projeto/designer original do DataEnvironment (`.vbp`, `.dsr`, `.frm`, `.frx`) se existir em backup; a árvore atual não contém esses artefatos.
2. Resolver estaticamente a assinatura e os argumentos de `Proc_15_20` e o layout do array em x86.
3. Determinar direção e valores de saída dos sete parâmetros; Command.Execute já foi confirmado estaticamente.
4. Obter o corpo T-SQL de `sp_SORTEIO` e demonstrar se grava `BolasRodada`; manter `sp_BolaSorteada`/`rsqryVerBolaSorteada` como referências sem call site.
5. Demonstrar geração de `Chave`, derivação de `BolaNum`, conversão `Fl_Cancelar`/`Fl_Cancelada`, transação e recuperação a partir do corpo SQL.
6. Demonstrar o writer, transação, ordem, cancelamento e recuperação em `BolasRodada` antes de qualquer teste de equivalência.

Todos os próximos passos permanecem READ-ONLY. Nenhum arquivo histórico foi alterado.
