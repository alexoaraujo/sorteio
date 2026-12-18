# AlteraConfig.exe — REA/Ghidra readback e reconstrução estática

Data: 2026-12-18  
Branch: `decompiler`  
Alvo: `decompiler/utilitários/AlteraConfig.exe`

## 1. Identidade e cadeia de custódia

| Campo | Resultado |
|---|---|
| Tamanho | 65.536 bytes |
| SHA-256 | `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1` |
| Blob Git | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` (idêntico no commit da análise e no HEAD atual) |
| Formato | PE32 / Intel i386 / GUI |
| ImageBase | `0x00400000` |
| Entry point RVA | `0x00001D68` |
| Timestamp PE | 2004-06-02 18:32:49 UTC |
| Seções | `.text`, `.data`, `.rsrc` |

O alvo foi copiado para o diretório temporário do runner. O binário original não foi executado nem modificado. O SHA-256 foi conferido no artefato REA e também por leitura independente com GNU objdump.

## 2. REA/Ghidra e integridade do artefato

| Campo | Resultado |
|---|---|
| REA | 7.1.0 |
| Ghidra | 12.2 |
| JDK | 25 |
| Execução | [GitHub Actions #50217701090](https://github.com/alexoaraujo/sorteio/actions/runs/50217701090) |
| Conclusão do job | success |
| Artefato | `rea-alteraconfig-ghidra-50217701090-1`, ID `17191414752` |
| SHA-256 do ZIP | `33b4dd1fff3d2b63521013e2424d15f8445f91bde221201f53cacfc97b46a062` |

O ZIP foi baixado e seu SHA-256 recalculado; o valor coincide com o digest publicado pelo GitHub Actions. O artefato contém a cópia original, metadados PE, inventário Ghidra, pseudocódigos e nove dossiers focados.

## 3. Cobertura de descompilação

| Métrica | Resultado |
|---|---:|
| Funções inventariadas pelo Ghidra | 113 |
| Pseudocódigos escritos | 24 |
| Externas/thunks | 89 |
| Falhas | 0 |
| Pendentes no lote | 0 |
| Dossiers focados | 9 |
| Dossiers com value-flow truncado | 0 |
| Chamadas não resolvidas nos dossiers | 73 |

Cobertura bruta do pseudocódigo: **24/113 = 21,24%** do inventário. Excluindo as 89 entradas classificadas como externas, foram exportados pseudocódigos para **24/24 = 100%** das entradas não externas reconhecidas. Esse conjunto de 24 inclui o entrypoint e três stubs/thunks associados ao runtime VB6; portanto, há 20 corpos de aplicação/handlers além desses quatro. Isso não significa 100% de recuperação do fonte VB6: o inventário não prova que todos os blocos executáveis foram reconhecidos como funções e os pseudocódigos não são fonte original.

### Dossiers focados

| VA | Procedimento correlacionado | Blocos | Operações | Def-use | Chamadas não resolvidas |
|---|---|---:|---:|---:|---:|
| `0x004071F0` | `cmdOk_Click` | 55 | 9.615 | 10.241 | 29 |
| `0x00408BA0` | `RecuperaRegistro` | 72 | 13.838 | 14.801 | 25 |
| `0x0040A5B0` | `CRIPTO` | 15 | 1.323 | 1.263 | 2 |
| `0x0040AB30` | `optLoto_Click` | 3 | 63 | 51 | 2 |
| `0x0040AE30` | `optLotoMania_Click` | 3 | 63 | 51 | 2 |
| `0x0040B130` | rotina auxiliar | 2 | 207 | 175 | 0 |
| `0x0040C730` | procedimento de `cmdEmail` | 14 | 2.357 | 2.501 | 7 |
| `0x0040D200` | `cmdAcao_Click` | 13 | 180 | 194 | 3 |
| `0x0040D530` | procedimento de `cmdImprimir` | 3 | 63 | 64 | 3 |

Todos os nove arquivos `exit-code.txt` registram código zero. Nenhum dossier reportou truncamento do value-flow. As 73 chamadas não resolvidas continuam sendo limites de cobertura e não devem ser preenchidas por nomes presumidos.

## 4. Imports, runtime VB6 e contratos COM

O PE possui uma única DLL importada diretamente: `MSVBVM60.DLL`. Entre os símbolos confirmados estão:

- `EVENT_SINK_QueryInterface`
- `EVENT_SINK_AddRef`
- `EVENT_SINK_Release`
- `DllFunctionCall`
- auxiliares VB6 de BSTR, Variant, arrays, objetos e tratamento de exceção.

Não há import direto de `MSADO15.DLL`, `SQLOLEDB.DLL` ou outra biblioteca ADO no PE. Isso é consistente com o caminho COM/ADO já documentado: a ativação e a ligação ao provider são mediadas pelo runtime/COM. A ausência de import direto não elimina dependências COM dinâmicas.

A tabela de imports confirma independentemente os três métodos IUnknown do `EVENT_SINK` já mapeados em REV32-Z/AA. Não há import direto de `FindConnectionPoint` ou `Advise`; a rotina do runtime que associa os callbacks e administra os cookies continua sendo o ponto de continuidade.

## 5. Fluxos de configuração reconstruídos

### 5.1 `cmdOk_Click` — gravação de configuração

O pseudocódigo de `0x004071F0` confirma:

- uso do literal `LOTOMANIA` no ramo de seleção de produto;
- gravação das chaves `Nm_Server`, `Nm_Database`, `User`, `Password` e `StrConexao` na seção `Conexao`;
- gravação de metadados no AppName `META.INI`, seção `LOTO`: `Cd_Cliente`, `Cliente`, `CopyRight` e `Sistema`;
- persistência dos parâmetros de e-mail na seção `EMail`;
- montagem/substituição de marcadores da connection string, incluindo `[Nm_Server]`, `[Nm_Database]`, `[User]` e `[Password]`.

Os calls a ordinais do runtime preservam o contrato de persistência já identificado nas revisões anteriores. A associação nominal dos ordinais deve continuar baseada na tabela de imports/runtime e não apenas na semelhança do pseudocódigo.

### 5.2 `RecuperaRegistro` — leitura da configuração

O pseudocódigo de `0x00408BA0` confirma leitura de valores da seção `Conexao`, incluindo `User`, e leituras da seção `EMail` e de metadados `META.INI/LOTO`. O fluxo contém montagem e substituição de marcadores da connection string. Isso reforça a cadeia produtor/consumidor já documentada, sem provar que a conexão SQL foi aberta em uma execução real.

### 5.3 `CRIPTO`

A função `0x0040A5B0` confirma o default `CCLSW`, o processamento caractere a caractere e operações de conversão/XOR no corpo nativo. A forma de alto nível já reconstruída em `cripto_compat.py` é compatível com o algoritmo XOR ANSI documentado. **Não foi localizado caller direto para `0x0040A5B0` nos 24 pseudocódigos exportados**; portanto, a ligação dessa rotina ao campo `Password` ou à connection string ainda não está provada. O pseudocódigo Ghidra, isoladamente, não certifica equivalência byte a byte em todas as code pages Windows.

### 5.4 Eventos dos controles

Os destinos de `optLoto_Click` e `optLotoMania_Click` coincidem com os thunks e callbacks de REV32-AA. Os procedimentos de `cmdEmail`, `cmdAcao` e `cmdImprimir` também foram descompilados nos endereços já inventariados. Isso confirma os corpos nativos dos handlers, mas não fecha o ciclo de criação/Advise/Unadvise dos objetos EVENT_SINK.

## 6. Reconstrução de código já preservada

O repositório já contém as reconstruções e os testes associados:

- `decompiler/33_ALTERACONFIG/reconstruido/AlteraConfig_ComCripto.bas`
- `decompiler/33_ALTERACONFIG/reconstruido/AlteraConfig_SemCripto.bas`
- `decompiler/33_ALTERACONFIG/reconstruido/modCRIPTO.bas`
- `decompiler/33_ALTERACONFIG/reconstruido/modPersistencia.bas`
- `decompiler/33_ALTERACONFIG/test_cripto_compat.py`
- `decompiler/33_ALTERACONFIG/reconstruido/README_SCRIPTS_DBBINGO.md`

Os arquivos são reconstruções derivadas e devem permanecer identificados como tal, não como fonte VB6 original.

## 7. Testes, limitações e estado

- **PASS:** SHA-256 e tamanho do binário; identidade PE32/x86; Ghidra 12.2; REA 7.1.0; inventário e pseudocódigos; nove dossiers; ausência de truncamento do value-flow nos dossiers.
- **PENDENTE:** resolver as 73 chamadas não resolvidas; mapear os ordinais restantes do runtime; fechar criação, conexão e desconexão dos EVENT_SINK; provar o fluxo COM até ADO/provider.
- **NÃO EXECUTADO:** AlteraConfig.exe original, ativação COM, escrita no Registro, conexão SQL Server ou execução de stored procedures.
- **COMPILAÇÃO:** `MARCO06_CHECKPOINT.json` permanece BLOCKED por ausência de compilador VB6 licenciado e VM Windows isolada verificada.
- **EQUIVALÊNCIA:** não certificada. Pseudocódigo Ghidra não é fonte original nem garante compilação ou equivalência semântica.

**Estado do componente: PARCIAL.** A cobertura de pseudocódigo foi medida em 21,24% do inventário bruto e 100% das funções internas reconhecidas. A recuperação do fonte original e a equivalência funcional continuam não certificadas.

## 8. Próxima continuidade sem repetição

O próximo marco já indicado pelo checkpoint `REV32-AT` é `REV32-AU`, agora com os endereços-alvo delimitados:

1. analisar `MSVBVM60.DLL` em `0x660ECB25`, `0x660ECDA0` e `0x660ECE92`;
2. rastrear a origem dos argumentos no caller `0x660D3B7C`;
3. comparar esses wrappers com o caminho EVENT_SINK privado, sem associar estruturas apenas por offset;
4. preservar como pendente a cadeia callback → binder → Advise/cookie → Unadvise até existir evidência do mesmo objeto ao longo do ciclo.


## Atualização REV32-BP — semântica de persistência (18/12/2026)

A leitura dos exports de MSVBVM60.DLL identificou os ordinais usados pelo binário:
- 689 = `rtcGetSetting`;
- 690 = `rtcSaveSetting`;
- 681 = `rtcImmediateIf`.

Logo, os callsites antes descritos como leitura/gravação de `META.INI` são chamadas VB6 de Registro, não operações de arquivo:
- seção `Conexao`: `Nm_Server`, `Nm_Database`, `User`, `Password`, `StrConexao`;
- seção `EMail`: `FromName`, `FromAddress`, `RemoteHost` e demais parâmetros;
- AppName literal `META.INI`, seção `LOTO`: `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema`.

A raiz VB6 documentada para GetSetting/SaveSetting é `HKEY_CURRENT_USER\\Software\\VB and VBA Program Settings`. <Cite refs={["turn416863search1","turn416863search6"]}/>

O AppName da seção Conexao/EMail chega pelos registradores EBX/EDI (`unaff_EBX`/`unaff_EDI`) e ainda não foi identificado conclusivamente. Portanto, não atribuir a seção a `LOTOMANIA` sem evidência. O caminho comprovado é `HKCU\\Software\\VB and VBA Program Settings\\<AppName-EBX/EDI>\\Conexao`.

**Correção de interpretação:** `META.INI` é o AppName usado na API VB6 para a seção LOTO. Esses callsites não demonstram a existência de um arquivo físico META.INI. A análise de persistência completa está em `decompiler/17_BASE_CONHECIMENTO/ALTERACONFIG_PERSISTENCIA_REGISTRO_2026-12-18.md`.
