# REV32-BG — GUIDs DAO, factory licenciada e proveniência dos campos

Data: 2026-12-18  
Branch: decompiler  
Runtime: decompiler/utilitários/MSVBVM60.DLL  
SHA-256: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e

## 1. Execução

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50323014022
- Run: 50323014022; job: 155230520541; conclusão: success.
- Artefato: 17237149727; nome: msvbvm60-rev32-bg-50323014022-1.
- SHA-256 do ZIP: 2e4581f13357029b87cd444eff5b81fb1122b8bf3459e2c9e58a4114ca596762.
- Projeto Ghidra histórico restaurado e verificado; execução sobre cópia de trabalho.
- 19 alvos de função; 19 pseudocódigos exportados.
- 8 constantes/GUIDs lidos em 64 bytes.
- Varredura estática encontrou 414 instruções com operandos que usam deslocamentos 0xD4/0xDC.

## 2. Identificação dos CLSIDs e IIDs

Os bytes foram decodificados em formato GUID e confrontados com catálogos COM/DAO:

| Endereço | GUID | Identificação | Uso observado |
|---|---|---|---|
| 0x66029120 | {00000010-0000-0010-8000-00AA006D2EA4} | CLSID DAO.DBEngine.35 | Primeiro CLSID tentado por FUN_660C3E03 |
| 0x6602E6A8 | {00000100-0000-0010-8000-00AA006D2EA4} | CLSID DAO.DBEngine.36 | CLSID usado por FUN_660C3C49 e fallback em FUN_660C3E03 |
| 0x66029130 | {00000021-0000-0010-8000-00AA006D2EA4} | IID _DBEngine | QueryInterface no objeto criado |
| 0x660307D0 | {00000001-0000-0000-C000-000000000046} | IID_IClassFactory | Interface pedida a CoGetClassObject |
| 0x660307C0 | {B196B28F-BAB4-101A-B69C-00AA00341D07} | IID_IClassFactory2 | QueryInterface na factory para criação licenciada |
| 0x66029140 | {00000030-0000-0010-8000-00AA006D2EA4} | não nomeado neste marco | constante adjacente; uso ainda não provado |
| 0x66029180 | {000000B0-0000-0010-8000-00AA006D2EA4} | não nomeado aqui | região da família de GUIDs já examinada nos marcos EVENT_SINK |
| 0x6602E240 | texto ASCII “ODBC” | não é GUID | literal/prefixo ODBC e nomes de propriedades em sequência |

A associação de 0x66029120 com DAO.DBEngine.35, de 0x6602E6A8 com DAO.DBEngine.36 e de 0x66029130 com IID _DBEngine é corroborada por referências públicas de GUID/DAO. O uso efetivo no binário, porém, é demonstrado pelos argumentos passados às APIs COM e pelas chamadas de QueryInterface.

## 3. Criação licenciada do DAO DBEngine

A sequência comum em FUN_660C3C49 e FUN_660C3E03 é:

1. FUN_6606FF18 chama CoGetClassObject com CLSID DAO, contexto 5 e IID_IClassFactory.
2. A factory obtida recebe QueryInterface para IID_IClassFactory2.
3. O código chama LockServer(1).
4. A rotina obtém um BSTR de licença embutido e chama o slot de vtable +0x1C, correspondente a IClassFactory2::CreateInstanceLic.
5. CreateInstanceLic recebe o IID de saída 0x6601A0F0, o BSTR de licença e o endereço para receber a instância.
6. O objeto criado é consultado via QueryInterface para IID _DBEngine (0x66029130) e publicado no contexto do runtime.

O BSTR de licença embutido coincide com o token de exemplo publicado para criação licenciada de DAO DBEngine 3.5. Isso reforça a identificação, mas a prova primária continua sendo a sequência estática CoGetClassObject → QueryInterface(IClassFactory2) → CreateInstanceLic → QueryInterface(_DBEngine).

## 4. Escolha DAO 3.5 versus DAO 3.6

- FUN_660C3E03 tenta DAO.DBEngine.35 (0x66029120). Só tenta DAO.DBEngine.36 (0x6602E6A8) se o terceiro parâmetro recebido for diferente de zero.
- FUN_660C3C49 usa DAO.DBEngine.36 diretamente.
- FUN_660C3FCD consulta FUN_660BA943: bit 19 de object+0xD4 igual a zero chama FUN_660C3E03; bit 19 diferente de zero chama FUN_660C3C49.
- No caminho principal de FUN_660C3FCD, FUN_660C3E03 recebe terceiro parâmetro zero; portanto, esse caminho tenta DAO 3.5 sem fallback automático para DAO 3.6.
- FUN_660B61AE, em uma operação de propriedade, chama FUN_660C3E03 com terceiro parâmetro um, habilitando o fallback para DAO 3.6.

FUN_660BA943 define bit 17 ao iniciar a classificação. Quando object+0xD8 é nulo, grava 0xA0000, definindo simultaneamente bits 17 e 19; nesse caso, o dispatcher escolhe o caminho DAO 3.6. Quando object+0xD8 não é nulo, a rotina não altera bit 19: o seletor é preservado do estado anterior. Assim, a origem do valor inicial de bit 19 para objetos com connection string ainda precisa ser rastreada, mas o efeito de cada valor no dispatcher está provado.

## 5. Significado parcial de object+0xDC

A hipótese anterior de que +0xDC fosse um flag/modo foi descartada.

