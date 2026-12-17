# REV32-T — accessors do formulário, global 0040E038 e continuidade de inicialização

**Branch:** `decompiler`  
**Base:** `ef09782e1a90c199e4ef59a16a397f747c67f257` (REV32-S)  
**Fontes:** `frmConfigura.frm` blob `e65476180c7f320999b7c5a81c7363555dad4e5c`; `VB6_METADATA.json` blob `f71b45955b68c32209b996fd480a0b328f66fdd7`; `MARCO05_REV8_VTABLES.json` blob `120746ef4ca366516a8710ae873927d043bffc7c`; PE `AlteraConfig.exe` blob já inventariado em REV32-L.  
**Preservação:** nenhum artefato-fonte original, executável ou `modPersistencia.bas` foi alterado.

## 1. Controles declarados no formulário

A leitura integral de `frmConfigura.frm` confirma a ordem serializada abaixo. Os offsets à direita são offsets do recurso/form stream no arquivo .frm, não offsets de vtable.

| Ordem | Classe | Controle | Offset no .frm |
|---:|---|---|---:|
| 1 | OptionButton | `optLotoMania` | `0x1E78` |
| 2 | OptionButton | `optLoto` | `0x1EC6` |
| 3 | Frame | `Frame3` | `0x1F0C` |
| 4 | TextBox | `txtHTM` | `0x1F3E` |
| 5 | TextBox | `txt` | `0x1F5B` |
| 6 | Label | `Label8` | `0x1F75` |
| 7 | Label | `Label7` | `0x1F9B` |
| 8 | Frame | `Frame2` | `0x1FC2` |
| 9 | TextBox | `txtEMailFromAddress` | `0x1FED` |
| 10 | TextBox | `txtEMailFromName` | `0x2017` |
| 11 | TextBox | `txtEMailRemoteHost` | `0x203E` |
| 12 | Label | `Label6` | `0x2067` |
| 13 | Label | `Label5` | `0x209B` |
| 14 | Label | `Label4` | `0x20CB` |
| 15 | CommandButton | `cmdOk` | `0x20FF` |
| 16 | Frame | `Frame1` | `0x2124` |
| 17 | TextBox | `txtSenha` | `0x2151` |
| 18 | TextBox | `txtUsuario` | `0x2177` |
| 19 | TextBox | `txtNm_Server` | `0x219F` |
| 20 | TextBox | `txtNm_Database` | `0x21C2` |
| 21 | Label | `Label9` | `0x21E7` |
| 22 | Label | `Label3` | `0x220F` |
| 23 | Label | `Label2` | `0x2239` |
| 24 | Label | `Label1` | `0x226C` |

Os offsets de recurso não podem ser convertidos diretamente em slots de accessor sem decodificar o registro de controles e sua tabela de membros. O inventário nominal de `VB6_METADATA.json` descreve métodos declarados de classe (como CRIPTO), não a tabela completa de propriedades de controles.

## 2. Matriz dos accessors de controle já correlacionados

| Slot no objeto | VA de chamada(s) | Controle correlacionado | Evidência |
|---:|---:|---|---|
| `+0x300` | `0040726B`, `00408C04` | `optLotoMania` (inferência alta) | É o primeiro OptionButton serializado; o retorno é objeto e `+0xE0` lê sua propriedade Value |
| `+0x304` | sem call-site localizado | provavelmente `optLoto` (inferência) | Segundo OptionButton serializado; sem uso direto localizado |
| `+0x308` | `00407FAE`, `0040A0C5` | `txtHTM` | Getter seguido da propriedade Text em `+0xA0`; mapeamento REV32-Q |
| `+0x30C` | `00408059`, `0040A1B7` | `txt` | Getter seguido da propriedade Text; mapeamento REV32-Q |
| `+0x31C` | `00407E58`, `00409EE1` | `txtEMailFromAddress` | Mapeamento REV32-Q |
| `+0x320` | `00407DAD`, `00409DEF` | `txtEMailFromName` | Mapeamento REV32-Q |
| `+0x324` | `00407F03`, `00409FD3` | `txtEMailRemoteHost` | Mapeamento REV32-Q |
| `+0x33C` | `004075A6`, `00409CEB` | `txtSenha` | Mapeamento REV32-Q |
| `+0x340` | `0040746D`, `00409BE7` | `txtUsuario` | Mapeamento REV32-Q |
| `+0x344` | `004076D1`, `004079AD`, `00407B69`, `00409ACD` | `txtNm_Server` | Mapeamento REV32-Q; o uso em `00407B69` é a origem da condição META |
| `+0x348` | `004077A3`, `00407A58`, `00409B5A` | `txtNm_Database` | Mapeamento REV32-Q |

### Conclusão sobre +0x300/+0x304

