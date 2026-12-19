# AC-R30 — readback da tabela de propriedades de frmConfigura

Data: 2026-12-19  
Branch: `decompiler`  
Escopo: reconciliação estática dos 20 elementos (dez pares nome/endereço) construídos por `Proc_0_6_40B130`, com foco nos campos internos `+0x48` a `+0x58`.  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Blob SHA da fonte consultada: `e65476180c7f320999b7c5a81c7363555dad4e5c`.  
Binário de referência: `AlteraConfig.exe`, SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

## 1. Resultado

A rotina `Proc_0_6_40B130` constrói um array Variant com 20 posições, índices 0 a 19. Os descritores identificados incluem nome de propriedade e endereço do campo interno. O trecho nativo entre `0040B398` e `0040B567` confirma a associação:

| Índice | Campo do objeto | Nome no descritor | Estado |
|---:|---:|---|---|
| 0 | — | `Nm_Server` | Descritor confirmado |
| 1 | `+0x34` | ponteiro de `Nm_Server` | Endereço confirmado |
| 2 | — | `Nm_Database` | Descritor confirmado |
| 3 | `+0x38` | ponteiro de `Nm_Database` | Endereço confirmado |
| 4 | — | `User` | Descritor confirmado |
| 5 | `+0x3C` | ponteiro de `User` | Endereço confirmado |
| 6 | — | `Password` | Descritor confirmado |
| 7 | `+0x40` | ponteiro de `Password` | Endereço confirmado |
| 8 | — | `StrConexao` | Descritor confirmado |
| 9 | `+0x44` | ponteiro de `StrConexao` | Endereço confirmado |
| 10 | — | `AbreDialogoImpressao` | Descritor confirmado; consumidor operacional não localizado |
| 11 | `+0x48` | ponteiro de `AbreDialogoImpressao` | Endereço confirmado |
| 12 | — | `ImprimeNotaAbaixoColorida` | Descritor confirmado; consumidor operacional não localizado |
| 13 | `+0x4C` | ponteiro de `ImprimeNotaAbaixoColorida` | Endereço confirmado |
| 14 | — | `PathFotos` | Descritor confirmado; consumidor operacional não localizado |
| 15 | `+0x50` | ponteiro de `PathFotos` | Endereço confirmado |
| 16 | — | `LayOutPlano` | Descritor confirmado; consumidor operacional não localizado |
| 17 | `+0x54` | ponteiro de `LayOutPlano` | Endereço confirmado |
| 18 | — | `Cd_Cliente` | Descritor confirmado |
| 19 | `+0x58` | ponteiro de `Cd_Cliente` | Endereço confirmado; leitura operacional confirmada |

Os descritores de índices 10, 12, 14 e 16 armazenam ponteiros para os campos do objeto. Isso demonstra que os nomes fazem parte do mapa de propriedades exposto pela rotina, mas não demonstra que os campos sejam lidos, gravados ou consumidos por outro componente no fluxo de configuração examinado.

## 2. Evidência de construção

No trecho `0040B398–0040B4DA`:
- índice 10 recebe o literal `AbreDialogoImpressao` e o endereço `EBX+0x48`;
- índice 12 recebe `ImprimeNotaAbaixoColorida` e o endereço `EBX+0x4C`;
- índice 14 recebe `PathFotos` e o endereço `EBX+0x50`;
- índice 16 recebe `LayOutPlano` e o endereço `EBX+0x54`.

No trecho `0040B50C–0040B567`, índice 18 recebe `Cd_Cliente` e o endereço `EBX+0x58`. A rotina finaliza o array e o publica no Variant global `0040E038`.

A busca textual completa na fonte `frmConfigura.frm` encontrou os quatro nomes somente na construção dessa tabela. As referências aos offsets `+0x48`, `+0x4C`, `+0x50` e `+0x54` também não revelaram, fora dessa construção, outro acesso direto aos campos. A busca em `modVBGuard.bas` não encontrou os nomes.

## 3. Cd_Cliente — produtor e consumidor

O consumidor no caminho de recuperação foi localizado em `0040A2E3–0040A317`:
- chama `rtcGetSetting` com AppName `META.INI`, seção `LOTO`, chave `Cd_Cliente`;
- converte o retorno para inteiro de 16 bits;
- grava o resultado em `arg_8+0x58`.