- FUN_660B6DA4 libera o BSTR antigo em object+0xDC com SysFreeString.
- Depois obtém um novo valor por uma chamada indireta ao getter de vtable +0x28 em uma interface DAO relacionada e armazena o BSTR em object+0xDC.
- FUN_660B702C lê esse valor e usa a condição nulo/não nulo para habilitar ou restringir a validação dos prefixos Access/ODBC.
- FUN_660C3FCD também passa object+0xDC como argumento ao método indireto em vtable +0x58.

Portanto, +0xDC é um BSTR/propriedade obtido de um objeto COM DAO, não um booleano. O nome da propriedade retornada pelo getter +0x28 permanece não identificado. Não renomear como Provider, Connect ou DatabaseName até mapear o tipo de interface e seu type library.

## 6. Varredura dos campos +0xD4 e +0xDC

Resultado bruto da varredura de instruções:

| Deslocamento | Leituras | Escritas | Leitura/escrita | Revisão manual | Total |
|---|---:|---:|---:|---:|---:|
| +0xD4 | 156 | 57 | 29 | 19 | 261 |
| +0xDC | 80 | 37 | 12 | 24 | 153 |
| Total | 236 | 94 | 41 | 43 | 414 |

Esses números são correspondências de deslocamento no executável inteiro. Não significam 414 acessos ao mesmo objeto: várias classes e estruturas diferentes podem usar os mesmos offsets.

No grupo de métodos relacionado ao DAO:
- FUN_660BA943 lê e escreve +0xD4, incluindo a definição de bit 19 quando +0xD8 é nulo.
- FUN_660B702C atualiza flags de +0xD4 e lê +0xDC.
- FUN_660B6DA4 atualiza flags de +0xD4, grava +0xDC e obtém as strings irmãs +0xD8 e +0xE4 por outros getters.
- FUN_660B61AE altera bits 14–16 e bit 6 de +0xD4 em operações de propriedade.
- FUN_660B7205 altera bits 4/5 de +0xD4.
- FUN_660B645D consulta flags de +0xD4 e participa da liberação das BSTRs +0xD8/+0xDC/+0xE4 em caminho de limpeza.

Não foi encontrado, nesse grupo de métodos, outro escritor explícito de bit 19 além do ramo de +0xD8 nulo em FUN_660BA943. O valor de bit 19 para o caso com connection string não nula ainda depende do estado inicial ou de um setter/constructor a localizar.

## 7. Impacto para o mapa de acesso a dados do Sorteio

Agora está comprovado que essa camada do runtime instancia DAO DBEngine 3.5/3.6 por COM licenciado. O binário também reconhece prefixos ODBC e contém strings de formatos Access/dBASE/Excel/FoxPro/Lotus/Paradox/Text.

Isso torna plausível que o aplicativo use DAO/Jet como camada de dados e ODBC para alcançar um servidor externo. Contudo, ainda não foi provado que a conexão específica com dbBINGO/SQL Server passe por DAO, nem foi identificado o método que abre o banco. A próxima etapa deve localizar a chamada de abertura (provável método de objeto DAO) e rastrear os argumentos até a string ODBC e o banco de destino.

## 8. Estado e testes

**PASS**
- restauração e verificação do projeto Ghidra histórico;
- 19/19 pseudocódigos exportados;
- 8/8 constantes lidas e decodificadas;
- 414 correspondências de campos +0xD4/+0xDC exportadas;
- CLSIDs DAO 3.5/3.6 e IID _DBEngine mapeados;
- criação licenciada por IClassFactory2::CreateInstanceLic confirmada estaticamente.

**Não executado**
- nenhuma ativação COM;
- nenhuma chamada CreateInstanceLic em runtime;
- nenhuma consulta ao Registro do Windows;
- nenhuma conexão ODBC/DAO/SQL Server;
- nenhuma execução de Sorteio.exe ou MSVBVM60.DLL.

Estado REV32-BG: PARCIAL, com identificação DAO 3.5/3.6 confirmada e origem de +0xDC parcialmente recuperada.

## 9. Próximo marco — REV32-BH

1. mapear o IID em 0x6601A0F0 e a interface obtida pelo getter vtable +0x28;
2. mapear o método vtable +0x58 invocado por FUN_660C3FCD e determinar se abre Database/Workspace ou executa outra operação DAO;
3. rastrear o construtor/setter que inicializa bit 19 quando object+0xD8 não é nulo;
4. mapear os getters +0x24, +0x28 e +0x58 usados por FUN_660B6DA4 aos nomes de propriedades da interface;
5. seguir o DAO DBEngine até OpenDatabase e comprovar se a string ODBC aponta para SQL Server/dbBINGO;
6. completar Release/LockServer e a limpeza dos objetos DAO.

## 10. Referências públicas para identificação dos GUIDs

- Microsoft KB Q288706 — CLSID DAO.DBEngine.35: https://jeffpar.github.io/kbarchive/kb/288/Q288706/
- Microsoft Learn — IClassFactory2: https://learn.microsoft.com/en-us/dotnet/api/microsoft.visualstudio.ole.interop.iclassfactory2
- Exemplo Microsoft DAO com CLSID DAO 3.5 e criação licenciada: https://techshelps.github.io/MSDN/DNJET/html/c11_body_33.htm
- Catálogo de GUIDs DAO, incluindo DAO.DBEngine.36 e IID _DBEngine: https://gist.github.com/hfiref0x/a77584e47b0feb3779f47c8d7609d4c4
