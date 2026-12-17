# REV29-C — ciclo de vida do global ADO Main (0x004DC0A8)

Data: 2026-12-17  
Branch: `decompiler`  
Commit-base verificado: `ceafdfa36385159cd231ebaae885ecf0247116dd`  
Método: sincronização GitHub + leitura do artefato de inventário atual + varredura estática do disassembly Capstone histórico de Sorteio.exe. Nenhum executável, COM, Registro ou banco foi acionado.

## 1. Sincronização e integridade do artefato atual

A ponta da branch `decompiler` foi consultada e permanece em `ceafdfa36385159cd231ebaae885ecf0247116dd` (REV29-B.1). O artefato `recovery-inventory` ID `17115327762` aponta para esse mesmo commit.

- SHA-256 do ZIP: `475976f2ea578d21e145b4ec7aafaecaa3e3f9fcd9773a23922b57708c5282e3`.
- `summary.json`: checkout limpo; 35 binários (36 combinados); 418 arquivos de evidência; 19.567 registros CSV; 142 procedimentos; 34 comandos DSX (11 corroborados estaticamente, 23 inconclusivos).
- O resumo reporta nenhuma compilação/execução e nenhuma equivalência certificada.

O artefato de inventário contém banco SQLite e manifests, mas não inclui o disassembly integral. Para a varredura de instruções abaixo foi reutilizado o artefato histórico `16797358864`, que contém `capstone.asm` e `historical_objdump/TEXT_LINEAR.asm`. Seu summary declara SHA-256 do PE `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`; os bytes PE originais não foram extraídos e verificados independentemente nesta etapa.

## 2. Varredura estática de referências absolutas

No arquivo `capstone.asm` (305.884 instruções), a busca pelo operando absoluto `[0x4dc0a8]` encontrou:

| Padrão | Ocorrências |
|---|---:|
| `cmp dword ptr [0x4dc0a8], 0` | 60 |
| `push 0x4dc0a8` | 60 |
| `mov dword ptr [0x4dc0a8], ...` | 0 |
| `mov dword ptr [0x4dc0a8], 0` | 0 |

Cada uma das 60 instruções `push 0x4dc0a8` é seguida, dentro da sequência local, por `call dword ptr [0x40129c]`; o `imports.csv` identifica `0x0040129C` como `MSVBVM60.DLL!__vbaNew2`. Portanto, as referências absolutas observadas ao endereço global no fluxo de código correspondem a verificações de inicialização lazy e à passagem do endereço out para `__vbaNew2`.

Isso mostra múltiplos procedimentos que consultam/inicializam o mesmo slot global. Não prova que todos os caminhos de encerramento tenham sido cobertos nem exclui uma liberação indireta por rotina runtime que receba endereço por outro mecanismo.

## 3. O que foi e o que não foi encontrado

### Evidência positiva

- Os 60 sites encontrados verificam se o slot global está nulo e, se necessário, passam seu endereço ao helper `__vbaNew2`.
- No procedimento `004ACC40`, REV29-B.1 já demonstrou que o objeto apontado pelo global é copiado com AddRef para o local `[EBP-0xD4]`, receptor dos quatro calls ADO.
- O caminho normal e o handler excepcional desse procedimento limpam o alias local, não o global.

### Ausência limitada

Na listagem Capstone consultada, não apareceu instrução de escrita direta para `[0x004DC0A8]` nem um `mov [0x004DC0A8], 0`. Também não apareceu outro uso do endereço absoluto global além dos 60 pares de verificação/passagem ao `__vbaNew2`.

Não transformar essa ausência em prova de que o global nunca é liberado: a liberação pode ocorrer em helper runtime, em código fora da cobertura do disassembly, por tabela de finalização ou em outro mecanismo não expresso como store direto no endereço absoluto.

## 4. Estado de conclusão

| Questão | Estado |
|---|---|
| Sincronização da branch e artefato corrente | Confirmada |
| Sites estáticos que consultam/inicializam `0x004DC0A8` | 60 pares cmp/push |
| Destino dos 60 pushes | `__vbaNew2` (IAT `0x0040129C`) |
| Escrita direta no global na listagem Capstone | Não encontrada |
| Alias local Main `[EBP-0xD4]` e limpeza | Confirmados em `004ACC40` |
| Release/zeragem do global no encerramento | **Não demonstrado** |
| Rotina de encerramento/finalização que libera o global | **Ainda não identificada** |
| Cobertura independente dos bytes PE originais | Pendente |

## 5. Próxima sequência P0

1. Resolver a tabela de procedimentos/eventos VB6 e identificar os handlers de encerramento (Unload/Terminate e finalização de formulários), sem depender apenas dos nomes de arquivos.
2. Cruzar as chamadas a `__vbaFreeObj`, `__vbaFreeObjList`, `__vbaObjSet` e helpers de cleanup com os endereços de slots globais, distinguindo endereço de variável local de endereço de variável global.
3. Inspecionar o caminho de finalização do runtime e as estruturas de inicialização/terminação geradas pelo compilador para verificar se `0x004DC0A8` é registrado para cleanup automático.
4. Retomar a reconstrução de EBX/ECX no dispatcher `__vbaNew2`; não atribuir semântica definitiva a `call [ecx+0x1C]` até demonstrar o receptor como interface válida.
5. Verificar independentemente o hash dos bytes PE originais antes de elevar a força probatória da varredura.

## 6. Limites de segurança

Análise exclusivamente estática. Nenhum executável original foi iniciado, nenhuma interface COM foi ativada, nenhum Registro foi consultado/alterado, nenhuma credencial foi recuperada/exibida e nenhuma conexão SQL foi tentada.