A gravação ocorre em `cmdOk_Click`, nos ramos condicionais que chamam `rtcSaveSetting` para a mesma combinação AppName/seção/chave. Os ramos gravam valores numéricos distintos e diferentes metadados de cliente. A condição observada compara um campo interno de endereço/servidor com uma constante; não há base para atribuir essa condição diretamente aos radio buttons.

## 4. Correção de semântica da persistência

Os callsites citados usam ordinais de `MSVBVM60.DLL` já resolvidos:
- ordinal 689: `rtcGetSetting`;
- ordinal 690: `rtcSaveSetting`.

Logo, `META.INI` é o argumento AppName passado à API de Registro do VB6, e `LOTO` é a seção. A forma de persistência documentada é `HKCU\\Software\\VB and VBA Program Settings\\META.INI\\LOTO`. O arquivo de referência `meta.ini` existente no repositório não prova que estes callsites acessem um arquivo físico. Esta revisão não leu nem alterou o Registro do Windows.

Para a seção `Conexao` e `EMail`, o AppName é selecionado entre os perfis `LOTO` e `LOTOMANIA`, conforme já documentado em REV32-BP. Não duplicar a análise de ordinais ou do ciclo XOR User/Password.

## 5. Exclusões e limites

- A chamada em `0040885E` por vtable offset `+0x54` é uma chamada de método COM em um objeto de controle; não é evidência de leitura do campo de configuração `EBX+0x54` (`LayOutPlano`). Os dois offsets pertencem a bases de objetos diferentes e não devem ser confundidos.
- Não foi provado que os quatro campos pendentes sejam usados por `AlteraConfig.exe`, `VideoBingo.dll` ou outro módulo.
- A ausência de referências textuais em `frmConfigura.frm` e `modVBGuard.bas` não prova ausência global no binário ou em componentes externos.
- Não foram inferidos nomes para os descritores ainda não decodificados.

## 6. Estado AC-R30

| Item | Estado |
|---|---|
| Array Variant com 20 posições (0–19), dez pares nome/endereço | Confirmado |
| Descritores dos quatro campos `+0x48` a `+0x54` | Confirmado |
| Leitor operacional dos quatro campos | Pendente |
| Escritor operacional dos quatro campos | Pendente |
| Leitura e gravação de `Cd_Cliente` | Confirmado estaticamente |
| Semântica Registro VB6 para GetSetting/SaveSetting | Confirmado em REV32-BP |
| Associação dos ramos META.INI diretamente aos radio buttons | Não demonstrada |
| Execução, compilação e equivalência VB6 | Não realizadas/não certificadas |

**Conclusão:** AC-R30 fecha a construção dos descritores e a separação entre offsets de campos internos e offsets de vtable COM. Não fecha o uso operacional dos quatro campos pendentes. O estado geral de AlteraConfig permanece PARCIAL.

## 7. Próxima etapa — AC-R32 (após AC-R31)

AC-R31 já executou a busca textual nos fontes VB6 e nas reconstruções preservadas. O resultado negativo é limitado a esses arquivos e não substitui análise binária.

1. Examinar consumidores indiretos do Variant global `0040E038` no PE e no runtime, se houver evidência de chamada.
2. Rastrear os campos `+0x48` a `+0x54` por referências de dados, cópias e acessos indiretos no binário completo.
3. Cruzar os descritores com o consumidor de configuração no código Sorteio apenas quando a identidade do objeto/contrato estiver demonstrada.
4. Manter a distinção entre evidência do AlteraConfig e comportamento de VideoBingo/consumidores externos.
5. Atualizar checkpoints somente com referências e hashes verificados; manter MARCO05 PARTIAL e MARCO06 BLOCKED.


## Errata AC-R30.1 — limite superior do array

A releitura do prólogo e do epílogo de `Proc_0_6_40B130` confirmou que `__vbaRedim` recebe limite superior `0x13` (19), e o corpo inicializa o elemento de índice 19. O array tem, portanto, 20 elementos, índices 0–19. O cabeçalho e a tabela acima usam essa contagem corrigida. A estrutura é composta por dez pares alternados: índices pares contêm os nomes das propriedades e os índices ímpares contêm os endereços dos campos. A tabela acima foi corrigida para refletir esse layout. Esta errata substitui a contagem anterior, sem alterar os resultados sobre os consumidores ainda não localizados.
