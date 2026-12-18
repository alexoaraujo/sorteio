# REV32-BJ — interfaces DAO, VB5DB e contratos de chamada

Data: 2026-12-18  
Branch: decompiler  
Runtime: MSVBVM60.DLL  
SHA-256: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e

## 1. Execução e cobertura

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50326128606
- Run: 50326128606; job: 155241380730; conclusão: success.
- Artefato: 17237869869; nome: msvbvm60-rev32-bj-50326128606-1.
- SHA-256 do ZIP: 7d8a7f0bfa12e7ad14a73f03fbd26a1c8e23ecf6e5f37a9eafdc9a8d5b0c1f0a.
- Projeto Ghidra histórico restaurado e verificado; leitura estática em cópia de trabalho.
- 14 alvos dirigidos; 14 pseudocódigos principais exportados.
- 54 pseudocódigos totais, incluindo callers/helpers.
- 217 referências exportadas.
- 14 regiões GUID/dados decodificadas.
- 11 chamadas de vtable e janelas de instrução exportadas.

## 2. GUIDs DAO adicionais

| Endereço | GUID | Identificação |
|---|---|---|
| 0x66029120 | {00000010-0000-0010-8000-00AA006D2EA4} | CLSID DAO.DBEngine.35 |
| 0x66029130 | {00000021-0000-0010-8000-00AA006D2EA4} | IID _DBEngine |
| 0x66029140 | {00000030-0000-0010-8000-00AA006D2EA4} | interface privada/não catalogada neste marco |
| 0x66029150 | {00000031-0000-0010-8000-00AA006D2EA4} | IID Recordset |
| 0x66029160 | {00000050-0000-0010-8000-00AA006D2EA4} | interface privada/não catalogada neste marco |
| 0x66029170 | {00000051-0000-0010-8000-00AA006D2EA4} | IID _Field |
| 0x66029180 | {000000B0-0000-0010-8000-00AA006D2EA4} | IID passado a FindConnectionPoint |
| 0x66029190 | {000000B2-0000-0010-8000-00AA006D2EA4} | IID aceito pelo QueryInterface do sink |
| 0x660291A0 | {B722BE00-4E68-101B-A2BC-00AA00404770} | SContainerDispatch |
| 0x660291B0 | {9BFBBC00-EFF1-101A-84ED-00AA00341D07} | IBoundObject |
| 0x660291C0 | {9BFBBC01-EFF1-101A-84ED-00AA00341D07} | IBoundObjectSite |
| 0x6602E6A8 | {00000100-0000-0010-8000-00AA006D2EA4} | CLSID DAO.DBEngine.36 |
| 0x6601A0F0 | {00000000-0000-0000-C000-000000000046} | IID_IUnknown |

Os usos internos confirmam a separação:
- FUN_660B6DA4 consulta IID Recordset (0x66029150).
- FUN_660C491B consulta IID _Field (0x66029170).
- FUN_660B77FC, FUN_660B773D e FUN_660B9BAC consultam a interface em 0x66029140, ainda sem nome público confirmado.
- FUN_660B8B26 e FUN_660B8784 consultam a interface em 0x66029160, ainda sem nome público confirmado.
- As interfaces SContainerDispatch, IBoundObject e IBoundObjectSite aparecem em outros métodos do runtime e são compatíveis com a camada de data binding VB5.

## 3. VB5DB.DLL — camada de compatibilidade

FUN_660B78FE:
1. chama FUN_660046EB com o nome de módulo VB5DB.DLL e um identificador de recurso;
2. obtém/resgata um endereço de função armazenado em DAT_661109A0;
3. chama essa função com ponteiros do contexto/DAO e argumentos de inicialização;
4. retorna o objeto/interface recebido.

Isso demonstra uma dependência explícita de VB5DB.DLL além da criação direta de DAO.DBEngine. A camada de objetos do runtime não é apenas uma chamada isolada a DAO: há uma ponte VB5DB que prepara e adapta objetos Recordset/Field e interfaces de data binding.

## 4. Contratos observados nas chamadas de vtable

A varredura recuperou estas chamadas relevantes:

