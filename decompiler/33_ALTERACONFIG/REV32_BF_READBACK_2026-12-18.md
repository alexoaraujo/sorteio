# REV32-BF — seleção de provider, normalização da connection string e dispatch

Data: 2026-12-18  
Branch: decompiler  
Runtime: decompiler/utilitários/MSVBVM60.DLL  
SHA-256 da DLL: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e

## 1. Execução e cobertura

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50322139596
- Run: 50322139596; job 155227483660; conclusão success.
- Artefato: ID 17238196763, nome msvbvm60-rev32-bf-50322139596-1.
- SHA-256 do ZIP: c85c623194a712851d43f13395a469c1ed204cb1ce66edc26fb8da90cabb6abc.
- Projeto Ghidra histórico restaurado e verificado; análise feita numa cópia de trabalho.
- Alvos dirigidos: 10; pseudocódigos exportados: 8; dois endereços internos não foram reconhecidos como entradas de função.
- Referências: 59 no total, das quais 41 referências de chamada exportadas em callers.tsv.
- Dados: 6 constantes com 128 bytes cada, incluindo o literal em 0x6602E240.

O conjunto dirigido deste marco não representa percentual de recuperação da DLL inteira. Os 2 alvos sem função (0x660C4B86 e 0x660C4B47) ficam pendentes de classificação no listing e não foram promovidos a pseudocódigo.

## 2. String table de providers — recurso 13269 / RVA 0x660BA0E5

FUN_660BA0E5 chama FUN_660611CA(0x10D). A cadeia de carregamento recuperada é:

1. FUN_660611CA obtém o contexto do runtime e consulta a cache em context+0xE5C.
2. Se ainda não existe entrada, FUN_660610EB chama LoadStringA com ID 0x10D + 13000 = 13269 = 0x33D5.
3. FUN_660610EB converte separadores DEL (0x7F) em terminadores NUL e guarda a cadeia na cache.
4. FUN_660BA0E5(0) retorna o primeiro item, Access; FUN_660BA0E5(1) retorna o segundo item, Access 2000;.

A extração PE anterior, no artefato 17196263567 (run 50229247212), confirma o conteúdo do recurso 13269:

- Access
- Access 2000;
- dBASE III;, dBASE IV;, dBASE 5.0;
- Excel 3.0;, Excel 4.0;, Excel 5.0;, Excel 8.0;
- FoxPro 2.0;, FoxPro 2.5;, FoxPro 2.6;, FoxPro 3.0;
- Lotus WK1;, Lotus WK3;, Lotus WK4;
- Paradox 3.x;, Paradox 4.x;, Paradox 5.x;
- Text;

Isso identifica uma lista de formatos/providers legados de acesso a dados. Não prova, por si só, que todos os itens são ativados no caminho de dispatch deste objeto; o caller observado usa explicitamente os dois primeiros itens e os ramos ODBC.

## 3. Normalização da connection string — 0x660B702C

O corpo de FUN_660B702C confirma os seguintes campos do objeto:

| Offset | Uso observado |
|---|---|
| +0xD4 | flags de estado/seleção |
| +0xD6 | flags compactas de classificação |
| +0xD8 | connection string recebida |
| +0xDC | modo/flag que altera o filtro de prefixos |
| +0xEC | ponteiro da interface de origem/serviço |

Fluxo observado:

1. Normaliza o estado em +0xD4 e converte a connection string para ANSI quando o campo recebido é BSTR.
2. Compara o início da string com FUN_660BA0E5(1), isto é, Access 2000;.
3. Quando o prefixo coincide, calcula o sufixo após esse prefixo e cria um BSTR com o restante da connection string para passar ao dispatcher.
4. Se não coincide, compara a string completa, sem diferenciar maiúsculas/minúsculas, com FUN_660BA0E5(0), isto é, Access.
5. No modo em que +0xDC == 0, também aceita prefixos ODBC; (cinco bytes) e ODBC (quatro bytes). O literal em 0x6602E240 começa por ODBC e, em seguida, contém nomes de propriedades como Source, Number, HelpContext, HelpFile e Description.
6. Se o filtro não aceita a string e +0xDC == 0, retorna sem chamar o dispatcher. Caso aceite, chama FUN_660C3FCD, passando o endereço de saída object+0xEC, o objeto e o sufixo/valor normalizado.
7. Em sucesso, chama FUN_660B9E62, que grava o objeto em DAT_661109A4, e limpa o bit 0x40 de +0xD4. Em falha, zera object+0xEC.
8. A rotina FUN_660B71F7 libera o BSTR temporário quando o caminho o alocou.