A cadeia funcional está comprovada: `+0x300` retorna o objeto cujo `Value` decide entre `LOTOMANIA` e `LOTO`. A atribuição nominal a `optLotoMania` é coerente com o primeiro OptionButton declarado e com o estado inicial de `optLoto` como True. Entretanto, ainda não há uma tabela de metadados completa e independente que nomeie o getter. Portanto, manter:
- `+0x300 → optLotoMania`: inferido com alta confiança, não prova independente final;
- `+0x304 → optLoto`: inferência pela posição sequencial, sem call-site;
- `+0xE0`: getter da propriedade lida como Value, demonstrado pelo uso e fluxo de erro.

A regra funcional permanece: o valor True observado no slot +0x300 seleciona `LOTOMANIA`; False seleciona `LOTO`. O .frm marca `optLoto.Value = 255` (True) inicialmente, compatível com perfil LOTO se o mapeamento de +0x300 for o controle Mania.

## 3. Global 0040E038 — nova verificação de referências no PE

O PE foi novamente lido como bytes brutos e os operandos absolutos de 32 bits foram pesquisados.

| Endereço procurado | Referências encontradas (offset no arquivo) | Interpretação |
|---|---|---|
| `0040E038` | `0xB58A` | Única referência absoluta; operando da instrução `mov ecx, 0040E038h` no produtor |
| `0040E008` | `0x24BC`, `0x2D9C` | Referências em dados/estruturas; não são leitores de código identificados |
| `004024BC` | nenhuma referência absoluta a esse VA | Campo de metadados/estrutura, não xref de consumidor |
| `0040E3CC` | várias referências de código | Global de outro objeto, usado em inicialização/rotina de log; não confundir com array `0040E038` |

A seção `.data` inicia em RVA `0xE000`; o global array em RVA `0xE038` está 0x38 bytes após o início da seção. O metadata JSON registra o global em RVA 57400, produtor RVA 45360, atribuição RVA 46478, uma posição de operando absoluto e zero consumidores confirmados.

**Resultado:** nenhuma nova leitura absoluta de `0040E038` foi localizada. As referências a `0040E008` são referências de dados/estrutura e não provam consumo do Variant em +0x30. Consumidor via ponteiro calculado, código fora do PE ou consumidor externo permanece hipótese. Não atribuir finalidade ao array sem encontrar a leitura.

## 4. Continuidade de Form_Load — cadeia de inicialização observável

O corpo de `Form_Load` (`00408430`) mostra, antes da recuperação dos dados:

1. Verifica o global de objeto `0040E3CC`; se nulo, cria-o por `__vbaNew2` usando o descriptor em `00404534`.
2. Obtém um objeto auxiliar por método COM no slot `+0x14`.
3. Consulta três propriedades/métodos nos slots `+0xB8`, `+0xC0` e `+0xC8`, armazenando resultados de 16 bits em variáveis locais.
4. Concatena esses valores em uma Caption no formato `Altera Configurações (...)`.
5. Atualiza a Caption do formulário pelo slot `+0x54`.
6. Chama `[edx+0x704]` em `004088F2`, já resolvido como `RecuperaRegistro` para `frmConfigura`.

A identidade semântica do objeto `0040E3CC` e dos slots `+0xB8/+0xC0/+0xC8` ainda não foi estabelecida por typelib ou nomes de propriedade. A descrição correta neste momento é “objeto auxiliar de versão/identificação, provável”, não nome de classe confirmado.

## 5. Atualização do quadro de evidências

| Item | Estado |
|---|---|
| Ordem serializada dos controles | Confirmada pelo .frm |
| +0x300 → optLotoMania | Inferência de alta confiança; falta tabela independente nominal |
| +0x304 → optLoto | Inferência; sem call-site |
| +0x308 a +0x348 (controles usados) | Correlações já sustentadas pelos call-sites e operações de propriedade |
| Global `0040E038` | Produtor e formato confirmados; sem leitor absoluto adicional |
| Consumidor indireto de `0040E038` | Pendente |
| Objeto `0040E3CC` | Criação e cadeia de chamadas confirmadas; classe/semântica pendentes |
| `00401B40` | Resolvido como thunk `MSVBVM60.DLL!DllFunctionCall` em REV32-S |
| `modPersistencia.bas` | Preservado; equivalência não demonstrada |

## 6. Próxima etapa — REV32-U

1. Decodificar a estrutura de formulário/controles no PE, correlacionando os registros binários de `optLotoMania` e `optLoto` com os accessors +0x300/+0x304; não inferir somente pela ordem do .frm.
2. Analisar o bloco global de projeto em `0040E008`, incluindo o ponteiro de ProjectInfo e o campo relativo +0x30, para avaliar se existe mecanismo de consumo por ponteiro calculado.
3. Identificar a coclasse e o contrato dos slots `+0x14/+0xB8/+0xC0/+0xC8` do objeto `0040E3CC`, com base nos descriptors/typelibs e nas referências PE.
4. Prosseguir na reconstrução dos demais procedimentos e do ciclo de vida, sem alterar `modPersistencia.bas`.
