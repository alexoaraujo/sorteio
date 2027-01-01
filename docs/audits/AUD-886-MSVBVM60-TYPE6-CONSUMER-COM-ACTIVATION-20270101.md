# AUD-886 — Consumidor do registro tipo 6 e ativação COM condicionada
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Runtime: bundled `MSVBVM60.DLL`, SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`, ImageBase `0x66000000`

## 1. Escopo

Continuação de AUD-882/AUD-884/AUD-885. Foram relidos os blocos `66068D85–66068E90`, `66068EFE–66069004`, `6606E3BC–6606E53F`, `6606E581–6606E5AF`, `6606FF18–66070020` e `66008A3F–66008AF6`. A varredura E8 confirmou os chamadores diretos observados. Nenhum binário foi executado.

## 2. Consumidor que procura uma entrada pelos GUIDs

A função iniciada em `66068D85` prepara uma estrutura e chega ao bloco `66068E40`. Nesse bloco:
- obtém um ponteiro de lista por `mov EAX,[EAX+0x2C]`;
- percorre os nós por `mov EAX,[EAX+0x78]`;
- compara quatro DWORDs do nó em `+0x44,+0x48,+0x4C,+0x50` com os quatro DWORDs da chave em ESI;
- quando os quatro DWORDs coincidem, empilha o nó e a estrutura de requisição e chama diretamente `66068EFE` (`66068E7B -> 66068EFE`).

Em `66068EFE`, o primeiro argumento é o nó (ESI) e o segundo é a requisição (EBX). O método lê `node+0x74`, segue seu primeiro ponteiro até a vtable e verifica `byte [vtable+0x37] == 0x20`. Esse marcador é o mesmo valor solicitado pelo lookup do case-6 em `6606DA5B`.

Há compatibilidade estrutural importante: o produtor `66050C2A` grava o argumento do parser em `entry+0x7C`, liga a entrada pelo campo `entry+0x78` e insere a entrada na lista `context+0x2C`; o parser grava em `entry+0x44` os 16 bytes do primeiro GUID do descritor e em `entry+0x74` o resultado do lookup de CLSID. O consumidor percorre nós com exatamente os offsets +44/+78 e consulta +74. Contudo, a origem exata do ponteiro raiz usado em `66068E46` (o EAX fornecido pelo helper anterior) ainda não foi provada igual ao objeto de contexto criado em `66007C30`. Portanto, a identidade entre as duas listas não deve ser afirmada como fechada.

## 3. Ramo de ativação condicionado

Se o nó possui em `node+0x74` um objeto cujo marcador de vtable é `0x20`, `66068EFE` examina o bit 1 do DWORD de flags em `request+0x28`. Quando o bit não está setado, segue o caminho local sem ativação. Quando está setado:
- carrega o wrapper associado pelo campo `node+0x7C`;
- passa `request+0x0C` e um out-parameter para `6606E3BC` (`66068F65 -> 6606E3BC`);
- em sucesso, consome a interface retornada e grava o nó em `request+0x24`.

## 4. Contrato COM observado em 6606E3BC

A desmontagem e a tabela de imports confirmam que `6606FF18` chama `ole32!CoGetClassObject` via IAT `0x6600195C`. O ramo em `6606E3BC`:
1. Obtém o registro associado por `wrapper+0x18`, lê `entry+0x74` e alcança uma estrutura aninhada por `[candidate+4]`.
2. Usa o endereço `[candidate+4]+0x84` como ponteiro de CLSID para `CoGetClassObject`, com CLSCTX=1, reservado zero e IID `IClassFactory` (`00000001-0000-0000-C000-000000000046`).
3. Chama o slot `+0x10` da interface retornada com argumento 1, estruturalmente compatível com `IClassFactory::LockServer(TRUE)`.
4. Se o campo `candidate+0x94` for não nulo, consulta `IClassFactory2` (IID `B196B28F-BAB4-101A-B69C-00AA00341D07`) e chama slot `+0x1C`; caso contrário, chama slot `+0x0C` de `IClassFactory`. Ambos os ramos solicitam IID_IUnknown (`00000000-0000-0000-C000-000000000046`).
5. Recupera o contexto global e grava a interface IUnknown de saída em `context+0xEBC` (`6606E520–6606E52B`). Se não conseguir obter o contexto global, libera a interface e retorna E_FAIL.

Os nomes LockServer/CreateInstance/CreateInstanceLic derivam dos IIDs e offsets de vtable COM. Não há execução dinâmica.

## 5. Distinção crítica: chave do lookup versus CLSID passado a CoGetClassObject

O lookup do case-6 compara o GUID pedido com os quatro DWORDs em `candidate+0x84` e testa o marcador `0x20`. Mais tarde, `6606E3BC` usa o endereço `[candidate+4]+0x84` como argumento CLSID de `CoGetClassObject`. São bases de endereçamento diferentes. Não foi provado que o CLSID aninhado seja idêntico ao GUID que selecionou o candidato; não colapsar esses campos nem afirmar que a classe ativada é necessariamente a mesma CLSID do descritor até resolver o objeto aninhado.

## 6. Relação com a cadeia do descritor

AUD-885 provou que o registro `0040D8FC` tem tipo 6 e que seu campo `+0x30` (`3D5C6BF2-69A3-11D0-B393-00A0C9055D8E`) é a chave entregue ao lookup de categoria `0x20`. AUD-886 mostra um consumidor separado que consulta nós pelo primeiro GUID do registro, verifica o objeto guardado em `+0x74` e, sob flags, segue uma cadeia COM de CoGetClassObject até IUnknown.

A ligação entre o resultado de AUD-885 e o nó consumido em AUD-886 é fortemente compatível pelos offsets, mas a igualdade do ponteiro raiz/lista e a identidade do CLSID aninhado ainda são pendências explícitas.

## 7. Estado e limites

- Confirmado estaticamente: caller direto `66068E7B -> 66068EFE`; verificação do marcador `0x20`; gate de flag; chamada a `CoGetClassObject`; caminhos IClassFactory/IClassFactory2; saída IUnknown em `context+0xEBC`.
- Ainda não confirmado: que a lista consultada por `66068E40` seja a mesma lista populada pelo contexto do parser; que o CLSID aninhado em `[candidate+4]+0x84` seja igual ao CLSID do descritor; identidade pública do objeto IUnknown; execução pelo processo original.
- Não cria novo callsite DSX nem promove corpo VB6. Objetivos 6/7 continuam abertos e os 23 comandos DSX pendentes não mudam.

## 8. Próxima análise

1. Seguir a origem do EAX/raiz de lista usado em `66068E46` e demonstrar ou refutar identidade com o contexto `66007C30`.
2. Resolver quem produz o objeto apontado por `candidate+4` e comparar os 16 bytes em `[candidate+4]+0x84` com a chave do descritor.
3. Seguir o IUnknown publicado em `context+0xEBC` até o consumidor e a interface pública, sem inferir o DataEnvironment apenas pelo CLSID.
