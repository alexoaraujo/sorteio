# REV32-BD — objeto sink, vtable e IID efetivamente suportados

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50227476969](https://github.com/alexoaraujo/sorteio/actions/runs/50227476969)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17196476001`
- SHA-256 do ZIP: `0a97f2cc7e78a6bef7a2f62cde41cc84a5663c85f1739c213b894401e77937da`
- Endereços dirigidos: 88
- Pseudocódigos: 87; um endereço (`0x660C9B4`) não é entrada de função nem instrução inicializável no listing atual.
- Referências cruzadas: 588.

## 2. IID e vtable do sink

O construtor `0x660C4AE1` zera o contador de referências e grava `0x6602E700` como vtable. O dump da vtable contém quatro entradas:

| Slot | Endereço | Contrato |
|---:|---|---|
| `+0x00` | `0x660C4AF5` | QueryInterface |
| `+0x04` | `0x66006E10` | AddRef: incrementa DWORD em `object+4` |
| `+0x08` | `0x660C4B47` | Release: decrementa refcount e chama destrutor em zero |
| `+0x0C` | `0x660C4B86` | callback de evento: `GetAsyncKeyState(3)`, grava bit 0 no ponteiro de saída |

O QueryInterface de `0x660C4AF5` compara 16 bytes e aceita:
- IID em `0x66029190`: `000000B2-0000-0010-8000-00AA006D2EA4`;
- IID_IUnknown em `0x6601A0F0`: `00000000-0000-0000-C000-000000000046`.

Para outros IIDs, retorna `E_NOINTERFACE`. Isso confirma o IID implementado pelo objeto sink; não é o IID privado EVENT_SINK `DF0B3D60-548F-101B-8E65-082B2BD11904`.

O método `0x660C4B86` chama `GetAsyncKeyState(VK_CANCEL=3)` e escreve o bit de estado no endereço recebido. O contrato observado é um único método customizado após IUnknown; não foi atribuído um nome simbólico ao método.

## 3. Diferença entre IID de conexão e IID do sink

O connection point de `0x660C410F` é localizado com IID:

`000000B0-0000-0010-8000-00AA006D2EA4` (`0x66029180`).

O objeto sink criado por `0x660C4AE1` implementa:

`000000B2-0000-0010-8000-00AA006D2EA4` (`0x66029190`).

Os IIDs diferem no campo Data1 (`B0` versus `B2`). O runtime passa o ponteiro IUnknown desse sink a `IConnectionPoint::Advise`, mas o QueryInterface do sink não aceita o IID B0. Portanto, não se deve afirmar que o sink implementa o IID de outgoing connection point. A conexão depende do comportamento específico do provider/connection point ou de um contrato intermediário ainda não recuperado. Essa diferença é um limite importante e deve ser resolvida examinando a implementação do provider.

## 4. Callers e seleção das origens

Os callers diretos de `0x660C410F` são `0x660C3C49` e `0x660C3E03`. Eles:
- verificam se os pares connection-point/cookie já estão preenchidos;
- criam/obtêm objetos de origem por `0x6606FF18`, usando CLSIDs/IIDs do runtime;
- selecionam objetos armazenados em `context+0x50`, `+0x54`, `+0x58` ou `+0x5C`;
- chamam `0x660C410F` para efetuar Advise no par de origem correspondente.

O caminho é um binder de eventos de objetos de serviço do runtime. Ainda não há evidência de que esses objetos sejam os controles da tela de bingo ou os seis callbacks Click já mapeados.

## 5. Comparação com os outros sinks do runtime

| Família | IID | Estado |
|---|---|---|
| Sink de `0x660C4AE1` | `000000B2-0000-0010-8000-00AA006D2EA4` | vtable de 4 slots e callback GetAsyncKeyState recuperados |
| Connection point `0x660C410F` | outgoing IID `000000B0-0000-0010-8000-00AA006D2EA4` | Advise/Unadvise e cookies recuperados; incompatibilidade de IID ainda sem explicação |
| EVENT_SINK privado | `DF0B3D60-548F-101B-8E65-082B2BD11904` | descritor/callbacks do projeto REV32-AC |
| PropertyNotifySink | IID em `0x66030760` | caminho de advise independente em `0x6605373D` |

A presença de QueryInterface/AddRef/Release em todos esses caminhos não os torna o mesmo objeto. Os IIDs e vtables mostram contratos diferentes.

## 6. Testes, limitações e estado

**PASS**
- 87/88 funções dirigidas exportadas; uma das 88 posições era endereço interno sem função reconhecida;
- vtable de 4 slots recuperada;
- QI confirma IID B2 e IUnknown;
- AddRef/Release e callback de GetAsyncKeyState confirmados;
- callers de setup identificados;
- diferença entre outgoing IID B0 e IID do sink B2 documentada.

**PENDENTE**
- identificar a implementação do provider que aceita o sink B2 para o connection point B0;
- recuperar o contrato dos métodos de vtable do objeto fonte e do provider;
- descobrir se esse binder é usado por algum controle do Sorteio ou só por objetos de serviço do runtime;
- fechar o vínculo ou exclusão com os seis callbacks Click e o EVENT_SINK privado.

**NÃO EXECUTADO:** ativação COM, registro, runtime original, SQL Server ou execução do Sorteio.

**Estado REV32-BD: PARCIAL; vtable do sink e IID implementado confirmados, incompatibilidade com outgoing IID ainda pendente.**

## 7. Próximo marco — REV32-BE

1. analisar o provider criado pelos callers `0x660C3C49` e `0x660C3E03`;
2. resolver a discrepância B0/B2 no Advise;
3. rastrear quem chama o método `0x660C4B86` e com qual estrutura de argumentos;
4. recuperar os contratos dos métodos de origem usados nos slots `+0x30`, `+0x3C`, `+0x78` e `+0x84`;
5. comparar o sink runtime com o adaptador EVENT_SINK do projeto sem inferir equivalência.
