# REV29-J — descritores, fases de reset e liberação de interfaces

Data: 2026-12-17  
Branch: `decompiler`  
HEAD-base: `ff4c36b90db7c53b13f986a552b5a37c4419dc2b`  
Runtime: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-256 PE: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`  
Artefato de disassembly: `recovery-MSVBVM60.DLL-disassembly`, artifact ID `17092240276`.

## 1. Resultado principal

REV29-J fecha uma parte importante da semântica da coleção identificada em REV29-I: há um ramo do processamento que percorre cadeias de interfaces e executa uma chamada de vtable no deslocamento `+8`, seguida da limpeza do ponteiro. No ABI COM convencional, `IUnknown::Release` ocupa o deslocamento `+8` (QueryInterface em +0, AddRef em +4, Release em +8). Em outro ramo, o runtime chama explicitamente `ole32!CoDisconnectObject`.

Portanto, é comprovado que o runtime possui um caminho de reset/desconexão/liberação de interfaces COM associado aos registros e às cadeias de objetos alcançadas por eles. Isso não prova que todos os registros de 0x30 bytes sejam objetos COM, nem que a interface liberada seja ADO, nem que o slot global `0x004DC0A8` do Sorteio.exe seja membro dessa coleção.

## 2. Proveniência e integridade

O arquivo de disassembly foi baixado novamente do artifact ID `17092240276` e extraído. O ZIP contém `capstone.asm`, `objdump.asm`, `imports.csv`, `edges.csv` e inventário SQLite. O checkpoint vincula o artefato ao SHA-256 PE informado acima. A análise abaixo usa os endereços VA do runtime com ImageBase `0x66000000`.

O disassembly linear possui limitações de CFG já registradas em REV29-E/F. Os blocos citados foram conferidos por suas instruções e destinos de salto; ainda assim, não se afirma que o arquivo de disassembly seja um CFG integralmente validado.

## 3. FUN_6600950D — parser de descritor, não rotina de Release

Entrada: `0x6600950D`, chamada por `FUN_6600948B`.

Observações:
- Usa `ECX` como base do descritor (`ESI`).
- Lê a word em `[ESI+6]`; se zero, retorna zero.
- Em caso não vazio, entra no bloco `0x66020C79`.
- Lê `[ESI+4]` como limite/quantidade de unidades e percorre as unidades descritas.
- Chama `FUN_660DA398` para decodificar/obter um elemento e `FUN_6601B1F8` para avançar o cursor.
- Trata erro via `FUN_6600B0D0`.

A forma de acesso e o laço indicam processamento de descritor/fluxo de elementos (possivelmente instruções ou unidades tipadas), não um loop de objetos COM. O nome semântico do formato ainda não está estabelecido. Não há chamada direta a `IUnknown::Release` no corpo inicial de `FUN_6600950D`.

## 4. FUN_6600ACE9 e FUN_6600AD61 — dois caminhos de processamento

### FUN_6600ACE9

Quando o modo recebido é diferente de zero:
- chama `FUN_6600AD61(estrutura, -1)`;
- verifica o bit `0x02` em `[estrutura+0x28]`;
- quando esse bit está presente, encaminha o campo `[estrutura+0x14]+8` a `FUN_6600AE08`.

Quando o modo é zero:
- chama `FUN_6600AF13(estrutura, -1, 1)`;
- obtém um callback/descritor no campo `[estrutura+4]`;
- chama `FUN_6600953E` com callback `0x6600B0FC`;
- verifica o campo `[estrutura+0x14]+0x0C` e pode chamar `FUN_660093AB`.

O valor `-1` funciona como sentinela de faixa completa nas rotinas seguintes. Os modos não são intercambiáveis: um ramo visita registros/objetos e o outro processa callbacks e estado associado.

### FUN_6600AD61

A rotina percorre registros de stride `0x30`, partindo de `[estrutura+0x30]`, e segue referências encadeadas em campos dos registros. Em um ramo:
- obtém uma cadeia de objetos associada ao registro;
- chama método virtual em deslocamento `+4` de uma interface;
- verifica flags do objeto e do contexto;
- chama `ole32!CoDisconnectObject` (IAT VA `0x660019A8`) com o objeto e flag zero;
- marca bits de estado no objeto;
- em determinadas condições, continua o processamento da cadeia.

A chamada `[vtable+4]` é compatível com `IUnknown::AddRef` no ABI COM convencional. A chamada explícita a `CoDisconnectObject` é evidência direta de desconexão COM, mas não revela a classe concreta do objeto.

## 5. FUN_6600AF13 — varredura de cadeias e liberação

A rotina percorre a coleção com limite derivado do word `[estrutura+0x2A]`. Para cada posição:
- calcula `[estrutura+0x30] + índice*0x30`;
- lê a referência inicial do registro;
- quando não nula, segue um ponteiro para um objeto/cadeia e consulta flags em `[objeto+0x18]+0x28`;
- em ramo especial, percorre uma cadeia de nós associados.

No bloco `0x6602168A–0x660216D5`:
1. obtém uma estrutura de interface/cadeia por `FUN_660CC845`;
2. testa o ponteiro retornado;
3. se o ponteiro da interface existir e a flag `[descritor+0x29]&2` não estiver marcada, carrega o ponteiro da interface;
4. executa `call dword ptr [ecx+8]`;
5. zera o ponteiro da interface com `and dword ptr [eax], 0`;
6. continua a varredura.

No ABI COM padrão, a chamada no deslocamento `+8` da vtable é `IUnknown::Release`. A limpeza posterior do slot é coerente com a remoção da referência já liberada. O ramo contextual alternativo chama `FUN_660D6415` antes de continuar, de modo que a execução pode depender de contexto TLS.

Essa evidência sustenta a existência de liberação de interfaces em uma cadeia alcançada pelo reset. Não sustenta a conclusão de que todo registro da coleção recebe Release: a chamada depende de flags, de ponteiros não nulos e de condições de contexto.

## 6. FUN_6600AE08 / FUN_6600AEC6 — despacho de estado

`FUN_6600AE08` diferencia pelo primeiro argumento:
- valor 1: valida/normaliza contexto por `FUN_66005887`, obtém estado com `FUN_66007907`, consulta flags e pode chamar `FUN_6600AEC6`;
- valor 0: trata caminho alternativo do contexto TLS e chama `FUN_6600AEA7`;
- outros valores: seguem despacho especial em `0x6601DA60`.

`FUN_6600AEC6` usa `FUN_6600964D`, verifica flags em `[objeto+0x40]`, ajusta um bit e chama `FUN_66009FD6`; o resultado é passado à IAT `0x66001440`, identificada no inventário como `USER32!PostMessageA`. O campo `[contexto+0x268]` é então marcado como 1.

Conclusão: esse helper atualiza estado e agenda mensagem de janela em um ramo; não é, por si só, a rotina de Release. O caminho de Release está evidenciado no bloco da seção 5.

## 7. FUN_6600ABF1 / FUN_6600986F — limites do contexto

`FUN_6600ABF1` verifica o argumento recebido; quando o campo `+0x0C` do objeto é nulo, obtém contexto por `FUN_6600986F` e passa um campo do contexto a `FUN_6600AC19`, que percorre a cadeia `FS:[0]` para localizar/classificar registros SEH.

`FUN_6600986F` consulta o estado global `[0x6610ED28]` e a lista em `[0x6610F15C]`; compara o primeiro campo do nó com o argumento e devolve o próximo campo do nó. Isso é uma lista de estruturas do runtime associada ao contexto/TLS, não prova de tabela de variáveis globais do programa.

O layout confirmado da coleção de projeto permanece:
- contador word em `[estrutura+0x2A]`;
- base em `[estrutura+0x30]`;
- stride `0x30`;
- flags em `[registro+0x28]`.

## 8. Relação com o objeto ADO global do Sorteio.exe

O objeto global previamente identificado no PE Sorteio.exe:
- slot: `0x004DC0A8`;
- descriptor: `0x00419654`;
- CLSID associado: `0x00419644`.

REV29-J não encontrou referência direta a esses endereços no runtime MSVBVM60.DLL. São imagens/binários diferentes e os endereços absolutos do PE não podem ser comparados diretamente com offsets/ponteiros internos do runtime sem reconstruir a tabela de objetos do projeto carregado e seus descritores.

O que agora está comprovado:
- o runtime percorre registros de 0x30 bytes;
- há caminhos de desconexão COM via `CoDisconnectObject`;
- há chamada de vtable `+8`, compatível com `IUnknown::Release`, em cadeia associada à varredura;
- os caminhos são condicionais por flags e estado TLS.

O que continua não comprovado:
- que o slot `0x004DC0A8` seja referenciado por algum registro;
- que o descriptor `0x00419654` seja representado por um registro da coleção;
- que a interface liberada seja `ADODB.Connection`;
- que o ramo específico acionado pelo `__vbaEnd` seja o mesmo ramo que executa esse Release;
- que todos os caminhos de reset/unload alcancem a mesma cadeia.

## 9. Próxima sequência — REV29-K

1. Rastrear os chamadores e consumidores de `FUN_660CAF81`, `FUN_660CA747`, `FUN_660CC845` e `FUN_660D6415`, identificando o layout do nó e o tipo da interface.
2. Mapear o campo `[registro+0x1C]` e a cadeia acessada por `FUN_6600AD61/FUN_6600AF13`.
3. Rastrear a origem dos flags `[objeto+0x2C]`, `[descritor+0x29]` e `[estrutura+0x28]`.
4. Examinar a estrutura de objeto/descriptor do PE Sorteio.exe e procurar uma correspondência por campos e referências, não por nome.
5. Fechar a relação entre o filtro SEH de `__vbaEnd`, o reset e o ramo que chama Release.
6. Somente declarar liberação do ADO global se surgir uma referência estrutural direta.

## 10. Limites e segurança

Análise estática do disassembly do runtime exato. Nenhum executável original foi iniciado; nenhuma DLL foi carregada; COM não foi ativado; Registro do Windows e banco de dados não foram acessados nem alterados. A interpretação de `vtable+8` como `IUnknown::Release` segue o ABI COM convencional e deve ser lida junto com as evidências de `CoDisconnectObject`; a identidade concreta da interface permanece desconhecida.
