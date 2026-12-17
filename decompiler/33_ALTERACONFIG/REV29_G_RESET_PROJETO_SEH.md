# REV29-G — reset de projeto, estruturas de limpeza e limite do vínculo com __vbaEnd

Data: 2026-12-17  
Branch: `decompiler`  
HEAD-base verificado: `4ed6258076cb6a05069240b7df280534a267d8eb`  
Runtime: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-256 PE: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`  
Fontes locais de análise: artefatos REV29-F Ghidra e Capstone, ambos com checkpoint do mesmo SHA-256.

## 1. Resultado desta etapa

A revisão direta da disassembly do runtime exato confirmou o corpo dos dois caminhos de reset e localizou uma rotina separada de unload/remoção de projeto. Também foi identificado código que manipula a cadeia SEH do thread via `FS:[0]`. Entretanto, a evidência recuperada ainda não conecta o handler dessa cadeia à exceção `RaiseException(0xC000008F)` iniciada pelo `__vbaEnd`.

**Conclusão probatória:** há rotinas de reset e unload no runtime, mas ainda não está provado que o caminho concreto de `__vbaEnd` as acione, nem que o slot ADO Main `0x004DC0A8` do Sorteio.exe seja enumerado/liberado por elas.

## 2. Coordenação dos resets em 0x6600A9E9

A rotina `FUN_6600A9E9` é chamada por pelo menos dois caminhos distintos no código recuperado:
- `0x6600A936`, a partir da rotina iniciada em `0x6600A900`;
- `0x6600C8EC`, a partir do caminho de encerramento/remoção iniciado em `0x6600C88B`.

No corpo de `FUN_6600A9E9`:
- valida o contexto/objeto de projeto recebido;
- consulta estado por `FUN_660034EB` e `FUN_6600964D`;
- testa flags e estado do projeto;
- quando o byte `[ebp+0x0C]` é zero, chama `EbResetProject` em `0x6600C7CF` (chamada em `0x6600AA3E`);
- em outro ramo, chama `EbResetProjectNormal` em `0x6600AAF2` (chamada em `0x6600AA7C`);
- altera o byte `[contexto+0x21]` durante a transição e o limpa em um dos retornos.

Isso demonstra que `FUN_6600A9E9` coordena escolhas entre as duas rotinas de reset de acordo com estado/flags. Não demonstra, por si só, que seja o handler da exceção levantada por `__vbaEnd`.

## 3. Corpo de EbResetProjectNormal — VA 0x6600AAF2

A entrada em `0x6600AAF2`:
- obtém o contexto corrente por TLS (`[0x6610EE7C]`) e uma chamada indireta em `[0x660010B8]`;
- lê e modifica o campo `[contexto+0xA0]`, ativando temporariamente o bit 0;
- chama `FUN_6600AB41` com o contexto e o argumento recebido;
- restaura o bit/estado anterior em `[contexto+0xA0]`.

A rotina `FUN_6600AB41` tem um frame local grande (`0x264` bytes), consulta estruturas por `FUN_6600986F`, `FUN_6600ABF1` e outras rotinas, altera flags no contexto e chama `FUN_6600AC67` para processar itens/entradas associados. O corpo mostra uma rotina de reset/limpeza substancial, mas os tipos das estruturas e o significado completo dos campos ainda não estão tipados.

## 4. Corpo de EbResetProject — VA 0x6600C7CF

A rotina `0x6600C7CF`:
- obtém o contexto corrente via TLS;
- limpa o bit 0 do campo `[contexto+0xA0]`;
- chama `FUN_6600AB41` com o contexto e argumento recebido.

Assim, ambos os resets convergem para `FUN_6600AB41`, com diferenças no tratamento do bit de estado `[contexto+0xA0]`. Não é correto inferir que o helper libere especificamente todos os objetos globais VB sem identificar a estrutura e a enumeração percorrida.

## 5. TipUnloadProject — VA 0x6600CCB3

O corpo de `TipUnloadProject` começa em `0x6600CCB3`:
- prepara um frame local grande (`0x260` bytes);
- chama `FUN_6600C7B2` para validar/obter uma estrutura;
- chama `FUN_6600986F` e usa o campo `+0x0C` do resultado;
- chama `FUN_6600CD72` para processamento de itens;
- em determinados estados chama `FUN_6600CFB0` e `FUN_660093A8`;
- chama `FUN_6600D08F` e executa chamadas indiretas através de interface/vtable.

Em `FUN_6600CD72`, a disassembly mostra manipulação de uma lista encadeada/estrutura de itens em torno do campo `[contexto+0x48]`. Ao remover uma entrada, atualiza o elo da lista e chama um método virtual pelo deslocamento `+8` da vtable do objeto apontado por `[item+0x10]`. Esse padrão é compatível com uma operação de liberação de interface, mas, sem a identificação formal da interface e do método, o relatório não rotula a chamada como `IUnknown::Release` de um objeto específico do aplicativo.

A rotina `FUN_6600AC19` contém leitura de `FS:[0]`, guarda o registro anterior e verifica o endereço de handler `0x660E3B6B` em um registro da cadeia de exceção. Ela percorre registros e chama `FUN_6600A962`. Isso é evidência de infraestrutura SEH no runtime, mas não foi estabelecida a identidade do handler nem a relação dele com a exceção `0xC000008F` do caminho `__vbaEnd`.

## 6. Cadeia __vbaEnd versus reset

A cadeia comprovada em REV29-F continua:
```text
__vbaEnd 0x660CBDA8
  -> FUN_660CDDB3 (marcador 0x9C68)
  -> FUN_660CDD35
  -> FUN_660D092E
  -> KERNEL32!RaiseException(0xC000008F, 1, 2, ...)