Correção obtida no REV32-BG: +0xDC não é um modo/flag. FUN_660B6DA4 obtém esse campo por um getter COM em vtable +0x28, libera o valor BSTR anterior com SysFreeString e armazena o novo BSTR. FUN_660B702C testa se esse BSTR está nulo para decidir se aplica o filtro Access/ODBC. O nome semântico da propriedade retornada pelo getter ainda não foi identificado.

## 4. Classificação e escolha do dispatcher — 0x660BA943

FUN_660BA943 usa um estado em object+0xD4 para evitar repetir a classificação:

- se os bits 0xE0000 já estão definidos, reutiliza o resultado armazenado;
- marca a tentativa com 0x20000;
- se +0xD8 está nulo, define também 0x80000;
- caso contrário, converte a connection string para ANSI e compara o prefixo com Access 2000;;
- grava bit 3 ou bit 2 no byte object+0xD6, conforme o resultado;
- retorna o bit 19 de object+0xD4.

O bit 19 retornado é o seletor consumido por FUN_660C3FCD: valor zero chama FUN_660C3E03; valor diferente de zero chama FUN_660C3C49. O bit 19 não é escrito diretamente pelo trecho de classificação analisado, portanto sua origem exata permanece pendente. Não atribuir a seleção de cada classe COM a Access ou ODBC antes de localizar os escritores desse bit.

## 5. Dispatcher e interfaces COM — 0x660C3FCD, 0x660C3E03, 0x660C3C49

FUN_660C3FCD:
- consulta FUN_660BA943 para selecionar um dos dois caminhos;
- chama FUN_660C3E03 ou FUN_660C3C49 para garantir o objeto/contexto COM;
- prepara três VARIANTs;
- seleciona a interface de serviço persistida em context+0x88, +0x8C, +0x90 ou +0x94;
- invoca o método de vtable +0x58, passando flags, valores derivados do objeto, a connection string normalizada e o endereço de saída.

Os dois helpers usam FUN_6606FF18, que chama CoGetClassObject e traduz HRESULTs de ativação para erros VB6. A decodificação dos GUIDs do REV32-BG e a conferência externa identificam:
- 0x66029120 = CLSID DAO.DBEngine.35, GUID {00000010-0000-0010-8000-00AA006D2EA4};
- 0x6602E6A8 = CLSID DAO.DBEngine.36, GUID {00000100-0000-0010-8000-00AA006D2EA4};
- 0x66029130 = IID _DBEngine, GUID {00000021-0000-0010-8000-00AA006D2EA4};
- 0x660307D0 = IID_IClassFactory; 0x660307C0 = IID_IClassFactory2.

O código obtém IClassFactory, consulta IClassFactory2 e chama CreateInstanceLic (vtable +0x1C), fornecendo um BSTR de licença embutido. O token é o mesmo associado em documentação de exemplo à criação licenciada de DAO DBEngine 3.5. FUN_660C3E03 tenta DAO.DBEngine.35 e pode recorrer a DAO.DBEngine.36; FUN_660C3C49 usa DAO.DBEngine.36. O objeto criado é consultado pela interface _DBEngine e publicado no contexto.

Portanto, a bifurcação não é apenas uma abstração COM genérica: ela seleciona explicitamente versões DAO 3.5/3.6. Isso prova a dependência do DAO/Jet nessa camada. Ainda não prova que todas as operações ODBC/SQL Server do produto passam por esse caminho, nem identifica nominalmente o contrato do método de vtable +0x58.

