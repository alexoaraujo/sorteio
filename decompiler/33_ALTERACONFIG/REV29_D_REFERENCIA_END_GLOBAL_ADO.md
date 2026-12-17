# REV29-D — referência de encerramento do ADO Main via __vbaEnd

Data: 2026-12-17  
Branch: `decompiler`  
Base: `656970f2b319e35baa61ec2096b71438998d0e94`  
PE declarado no artefato: SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.  
Método: inspeção estática de `Sorteio.exe` + conferência da IAT/imports + documentação oficial da semântica VB6. Nenhuma execução foi realizada.

## 1. Descoberta principal

Foi localizada uma chamada real a `MSVBVM60.DLL!__vbaEnd` dentro do mesmo procedimento que cria/usa a conexão ADO Main:

- Procedimento: `004ACC40`.
- Chamada: `004ACF42`.
- IAT: `0x00401048`.
- Import table / PE_HEADERS: `0x00401048` → `MSVBVM60.DLL!__vbaEnd`.
- A listagem contém quatro chamadas a `__vbaEnd` no total: `004856EA`, `00485954`, `0048DB08`, `004ACF42`.

A presença do helper dentro do fluxo de conexão Main fecha a ligação que faltava entre o uso do objeto global e um caminho explícito de encerramento do projeto VB6.

## 2. Condição que alcança o encerramento no Main

No procedimento `004ACC40`, o código chama o método ADO `State` através do slot `0x88`, com receptor `[EBP-0xD4]` e destino de resultado `[EBP-0xBC]`:

```asm
004ACE2B lea ecx, [ebp-0xbc]
004ACE31 push ecx
...
004ACE41 call dword ptr [eax + 0x88]  ; Connection.State
...
004ACE88 cmp dword ptr [ebp-0xbc], 0
004ACE8F jne 004ACF48
...
004ACF42 call dword ptr [0x401048]   ; __vbaEnd
004ACF48 ...
```

Portanto, quando o valor retornado pelo teste de `State` é zero, o fluxo cai na chamada `__vbaEnd`. Quando o valor é diferente de zero, o salto em `004ACE8F` desvia dessa chamada.

A condição é observada diretamente na sequência de instruções; a interpretação do valor zero como estado ADO fechado é consistente com a propriedade `ADODB.Connection.State`, mas não foi testada em runtime.

## 3. Consequência para o global 0x004DC0A8

A documentação oficial da linguagem Visual Basic descreve que a instrução `End`:
- termina a execução imediatamente;
- redefine todas as variáveis em nível de módulo e variáveis locais estáticas;
- fecha arquivos abertos e libera a memória do programa;
- não executa os eventos `Unload`, `QueryUnload` ou `Terminate`, nem outro código VB de encerramento.

Referências:
- Microsoft Learn — End statement: https://learn.microsoft.com/en-us/office/vba/language/reference/user-interface-help/end-statement
- Documentação arquivada Visual Studio 6.0 — End statement: https://msdn.microsoft.com/en-us/Nbrary/aa243356(v=vs.60).aspx
- Microsoft Learn — Terminate event: https://learn.microsoft.com/en-us/office/vba/language/reference/user-interface-help/terminate-event-visual-basic-for-applications

O slot `0x004DC0A8` é o objeto ADO guardado em variável global/module-level, inicializado através de `__vbaNew2`. Aplicando a semântica documentada de `End`, o caminho `004ACF42` faz o runtime limpar as variáveis de módulo, incluindo a referência global ADO. Assim, a ausência de um `mov [0x004DC0A8], 0` ou de um call explícito `__vbaFreeObj` dirigido ao endereço global não significa que o global sobreviva ao encerramento: o reset é executado pelo runtime.

**Conclusão REV29-D:** foi encontrada a referência de encerramento relevante. O objeto ADO Main tem um caminho de encerramento do projeto por `__vbaEnd`, alcançado quando o resultado de `Connection.State` é zero. A limpeza da variável global é consequência da semântica de reset das variáveis module-level da instrução VB6 `End`, e não de um Release explícito emitido no corpo desse procedimento.

## 4. Limite restante — implementação interna do runtime

Esta etapa fecha o caminho semântico no código do aplicativo, mas não identifica ainda a sequência interna de instruções dentro da versão exata do runtime que realiza a limpeza de cada variável de objeto (por exemplo, se a implementação usa uma tabela de variáveis do projeto, enumeração de slots e helper interno de Release).

O artefato runtime disponível declara SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` (MSVBVM60.DLL 6.00.9782), mas sua listagem linear não forneceu, nesta etapa, uma fronteira confiável para o corpo de `__vbaEnd`. Não inferir endereço de implementação a partir de outra versão do runtime.

## 5. Matriz atualizada

| Questão | Estado |
|---|---|
| Global ADO Main `0x004DC0A8` e criação lazy | Confirmado |
| Alias local de uso `[EBP-0xD4]` | Confirmado |
| Limpeza do alias local normal/excepcional | Confirmada |
| Referência do caminho End no procedimento Main | **Confirmada em `004ACF42`** |
| Condição do caminho End | Resultado de `Connection.State` igual a zero |
| Reset semântico do global no encerramento | **Confirmado pela semântica VB6 documentada de End** |
| Evento `Terminate` / `Unload` nesse caminho | Não executado por definição de End |
| Instruções internas exatas do runtime que fazem Release | Pendente |
| Hash independente dos bytes PE originais de Sorteio.exe | Pendente |

## 6. Próximo passo REV29-E

1. Usar o PE/runtime exato `MSVBVM60.DLL` 6.00.9782 e uma tabela de exports compatível com esse build para localizar o corpo de `__vbaEnd`.
2. Reconstruir a chamada interna para reset/unload do projeto e o caminho de limpeza das variáveis module-level.
3. Identificar o helper ou enumerador que efetivamente libera referências de objeto globais e, se a estrutura permitir, comprovar que o slot `0x004DC0A8` está incluído.
4. Distinguir essa limpeza do encerramento normal por Unload e dos eventos `Terminate`, que não são executados pelo caminho End.

## 7. Segurança

Análise estática somente. Nenhum binário foi executado; nenhuma COM foi ativada; nenhum Registro ou banco foi acessado; nenhuma credencial foi extraída ou exibida.
