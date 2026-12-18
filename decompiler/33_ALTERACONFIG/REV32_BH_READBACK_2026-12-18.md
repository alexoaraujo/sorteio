# REV32-BH — abertura DAO e conexão do event sink

Data: 2026-12-18  
Branch: decompiler  
Runtime: MSVBVM60.DLL  
SHA-256: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e

## 1. Execução e cobertura

- Workflow final: https://github.com/alexoaraujo/sorteio/actions/runs/50324517271
- Run: 50324517271; job: 155235765173; conclusão: success.
- Artefato: 17239785365; nome: msvbvm60-rev32-bh-50324517271-1.
- SHA-256 do ZIP: dc7d1c0f292b74e9c1bf23db0085d5ef1be0c3dc7f09a3136875eda5c7b85e03.
- Projeto Ghidra histórico restaurado e verificado; leitura estática em cópia de trabalho.
- 29 alvos dirigidos; 27 já reconhecidos pelo FunctionManager; dois endereços de código foram recuperados a partir dos ponteiros da vtable.
- 44 pseudocódigos exportados no total, incluindo callers e helpers de suporte.
- 304 referências exportadas; 305 instruções/callsites registrados.
- 14 regiões de interface/dados lidas; vtable do sink recuperada com 4 slots.

## 2. GUIDs COM confirmados

| Endereço | GUID | Identificação | Uso |
|---|---|---|---|
| 0x6601A0F0 | {00000000-0000-0000-C000-000000000046} | IID_IUnknown | QueryInterface no sink antes de Advise |
| 0x66030780 | {B196B284-BAB4-101A-B69C-00AA00341D07} | IID_IConnectionPointContainer | QueryInterface no objeto Database |
| 0x660307C0 | {B196B28F-BAB4-101A-B69C-00AA00341D07} | IID_IClassFactory2 | criação licenciada DAO |
| 0x660307D0 | {00000001-0000-0000-C000-000000000046} | IID_IClassFactory | CoGetClassObject |
| 0x66029180 | {000000B0-0000-0010-8000-00AA006D2EA4} | IID passado a FindConnectionPoint | interface de conexão solicitada |
| 0x66029190 | {000000B2-0000-0010-8000-00AA006D2EA4} | IID aceito pelo QueryInterface do sink | interface implementada pelo sink |

A distinção entre 0x66029180 e 0x66029190 é importante: são dois GUIDs diferentes. O código chama FindConnectionPoint com o primeiro, mas o QueryInterface do sink aceita o segundo. A relação entre esses dois identificadores ainda não está explicada.

## 3. Vtable do sink em 0x6602E700

A vtable contém quatro entradas:

| Slot | Endereço | Função recuperada | Papel |
|---:|---|---|---|
| 0 | 0x660C4AF5 | FUN_660C4AF5 | QueryInterface |
| 1 | 0x66006E10 | FUN_66006E10 | AddRef |
| 2 | 0x660C4B47 | REV32_BH_SINK_660C4B47 | Release |
| 3 | 0x660C4B86 | REV32_BH_SINK_660C4B86 | callback |

O objeto é inicializado por FUN_660C4AE1, que grava o ponteiro da vtable em offset 0 e zera o contador em offset +4.

### QueryInterface

FUN_660C4AF5:
- rejeita ponteiro de saída nulo com E_INVALIDARG;
- aceita IID_IUnknown (GUID zero/C000...0046) e o IID em 0x66029190;
- para IID não reconhecido, zera o ponteiro de saída e retorna E_NOINTERFACE;
- no sucesso, devolve o próprio objeto e incrementa o contador via slot AddRef.

### AddRef e Release

- FUN_66006E10 incrementa o contador em object+4.
- FUN_660C4B47 decrementa o contador em object+4.
- Quando o contador chega a zero, Release chama FUN_660C4B63(1). Essa rotina de destruição ainda precisa de readback dedicado.

### Callback

FUN_660C4B86:
- chama GetAsyncKeyState(3), correspondente a VK_CANCEL;
- lê o bit menos significativo do retorno;
- grava esse bit no endereço de saída recebido na pilha;
- retorna zero.

O comportamento é compatível com uma sondagem de cancelamento por teclado (Ctrl+Break), mas o nome semântico do evento e a relação com o IID B0/B2 ainda não estão provados.

## 4. Criação do Workspace e obtenção do Database — FUN_660C410F

FUN_660C410F é chamado por FUN_660C3C49 e FUN_660C3E03, depois da criação do DAO.DBEngine.35/36.

Fluxo estático:

1. Aloca 0x0C bytes para o objeto sink e inicializa a vtable com FUN_660C4AE1.
2. Chama QueryInterface do sink com IID_IUnknown (0x6601A0F0), obtendo o ponteiro IUnknown que será entregue a Advise.
3. Escolhe o DAO.DBEngine no contexto+0x50 ou contexto+0x54 conforme param_4.
4. Se param_2 != 2, chama o método de vtable +0x84 do DBEngine com os argumentos de workspace:
   - nome: Data1WS;
   - usuário: Admin;
   - senha: BSTR vazio (o literal começa com terminador wide);
   - tipo: 3.
   Depois chama o método +0x78 do Workspace com param_3.
