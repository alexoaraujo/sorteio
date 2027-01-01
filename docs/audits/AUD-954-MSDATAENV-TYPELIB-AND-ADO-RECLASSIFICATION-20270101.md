# AUD-954 — TypeLib do Microsoft Data Environment e reclassificação dos callsites ADO

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230

## 1. Resultado executivo

As TypeLibs de MSDE.DLL (designer) e MSDERUN.DLL (runtime) foram extraídas e inventariadas. Isso identifica as interfaces reais do DataEnvironment e permite corrigir a atribuição feita em AUD-942/AUD-943/AUD-944.

**Correção:** os callsites de `sp_NovaRodada` e `sp_AtuInfoRodada_Config` em `qryBINGO.bas` não são lookups na coleção DataEnvironment.Commands nem chamadas ao interface `_DECommand`. São operações sobre objetos ADODB.Command criados pelo próprio código:

- `+0x30`: ADODB.Command.CommandText put.
- `+0x4C`: ADODB.Command.Parameters getter candidate.
- `+0x48`: ADODB.Command.CreateParameter candidate.
- `+0x28`: ADODB.Parameter setter (Value candidate), no objeto Parameter retornado.

A TypeLib autoritativa do DataEnvironment mostra membros diferentes nesses mesmos offsets. A atribuição anterior a um receiver DataEnvironment estava incorreta.

## 2. Binários e TypeLibs examinados

| Binário | Versão | Tamanho | SHA256 | TypeLib LIBID | Recurso TypeLib |
|---|---:|---:|---|---|---|
| MSDE.DLL | 6.00.3005 | 509440 | 2becfa27e398db7a31e7664909f830a387dd4851ed71661cc6973d43768e74cc | C0E45030-5775-11D0-B388-00A0C9055D8E | MSFT, offset 415216, size 15452 |
| MSDERUN.DLL | 6.00.8804 | 136192 | b49a5bdd1fd88de34d807d68a8e18068ef906844d925d3a486f5bea4a031ee84 | 3D5C6BF0-69A3-11D0-B393-00A0C9055D8E | MSFT, offset 99040, size 4792 |

A cópia `Sorteio/MSDERUN.DLL` tem o mesmo tamanho e SHA256 do runtime instalado. Nenhum dos DLLs foi alterado.

O parser `tools/vb6_typelib_inventory.py` concluiu a leitura dos dois recursos MSFT: 18 TypeInfos, 107 funções e zero variáveis. Os resultados integrais estão anexados em `AUD-954-MSDATAENV-TYPELIB-INVENTORY-20270101.json` e `AUD-954-MSDATAENV-TYPELIB-MEMBERS-20270101.csv`.

## 3. Identidade e interfaces DataEnvironment

O header de `envJogoBingo.dsr` declara a classe designer CLSID `C0E45035-5775-11D0-B388-00A0C9055D8E`. O VBP referencia o runtime DERuntime/MSDERUN.DLL.

| Interface | IID | VTable size | Papel |
|---|---|---:|---|
| `_HDataEnvironment` | C0E45033-5775-11D0-B388-00A0C9055D8E | 24 | interface helper do DataEnvironment |
| `_DECommand` | C0E45031-5775-11D0-B388-00A0C9055D8E | 204 | comando do designer |
| `_DEConnection` | C0E45036-5775-11D0-B388-00A0C9055D8E | 160 | conexão do designer |
| `Commands` | 3D5C6BF6-69A3-11D0-B393-00A0C9055D8E | 40 | coleção de comandos |
| `Connections` | 3D5C6BF4-69A3-11D0-B393-00A0C9055D8E | 40 | coleção de conexões |
| `Recordsets` | 3D5C6BF5-69A3-11D0-B393-00A0C9055D8E | 40 | coleção de recordsets |
| `_DataEnvironment` | C0E4503B-5775-11D0-B388-00A0C9055D8E | 24 | interface de dispatch do objeto gerado |

