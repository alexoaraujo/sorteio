# REV29-K — nós auxiliares, slots de interface e condições de desconexão

Data: 2026-12-17  
Branch: `decompiler`  
Base confirmada: `572c94e2d380a201340091226841725538702981`  
Runtime: `MSVBVM60.DLL`, SHA-256 PE `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`  
Artefato: `recovery-MSVBVM60.DLL-disassembly`, ID `17092240276`.

## 1. Sumário

REV29-K esclarece o formato de alguns nós usados pelos caminhos de reset e de desconexão. O principal achado é que `FUN_660CC845` é um accessor: a partir de um objeto recebido em ECX, segue `[objeto+8]`, depois `[contexto+0x1C]`, e devolve o endereço `[contexto+0x1C]+8`. Esse endereço é o slot que contém o ponteiro da interface. O accessor não chama Release.

O chamador em `0x6602168A–0x660216D5` consulta esse slot, carrega o ponteiro armazenado e chama `[vtable+8]`; depois zera o slot. Isso é compatível com `IUnknown::Release` seguido da remoção do ponteiro armazenado.

A desconexão explícita é executada em `FUN_6600AD61`, no bloco `0x660215B5–0x660215C7`, por chamada à IAT `ole32!CoDisconnectObject` (IAT VA `0x660019A8`, RVA 0x19A8). Portanto, REV29-J permanece confirmado, agora com a separação mais precisa entre accessor, rotina de varredura e chamador que efetivamente libera.

## 2. FUN_660CC845 — accessor do slot de interface

Corpo:
```asm
660CC845  mov ecx, [ecx+8]
660CC848  test ecx, ecx
660CC84A  je   660CC863
660CC84C  cmp  dword ptr [0x6610EE80], 0
660CC853  jne  660CC85C
660CC855  mov eax, [ecx+0x1C]
660CC858  add eax, 8
660CC85B  ret
660CC85C  call 660D6415
660CC861  jmp  660CC858
660CC863  xor eax, eax
660CC865  ret
```

Leitura:
- ECX aponta para uma estrutura que contém outro ponteiro em `+8`.
- O objeto/contexto obtido contém um campo em `+0x1C`.
- O retorno é o endereço do campo `+8` da estrutura apontada por `[contexto+0x1C]`.
- Se o modo global `[0x6610EE80]` estiver ativo, o helper `FUN_660D6415` é chamado antes de concluir o acesso.
- Se o ponteiro intermediário for nulo, retorna zero.

Assim, o resultado de `FUN_660CC845` é um endereço de slot, não o próprio objeto COM. Isso explica o padrão do chamador: `cmp dword ptr [eax],0`, seguido de `mov eax,[eax]` para carregar a interface guardada.

## 3. Confirmação independente do padrão Release

No bloco `0x66021696–0x660216D5`:
```asm
66021696  mov ebx, [eax]
66021698  mov ecx, ebx
6602169A  call 660CC845
6602169F  test eax, eax
660216A1  je   ...
660216A7  mov ecx, ebx
660216A9  call 660CC845
660216AE  cmp dword ptr [eax], 0
660216B1  je   660216CB
660216B3  mov eax, [esi+0x18]
660216B6  test byte ptr [eax+0x29], 2
660216BA  jne  660216CB
660216BC  mov ecx, ebx
660216BE  call 660CC845
660216C3  mov eax, [eax]
660216C5  push eax
660216C6  mov ecx, [eax]
660216C8  call dword ptr [ecx+8]
660216CB  mov ecx, ebx
660216CD  call 660CC845
660216D2  and dword ptr [eax], 0
```

O teste da flag `[descritor+0x29]&2` controla se a chamada é executada. Quando o slot contém interface e a flag não está marcada, o chamador executa a chamada de vtable `+8`; em seguida, independentemente do ramo de Release, limpa o slot retornado pelo accessor. Pelo ABI COM, `+8` corresponde a `IUnknown::Release`.

A sequência é evidência forte de liberação de interface e limpeza do slot. Não identifica a classe COM nem prova que seja ADODB.Connection.

## 4. FUN_6600AD61 — desconexão COM condicionada por flags

