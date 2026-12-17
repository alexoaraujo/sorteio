# REV32-V — tabela binária de controles e limites da associação aos accessors

**Branch:** `decompiler`  
**Base:** `8e146fe300a98f4ad5f078de45819f55ad6279c6` (REV32-U)  
**Binário:** `AlteraConfig.exe`, PE32 x86, 65.536 bytes, ImageBase `0x00400000`.  
**Preservação:** nenhum artefato original ou `modPersistencia.bas` foi alterado.

## 1. Recursos PE

A árvore de recursos PE foi percorrida a partir do Data Directory de recursos (RVA `0x10000`). Foram encontrados:
- tipo 3 (RT_ICON), IDs 30001, 30002 e 30003;
- tipo 14 (RT_GROUP_ICON), ID 1;
- tipo 16 (RT_VERSION), ID 1, idioma 1033.

Não apareceu um recurso de formulário VB6 identificado nessa árvore. Isso não significa ausência de metadados de controles: a tabela abaixo está em estruturas da imagem PE fora da árvore .rsrc.

## 2. Tabela de controles associada a frmConfigura

O ObjectInfo de `frmConfigura` está em VA `00402D80`. Seus campos incluem:
- `+0x18 = 00403CE8`, descriptor do objeto;
- `+0x1C = 0040E008`, base de dados já analisada em REV32-U;
- `+0x34 = 00402DF8`;
- `+0x58 = 0x19`.

O endereço `00402DF8` inicia uma região com registros que contêm ponteiros para descritores de tipo e nomes de controles. O valor `0x19` é compatível com 25 registros/entradas nessa estrutura, mas a semântica exata do campo ainda deve ser confirmada pelo formato integral.

### 2.1 Registros dos OptionButtons

A leitura dos ponteiros e das strings ANSI no PE confirmou:
| Controle | Célula que aponta para o nome | Endereço da string | Descritor de tipo próximo |
|---|---:|---:|---:|
| `optLoto` | `00402FB0` | `00403F98` | `00403F88` |
| `optLotoMania` | `00403050` | `00403FD0` | `00403F88` |

Os dois registros apontam para o mesmo bloco de descritor de tipo em `00403F88`, cujo GUID binário é `{33AD4F02-6699-11CF-B70C-00AA0060D393}`. O achado demonstra que os nomes dos dois OptionButtons estão integrados à tabela de controles e que ambos compartilham o mesmo descritor de tipo.

A tabela também contém nomes de outros controles já identificados no .frm, incluindo `txtUsuario`, `txtSenha`, `txtNm_Server`, `txtNm_Database`, `txtEMailFromName`, `txtEMailRemoteHost` e `txtEMailFromAddress`.

## 3. O que a tabela ainda não resolve

A existência de registros nominais para os dois OptionButtons não basta para mapear os accessors:
- `+0x300` continua associado funcionalmente ao objeto cujo `Value` decide entre os perfis;
- `+0x300 → optLotoMania` permanece inferência de alta confiança, não prova nominal;
- `+0x304 → optLoto` permanece inferência;
- os registros em `00402FB0` e `00403050` ainda não foram ligados, por regra de índice demonstrada, aos slots `+0x300` e `+0x304`.

A ordem observada na tabela não deve ser confundida com a ordem de serialização do .frm nem com a ordem de slots da interface. É necessário recuperar o tamanho e o layout integral de cada registro e o mecanismo que transforma a tabela de controles em accessors do objeto.

## 4. Matriz atualizada

| Achado | Estado | Evidência |
|---|---|---|
| Árvore .rsrc: ícones e versão | Confirmado | PE resource directory |
| Recurso de formulário VB6 na árvore .rsrc | Não localizado | Árvore completa examinada |
| Tabela de controles referenciada por ObjectInfo | Confirmado | `ObjectInfo +0x34 = 00402DF8` |
| Nomes `optLoto` e `optLotoMania` presentes na tabela | Confirmado | Ponteiros `00402FB0` e `00403050` |
| Ambos usam o mesmo descritor de tipo | Confirmado | Ponteiros para `00403F88` |
| Campo `ObjectInfo +0x58 = 0x19` representa contagem de entradas | Inferência | Compatível com quantidade de entradas observadas |
| `+0x300 → optLotoMania` | Inferência alta | Fluxo funcional + controles identificados; associação de índice pendente |
| `+0x304 → optLoto` | Inferência | Associação de índice pendente |

## 5. Continuidade de Form_Load e objeto 0040E3CC

A leitura do corpo de `Form_Load` confirma a sequência:
1. verifica `0040E3CC`;
2. se nulo, chama `__vbaNew2` com o descriptor `00404534`;
3. usa o objeto retornado e invoca o slot `+0x14`, recebendo um objeto auxiliar;
4. invoca no objeto auxiliar o slot `+0xB8`;
5. repete a aquisição do objeto auxiliar e consulta outros slots, documentados em REV32-T/U.

A chamada `+0x14` usa um parâmetro de saída para receber objeto. O tratamento posterior é compatível com uma chamada COM que retorna HRESULT e objeto por referência. Isso é uma descrição ABI, não o nome semântico do método.

O GUID/string adjacente ao descriptor `00404534` não basta para resolver a coclasse. A identidade nominal do objeto `0040E3CC` e os contratos de `+0xB8/+0xC0/+0xC8` permanecem pendentes.

## 6. Próximo marco — REV32-W

1. Decodificar o layout completo dos registros a partir de `00402DF8`, incluindo stride, campos de tipo, índice/ordinal, nome e ponteiros auxiliares.
2. Comparar os registros dos controles com as chamadas de accessor em `cmdOk_Click`, `RecuperaRegistro`, `optLoto_Click` e `optLotoMania_Click`; só mapear +300/+304 quando houver uma regra estrutural reproduzível.
3. Reexaminar a sequência COM de `Form_Load`, preservando HRESULT, parâmetros de saída e offsets dos slots, e tentar resolver o descriptor `00404534` sem inferir nome de coclasse a partir de strings vizinhas.
4. Continuar a reconstrução dos demais procedimentos sem modificar `modPersistencia.bas`.