A TypeInfo `_DataEnvironment` tamb?m est? presente, mas o invent?rio n?o enumerou fun??es nela. As propriedades de dispatch geradas especificamente pelo projeto (incluindo o membro acessado com DISPID 1001 no DSR) n?o est?o descritas como membros dessa TypeLib gen?rica; o mapeamento desses DISPIDs de projeto continua aberto.

### 3.1 _HDataEnvironment

| Offset | Membro | DISPID |
|---:|---|---:|
| +0x00 | Recordsets | 0x0B |
| +0x04 | Connections | 0x0A |
| +0x08 | Commands | 0x14 |
| +0x0C | Load | 0x0C |
| +0x10 | Init | 0x0D |
| +0x14 | AboutBox | -552 |

As coleções `Commands`, `Connections` e `Recordsets` expõem `Count` em +0x1C, `Item` em +0x20 e `_NewEnum` em +0x24.

### 3.2 _DECommand — offsets relevantes

| Offset | Membro | InvKind | Assinatura relevante |
|---:|---|---|---|
| +0x1C | Name | GET | BSTR |
| +0x20 | Name | PUT | BSTR |
| +0x24 | CommandType | GET | enum |
| +0x28 | CommandType | PUT | enum |
| +0x2C | CacheSize | GET | I4 |
| +0x30 | CacheSize | PUT | I4 |
| +0x34 | MaxRecords | GET | I4 |
| +0x38 | MaxRecords | PUT | I4 |
| +0x3C | LockType | GET | enum |
| +0x40 | LockType | PUT | enum |
| +0x44 | ConnectionName | GET | BSTR |
| +0x48 | ConnectionName | PUT | BSTR |
| +0x4C | CommandText | GET | BSTR |
| +0x50 | CommandText | PUT | BSTR |
| +0x54 | CursorType | GET | enum |
| +0x58 | CursorType | PUT | enum |
| +0x5C | Prepared | GET | BOOL |
| +0x60 | Prepared | PUT | BOOL |
| +0x64 | CallSyntax | GET | enum |
| +0x68 | CallSyntax | PUT | enum |
| +0x6C | DEParameters | GET | interface |
| +0x70 | DEFields | GET | interface |
| +0x74 | CommandTimeout | GET | I4 |
| +0x78 | CommandTimeout | PUT | I4 |

### 3.3 _DEConnection — offsets relevantes

| Offset | Membro | InvKind | Assinatura relevante |
|---:|---|---|---|
| +0x1C | Name | GET | BSTR |
| +0x20 | Name | PUT | BSTR |
| +0x24 | CommandTimeout | GET | I4 |
| +0x28 | CommandTimeout | PUT | I4 |
| +0x2C | ConnectionTimeout | GET | I4 |
| +0x30 | ConnectionTimeout | PUT | I4 |
| +0x34 | CursorLocation | GET | enum |
| +0x38 | CursorLocation | PUT | enum |
| +0x44 | ConnectionSource | GET | BSTR |
| +0x48 | ConnectionSource | PUT | BSTR |
| +0x74 | ConnectionString | GET | BSTR |

## 4. Positive control: DSR realmente usa _DEConnection

Em `envJogoBingo.dsr`, `Proc_1_0_47ACD0` usa DISPID `0x3E9` (1001) em uma chamada late-bound sobre o objeto DataEnvironment para obter a conexão gerada. O objeto é convertido para `_DEConnection`; em `0047AD8A`, o código chama vtable +0x1C. A TypeLib identifica +0x1C como `_DEConnection.Name` getter.

Esse match entre o callsite DSR e a TypeLib valida a identificação de `_DEConnection` e separa o caminho real do DataEnvironment dos objetos ADO criados manualmente em `qryBINGO.bas`.

## 5. Reclassificação dos callsites AUD-942/AUD-943

### 5.1 sp_NovaRodada — Proc_11_1_4A11E0

