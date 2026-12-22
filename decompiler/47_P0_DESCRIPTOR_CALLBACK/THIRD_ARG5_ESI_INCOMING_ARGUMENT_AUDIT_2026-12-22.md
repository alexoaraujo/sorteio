# Terceiro produtor de arg5 — contrato de entrada de ESI

Data: 2026-12-22  
Branch: `integration/p0-descriptor-clean-20261222`

## Evidência estática

O produtor do callsite `0x66067598` foi delimitado em CFG intraprocedural com entrada candidata `0x6606752A`. A cadeia imediata é:

- `0x66067584: MOV ECX,[ESI+20h]` (bytes `8B 4E 20`);
- `0x6606758A: PUSH [ECX+24h]` (bytes `FF 71 24`), que fornece arg5 no callsite;
- o callsite `0x66067598` é alcançado pelo CFG limitado.

A revisão do início da função corrige a interpretação anterior do registrador: em `0x6606752B`, a instrução `MOV ESI,[ESP+8]` (bytes `8B 74 24 08`) carrega ESI do segundo argumento de pilha, sob a convenção x86 observada. Portanto, esta função não constrói internamente o objeto-base de ESI. O PUSH ESI no prólogo preserva o registrador e não é uma definição de ESI.

O validador agora registra os usos/definições de ESI, inventaria referências diretas de chamada à entrada candidata e captura janelas dos callsites encontrados. O relatório automatizado é produzido em `report_v37.json`.

## O que ainda não está demonstrado

- Qual objeto o chamador fornece como segundo argumento.
- Se o segundo argumento é uma interface, wrapper, registro ou outro tipo.
- Quem construiu ou inicializou o objeto apontado por ESI.
- A origem semântica do campo `[ESI+20h]`.
- Se `[ECX+24h]` tem identidade ou alias com `child+74h`, o payload do produtor hash ou o receptor do callback `+14h`.

Deslocamentos iguais não são prova de identidade de objeto nem de equivalência semântica.

## Método e limites

Somente parsing PE e disassembly estáticos com limites explícitos de CFG e bytes assertados. Nenhum binário foi executado ou modificado. A análise não altera autenticação, credenciais, banco de dados ou estado de produção.


## Revisão das referências brutas à entrada candidata

O relatório v37 encontrou uma única ocorrência bruta candidata em `0x6602D418`, além de zero chamadas diretas `E8 rel32` para `0x6606752A`. A janela de bytes/disassembly ao redor de `0x6602D418` contém instruções inconsistentes com um fluxo de código x86 confiável (por exemplo, sequências de `POP ES`, `POPF` e operandos deslocados), e não demonstra um operando absoluto que aponte para `0x6606752A`, nem uma transferência de controle para a entrada.

Assim, `0x6602D418` deve permanecer classificado apenas como candidato produzido pela busca de referências brutas, não como caller, endereço de função, referência de tabela de ponteiros ou evidência de chamada indireta. Não há base para seguir esse local como chamador. A conclusão sustentada continua sendo: ESI é recebido como segundo argumento de pilha em `0x6606752B`; sua origem no chamador permanece não resolvida.

O artefato `sorteio-descriptor-provenance-v37` do run PR `51188081593` foi inspecionado. Seu SHA-256 é `5505d63131930f4118d9d392fc1629d5c6fa664788994f1dfc69faadd6e45f90`. O relatório confirma `raw_reference_sites=[0x6602D418]`, `direct_call_xrefs=[]` e o limite intraprocedural acima. A inspeção do artefato é uma revisão de evidência; não altera a classificação automatizada nem amplia o alcance do CFG.


## Expansão do inventário dos dispatches em 0x6605C433

A janela CFG intraprocedural ampliada a partir de `0x6605C433` registra múltiplas chamadas por ponteiro carregado da primeira DWORD do objeto apontado por EAX/ECX. Entre os sites alcançados:

| Site | Preparação imediatamente observada | Dispatch |
|---|---|---|
| `6605C497` | EAX recebe local `[EBP-8]`; ECX recebe `[EAX]`; EAX é empilhado | `CALL [ECX+8]` |
| `6605C4A7` | EAX recebe local `[EBP-4]`; ECX recebe `[EAX]`; EAX é empilhado | `CALL [ECX+8]` |
| `6605C6A0` | EAX recebe `[EBP-4]`; ECX recebe `[EAX]`; EAX é empilhado | `CALL [ECX+4]` |
| `6605C6AB` | EAX recebe `[EBP-4]`; argumentos imediatos 1 e EAX são empilhados; ECX recebe `[EAX]` | `CALL [ECX+10h]` |
| `6605C723` | EAX recebe local `[EBP-8]`; ECX recebe `[EAX]`; EAX é empilhado | `CALL [ECX+4]` |
| `6605C753` | EAX recebe local `[EBP-4]`; ECX recebe `[EAX]`; argumentos de saída e literal `0x660307C0` já empilhados | `CALL [ECX]` |
| `6605C767` | EAX recebe `[EBP-8]`; endereço de saída e EAX são empilhados; ECX recebe `[EAX]` | `CALL [ECX+14h]` |
| `6605C78B` | EAX recebe `[EBP-8]`; endereço de saída, zero e EAX são empilhados; ECX recebe `[EAX]` | `CALL [ECX+18h]` |
| `6605C7D4` | EAX recebe local `[EBP-0Ch]`; ECX recebe `[EAX]`; EAX é empilhado | `CALL [ECX+8]` |

