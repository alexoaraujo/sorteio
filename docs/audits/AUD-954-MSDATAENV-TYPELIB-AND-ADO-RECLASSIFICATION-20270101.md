# AUD-954 — TypeLib registrada do DataEnvironment e reclassificação dos callsites ADO

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230

> **Correção de proveniência:** a primeira versão deste audit usou uma cópia não registrada de MSDE.DLL (6.00.3005). A consulta somente leitura ao Registro identificou o MSDE.DLL efetivamente registrado (6.01.9782). O TypeLib dessa versão foi extraído e analisado após uma correção no parser. Os arquivos antigos foram renomeados com o prefixo `LEGACY`; a evidência ativa está nos arquivos `REGISTERED`.

## 1. Resultado executivo

O DataEnvironment deste ambiente tem dois componentes distintos:

- Designer DSR: CLSID `C0E45035-5775-11D0-B388-00A0C9055D8E`, registrado em MSDE.DLL.
- Runtime: CLSID `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E`, registrado em MSDERUN.DLL.

Os TypeLibs dos binários efetivamente registrados foram extraídos. O inventário combinado contém 18 TypeInfos e 107 funções analisadas. A TypeLib registrada do designer inclui uma entrada TypeInfo anônima, sem nome/IID e com ponteiro de bloco de membros nulo, que declara 1 função e 40 variáveis; esses membros permanecem explicitamente não decodificados. As interfaces nomeadas relevantes foram analisadas.

A comparação entre o MSDE.DLL registrado (6.01.9782) e a cópia antiga não registrada (6.00.3005) mostra mapas de membros idênticos para `_DECommand`, `_DEConnection`, `_HDataEnvironment`, `Commands`, `Connections`, `Recordsets` e demais TypeInfos nomeadas. Portanto, os offsets de `_DECommand` usados na reclassificação abaixo estão confirmados também na TypeLib ativa.

**Correção de atribuição:** os callsites de `sp_NovaRodada` e `sp_AtuInfoRodada_Config` em `qryBINGO.bas` são operações sobre objetos ADODB.Command/Parameter criados dinamicamente, não lookups na coleção DataEnvironment.Commands nem chamadas ao interface `_DECommand`.

## 2. Binários efetivamente registrados

| Papel | Caminho registrado | Versão | Tamanho | SHA256 | TypeLib |
|---|---|---:|---:|---|---|
| Designer MSDE | `C:\Program Files (x86)\Common Files\DESIGNER\MSDE.DLL` | 6.01.9782 | 747520 | `358046a498ea0a93df695558df97400eeb4303ba26707d21a4c42824b5a819c2` | MSFT, offset 633084, size 15460, LIBID C0E45030 |
| Runtime MSDERUN | `D:\Aplicativos\Sorteio_Runtime_20261229\MSDERUN.DLL` | 6.00.8804 | 136192 | `b49a5bdd1fd88de34d807d68a8e18068ef906844d925d3a486f5bea4a031ee84` | MSFT, offset 99040, size 4792, LIBID 3D5C6BF0 |

A cópia `Sorteio\MSDERUN.DLL` tem o mesmo tamanho e SHA256 do runtime registrado.

### 2.1 Cópia legacy, não registrada

`C:\Program Files\Common Files\Designer\MSDE.DLL` é uma cópia diferente: versão 6.00.3005, 509440 bytes, SHA256 `2becfa27e398db7a31e7664909f830a387dd4851ed71661cc6973d43768e74cc`, recurso TypeLib MSFT no offset 415216, tamanho 15452. Ela não é o caminho registrado para o CLSID do designer. Seu inventário foi preservado apenas como comparação em:

- `AUD-954-MSDATAENV-LEGACY-TYPELIB-INVENTORY-20270101.json`
- `AUD-954-MSDATAENV-LEGACY-TYPELIB-MEMBERS-20270101.csv`

### 2.2 Identidade confirmada no Registro

Consultas somente leitura às chaves CLSID e TypeLib confirmaram:

- `C0E45035-5775-11D0-B388-00A0C9055D8E` → Data Environment designer → MSDE.DLL registrado.
- `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` → DERuntime Object → MSDERUN.DLL registrado.
- LIBID `C0E45030-5775-11D0-B388-00A0C9055D8E` → TypeLib de MSDE.DLL.
- LIBID `3D5C6BF0-69A3-11D0-B393-00A0C9055D8E` → TypeLib de MSDERUN.DLL.

## 3. Inventário TypeLib registrado

O parser `tools/vb6_typelib_inventory.py` foi corrigido para preservar uma entrada TypeInfo anônima com `mem=0`, sem nome/IID e com contagens declaradas não nulas, sem interpretar o cabeçalho MSFT como bloco FUNCDESC/VARDESC. A entrada é registrada como `anonymous_typeinfo_null_member_block`; seus membros permanecem não decodificados.

