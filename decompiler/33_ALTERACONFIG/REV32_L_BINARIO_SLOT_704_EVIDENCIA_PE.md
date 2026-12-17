# REV32-L — evidência no executável PE e limite de resolução do slot +0x704

Data: 2026-12-17  
Branch: `decompiler`  
Escopo: validar no binário compilado os quatro dispatches indiretos identificados em REV32-K e determinar o que o executável permite concluir sobre `+0x704`.

## 1. Artefato primário

Arquivo: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe`  
Blob SHA-1 Git: `4d85f6841e39be69c224c310b01ce9cf9d3063e3`  
Tamanho: 65.536 bytes  
Formato: PE32, máquina `0x014C` (x86), ImageBase `0x00400000`, AddressOfEntryPoint RVA `0x1D68`.  
Seções:
- `.text`: RVA `0x1000`, VirtualSize `0xCF94`, RawSize `0xD000`, RawPointer `0x1000`.
- `.data`: RVA `0xE000`, VirtualSize `0x12D8`, RawSize `0x1000`, RawPointer `0xE000`.
- `.rsrc`: RVA `0x10000`, VirtualSize `0x90C`, RawSize `0x1000`, RawPointer `0xF000`.

O executável contém cabeçalho VB5! e importa `MSVBVM60.DLL`, coerente com aplicação VB6. O endereço virtual das instruções no listing corresponde ao offset do arquivo para o trecho `.text`, pois a seção tem RVA e RawPointer iguais (`0x1000`) e a ImageBase é `0x400000`.

## 2. Confirmação binária dos quatro call sites

Busca direta no arquivo por instruções x86 de chamada indireta com deslocamento `0x704` encontrou exatamente quatro ocorrências:

| VA | Bytes | Forma de chamada | Contexto já identificado |
|---|---|---|---|
| `004088F2` | `FF 92 04 07 00 00` | `call dword ptr [edx+704h]` | `frmConfigura.Form_Load` |
| `0040ABAB` | `FF 90 04 07 00 00` | `call dword ptr [eax+704h]` | `frmConfigura.optLoto_Click` |
| `0040AEAB` | `FF 90 04 07 00 00` | `call dword ptr [eax+704h]` | `frmConfigura.optLotoMania_Click` |
| `0040D299` | `FF 90 04 07 00 00` | `call dword ptr [eax+704h]` | `frmVBGuard.cmdAcao_Click` |

Resultado: as quatro ocorrências previamente documentadas em REV32-K estão presentes no executável original; não são artefatos de transcrição do desassemblado.

## 3. Significado mecânico do deslocamento

`0x704 = 1796` bytes. Em arquitetura x86, se o operando-base for efetivamente um ponteiro para uma tabela de ponteiros de 4 bytes, o deslocamento corresponde ao índice:

`1796 / 4 = 449`.

A forma da instrução prova somente que o processador lê um endereço de função em `[base+0x704]` e o invoca. A interpretação como entrada de índice 449 de uma vtable é compatível com o padrão COM/VB6, mas a identificação da tabela concreta depende de provar o tipo do objeto apontado pela base e de obter a tabela em runtime ou sua definição equivalente.

Os bytes mostram uma diferença importante de preparação:
- Em `Form_Load`, o código carrega o primeiro campo do objeto em EDX e chama `[EDX+0x704]`, passando também o próprio objeto como argumento.
- Nos outros três locais, a instrução chama `[EAX+0x704]`; os argumentos e os registradores-base não são idênticos em todos os locais.

Isso reforça a cautela de REV32-K: o mesmo deslocamento não basta para afirmar que as quatro chamadas representam o mesmo método semântico ou a mesma interface.

## 4. Cruzamento com os metadados VB6

O `VB6_METADATA.json` existente identifica:
- `frmConfigura`: descriptor `00403CE8`, objectInfo `00402D80`, 7 slots declarados; nome `CRIPTO` em índice 3.
- `modVBGuard`: descriptor `00403D18`, objectInfo `004022A8`, 5 slots declarados.
- `frmVBGuard`: descriptor `00403D48`, objectInfo `004026E0`, 21 slots declarados; `SetProgrammerData` no índice 17 e `ErrDetails` no índice 18.

Essas contagens são metadados de métodos declarados e não constituem, por si, a vtable completa de runtime. O índice mecânico 449 não pode ser equiparado diretamente à lista pública desses métodos.

O `Project.vbp` foi revalidado. Ele lista os dois formulários e `modVBGuard.bas`, e declara a referência padrão OLE Automation (`stdole2.tlb`). Não há uma typelib customizada explicitamente declarada no projeto VB6. Isso não prova, isoladamente, a inexistência de uma interface gerada/privada ou de uma estrutura interna do runtime.

## 5. Classificação das conclusões

### Confirmado por artefato
1. O executável original é PE32 x86 com ImageBase `00400000`.
2. Os quatro call sites e seus bytes estão presentes exatamente nos VAs listados.
3. O deslocamento imediato codificado é `0x704`.
4. A divisão aritmética do deslocamento por quatro resulta em 449.
5. O projeto VB6 declara apenas a referência OLE Automation padrão no arquivo `.vbp`.

### Inferência compatível, ainda não fechada
1. O operando pode representar uma chamada por tabela de funções/vtable de objeto VB6/COM.
2. O índice 449 pode ser uma entrada de uma tabela de interface ou estrutura de dispatch mais ampla que os slots públicos enumerados no metadata.

### Pendente de prova
1. Tipo concreto do objeto-base em cada call site.
2. Endereço da tabela apontada em runtime e conteúdo da entrada `+0x704`.
3. Destino da função chamada e sua assinatura real.
4. Se os quatro call sites alcançam a mesma implementação ou entradas distintas em objetos/tabelas diferentes.
5. Se a entrada decorre de uma interface COM privada, layout interno VB6, interface de controle ou outro dispatcher.

## 6. Próxima prova necessária

Para resolver o destino de `+0x704`, a evidência decisiva é um dump de memória do processo em execução (ou snapshot equivalente) que contenha:
- o valor do objeto-base em cada call site;
- o primeiro DWORD do objeto (ponteiro da tabela, se aplicável);
- pelo menos os DWORDs da tabela ao redor do offset `0x704`;
- o endereço de destino obtido em `[base+0x704]`;
- bytes/código no destino e rastreamento de chamadas.

Alternativamente, um dump completo de estruturas de objeto/vtable produzido por debugger pode fechar a mesma lacuna. Os fontes VB6 e os metadados atuais não contêm essa prova.

## 7. Impacto na reconstrução

- `modPersistencia.bas` permanece **inalterado**.
- A matriz de leitura/escrita de `Conexao`, `EMail` e `META.INI` de REV32-K permanece válida como reconstrução dos caminhos estáticos já identificados.
- Não atribuir nome especulativo ao membro `+0x704` (por exemplo, `Initialize`, `Refresh`, `RaiseEvent` ou equivalente).
- Não converter o índice 449 em nome de método sem a tabela e a identidade da interface.

## 8. Estado do marco

REV32-L confirma a evidência no binário original e delimita precisamente o limite do que o arquivo estático permite provar. A descoberta do executável elimina a dependência exclusiva dos fontes, mas não revela o destino final da chamada: o ponteiro de função é resolvido por meio do objeto em execução. Próximo passo recomendado: preparar captura dinâmica controlada ou localizar dump de memória/vtable já produzido para esta compilação.
