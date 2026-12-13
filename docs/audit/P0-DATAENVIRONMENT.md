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

**Não comprovado:** semântica de cada argumento, parâmetros de saída, método COM chamado em cada `Unknown_VTable_Call`, existência de chamada a `Command.Execute`, call site interno de `Proc_11_0` e corpo T-SQL de `sp_SORTEIO`.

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

`sp_BolaSorteada` é uma candidata de nome para a operação de bola, mas continua sem corpo, parâmetros e call site. O BAS analisado não contém referência literal a `sp_BolaSorteada` nem a `rsqryVerBolaSorteada`.

## 5. Relação com o estado e o gerador

`Proc_15_48_4D7D70` (linhas 23.855–24.172) mapeia:

- `matBolasSorteadas`: flag `0x6008`, compatível com `VT_ARRAY | VT_BYREF | VT_BSTR`.
- `QtBolaSorteada`: flag `0x4002`, compatível com `VT_BYREF | VT_I2`.
- `NBolaAtual`: flag `0x4008`, compatível com `VT_BYREF | VT_BSTR`.

`Proc_15_20_4BC830` (linhas 17.529–17.653; VA `0x004BC830`) foi desmontado estaticamente. O código inicializa uma matriz BSTR em `Me+0x90` com 1..90 e executa Fisher–Yates descendente, calculando `j=Fix(i*Rnd())+1` para `i=90..1`, seguido de troca BSTR entre as posições. A associação do campo `Me+0x90` à propriedade `matBolasSorteadas` é consistente com o VARTYPE `0x6008`, mas ainda requer confirmação de layout/typeinfo. As chamadas aleatórias resolvem para `rtcRandomize` e `rtcRandomNext` sem argumentos explícitos; a saída `Randomize(10)`/`Rnd(10)` do BAS é artefato do descompilador. O corpo não contém chamada ADO nem write SQL.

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
- Correspondência entre o endereço indexado escrito em `Proc_15_20` e o SAFEARRAY `matBolasSorteadas`.
- Ordem de consumo da permutação, quantidade efetivamente utilizada por tipo de rodada e filtros externos.
- Estado interno/qualidade estatística do PRNG e associação formal do campo Me+0x90 à propriedade matBolasSorteadas.

Detalhamento da reconstrução: [P0-SHUFFLE-RECONSTRUCTION.md](P0-SHUFFLE-RECONSTRUCTION.md).

## 7. Próximos passos P0

1. Recuperar o projeto/designer original do DataEnvironment (`.vbp`, `.dsr`, `.frm`, `.frx`) se existir em backup; a árvore atual não contém esses artefatos.
2. Resolver estaticamente a assinatura e os argumentos de `Proc_15_20` e o layout do array em x86.
3. Resolver os alvos de vtable do binder `qryBINGO` sem presumir `Execute`.
4. Localizar os metadados de `sp_BolaSorteada` e `rsqryVerBolaSorteada` no executável/DataEnvironment.
5. Obter o corpo T-SQL de `sp_BolaSorteada` de uma fonte de banco/backup correspondente.
6. Demonstrar o writer, transação, ordem, cancelamento e recuperação em `BolasRodada` antes de qualquer teste de equivalência.

Todos os próximos passos permanecem READ-ONLY. Nenhum arquivo histórico foi alterado.