```

Nesta etapa:
- foram confirmados os corpos de `EbResetProjectNormal` e `EbResetProject`;
- foi confirmado que ambos convergem para `FUN_6600AB41`;
- foi localizada a rotina `TipUnloadProject` e um processamento de lista/itens;
- foi localizada infraestrutura de SEH que usa `FS:[0]`.

**Não foi demonstrado** um arco de controle/dispatch da exceção levantada por `__vbaEnd` até `FUN_6600A9E9`, `EbResetProject`, `EbResetProjectNormal` ou `TipUnloadProject`. A análise linear de Capstone não substitui a reconstrução do CFG nem a identificação do registro de handler efetivamente ativo no ponto da exceção.

## 7. Situação do global ADO Main do Sorteio.exe

| Pergunta | Estado |
|---|---|
| Slot global ADO Main | `0x004DC0A8`, identificado no PE do Sorteio.exe |
| Caminho de criação e alias local | rastreado em REV29-B/C |
| Caminho do `__vbaEnd` no runtime exato | rastreado até `RaiseException` em REV29-F |
| Rotinas de reset do runtime | corpos parcialmente analisados nesta REV29-G |
| Estrutura de enumeração de variáveis globais/static | pendente |
| Helper de liberação de objetos globais | pendente |
| Handler que conecta o `RaiseException` ao reset | pendente |
| Prova de liberação do slot `0x004DC0A8` | **não estabelecida** |

## 8. Próximo passo — REV29-H

1. Recuperar a tabela de exceções x86 do PE do runtime e os metadados de handlers/funcções, cruzando os endereços de handler com `0x660E3B6B` e os registros observados em `FUN_6600AC19`.
2. Reconstruir o SEH ativo nos chamadores de `FUN_660CDDB3` e no caminho `RaiseException`; identificar quem captura `0xC000008F`.
3. Seguir o dispatch até verificar se o handler chama `FUN_6600A9E9` ou outro coordenador.
4. Desassemblar `FUN_6600AB41`, `FUN_6600AC67`, `FUN_6600AC19`, `FUN_6600CD72` e `FUN_6600D08F` com CFG validado, tipando os campos de estrutura e métodos de interface.
5. Identificar a tabela de variáveis module-level/static e o helper que efetivamente faz Release; então mapear o descriptor global do Sorteio.exe (`0x00419654`) à estrutura de runtime, se houver evidência suficiente.

## 9. Limites

Análise exclusivamente estática dos artefatos versionados/recuperados. Nenhum executável foi iniciado, nenhuma DLL carregada, nenhum COM ativado, nenhum Registro alterado e nenhum banco acessado. A análise Ghidra do artefato REV29-F reportou timeout e a disassembly linear tem fronteiras não validadas; inferências sem CFG/handler confirmados permanecem explicitamente pendentes.
