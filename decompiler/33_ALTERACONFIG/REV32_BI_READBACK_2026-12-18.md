# REV32-BI — destruição do sink, Unadvise e auditoria dos IIDs

Data: 2026-12-18  
Branch: decompiler  
Runtime: MSVBVM60.DLL  
SHA-256: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e

## 1. Execução e cobertura

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50325340450
- Run: 50325340450; job: 155238628654; conclusão: success.
- Artefato: 17238059733; nome: msvbvm60-rev32-bi-50325340450-1.
- SHA-256 do ZIP: b355ffaefc047e970e6b6a3eb5b4db62ce9a81e462fa8c60fafe9ff3fa5a5bbc.
- Projeto Ghidra histórico restaurado e verificado; leitura estática em cópia de trabalho.
- 13 alvos dirigidos; 24 pseudocódigos exportados incluindo callers/helpers.
- 228 referências exportadas; 7 callsites relevantes de FindConnectionPoint, Advise, Unadvise e QueryInterface.
- 9 blocos GUID/IID decodificados.

## 2. Destruição do sink — FUN_660C4AEE / FUN_660C4B63

A função de Release do sink é FUN_660C4B47. Ela decrementa o contador de referências em object+4 e, quando chega a zero, chama FUN_660C4B63(1).

FUN_660C4B63:
1. chama FUN_660C4AEE;
2. se o bit 0 do parâmetro de destruição está ativo, executa HeapFree sobre o bloco base do objeto (param_1-4);
3. retorna o ponteiro recebido.

FUN_660C4AEE redefine o primeiro DWORD do objeto para PTR_FUN_6602E700, restaurando a vtable do sink antes da liberação. O objeto de sink é, portanto, um bloco pequeno alocado dinamicamente, com vtable própria e contador de referências.

## 3. Unadvise dos quatro pontos de conexão — FUN_660C4494

FUN_660C4494 percorre os quatro pares Database/cookie do contexto:

| Database | Cookie |
|---|---|
| context+0x88 | context+0x80 |
| context+0x8C | context+0x84 |
| context+0x90 | context+0x98 |
| context+0x94 | context+0x9C |

Para cada Database não nulo:
1. guarda o cookie correspondente;
2. zera o slot do Database no contexto;
3. consulta IID_IConnectionPointContainer (0x66030780);
4. libera a referência Database mantida no contexto;
5. chama FindConnectionPoint com IID B0 em 0x66029180;
6. chama o slot vtable +0x18 da IConnectionPoint, isto é, Unadvise, passando o cookie;
7. libera o IConnectionPoint e o IConnectionPointContainer.

A mesma IID B0 é usada tanto na instalação (FUN_660C410F/FindConnectionPoint/Advise) quanto na remoção (FUN_660C4494/FindConnectionPoint/Unadvise).

## 4. Encerramento dos DAO.DBEngine — FUN_6600AE08

No caminho de encerramento (param_1 == 0), FUN_6600AE08:
- obtém o contexto global;
- verifica o DAO.DBEngine mantido em context+0x50;
- chama FUN_660C4494 para remover as conexões/event sinks;
- libera o DAO.DBEngine em context+0x50 e zera o campo;
- repete o processo para o DAO.DBEngine em context+0x54;
- segue para a limpeza dos demais objetos/contextos do runtime.

O encerramento remove os cookies antes de liberar as instâncias DAO 3.5/3.6. Isso fecha a cadeia estática de vida útil dos objetos Database e das assinaturas de evento.

## 5. Relação B0/B2 permanece aberta

O readback final confirmou:
- FUN_660C410F chama FindConnectionPoint com IID B0: {000000B0-0000-0010-8000-00AA006D2EA4}.
- FUN_660C4494 usa a mesma IID B0 ao localizar o ponto para Unadvise.
- FUN_660C4AF5 (QueryInterface do sink) aceita IID_IUnknown e IID B2: {000000B2-0000-0010-8000-00AA006D2EA4}.
- O sink é passado a Advise como IUnknown.

A diferença B0/B2 não foi resolvida. O código do runtime não chama GetConnectionInterface no ponto de conexão para expor o IID efetivamente anunciado. Portanto, a evidência atual confirma a tentativa de Advise/Unadvise e o contrato de QueryInterface implementado pelo sink, mas não confirma que o ponto de conexão e o sink concordem no IID nem que Advise tenha sucesso em todas as versões do provider.

## 6. GUIDs adjacentes no bloco de interfaces

A área iniciada em 0x66029180 contém, além dos dois GUIDs B0/B2:
- 0x660291A0: {B722BE00-4E68-101B-A2BC-00AA00404770}, SContainerDispatch;
- 0x660291B0: {9BFBBC00-EFF1-101A-84ED-00AA00341D07}, IBoundObject;
- 0x660291C0: {9BFBBC01-EFF1-101A-84ED-00AA00341D07}, IBoundObjectSite.

Esses identificadores aparecem em outras referências do runtime e indicam que a região agrupa interfaces de automação/data binding. Não atribuir essas três interfaces ao ponto de conexão B0/B2 sem rastrear os respectivos callers.

## 7. Separação entre os dois objetos sink

EVENT_SINK_QueryInterface (0x660C99A5) é outro caminho de QueryInterface:
- compara IID_IUnknown com a constante em 0x66030930;
- consulta descriptors/flags do EVENT_SINK;
- pode delegar a QueryInterface ao objeto associado ao descriptor;
- não é a mesma vtable curta de quatro slots em 0x6602E700.

O sink DAO/cancel deste marco tem vtable 0x6602E700 e callback próprio em 0x660C4B86. Não fundir os dois objetos apenas porque ambos são chamados de EVENT_SINK em partes do inventário.

## 8. Estado de evidência

**Confirmado estaticamente**
- Release decrementa o contador e destrói o sink quando chega a zero.
- FUN_660C4AEE redefine a vtable; FUN_660C4B63 libera o bloco.
- FUN_660C4494 executa Unadvise nos quatro cookies.
- FUN_6600AE08 chama Unadvise antes de liberar os dois DAO.DBEngine.
- FindConnectionPoint/Unadvise usam IID B0; QueryInterface do sink aceita IID B2 e IID_IUnknown.

**Ainda não demonstrado**
- que o connection point retorne B2 em GetConnectionInterface;
- que Advise tenha sucesso com a combinação B0/B2 em runtime;
- o nome do método DAO em Database vtable +0x58;
- a conexão específica do produto a SQL Server/dbBINGO;
- a identidade semântica do BSTR em object+0xDC.

Nenhuma ativação COM, chamada DAO, conexão ODBC/SQL Server ou execução dos binários originais foi realizada.

Estado REV32-BI: PARCIAL, com cleanup e Unadvise recuperados; identidade funcional do IID B0/B2 pendente.

## 9. Próximo marco — REV32-BJ

1. mapear a interface efetiva do connection point, recuperando GetConnectionInterface e a origem do par B0/B2;
2. localizar e identificar a operação DAO chamada por Database vtable +0x58 em FUN_660C3FCD;
3. identificar os métodos DAO em DBEngine +0x84/+0x3C e Workspace +0x30/+0x78;
4. rastrear a connection string normalizada e o BSTR object+0xDC até a chamada de abertura;
5. provar se o prefixo ODBC segue por ODBCDirect, Jet/DAO ou outro provider e se alcança SQL Server/dbBINGO;
6. comparar os caminhos de erro de Advise/Unadvise com a limpeza dos quatro pares Database/cookie.