- `004A13CD` empilha a string `sp_NovaRodada`; `004A13E1` chama +0x30 no objeto ADODB.Command criado em `004A1263` e armazenado no slot global `004DC140` (+0x08). É CommandText put, não Commands.Item.
- `004A143C`, slot +0x4C, obtem a colecao Parameters (getter candidate) do mesmo Command.
- `004A14DB`, slot +0x48, chama CreateParameter (candidate).
- `004A154D`, slot +0x28 no objeto Parameter retornado, executa um setter de propriedade; Value e candidato, nao nome confirmado nesta auditoria.
- O procedimento repete a preparação para `Dt_IniSorteio`; o segundo setter de Value está em `004A165D`.

### 5.2 sp_AtuInfoRodada_Config — Proc_11_6_4A4860

- `004A4A59` empilha `sp_AtuInfoRodada_Config`; `004A4A6D` chama +0x30 no objeto ADODB.Command criado em `004A48E3` e armazenado no slot global `004DC174` (+0x3C). É CommandText put.
- `004A4AC8`, slot +0x4C, obtem Parameters (getter candidate).
- `004A4B7D`, slot +0x48, chama CreateParameter (candidate).
- `004A4BEF`, slot +0x28 no Parameter retornado, executa um setter de propriedade; Value e candidato, nao nome confirmado nesta auditoria.
- O segundo valor nomeado `Id_Programacao` e atribuido em `004A4D09` pelo setter no objeto Parameter (Value candidate).

### 5.3 Por que não é _DECommand

A mesma sequência de offsets não pode ser atribuída a `_DECommand`:

- +0x30 em `_DECommand` é CacheSize put (I4), mas o callsite observado passa BSTR `sp_NovaRodada`.
- +0x4C em `_DECommand` é CommandText get (BSTR), mas o callsite observado retorna uma coleção/objeto Parameters.
- +0x48 em `_DECommand` é ConnectionName put (um BSTR), mas o callsite observado é CreateParameter com múltiplos argumentos e retorno de objeto.
- +0x28 em `_DECommand` e CommandType put; o callsite observado ocorre em um objeto Parameter retornado e executa um setter de propriedade. Value e candidato, nao confirmado.

Os tipos de receiver, argumentos, retornos e sequência de chamadas são compatíveis com ADODB.Command/ADODB.Parameter, conforme o crosswalk já documentado em AUD-949/AUD-951/AUD-952, e incompatíveis com a TypeLib do DataEnvironment.

## 6. Correções aos audits anteriores

- **AUD-942:** as strings `sp_NovaRodada` e `sp_AtuInfoRodada_Config` são valores de CommandText; não são lookups na coleção DataEnvironment.Commands. A busca literal negativa dos outros 32 nomes continua válida apenas como busca textual. O crosswalk por CommDispId numérico continua pendente.
- **AUD-943:** as chamadas +0x30/+0x4C/+0x48 são operações ADODB.Command; +0x28 é ADODB.Parameter property setter (Value candidate). A descrição anterior como receiver DataEnvironment está supersedida.
- **AUD-944:** as contagens por endereço e procedimento permanecem válidas como census estrutural do listing. A atribuição agregada dos quatro offsets à vtable DataEnvironment não está demonstrada e está supersedida. Não classificar todas as 198 ocorrências como um único interface sem rastrear cada receiver.

## 7. Próximas etapas

1. Extrair os `CommDispId` e `RsDispId` dos 34 comandos DSX e procurar os DISPIDs numéricos nos callsites late-bound, em vez de depender apenas de strings literais.
2. Identificar os membros específicos da interface gerada `_DataEnvironment` do projeto, que não aparecem como funções enumeradas na TypeLib genérica.
3. Reconciliar as chamadas reais a `_DECommand` com os 34 comandos DSX; não confundir esse caminho com os 15 ADODB.Command dinâmicos de AUD-949/AUD-952.

Nenhum banco foi conectado ou modificado. Nenhum DLL original foi alterado ou registrado. Somente os resultados textuais/estruturados da TypeLib foram adicionados à documentação.