5. Se param_2 == 2, obtém o DefaultWorkspace pelo método +0x3C do DBEngine.
6. Chama Workspace vtable +0x30 com argumentos opcionais e recebe um objeto Database. A operação é compatível com OpenDatabase pelo formato dos argumentos e pelo objeto retornado, mas a associação nominal do slot ainda depende da typelib.
7. Faz QueryInterface do Database para IID_IConnectionPointContainer (0x66030780).
8. Chama FindConnectionPoint (vtable +0x10) com IID 0x66029180.
9. Chama Advise (vtable +0x14) passando o IUnknown do sink e o endereço onde o cookie será gravado.
10. Em caso de sucesso, guarda o cookie e o objeto Database nos slots de contexto descritos abaixo.

## 5. Quatro pares Database/cookie

O método grava um dos quatro pares conforme param_4 e param_2:

| Condição | Cookie Advise | Interface Database |
|---|---|---|
| param_4=0, param_2=2 | context+0x80 | context+0x88 |
| param_4=1, param_2=2 | context+0x84 | context+0x8C |
| param_4=0, param_2!=2 | context+0x98 | context+0x90 |
| param_4=1, param_2!=2 | context+0x9C | context+0x94 |

Isso confirma que o runtime mantém até quatro associações de Database/event sink, separadas por versão/instância do DAO e pelo modo de Workspace selecionado. O código só grava os ponteiros/cookies quando FindConnectionPoint e Advise retornam sucesso.

## 6. Relação com o dispatcher

- FUN_660C3FCD seleciona um dos objetos Database armazenados em context+0x88, +0x8C, +0x90 ou +0x94.
- Em seguida chama um método de vtable +0x58 no objeto selecionado, passando a connection string/propriedades e vários VARIANTs.
- O nome do método +0x58 ainda não está provado; não o rotular como OpenRecordset, Execute ou outro método DAO sem confrontar a interface exata.
- A camada DAO, o Database e o sink estão agora ligados por referências diretas e pelos offsets de contexto; a conexão específica a dbBINGO/SQL Server ainda precisa ser seguida até a chamada de abertura e seus argumentos.

## 7. Unadvise e encerramento do DAO — FUN_660C4494 / FUN_6600AE08

O readback histórico recuperado em REV32-AU já contém FUN_660C4494, chamado duas vezes por FUN_6600AE08 no encerramento do runtime. O fluxo de Unadvise fica assim confirmado:

1. FUN_660C4494 percorre os quatro slots Database em context+0x88, +0x8C, +0x90 e +0x94, selecionando o cookie correspondente em +0x80, +0x84, +0x98 ou +0x9C.
2. Zera o slot do Database antes de liberar a associação.
3. Consulta o Database para IID_IConnectionPointContainer (0x66030780) e libera a referência Database mantida no contexto.
4. Chama FindConnectionPoint com o mesmo IID B0 em 0x66029180.
5. Chama o slot vtable +0x18 da IConnectionPoint, correspondente a Unadvise, passando o cookie.
6. Libera o IConnectionPoint e o IConnectionPointContainer.

FUN_6600AE08, no encerramento do contexto, chama FUN_660C4494 antes de liberar o DAO.DBEngine mantido em context+0x50 e context+0x54 e zerar esses campos. Assim, o ciclo Database → FindConnectionPoint → Advise → cookie → Unadvise → Release do Database/DAO DBEngine está documentado estaticamente. O destrutor do objeto sink, FUN_660C4B63, ainda precisa ser recuperado.

## 8. Divergência B0/B2 — pendência explícita

O readback confirma:
- FindConnectionPoint recebe IID B0 em 0x66029180.
- O QueryInterface do sink aceita IID B2 em 0x66029190 e IID_IUnknown.
- O sink é passado a Advise como IUnknown.

Pelo contrato COM convencional, o sink precisa implementar a interface de saída solicitada pelo connection point. A diferença B0/B2 pode indicar uma particularidade do provider/typelib, um segundo nível de interface ou uma associação que ainda não foi interpretada. Não é correto declarar que a assinatura do evento está totalmente fechada até recuperar GetConnectionInterface do ponto de conexão e verificar o IID esperado pelo Advise. Nenhuma ativação COM foi feita para testar essa relação.

## 9. Testes e limites

**PASS**
- restauração do projeto Ghidra pinado;
- 29 alvos catalogados;
- 44 pseudocódigos exportados;
- quatro slots da vtable recuperados;
- QueryInterface, AddRef, Release e callback de cancelamento reconstruídos;
- cadeia DBEngine → Workspace → Database → IConnectionPointContainer → FindConnectionPoint → Advise documentada;
- cookies e objetos Database localizados nos quatro slots de contexto.

**Não executado**
- ativação COM/DAO;
- chamada real a CreateWorkspace/OpenDatabase/FindConnectionPoint/Advise;
- consulta ao Registro do Windows;
- conexão ODBC ou SQL Server;
- execução do binário original.

Estado REV32-BH: PARCIAL, com a cadeia de criação de Database e tentativa de assinatura do sink confirmadas estaticamente; identidade B0/B2 e destrutor do sink pendentes.

## 10. Próximo marco — REV32-BI

1. decompilar FUN_660C4B63 e fechar a destruição do sink/refcount;
2. localizar todos os usos de IID B0 e B2 e recuperar o GetConnectionInterface da connection point para explicar a diferença entre o IID de FindConnectionPoint e o IID aceito pelo sink;
3. identificar a typelib/contrato dos slots DAO DBEngine +0x84/+0x3C, Workspace +0x30/+0x78 e Database +0x58;
4. rastrear o método +0x58 e os argumentos até a operação que consome a connection string;
5. provar se o prefixo ODBC leva a ODBCDirect/SQL Server ou a outro caminho DAO/Jet;
6. validar todos os caminhos de erro e fechamento contra o Unadvise já recuperado em FUN_660C4494.