O padrão de bytes/disassembly demonstra dispatch por slots relativos à primeira DWORD do objeto local, mas não fornece endereço-alvo em tempo de execução. Os slots `+0`, `+4`, `+8`, `+10h`, `+14h` e `+18h` não foram associados a nomes de métodos, interfaces COM, classes ou contratos de retorno. As duas chamadas `+8` em `6605C497/6605C4A7` usam dois locais distintos; isso não prova que os objetos sejam da mesma classe nem que o método tenha semântica de Release/cleanup. A chamada `+14h` em `6605C767` não deve ser confundida com o campo/callback `+14h` de outras estruturas: a base aqui é a vtable obtida por `[EAX]`, não um campo de objeto diretamente identificado.

A conclusão desta rodada é de inventário de callsites e preparação de argumentos, não resolução dos alvos. Para resolver os destinos seriam necessários os valores concretos dos ponteiros de objeto/vtable no contexto de execução ou uma proveniência estática independente para os objetos locais `[EBP-8]`, `[EBP-4]` e `[EBP-0Ch]`; o presente relatório não os inventa nem executa o binário.


## Revisão adicional — proveniência local dos objetos dispatchados em 0x6605C433

Readback do artefato do run PR `51189370707`:
- Artefato `17602618159`, ZIP de 174.372 bytes.
- SHA-256 local: `534295a8d7806657c8d379298d0b33b5e8ebe3ecea5fb6226647d4bf71ec1c23`.
- O JSON contém o CFG limitado de `0x6605C433` com 319 instruções e 347 arestas (janela intraprocedural; CALLs não são seguidos).

O readback permite avançar além do inventário dos nove slots: os três locais usados como bases de objeto são inicializados e recebem valores em pontos identificáveis do fluxo.

| Local | Origem observada no CFG | Uso posterior | Limite |
|---|---|---|---|
| `[EBP-4]` | Inicializado em zero em `6605C45D`; seu endereço é passado como argumento de saída a `6606FF18` em `6605C568–57C`. | O valor resultante é passado a `6605BD62` (`6605C68A/690`), e depois usado como objeto nos dispatches `6605C6A0`, `6605C6AB` e `6605C753`. | O contrato de `6606FF18` e o tipo concreto do valor retornado não foram resolvidos. |
| `[EBP-8]` | Inicializado em zero em `6605C460`; o endereço é passado como saída em `6605C747–753` ao dispatch de slot `+0`, com literal `0x660307C0`. | O valor gravado é usado como objeto em `6605C767` (slot `+14h`) e `6605C78B` (slot `+18h`). | O dispatch slot `+0` é indireto e seu alvo/contrato permanecem desconhecidos; não nomear o valor produzido. |
| `[EBP-0Ch]` | Inicializado em zero em `6605C466`; seu endereço é passado a `6605BED3` em `6605C63E–650`. No ramo alternativo, recebe EAX em `6605C71D`. | O valor é lido em `6605C66E` para campo `[objeto+70h]`; no bloco de saída `6605C7C2–7D4`, é tratado como objeto e enviado ao slot `+8`. | A proveniência varia por ramo. Não está provado que os dois caminhos produzam a mesma classe/instância. |

