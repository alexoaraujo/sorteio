# Metadados de estado do formulário — Proc_9_2

## Escopo

Este documento registra somente a estrutura estática do procedimento exportado em `frmSenhaMes.frm`. Não reconstrói a lógica de credenciais, não interpreta valores digitados e não define persistência executável.

## Identificação

- Procedimento exportado: `Proc_9_2_490AB0`
- Endereço de entrada: `00490AB0`
- Fonte: `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm`
- Blob SHA-1 da fonte: `e38dec5408b03b7ed44fd5655a95d02c7be34db7`

## Evidências observáveis

| Endereço | Evidência estática | Registro permitido |
|---|---|---|
| `00490B01` | literal `Tentativa` atribuído ao campo de nome do descritor Variant | O nome de propriedade exportado é Tentativa |
| `00490B08` | descritor Variant com tipo `0x0008` | O nome é representado como BSTR no descritor |
| `00490B2B–00490B31` | endereço de instância recebido (`arg_8`) acrescido de `0x34`; descritor recebe `0x4002` | O valor da propriedade é referenciado a partir do campo da instância no deslocamento +0x34, com descritor Variant by-reference |
| `00490B5C` | chamada a `rtcArray` | O procedimento constrói um Variant array |
| `00490B70–00490B75` | `__vbaVarMove` com destino global `004DC038` | O resultado Variant é movido para a global indicada |

O evento `Form_Load` acessa o campo de instância no deslocamento `+0x34` ao comparar o valor com 1 e compor o título. A correspondência do deslocamento entre os dois eventos é consistente com o campo público `Tentativa As Integer` declarado no formulário. Isso documenta layout/serialização de metadados; não prova quando, por quem ou em qual formato externo a global `004DC038` é consumida.

## Classificação do procedimento — limite de identificação

O nome `Proc_9_2_490AB0` é um rótulo exportado por endereço; a fonte disponível não apresenta um nome simbólico de evento `ReadProperties`/`WriteProperties`, nem uma assinatura de evento que permita classificá-lo como tal. O que está demonstrado é mais restrito: há um nome de propriedade BSTR (`Tentativa`), um descritor Variant by-reference apontando para o campo da instância em `+0x34`, construção de Variant array e transferência para `004DC038`. Portanto, **não classificar** o procedimento como `ReadProperties`, `WriteProperties` ou persistência de PropertyBag. A forma do array, isoladamente, não determina seu consumidor, ciclo de vida ou formato externo.

## Contrato estrutural seguro

- Propriedade nomeada observada: `Tentativa`.
- Campo da instância relacionado: deslocamento `+0x34`.
- O procedimento monta um Variant array e transfere o resultado para a global `004DC038`.
- Não foi adicionado código executável correspondente ao scaffold: não há evidência suficiente para afirmar o ciclo de vida, formato persistido ou consumidores completos desse Variant.
- A interface reconstruída continua expondo `Public Tentativa As Integer` e mantém o mock desconectado.

## Limitações

- Nenhum conteúdo da global `004DC038` foi lido ou exportado.
- Nenhuma chave/valor de armazenamento, arquivo de usuário ou conteúdo de propriedade foi consultado.
- Nenhum valor real de `Tentativa` foi recuperado.
- Não se infere que esse procedimento autentique, valide ou gere credenciais.
- A tradução semântica do procedimento permanece fora do escopo; a documentação é de metadados e fluxo de dados apenas.

## Próximos testes permitidos

1. Confirmar por inspeção estática que o nome de propriedade `Tentativa` permanece único no formulário exportado.
2. Manter a declaração pública e o deslocamento documentados como evidência independente.
3. Em compilação VB6 isolada, verificar somente a declaração do campo e o evento de título com valores sintéticos 0, 1 e 3, sem invocar o procedimento original.


## Unicidade do identificador de propriedade na fonte exportada

A varredura textual integral da fonte original encontrou três aparições da palavra `Tentativa`, com papéis distintos: a declaração `Public Tentativa As Integer`, a string de apresentação `ª tentativa)` em `Form_Load` e o literal de nome de propriedade `"Tentativa"` em `Proc_9_2` (`00490B01`). Portanto, a palavra não é globalmente única no arquivo; o **literal do nome da propriedade no descritor de `Proc_9_2` aparece uma única vez**. O scaffold conserva a declaração e o uso de apresentação, sem copiar o mecanismo Variant/runtime.