| Binário | TypeInfos | Funções analisadas | Observação |
|---|---:|---:|---|
| MSDE_REGISTERED | 11 | 92 | 10 TypeInfos nomeadas analisadas; 1 entrada anônima declara 1 função/40 variáveis não decodificadas |
| MSDERUN_REGISTERED | 7 | 15 | TypeInfos runtime analisadas |
| Total | 18 | 107 | 0 variáveis decodificadas; 40 variáveis declaradas na entrada anônima continuam pendentes |

Inventário ativo:

- `AUD-954-MSDATAENV-REGISTERED-TYPELIB-INVENTORY-20270101.json`
- `AUD-954-MSDATAENV-REGISTERED-TYPELIB-MEMBERS-20270101.csv`
- `AUD-954-MSDATAENV-REGISTERED-VS-LEGACY-MEMBER-COMPARISON-20270101.csv` (16 TypeInfos nomeadas; 107 membros; todos os mapas id?nticos).

A suíte do parser passou com 180 testes, incluindo o novo teste para a entrada TypeInfo anônima.

### 3.1 Interfaces e coleções

| Interface | IID | VTable size | Papel |
|---|---|---:|---|
| `_HDataEnvironment` | C0E45033-5775-11D0-B388-00A0C9055D8E | 24 | interface helper do DataEnvironment |
| `_DECommand` | C0E45031-5775-11D0-B388-00A0C9055D8E | 204 | comando do designer |
| `_DEConnection` | C0E45036-5775-11D0-B388-00A0C9055D8E | 160 | conexão do designer |
| `Commands` | 3D5C6BF6-69A3-11D0-B393-00A0C9055D8E | 40 | coleção de comandos |
| `Connections` | 3D5C6BF4-69A3-11D0-B393-00A0C9055D8E | 40 | coleção de conexões |
| `Recordsets` | 3D5C6BF5-69A3-11D0-B393-00A0C9055D8E | 40 | coleção de recordsets |
| `_DataEnvironment` | C0E4503B-5775-11D0-B388-00A0C9055D8E | 24 | interface de dispatch do objeto gerado |

### 3.2 _HDataEnvironment

| Offset | Membro | DISPID |
|---:|---|---:|
| +0x00 | Recordsets | 0x0B |
| +0x04 | Connections | 0x0A |
| +0x08 | Commands | 0x14 |
| +0x0C | Load | 0x0C |
| +0x10 | Init | 0x0D |
| +0x14 | AboutBox | -552 |

As coleções `Commands`, `Connections` e `Recordsets` expõem `Count` em +0x1C, `Item` em +0x20 e `_NewEnum` em +0x24.

### 3.3 _DECommand — offsets confirmados na TypeLib registrada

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

### 3.4 _DEConnection — offsets confirmados na TypeLib registrada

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

## 4. Positive control: DSR usa _DEConnection

Em `envJogoBingo.dsr`, `Proc_1_0_47ACD0` usa DISPID `0x3E9` (1001) em uma chamada late-bound sobre o objeto DataEnvironment para obter uma conexão gerada. O objeto é convertido para `_DEConnection`; em `0047AD8A`, o código chama vtable +0x1C. A TypeLib registrada identifica +0x1C como `_DEConnection.Name` getter.

Esse match entre o callsite DSR e a TypeLib ativa valida a identificação de `_DEConnection` e separa o caminho real do DataEnvironment dos objetos ADO criados manualmente em `qryBINGO.bas`.

## 5. Reclassificação dos callsites AUD-942/AUD-943

### 5.1 sp_NovaRodada — Proc_11_1_4A11E0

- O ADO Command é criado em `004A1263` e armazenado no slot global `004DC140` (+0x08), conforme AUD-952.
- `004A13CD` empilha `sp_NovaRodada`; `004A13E1` chama +0x30 no objeto Command. O slot ADO é compatível com CommandText put.
- `004A143C`, slot +0x4C, obtém um objeto/coleção Parameters (getter candidate).
- `004A14DB`, slot +0x48, corresponde a CreateParameter (candidate).
- `004A154D` chama +0x28 no objeto Parameter retornado e executa um setter de propriedade; Value é candidato, não confirmado pela TypeLib ADO.
- O segundo setter de Parameter, associado a `Dt_IniSorteio`, está em `004A165D`.

### 5.2 sp_AtuInfoRodada_Config — Proc_11_6_4A4860

- O ADO Command é criado em `004A48E3` e armazenado no slot global `004DC174` (+0x3C), conforme AUD-952.
- `004A4A59` empilha `sp_AtuInfoRodada_Config`; `004A4A6D` chama +0x30 no objeto Command (CommandText put).
- `004A4AC8`, slot +0x4C, obtém Parameters (getter candidate).
- `004A4B7D`, slot +0x48, corresponde a CreateParameter (candidate).
- `004A4BEF` chama +0x28 no Parameter retornado e executa um setter de propriedade; Value é candidato, não confirmado pela TypeLib ADO.
- O segundo setter de Parameter, associado a `Id_Programacao`, está em `004A4D09`.