Trecho principal:
- `FUN_6600AD61` percorre a coleção de registros de stride `0x30`.
- Em cada posição, segue a cadeia iniciada pelo campo `[registro+0x1C]`.
- Para o nó corrente, verifica flags em `[objeto+0x2C]`.
- Chama o método virtual em `[vtable+4]`, passando o endereço do campo `[objeto+0x1C]`.
- Consulta estado do contexto em `[contexto+0xA0]` e metadados do descritor em `[descritor+0x29]`.
- Marca flags no objeto e, se `[descritor+0x29]&2` estiver limpo, chama `ole32!CoDisconnectObject(objeto, 0)`.
- Avança para o próximo nó por `[objeto+4]`.

Trecho de desconexão:
```asm
660215B5  mov eax, [esi+0x18]
660215B8  test byte ptr [eax+0x29], 2
660215BC  jne  660215C7
660215BE  push 0
660215C0  push edi
660215C1  call dword ptr [0x660019A8]
660215C7  mov edi, [edi+4]
```

A identidade da API foi conferida no inventário de imports do artefato: RVA 0x19A8 corresponde a `ole32.dll!CoDisconnectObject`. A chamada de vtable em `+4` é compatível com `IUnknown::AddRef`, mas o propósito exato do método nesse protocolo interno não deve ser inferido além do ABI.

## 5. FUN_660CAF81 — manutenção de lista auxiliar, não Release COM

Xrefs diretos observados:
- `0x6602151E` dentro da varredura de `FUN_6600AD61`;
- `0x660217D4` em outro ramo do processamento da coleção;
- chamada recursiva/interna em `0x660CAFFE`.

A função usa uma estrutura cujo layout observado inclui:
- `[estrutura]`: cabeça da lista;
- `[estrutura+4]`: próximo nó;
- `[estrutura+0x10]` e `[estrutura+0x14]`: campos de estado/contagem;
- `[nó+0x2C]`: flags, testadas contra `0x400`.

Percorre a lista e remove nós que satisfazem a máscara `0x400`. Para cada nó removido, chama `FUN_6600CEB5`; esse helper, quando recebe ponteiro não nulo, obtém o objeto global em `[0x6610E688]` e chama método virtual em deslocamento `+0x14`, passando o nó como argumento. Depois a função religa o ponteiro do predecessor ao sucessor e zera os campos `+0x14` e `+0x10` da estrutura quando a lista termina.

Conclusão: `FUN_660CAF81` é manutenção/remoção de nós de uma lista auxiliar com callback de descarte. Não há chamada direta a `IUnknown::Release` em seu corpo. Não classificar essa lista como coleção ADO ou como tabela de globais.

## 6. FUN_660CA747 — rotina de validação/enumeração do contexto

A rotina:
- obtém o contexto por `[ECX+8]`;
- lê a contagem em `[contexto+0x58]`;
- percorre uma tabela iniciada em `[contexto+0x5C]`, com entradas de 0x28 bytes;
- examina campos e flags de cada entrada;
- chama `FUN_660CC866` para consultar uma propriedade/flag indexada;
- em outros ramos interage com helpers de estado e devolve códigos de resultado, inclusive o marcador `0x800A9C68`.

Xrefs:
- `0x6602155C` no ramo de reset/SEH;
- `0x660C9E2B`, `0x660CAE52` e `0x660CBADB` em rotinas de gestão do contexto;
- `0x660CBADB` é seguido de despacho `FUN_6600AE08` com código 0x0D e chamada de método virtual `+8` sobre o objeto de contexto.

A rotina parece ser um enumerador/validador de entradas do contexto com propagação de status. Sem protótipo completo e sem tipagem dos objetos, não atribuir-lhe um nome de API VB ou semântica de conexão.

## 7. FUN_660D6415 — acesso indireto a metadados indexados

Corpo observado:
```asm
660D6415  push esi
660D6416  mov esi, ecx
660D6418  mov eax, [esi+4]
660D641B  mov eax, [eax+0x14]
660D641E  push dword ptr [eax+8]
660D6421  call 6600B161
660D6426  movzx ecx, word ptr [esi+2]
660D642A  pop esi
660D642B  lea ecx, [ecx+ecx*4]
660D642E  mov eax, [eax+ecx*4+0x1C]
660D6432  ret
```