## 6. Caminhos auxiliares de erro e cleanup

- FUN_660B9E62 grava o ponteiro do objeto em DAT_661109A4; não é, isoladamente, uma rotina de liberação.
- FUN_660B71F7 executa SysFreeString para o BSTR temporário conforme o estado local do caller.
- FUN_660EB0A6 percorre uma lista de callbacks/entradas com stride 0x0C, avança pelo link no primeiro DWORD e pode invocar uma função indireta no terceiro DWORD. FUN_660B702C chama essa rotina em um ramo sem provider selecionado e com +0xDC == 0. A relação desse percurso com a limpeza específica do objeto de provider ainda não está provada.
- FUN_660EB126 e FUN_660ED0D9 aparecem como callers/rotinas de unwind e callback. O readback atual não deve ser interpretado como prova de que todos os recursos COM são liberados exatamente uma vez.

## 7. Matriz de evidência

| Questão | Resultado |
|---|---|
| Recurso de providers legado | Confirmado — recurso 13269, lista Access/dBASE/Excel/FoxPro/Lotus/Paradox/Text |
| Prefixo Access 2000 | Confirmado — comparação e remoção do prefixo |
| Access exato | Confirmado — comparação case-insensitive com o primeiro item |
| Prefixos ODBC | Confirmado — ODBC; e ODBC |
| Filtro condicionado por object+0xDC | Confirmado estaticamente; semântica do campo pendente |
| Seletor do dispatcher | Confirmado — bit 19 de object+0xD4 |
| Dois caminhos COM | Confirmado — 0x660C3E03 e 0x660C3C49 usam solicitações CoGetClassObject distintas |
| CLSIDs DAO 3.5/3.6 e IID _DBEngine | Confirmado por GUIDs, chamadas CoGetClassObject e referência cruzada pública |
| Contrato do método de vtable +0x58 | Pendente |
| Dependência DAO/Jet | Confirmada — DAO.DBEngine.35/36 com IClassFactory2::CreateInstanceLic |
| Operações ODBC/SQL Server/dbBINGO pelo mesmo caminho | Ainda não demonstradas |

## 8. Testes, limites e estado

PASS
- restauração/verificação do projeto Ghidra histórico;
- identidade SHA-256 da DLL confirmada pelo script de restauração;
- workflow dirigido concluído com sucesso;
- 8/8 alvos de função exportados;
- 41 callsites e 59 referências totais exportados;
- seis regiões de dados lidas, incluindo 0x6602E240;
- string table do recurso 13269 confirmada por extração PE anterior.

NÃO EXECUTADO
- ativação COM ou CoGetClassObject em runtime;
- registro do Windows ou criação de provider;
- conexão ODBC/ADO/SQL Server;
- execução de MSVBVM60.DLL ou Sorteio.exe;
- compilação VB6.

Estado REV32-BF: PARCIAL; lista de providers legada, regras de prefixo e bifurcação COM recuperadas. Não há equivalência funcional certificada nem identificação nominal final dos providers.

## 9. Próximo marco — REV32-BG

1. localizar os escritores/leitores de object+0xD4, especialmente bit 19, e fechar a origem do seletor;
2. seguir o BSTR de object+0xDC desde o getter vtable +0x28 até os consumidores e identificar o nome da propriedade DAO;
3. recuperar os callers e o contrato do método de vtable +0x58 na interface _DBEngine/objetos DAO;
4. seguir a criação DAO 3.5/3.6 até OpenDatabase/Workspace e verificar se o prefixo ODBC conduz a uma conexão ODBC real;
5. seguir o ciclo de vida dos ponteiros context+0x88..+0x94 até Unadvise/Release, distinguindo a interface de serviço do IConnectionPoint temporário;
6. confrontar os GUIDs e os campos do contexto com o fluxo EVENT_SINK já documentado, sem inferir equivalência por nome ou proximidade de endereço.

Manter o projeto histórico pinado como base imutável e executar a próxima etapa em uma nova cópia.