### 5.3 Por que esses receivers não são _DECommand

A TypeLib do MSDE.DLL efetivamente registrado confirma:

- +0x30 em `_DECommand` é CacheSize put (I4), não o setter BSTR de CommandText observado.
- +0x4C em `_DECommand` é CommandText get (BSTR), não o getter de coleção/objeto observado.
- +0x48 em `_DECommand` é ConnectionName put (BSTR), não uma chamada multiargumento que retorna um objeto Parameter.
- +0x28 em `_DECommand` é CommandType put (enum); o callsite observado ocorre em um objeto Parameter separado e executa um setter de propriedade.

Os tipos de receiver, argumentos, retornos e sequência de chamadas são compatíveis com objetos ADODB.Command/Parameter e incompatíveis com a interface `_DECommand` ativa.

A TypeLib ADO não foi encontrada nos diretórios pesquisados. Portanto, os nomes `Parameters`, `CreateParameter` e especialmente `Parameter.Value` permanecem candidatos de interface/assinatura, não nomes confirmados por extração direta da TypeLib ADO.

O crosswalk corrigido dos dez callsites e a comparação de assinaturas está em `AUD-954-COM-RECLASSIFICATION-CROSSWALK-20270101.csv`.

## 6. Correções aos audits anteriores

- **AUD-942:** `sp_NovaRodada` e `sp_AtuInfoRodada_Config` são valores CommandText em objetos ADO dinâmicos, não lookups DataEnvironment.Commands. AUD-955 extraiu 34 pares numéricos e mapeou 11 CommDispIds; 23 permanecem sem callsite.
- **AUD-943:** +0x30/+0x4C/+0x48 são operações ADODB.Command; +0x28 é um setter no objeto Parameter retornado. O nome Value permanece candidato.
- **AUD-944:** as contagens de callsites permanecem válidas como census estrutural; a atribuição agregada a uma única vtable DataEnvironment está supersedida.

## 7. Próximas etapas

1. AUD-955 extraiu 34/34 pares CommDispId/RsDispId; 11 CommDispIds e 8 RsDispIds positivos têm callsites nativos. Os outros 23 comandos permanecem sem CommDispId callsite no corpus.
2. Investigar os 23 IDs pendentes através de listagens adicionais, P-code e referências de objetos.
3. Obter a TypeLib ADO para confirmar os nomes de membro restantes, especialmente o setter do objeto Parameter.
4. Reconciliar os 34 comandos DSX com os binders ADO dinâmicos, sem assumir que comandos de mesmo nome sejam o mesmo objeto/caminho.

Nenhum banco foi conectado ou modificado. Nenhuma classe COM foi ativada, registrada ou executada. As consultas ao Registro foram somente leitura; o parser opera sobre bytes e não carrega módulos.

## 8. Supersession by AUD-958 - ADO TypeLib found and receiver semantics corrected

A afirmacao acima de que a TypeLib ADO nao foi encontrada e supersedida. A TypeLib ADO 6.1 foi localizada no registro (`HKCR\TypeLib\{B691E011-1797-432E-907A-4D8C69339129}\6.1`) e extraida do recurso MSFT de `msado15.dll`. Ela contem as interfaces ADO legadas referenciadas pelo executavel. O arquivo `msado25.tlb` legado esta registrado sob LIBID `{00000205-0000-0010-8000-00AA006D2EA4}` versao 2.5, mas o formato bruto nao foi decodificado pelo parser atual; nao e a fonte da tabela de slots em AUD-958.

A classificacao anterior de `+0x28` como setter de `Parameter.Value` estava errada. O slot e receiver-dependent: `Command15_Deprecated.ActiveConnection PUT`, `_DynaCollection.Append` ou `_Parameter_Deprecated.Value GET`. O setter de `Parameter.Value` e `+0x2C`. `Command15_Deprecated.Execute` e `+0x44`; dois outros `+0x44` callsites nos procedimentos auditados usam `_ErrObject`, nao ADO.

A TypeLib 6.1 preserva os IIDs legados (`00000508`, `00000513`, `0000050D`, `0000050C`) e confirma os nomes/assinaturas dos membros usados. Isso nao prova que a instalacao original de 2004 utilizava ADO 6.1. Ver `AUD-958-ADODB-61-TYPELIB-AND-NATIVE-SLOT-RECONCILIATION-20270101.md` e os quatro artefatos CSV/JSON associados.

### Crosswalk original de dez callsites e extensao receiver-aware

O CSV AUD-954 mantem os dez callsites do recorte original, agora com os quatro registros de `Append`/`CreateParameter` corrigidos por IID e slot. A reconciliacao ampliada e corrigida por IID/receptor esta em `AUD-958-NATIVE-ADO-CALLSITE-RECONCILIATION-20270101.csv`, com 50 callsites dos fluxos `sp_NovaRodada` e `sp_AtuInfoRodada_Config`. Nao atribuir semantica global a um slot sem identificar o IID do objeto receptor.
