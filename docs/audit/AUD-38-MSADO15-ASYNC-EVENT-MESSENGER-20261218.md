# AUD-38 — MSADO15 / REV32-BR-R32: mensageria e entrega de eventos assíncronos

**Data:** 2026-12-18  
**Escopo:** rastreamento estático do mecanismo de eventos assíncronos em MSADO15.DLL.  
**Artefato:** MSADO15.DLL, SHA-256 `754d488ff976343d4dd102b785a4274666c58c837e0bec84ca8f507d47527726`.  
**Base:** pseudocódigo Ghidra 12.2 do artefato REA `rea-msado15-rev32-br-50333963067-1`.  
**Limite:** nenhuma janela foi criada e nenhum evento COM foi disparado; análise apenas estática.

## 1. Janela oculta e mensagem privada

`FUN_1f469254` e `FUN_1f468fe9` registram a classe de janela `ADODB_AsyncEventMessenger` e criam uma janela oculta 1×1. O objeto de controle armazena:
- HWND em `this+0x14`;
- thread proprietária em `this+0x10`;
- flag de classe registrada em `this+0x18`.

A rotina de encerramento `FUN_1f44c100` / `FUN_1f44c6b4` só destrói a janela e remove a classe se a chamada estiver na thread proprietária.

O procedimento `FUN_1f49b9ec` trata especialmente a mensagem `0x2001` (WM_USER + 1). Para outros códigos encaminha a mensagem a `DefWindowProcA`.

## 2. Pacote de evento e despacho

O payload de `WM_USER+1` é um pacote de 0xB0 bytes criado por `FUN_1f463b0e`. A preparação:
- copia o bloco inicial de 0x80 bytes do contexto do evento;
- transfere referências a objetos COM auxiliares e contagem de argumentos;
- guarda um campo de estado/índice de evento em `packet+0xA8);
- duplica referências COM com AddRef para preservar a vida útil durante o despacho.

Ao receber a mensagem, `FUN_1f49b9ec` consulta o índice do evento em `packet[0x20]):
- índices menores que 9 são encaminhados a `FUN_1f467b52`;
- índices 9 ou maiores são encaminhados a `FUN_1f4901d9`.

Depois executa `FUN_1f49ba51` e libera o pacote com `mpFree`.

## 3. Filtro de assinantes e máscaras de evento

`FUN_1f467b52` e `FUN_1f4901d9` percorrem a coleção de assinantes do objeto. Para cada entrada:
- obtêm o bit correspondente ao índice do evento no vetor de máscara iniciado no offset `+0x14` do registro de assinante;
- ignoram entradas nulas ou que não assinam aquele evento;
- invocam o despachante correspondente (`FUN_1f469075` ou `FUN_1f49033a`);
- atualizam o contador de assinantes restantes e tratam retorno negativo/estado 4 ou 5.

As duas rotinas têm estrutura paralela, mas separam duas famílias de eventos pelo limiar 9. Os nomes simbólicos dos eventos individuais não foram reconstruídos nesta rodada.

## 4. Direto na thread ou PostMessage

`FUN_1f469075` e `FUN_1f49033a` comparam a thread atual com:
- a thread proprietária do objeto/assinante;
- a thread proprietária da janela de mensageria.

Quando o despacho pode ocorrer na thread atual, chamam diretamente o callback (ou a interface de evento). Quando a thread é diferente, alocam um pacote de 0xB0 bytes, copiam o contexto e chamam:

`PostMessageA(hwnd, 0x2001, 0, packet)`.

Esse é o elo estático entre a detecção de thread diferente e a fila de mensagens da janela oculta. Não se deve generalizar para todos os eventos ADO nem afirmar que a chamada PostMessage garante entrega; ela apenas agenda a mensagem na fila da thread de destino.

## 5. Loop de mensagens e espera

`FUN_1f4955e1(handle)` combina:
- `MsgWaitForMultipleObjects(1, &handle, FALSE, INFINITE, QS_ALLINPUT)`;
- `PeekMessageA`;
- `TranslateMessage`;
- `DispatchMessageA`;
- `WaitForSingleObject(handle, 0)`.

O loop processa mensagens da thread enquanto aguarda o handle sinalizar. Se o handle fica sinalizado, retorna 1; em condição de espera diferente, retorna 0. Isso fornece o mecanismo de bombeamento de mensagens necessário para a entrega do evento assíncrono na thread apropriada.

## 6. Liberação do pacote

`FUN_1f49ba51` percorre os argumentos do pacote. Para registros cujo campo VARTYPE é `0x000D` (VT_UNKNOWN) e cujo ponteiro é não nulo, chama o método de liberação COM (slot 2 / Release). Depois chama `FUN_1f463a0d`, que libera o descritor de argumentos e as referências COM auxiliares retidas no pacote.

`FUN_1f463b0e` executa AddRef nas referências transferidas. O par AddRef/Release confirma o cuidado de lifetime do pacote assíncrono.

## 7. Fluxo resumido

```text
evento / assinante
  -> verifica thread proprietária
  -> mesma thread: callback direto
  -> thread diferente: copia pacote 0xB0
       -> PostMessage(hwnd, WM_USER+1, packet)
       -> FUN_1f49b9ec
       -> roteia por índice < 9 / >= 9
       -> percorre assinantes e máscaras
       -> libera VT_UNKNOWN e pacote
```

## 8. Pendências

1. Nomear os eventos individuais e seus índices por correlação com interfaces e typeinfo.
2. Resolver a identidade das duas famílias de callback e as interfaces chamadas em cada uma.
3. Rastrear quem bombeia `FUN_1f4955e1` e quais handles controlam o fim da espera.
4. Relacionar as interfaces de eventos com `ConnectionEvents` e `RecordsetEvents` encontradas na typelib, sem assumir equivalência apenas pelos nomes de strings.
5. Determinar se o caminho `FUN_1f4901d9` representa outra família de objeto ou somente outro conjunto de eventos.

Nenhuma execução COM, janela ou callback foi acionada para produzir este relatório.