| Função | Offset | Evidência observada | Interpretação segura |
|---|---:|---|---|
| FUN_660C410F | +0x3C | chamado em dois ramos | getter de Workspace padrão ou método equivalente; o objeto retornado é usado como Workspace |
| FUN_660C410F | +0x84 | recebe Data1WS, Admin, BSTR vazio, constante 3 e endereço de saída | assinatura compatível com CreateWorkspace |
| FUN_660C410F | +0x78 | recebe param_3 no Workspace | setter/método de Workspace; nome ainda não confirmado |
| FUN_660C410F | +0x30 | retorna interface guardada no contexto, depois consultada para IConnectionPointContainer | operação de abertura/obtenção de objeto DAO; OpenDatabase/OpenConnection ainda não distinguido |
| FUN_660C3FCD | +0x58 | recebe BSTR e três VARIANTs; retorna interface | operação DAO de quatro argumentos; candidata a OpenRecordset/OpenConnection conforme interface concreta |
| FUN_660B6DA4 | +0x58 | getter chamado em interface relacionada ao Recordset | propriedade/método de interface; não confundir com o +0x58 de FUN_660C3FCD |
| FUN_660B645D | +0x30 | chamado em dois caminhos de atualização/limpeza | método de interface; contrato nominal ainda pendente |

A mesma posição de vtable não significa o mesmo método em interfaces diferentes. Em especial, o +0x58 de FUN_660B6DA4 e o +0x58 de FUN_660C3FCD pertencem a objetos/interfaces distintos e não devem receber o mesmo rótulo.

## 5. Interpretação do caminho de conexão

O que está comprovado:
- DAO.DBEngine.35 e DAO.DBEngine.36 são instanciados via IClassFactory2::CreateInstanceLic.
- O código obtém Workspace padrão em um ramo ou cria Workspace nomeado Data1WS/Admin em outro.
- O objeto retornado por Workspace vtable +0x30 é consultado para IConnectionPointContainer e recebe a assinatura do sink.
- O dispatcher posterior chama vtable +0x58 nesse objeto, passando um BSTR e três VARIANTs.
- A rotina FUN_660B702C reconhece os prefixos Access 2000 e ODBC, e o texto ODBC está presente em 0x6602E240.
- A camada VB5DB.DLL e os IIDs Recordset/_Field provam que o runtime integra objetos DAO de Recordset e Field com data binding.

Ainda não é seguro afirmar se o método +0x30 é Workspace.OpenDatabase ou Workspace.OpenConnection, nem se o método +0x58 é OpenRecordset ou outro método de abertura. As duas chamadas têm assinaturas Automation semelhantes; a interface concreta e o type library são necessários para fechar os nomes.

A constante 3 passada ao método +0x84, cuja assinatura é compatível com CreateWorkspace, também permanece pendente: os valores documentados de WorkspaceTypeEnum variam entre dbUseODBC=1 e dbUseJet=2. Não reinterpretar o valor 3 como ODBCDirect sem prova adicional.

## 6. Correção sobre a área 0x6602E240

A decodificação mecânica dos primeiros 16 bytes como GUID produz uma sequência sem sentido de interface. A área começa com bytes ASCII correspondentes a “ODBC” e contém texto de conexão/propriedades; portanto, 0x6602E240 é uma região de strings, não um IID.

## 7. O que isso significa para dbBINGO

O binário contém uma rota DAO/Jet e reconhece explicitamente ODBC. A existência de DAO.DBEngine 3.5/3.6, Workspace, Recordset, Field, VB5DB.DLL e interfaces de data binding é agora confirmada.

Ainda não foi provado que a string ODBC específica seja a usada para abrir dbBINGO no SQL Server. O caminho precisa ser seguido desde o BSTR em object+0xD8/+0xDC, passando pelo método DAO exato, até a origem dos valores Nm_Server, Nm_Database, User e Password que AlteraConfig manipula.

## 8. Testes e limites

**PASS**
- 14/14 funções-alvo principais decompiladas;
- 54 pseudocódigos totais;
- 14 blocos GUID/dados lidos;
- 11 chamadas de vtable e janelas de instrução exportadas;
- referências cruzadas entre DAO DBEngine, Recordset, Field e VB5DB.DLL documentadas.

**Não executado**
- carregamento/ativação de VB5DB.DLL;
- ativação COM de DAO;
- chamada de Workspace/CreateWorkspace/OpenDatabase/OpenConnection/OpenRecordset;
- consulta ao Registro;
- conexão ODBC/SQL Server;
- execução dos binários originais.

Estado REV32-BJ: PARCIAL, com DAO Recordset/Field e VB5DB.DLL identificados; nomes exatos de dois métodos de abertura e o caminho dbBINGO ainda pendentes.

## 9. Próximo marco — REV32-BK

1. recuperar a função exportada/endereço em DAT_661109A0 e mapear o contrato de VB5DB.DLL;
2. identificar a interface concreta retornada por Workspace vtable +0x30;
3. identificar o método em vtable +0x58 de FUN_660C3FCD usando a interface e os três VARIANTs;
4. rastrear object+0xD8/+0xDC até a construção da string ODBC e os valores de conexão;
5. resolver a constante 3 passada ao método +0x84;
6. ligar os valores de conexão a Nm_Server, Nm_Database, User e Password e verificar se a chamada termina em dbBINGO/SQL Server.