A rotina usa um índice word em `[estrutura+2]`, resolve um contexto por `FUN_6600B161` e retorna um campo de uma tabela indexada. O cálculo de índice equivale a `índice * 20` bytes, com deslocamento de campo `+0x1C`. Os helpers adjacentes `FUN_660D6433`, `FUN_660D6442` e `FUN_660D645B` leem outros campos indexados do mesmo conjunto (por exemplo, offsets +0x0C, +0x24 e +0x28). Isso sugere uma tabela de registros/metadados de 20 bytes, mas o tipo semântico permanece não identificado.

A rotina é usada em muitos pontos (mais de 30 xrefs no disassembly), inclusive nos ramos de reset e em `FUN_660CC845`. Isso indica que ela seleciona metadados dependentes do contexto/índice, e não que execute por si só a liberação COM.

## 8. Xrefs e evidência negativa

Xrefs diretos no disassembly:
- `FUN_660CAF81`: 3 chamadas;
- `FUN_660CA747`: 4 chamadas;
- `FUN_660CC845`: 8 chamadas;
- `FUN_660D6415`: 32 chamadas.

A baixa cardinalidade dos xrefs de `FUN_660CC845` ajuda a delimitar o accessor. Seus consumidores incluem:
- `FUN_6600AF13` / bloco de Release em `0x6602168A–0x660216D5`;
- `0x660CBB16`, que também compara o slot retornado com um endereço de referência e, em condição específica, chama vtable `+8` e zera o slot;
- `0x660CE52B` e `0x660E37A1`, que comparam o slot com interfaces recebidas e usam `FUN_660CA95C` para operação de contexto.

O padrão de slot e Release aparece, portanto, em mais de um consumidor do accessor. Isso reforça a interpretação de um mecanismo genérico de gerenciamento de interfaces do runtime, não uma rotina específica para ADO.

## 9. Relação com o descriptor ADO do Sorteio.exe

Ainda não há uma cadeia estática que conecte:
- slot global `0x004DC0A8`;
- descriptor `0x00419654`;
- CLSID em `0x00419644`;
- estrutura `[contexto+0x1C]) usada por `FUN_660CC845`.

Os endereços absolutos pertencem ao PE do Sorteio.exe, enquanto as rotinas analisadas pertencem ao runtime MSVBVM60.DLL. A ligação requer reconstruir o objeto/descriptor do projeto carregado e identificar a entrada do runtime que aponta para o objeto do executável. Nenhuma correspondência por mera semelhança de layout foi aceita.

## 10. Conclusões e próximo marco — REV29-L

Confirmado:
1. `FUN_660CC845` localiza um slot de interface; não executa Release.
2. O bloco `0x6602168A–0x660216D5` chama `IUnknown::Release` de forma condicional e zera o slot.
3. `FUN_6600AD61` percorre cadeias e chama explicitamente `ole32!CoDisconnectObject` sob condição de flags.
4. `FUN_660CAF81` remove nós de uma lista auxiliar por callback; não é o Release COM.
5. `FUN_660D6415` resolve metadados indexados por contexto e índice; não é rotina de liberação.
6. `FUN_660CA747` enumera/valida entradas de contexto e propaga status; identidade funcional exata ainda não fechada.

Em aberto:
- tipo concreto dos nós e da interface;
- significado formal das flags `+0x2C`, `+0x29` e `+0x2D`;
- mapeamento do índice word `[estrutura+2]` para tabela do runtime;
- correspondência entre tabela do runtime e descriptor VB6 do Sorteio.exe;
- ligação dinâmica entre a exceção privada de `__vbaEnd` e o ramo de Release/CoDisconnect.

REV29-L deve reconstruir o produtor das entradas de 0x28 bytes e dos nós de 0x30 bytes, rastrear os campos de identidade e propriedade até a inicialização, e correlacionar com o descriptor do projeto Sorteio.exe. Priorizar as rotinas que escrevem `[contexto+0x1C]`, `[objeto+0x2C]), `[descritor+0x29]) e o array em `[contexto+0x5C]`.

## 11. Limites

Análise estática do disassembly do runtime exato. Nenhum executável original foi iniciado; nenhuma DLL foi carregada; COM não foi ativado; Registro e banco real não foram acessados nem alterados. `IUnknown::Release` foi identificado pela posição de vtable +8 segundo o ABI COM, e `CoDisconnectObject` pela importação do runtime. A identidade concreta dos objetos não foi determinada.
