# AUD-887 — Correlação do registro tipo 6: produtor, lista de contexto e consumidor
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Binary: bundled `MSVBVM60.DLL`, SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
ImageBase: `0x66000000`

## 1. Escopo

Refina AUD-886 com a cadeia de construção da lista e o caminho de resolução do contexto usado pelo consumidor. Desmontagem estática com Capstone 5.0.7/pefile 2024.8.26. Não houve execução do binário.

## 2. Produtor da entrada e lista encadeada

A sequência de chamada em `6606DF91`:
- recebe o objeto parser em ECX e preserva-o em EBX;
- chama `66050C2A` com EBX;
- guarda o resultado em `parser+0x18`;
- continua a interpretar o registro descritor.

Em `66050C2A`:
- aloca `0xA0` bytes mais o prefixo de alocação;
- instala vtable `0x66028AE4`;
- grava o objeto parser recebido em `entry+0x7C`;
- carrega `parser+0x10` e trata esse valor como o objeto de contexto;
- insere a entrada no início da lista cujo head está em `context+0x2C`;
- grava o antigo head em `entry+0x78`.

O parser copia os 16 bytes do primeiro GUID do registro para `entry+0x44` a `entry+0x50` em `6606E00D–6606E012`. Para o registro tipo 6, grava em `entry+0x74` o resultado do lookup de CLSID/categoria 0x20.

## 3. Consumidor da lista

Em `66068D85`, o consumidor:
- recebe uma estrutura de requisição;
- obtém a chave de contexto em `request+0x14`;
- chama `66007907` para resolver um objeto de contexto associado a essa chave;
- se a resolução retorna objeto, lê `context+0x2C`;
- percorre a lista por `entry+0x78`;
- compara quatro DWORDs em `entry+0x44,+0x48,+0x4C,+0x50` com o GUID da requisição;
- quando coincidem, chama `66068EFE` com o nó e a requisição.

Em `66068EFE`, o nó é o primeiro argumento, a requisição o segundo. A função consulta `node+0x74` e verifica `byte [vtable+0x37] == 0x20`. Se o bit 1 do DWORD de flags `request+0x28` estiver definido, usa o wrapper em `node+0x7C` e chama `6606E3BC` para a via de ativação COM. Em sucesso, guarda o nó em `request+0x24`.

## 4. Resolução do objeto de contexto: o que está provado

`66007907`:
- recebe a chave de `request+0x14`;
- consulta o estado global em `0x6610E470`;
- usa o objeto acessível por `0x6610E460+8`;
- compara a chave com `[candidate+0x1C]`;
- retorna o objeto correspondente, ou null.

Assim, o consumidor não percorre uma lista arbitrária: percorre `+0x2C` do objeto de contexto resolvido por uma chave associada ao request. Isso explica o contrato do lookup contextual.

A inicialização `66007BDA` chama `66007C30` para criar o contexto e depois chama `66008D68(header, context)`. `66008D68` escreve `context+0x94 = header+0x2C`. O parser wrapper recebe esse mesmo parâmetro de contexto por meio da factory selector-7, e o produtor `66050C2A` usa `parser+0x10` como base da lista `+0x2C`.

## 5. Limite de identidade ainda aberto

O caminho `66007907` comprova que o consumidor resolve um objeto por chave e percorre seu `+0x2C`. O caminho `66050C2A` comprova que o produtor insere entradas na lista `+0x2C` do objeto referenciado por `parser+0x10`. O caminho de inicialização comprova que o objeto criado em `66007C30` é passado a `66008D68` e daí ao parser.

Ainda falta demonstrar diretamente que:
1. o objeto retornado por `66007907` é o mesmo endereço recebido por `66008D68` e armazenado em `parser+0x10`;
2. a chave `request+0x14` corresponde ao identificador `context+0x1C` da instância criada;
3. não existe uma camada de proxy/manager que reencaminhe para um objeto de contexto diferente, embora estruturalmente equivalente.

Por isso, a relação produtor/consumidor está **fortemente correlacionada por contrato e offsets**, mas não deve ser descrita como igualdade de ponteiro fechada até rastrear a publicação/registro do objeto em `0x6610E460+8`.

## 6. Relação com a ativação COM

A cadeia de AUD-886 permanece válida:
- o candidato encontrado no lookup do descritor é armazenado em `entry+0x74`;
- o consumidor verifica o marcador 0x20 no vtable;
- sob o bit de ativação, `6606E3BC` usa `candidate+4` como base para obter o CLSID em `+0x84`;
- `6606FF18` chama `ole32!CoGetClassObject` com CLSCTX=1, IID_IClassFactory e output pointer;
- em seguida há caminhos IClassFactory/IClassFactory2 para obter IUnknown;
- a interface final é publicada no contexto global em `+0xEBC`.

O CLSID aninhado em `[candidate+4]+0x84` ainda não foi comparado byte-a-byte com o CLSID do descritor `0040D8FC+0x30`. Não afirmar que são iguais.

## 7. Estado do projeto

Esta auditoria não promove callsites DSX, não recupera corpo VB6 e não altera os objetivos 6/7. Os números do roadmap permanecem 34 comandos inventariados e 23 pendentes. O próximo alvo de prova é o caminho que publica/resolve o objeto de contexto no holder global `0x6610E460+8`, e a origem da chave `request+0x14`.


## 8. Refinamento da chave do contexto

A ABI da criação de contexto permite identificar o campo de chave:
- `66007BDA` encaminha o terceiro argumento recebido para `66007C30`;
- após salvar os registradores, `66007C30` lê esse terceiro argumento em `[ESP+0x18]` e grava o valor em `context+0x1C` (`66007CC1–66007CD8`);
- o mesmo construtor grava o header em `context+0x10` e devolve o ponteiro de contexto pelo primeiro argumento (out-parameter);
- o consumidor `66068D85` passa `request+0x14` para `66007907`;
- `66007907` compara esse valor com `[candidate+0x1C]` e retorna o candidato correspondente.

Portanto, o campo comparado no resolver é precisamente o offset usado pelo construtor como chave do contexto. O valor de request+0x14 é usado como chave de resolução, mas sua origem no caller `660CAA50` ainda precisa ser rastreada até a mesma chave fornecida a `66007BDA`.

## 9. Entrada de dispatch do consumidor

A tabela de ponteiros em `0x6610EC78–0x6610ECA8` contém `0x66068D85` em `0x6610ECA4`. Há também um caller E8 em `0x660CAA50`. Assim, o método possui ao menos um caminho de chamada direta e uma referência em tabela de dispatch; o chamador constrói um request local em `[EBP-0x44]` e o passa por endereço.

Isso delimita o próximo ponto: rastrear a escrita de `request+0x14` no construtor/serializador desse request, e a publicação do objeto de contexto no holder global consultado por `66007907`. A correspondência de offset +1C já está provada, a identidade de instância ainda não.