Outras relações locais confirmadas:
- `[EBP-4]` é usado como objeto-base nos slots `+4`, `+10h) e `+0`; o slot `+4` ocorre antes do slot `+10h` no mesmo trecho de sucesso (`6605C69A–6AB`).
- O objeto obtido em `[EBP-8]` só é consumido após a chamada de slot `+0` em `6605C753`; o retorno HRESULT-like é testado em `6605C755–757`, mas o significado/ABI não foi confirmado.
- O caminho de `[EBP-0Ch]` em `6605C7D4` faz dispatch por slot `+8`; chamá-lo de destrutor/Release seria especulativo.
- `[EBP-10h]` é um local de controle/ponteiro adicional: recebe zero no prólogo, depois recebe EAX em `6605C662), é testado em `6605C4AE) e participa de chamadas auxiliares. Não foi associado a um dos três objetos acima.

**Conclusão:** os nove dispatches não são um conjunto indiferenciado. O CFG distingue pelo menos três locais de objeto e mostra onde seus valores são inicialmente produzidos/recebidos. Isso reduz a ambiguidade de proveniência local, mas ainda não identifica os alvos runtime, contratos de interface, identidade entre objetos ou relação com `child+74h`/receptor do callback `+14h` da outra cadeia. O relatório v37 permanece uma auditoria estática limitada; não houve execução do EXE/DLL.


## Revisão — objeto local [EBP-4] e chamada CoGetClassObject

A expansão do CFG do helper 0x6606FF18 (chamado em 0x6605C57C) e a resolução PE da IAT 0x6600195C identificaram a chamada como ole32!CoGetClassObject. O readback do artefato PR 51190519736 (17603161844, SHA-256 184a97b98237666117d74d39a99280d5a540a993bdd4271a1f338ce618da6fea) confirma também os bytes em 0x660307D0:

01 00 00 00 00 00 00 00 C0 00 00 00 00 00 00 46

Interpretados como GUID little-endian, correspondem a IID_IClassFactory (00000001-0000-0000-C000-000000000046). Portanto, a célula local [EBP-4], passada como quinto argumento de CoGetClassObject, recebe um ponteiro para interface IClassFactory quando a chamada tem sucesso.

### Argumentos e sequência no chamador

Em 0x6605C568–0x6605C57C, a ordem de empilhamento observada corresponde à assinatura x86 de CoGetClassObject(rclsid, dwClsContext, pServerInfo, riid, ppv):

| Argumento | Evidência |
|---|---|
| rclsid | endereço do local [EBP-0F8h], preparado em 6605C573–579 |
| dwClsContext | literal 3 em 6605C579 |
| pServerInfo | literal 0 em 6605C571 |
| riid | endereço 0x660307D0 em 6605C56C |
| ppv | endereço de [EBP-4] em 6605C568 |

A IAT 0x6600195C resolve para ole32.dll!CoGetClassObject. O helper 0x6606FF18 preserva o HRESULT em EBX, trata vários códigos de erro e, no caminho de sucesso, prossegue com processamento adicional. Isso resolve a natureza COM do valor de [EBP-4], mas não identifica por si só o CLSID dinâmico em [EBP-0F8h] nem o destino do callback global usado mais adiante no helper.

### Uso de IClassFactory em 0x6605C433

Depois do retorno de 0x6606FF18, o CFG de 0x6605C433 usa [EBP-4] em dispatches compatíveis com a vtable de IClassFactory/IUnknown:
- 6605C69A–6A0: passa o próprio ponteiro e chama slot +4, correspondente a IUnknown::AddRef.
- 6605C6A3–6AB: passa TRUE e o próprio ponteiro, chamando slot +10h, correspondente a IClassFactory::LockServer.
- 6605C747–753: chama slot +0 com o IID armazenado em 0x660307C0 e uma célula de saída [EBP-8]; slot +0 é IUnknown::QueryInterface.

A chamada QueryInterface explica estruturalmente a origem do segundo objeto local [EBP-8]: ele é o ponteiro de interface retornado pela consulta, caso bem-sucedida. Seus dispatches posteriores em +14h e +18h pertencem à interface consultada, não à vtable de IClassFactory. A identidade dessa segunda interface depende da decodificação do IID em 0x660307C0, capturado pelo validador em uma etapa subsequente.

### Registro do par em helper auxiliar

Em 6605C68A–691, o chamador passa o valor de [EBP-4] e o valor de [EBP-10h] a 0x6605BD62. O CFG desse helper mostra:
- consulta/obtenção de estado global por 0x66005887;
- chamada auxiliar 0x6600C194 com os dois valores;
- manutenção de buffer global com campos em +4E4h, +4E8h e +4ECh;
- alocação/reallocação por IATs HeapAlloc, HeapReAlloc e HeapFree;
- gravação de dois DWORDs por entrada, primeiro o argumento de [EBP+8] e depois o de [EBP+0Ch], com incremento do contador.

Isso sustenta apenas uma estrutura global de registros de pares e sua política de crescimento. Não atribuir nome de registro, finalidade de cache, ownership ou lifetime COM sem resolver 0x6600C194 e os consumidores do buffer.

**Conclusão:** [EBP-4] está agora identificado como IClassFactory* produzido por CoGetClassObject; [EBP-8] é estruturalmente a saída de QueryInterface dessa fábrica. Esse é um avanço verificável na cadeia de objetos. Ainda não se prova que [EBP-8], o objeto de [EBP-0Ch], [ECX+24h] do terceiro produtor, child+74h e o receptor do callback +14h sejam a mesma interface/instância. Nenhum binário foi executado.


## Readback do IID solicitado por QueryInterface

O artefato PR do commit 345afd5b0f68fd19b15e30451019d25cecfc123d (run 51190644802; artefato 17603083746; SHA-256 cd1f9dc8615bd5487de7ed35d7c7921179e274ea3407dbf74149ec211c7060df) confirmou os 16 bytes no endereço 0x660307C0:

8F B2 96 B1 B4 BA 1A 10 B6 9C 00 AA 00 34 1D 07

A representação GUID little-endian é B196B28F-BAB4-101A-B69C-00AA00341D07. É um IID específico, distinto de IID_IClassFactory; nesta etapa não foi encontrado contrato/typelib que permita atribuir um nome ou métodos à interface. A origem de [EBP-8] está assim delimitada: é a saída de IUnknown::QueryInterface solicitando exatamente esse IID. Os dispatches +14h e +18h observados depois pertencem a essa interface consultada, mas seus nomes e assinaturas continuam em aberto.


## Revisão — contrato IClassFactory2 e caminho de licenciamento

O CFG e os bytes de 0x6605C433 agora confirmam o contrato padrão de IClassFactory2, sem depender de inferência por nomes locais:

1. QueryInterface em 0x6605C753 solicita IID_IClassFactory2 (GUID B196B28F-BAB4-101A-B69C-00AA00341D07) e grava a interface em [EBP-8].
2. GetLicInfo é chamado pelo slot +14h em 0x6605C767, com endereço [EBP-2Ch] como LICINFO*. O código testa [EBP-28h], que corresponde ao segundo DWORD do LICINFO, fRuntimeKeyAvail.
3. Quando esse indicador é diferente de zero, RequestLicKey é chamado pelo slot +18h em 0x6605C78B, com dwReserved=0 e endereço [EBP-18h] como BSTR* de saída.
4. O BSTR retornado é passado à IAT 0x660019D4 (OLEAUT32 ordinal #7) e depois à IAT 0x660019E8 (OLEAUT32 ordinal #6, SysFreeString). O fluxo observado calcula/consulta o comprimento e libera o BSTR; não há leitura textual, cópia para arquivo, persistência ou emissão do conteúdo da chave no relatório.

O artefato do CI run 51190915657 (commit d7c73b6f57257360c8be3cd8d8e43cb4172c0fee; artefato 17601294404; SHA-256 5dd6d1115669243044fa82e3428010440c31a506c4d98314c86f773170ad0b40) confirma:
- 0x6600195C = ole32!CoGetClassObject;
- 0x660019D4 = OLEAUT32 ordinal #7;
- 0x660019E8 = OLEAUT32 ordinal #6;
- os três dispatches e as respectivas preparações de argumentos, em CFG limitado com bytes assertados.

**Limite importante:** esse fluxo comprova uma negociação de licença COM por IClassFactory2. Ele não prova que a chave BSTR seja a “senha do mês” do aplicativo, nem autoriza inferir ou gerar seu conteúdo. O trabalho fica restrito ao contrato da interface, às condições de chamada e ao ciclo de vida observável (saída BSTR seguida de consulta de comprimento/liberação). Não recuperar, imprimir, persistir ou reconstruir o valor da chave.


## Correlação com a fábrica MSDERUN já documentada

A tabela existente DE_MSDERUN_FACTORY_VTABLE.csv e REVISAO_DE_MSDERUN_FACTORY.md descreve uma fábrica MSDERUN com a sequência de slots IUnknown (+0/+4/+8), IClassFactory (+0Ch/+10h) e IClassFactory2 (+14h/+18h/+1Ch). Isso é coerente com os dispatches observados em 0x6605C433 e com o IID_IClassFactory2 decodificado em 0x660307C0.

A tabela DE_OLEAUT32_IMPORTS.csv também resolve 0x660019D4 como OLEAUT32 ordinal #7 = SysStringLen, e 0x660019E8 como ordinal #6 = SysFreeString. Assim, o caminho posterior a RequestLicKey consulta o comprimento do BSTR e depois o libera.

**Não promover a correlação a identidade comprovada:** a documentação da fábrica MSDERUN descreve uma implementação que suporta IClassFactory2, mas ainda não foi demonstrado que o CLSID dinâmico preparado em [EBP-0F8h] neste chamador seja o CLSID DataEnvironment 3D5C6BF2-69A3-11D0-B393-00A0C9055D8E, nem que o objeto retornado seja a mesma instância da cadeia descriptor/child+74h. A próxima etapa estática permitida é rastrear a origem dos 16 bytes do CLSID em [EBP-0F8h] até o produtor de metadados, sem consultar RequestLicKey além do contrato e sem coletar o BSTR.