## Readback de instruções Ghidra — destino e origem da transferência

A execução Ghidra 12.2 / REA [run 50679114542](https://github.com/alexoaraujo/sorteio/actions/runs/50679114542) exportou as instruções completas da função `00490AB0` sem pseudocódigo. No trecho final:

| VA | Bytes | Instrução | Registro observado |
|---|---|---|---|
| `00490B6D` | `8D55E0` | `LEA EDX,[EBP-0x20]` | EDX recebe o endereço da variável local Variant (`var_20`) |
| `00490B70` | `B938C04D00` | `MOV ECX,0x004DC038` | ECX recebe o endereço da global de destino |
| `00490B75` | `FF1528104000` | `CALL dword ptr [0x00401028]` | destino externo resolvido como `MSVBVM60.DLL!__vbaVarMove` |

O readback confirma o fluxo estrutural da transferência: endereço da variável local em EDX e endereço `004DC038` em ECX no callsite do helper de movimentação Variant. A ausência de referência IN para `004DC038` em `references.tsv` é explicada pelo fato de o endereço aparecer como imediato numa instrução `MOV` para registrador, e não como operando de memória; a janela de instruções é a evidência apropriada para este caso.

O artefato de confirmação [run 50679288655](https://github.com/alexoaraujo/sorteio/actions/runs/50679288655), ID `17387453338`, exporta `proc-9-2-instructions.tsv` com colunas TSV válidas e 67 instruções. O callsite `00490B75` é resolvido em `computed-call-targets.tsv` como `MSVBVM60.DLL!__vbaVarMove`. Hash do executável antes/depois: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` (909.312 bytes), idêntico. Nenhum conteúdo armazenado na global foi lido.


## Auditoria de referências compartilhadas a 004DC038

O mesmo readback Ghidra encontrou nove referências de dados IN para `004DC038`, em nove funções distintas. Todas as nove instruções têm os mesmos bytes `B938C04D00` e a forma `MOV ECX,0x4dc038`. O mapa nominal por VA resolve os callers assim:

| VA da instrução | Função/módulo mapeado |
|---|---|
| `0047AC90` | `frmDtIniSorteio.Proc_0_3_47ABD0` |
| `0047B920` | `envJogoBingo.Proc_1_1_47B890` |
| `00481A50` | `frmConfigGeralRodada.Proc_2_11_4819C0` |
| `00485D90` | `frmFundo.Proc_4_0_485D00` |
| `00489733` | `frmSelecConfig.Proc_6_4_4894B0` |
| `00489B00` | `frmImgBola.Proc_7_1_489A70` |
| `00490B70` | `frmSenhaMes.Proc_9_2_490AB0` |
| `0049EEAA` | `frmProgramacao.Proc_10_18_49EC60` |
| `004D8957` | `frmSorteioRandomico.Proc_15_48_4D7D70` |

Isso comprova que o endereço global é referenciado por um conjunto compartilhado de procedimentos/formulários; não comprova que todos tenham o mesmo ciclo de vida, finalidade ou consumidor. Para `Proc_9_2`, a instrução seguinte é a chamada `00490B75` a `MSVBVM60.DLL!__vbaVarMove`. A identificação do helper após cada um dos outros oito MOVs fica pendente do readback de contexto adjacente, em execução separada. Não ler a memória em `004DC038` nem inferir o conteúdo armazenado.


## Readback adjacente das nove referências — REA/Ghidra run 50680040704

A execução [50680040704](https://github.com/alexoaraujo/sorteio/actions/runs/50680040704), artefato `rea-ghidra-senhames-50680040704`, exportou `global-004DC038-context.tsv` com contexto de instrução para as nove referências. Resultado integral:

| VA da referência | Função mapeada | Instrução seguinte | Destino resolvido |
|---|---|---|---|
| `0047AC90` | `frmDtIniSorteio.Proc_0_3` | `0047AC95 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `0047B920` | `envJogoBingo.Proc_1_1` | `0047B925 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `00481A50` | `frmConfigGeralRodada.Proc_2_11` | `00481A55 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `00485D90` | `frmFundo.Proc_4_0` | `00485D95 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `00489733` | `frmSelecConfig.Proc_6_4` | `00489738 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `00489B00` | `frmImgBola.Proc_7_1` | `00489B05 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `00490B70` | `frmSenhaMes.Proc_9_2` | `00490B75 CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `0049EEAA` | `frmProgramacao.Proc_10_18` | `0049EEAF CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |
| `004D8957` | `frmSorteioRandomico.Proc_15_48` | `004D895C CALL dword ptr [0x00401028]` | `MSVBVM60.DLL!__vbaVarMove` |

Em todos os nove callsites, a instrução anterior carrega `004DC038` em ECX (`MOV ECX,0x4dc038`) e a instrução seguinte chama o mesmo helper de movimentação Variant. Portanto, o padrão local de transferência é consistente nos nove consumidores/callers mapeados. Isso não determina se o valor transferido é lido ou escrito em termos de semântica de alto nível, não identifica o conteúdo da global e não prova que os procedimentos tenham a mesma finalidade. O relatório permanece restrito a endereços, instruções e destino externo.

Integridade: o executável permaneceu com SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` antes e depois da execução (909.312 bytes). O workflow concluiu com sucesso e não exportou pseudocódigo nem conteúdo da global.


## Contexto de origem das nove transferências — REA/Ghidra run 50682668273

A execução [50682668273](https://github.com/alexoaraujo/sorteio/actions/runs/50682668273), artefato `rea-ghidra-senhames-50682668273`, acrescentou a instrução imediatamente anterior a cada referência. Resultado do `global-004DC038-context.tsv`:

| VA da referência | Função (entrada) | Instrução anterior | Referência | Chamada seguinte |
|---|---|---|---|---|
| `0047AC90` | `frmDtIniSorteio.Proc_0_3` (`0047ABD0`) | `0047AC8D LEA EDX,[EBP - 0x20]` | `MOV ECX,0x4dc038` | `0047AC95 __vbaVarMove` |
| `0047B920` | `envJogoBingo.Proc_1_1` (`0047B890`) | `0047B91D LEA EDX,[EBP - 0x20]` | `MOV ECX,0x4dc038` | `0047B925 __vbaVarMove` |
| `00481A50` | `frmConfigGeralRodada.Proc_2_11` (`004819C0`) | `00481A4D LEA EDX,[EBP - 0x20]` | `MOV ECX,0x4dc038` | `00481A55 __vbaVarMove` |
| `00485D90` | `frmFundo.Proc_4_0` (`00485D00`) | `00485D8D LEA EDX,[EBP - 0x20]` | `MOV ECX,0x4dc038` | `00485D95 __vbaVarMove` |
| `00489733` | `frmSelecConfig.Proc_6_4` (`004894B0`) | `00489730 LEA EDX,[EBP - 0x24]` | `MOV ECX,0x4dc038` | `00489738 __vbaVarMove` |
| `00489B00` | `frmImgBola.Proc_7_1` (`00489A70`) | `00489AFD LEA EDX,[EBP - 0x20]` | `MOV ECX,0x4dc038` | `00489B05 __vbaVarMove` |
| `00490B70` | `frmSenhaMes.Proc_9_2` (`00490AB0`) | `00490B6D LEA EDX,[EBP - 0x20]` | `MOV ECX,0x4dc038` | `00490B75 __vbaVarMove` |
| `0049EEAA` | `frmProgramacao.Proc_10_18` (`0049EC60`) | `0049EEA7 LEA EDX,[EBP - 0x28]` | `MOV ECX,0x4dc038` | `0049EEAF __vbaVarMove` |
| `004D8957` | `frmSorteioRandomico.Proc_15_48` (`004D7D70`) | `004D8954 LEA EDX,[EBP - 0x30]` | `MOV ECX,0x4dc038` | `004D895C __vbaVarMove` |

Resultado: 9/9 contextos adjacentes apresentam o mesmo padrão local: `LEA EDX,[EBP - n]`, `MOV ECX,0x4dc038` e chamada resolvida para `MSVBVM60.DLL!__vbaVarMove`. Os slots locais são `-0x20` (seis ocorrências), `-0x24`, `-0x28` e `-0x30` (uma ocorrência cada). A diferença de deslocamento não identifica tipo, significado ou direção semântica da transferência. Não se inspecionou o conteúdo de `004DC038`.

Integridade: SHA-256 do PE antes e depois idêntico: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`; tamanho 909.312 bytes. Workflow e upload do artefato concluídos com sucesso.
