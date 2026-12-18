# REV32-BK — carregamento dinâmico da ponte VB5DB.DLL

Data: 2026-12-18  
Branch: decompiler  
Runtime: MSVBVM60.DLL  
SHA-256: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e

## 1. Execução e cobertura

- Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50326680584
- Run: 50326680584; job: 155243321903; conclusão: success.
- Artefato: 17239803562; nome: msvbvm60-rev32-bk-50326680584-1.
- SHA-256 do ZIP: 36d475334397d11227e77e3a20d92c9f93438d3756274091e2568066018a5f3b.
- Projeto Ghidra histórico restaurado e verificado; leitura estática em cópia de trabalho.
- 15 alvos dirigidos; 15 pseudocódigos principais.
- 173 pseudocódigos exportados no total, incluindo callers/helpers.
- 272 referências e 199 chamadas exportadas.
- 9 regiões de dados/ponteiro inspecionadas.

## 2. Correção essencial: ordinal 1, não 0x20B

FUN_660B78FE chama FUN_660046EB com:
- módulo: "VB5DB.DLL";
- erro de fallback: 0x20B;
- quantidade de exports a resolver: 1;
- tabela de resolução em DAT_6610F8E0;
- cache do ponteiro resolvido em DAT_661109A0.

FUN_660046EB:
1. carrega o módulo por LoadLibraryA, se o handle em DAT_6610F5A4 ainda estiver vazio;
2. percorre a tabela de pares [identificador de export, endereço de saída];
3. chama GetProcAddress para o identificador;
4. grava o endereço obtido em DAT_661109A0;
5. mantém o handle do módulo em cache.

O primeiro DWORD da tabela em DAT_6610F8E0 é 1; o segundo é o endereço de DAT_661109A0. Portanto, o identificador passado a GetProcAddress é o ordinal **1**. O valor 0x20B é o código de erro usado pelo loader quando não consegue carregar/resolver a dependência; não é o ordinal.

O valor inicial de DAT_661109A0 no arquivo é zero e é preenchido em runtime. O endereço final da função exportada não pode ser recuperado do binário MSVBVM60.DLL isoladamente.

## 3. Nome público corroborado para o ordinal

Um catálogo público da versão VB5DB.DLL 6.00.8169, x86, lista uma única exportação:
- ordinal 1 — DnaNewCRCRecordset.

A mesma ficha identifica o arquivo como “Visual Basic ICursor Interface Library”, da Microsoft. A documentação arquivada Microsoft KB Q241281 informa que VB5DB.DLL é componente distribuível e deve acompanhar DAO 3.5 e DAO 3.6.

A correlação é forte:
- o runtime solicita VB5DB.DLL;
- resolve ordinal 1;
- o nome publicado para ordinal 1 nessa versão é DnaNewCRCRecordset;
- o caller passa ponteiros DAO.DBEngine e recebe um objeto usado pela camada de Recordset/Field.

**Limite:** a versão exata de VB5DB.DLL instalada no ambiente original não está presente no repositório e não foi hasheada. Assim, DnaNewCRCRecordset é uma identificação externa compatível com a resolução estática do ordinal, não uma prova do nome exportado em toda versão possível.

## 4. Contrato observado de FUN_660B78FE

Após garantir que a função de VB5DB.DLL foi resolvida, FUN_660B78FE:
- seleciona o DAO.DBEngine armazenado em context+0x50 ou context+0x54;
- passa esse ponteiro e os parâmetros do wrapper à função resolvida;
- recebe um objeto/interface de cursor/recordset;
- devolve esse objeto ao chamador.

FUN_660B77FC chama essa ponte e consulta o objeto retornado para a interface em 0x66029140. Outros caminhos consultam:
- IID Recordset em 0x66029150;
- IID _Field em 0x66029170;
- interfaces adicionais em 0x66029140 e 0x66029160, ainda sem nome confirmado.

Isso confirma uma camada de adaptação VB5DB/ICursor entre DAO.DBEngine e os objetos de Recordset/Field usados pelo runtime.

## 5. Dependências presentes e ausentes no repositório

Busca recursiva na branch decompiler:
- presente: decompiler/MDAC_TYP_extraido/internos/externo/mdacone/MSJET40.DLL, 1.495.312 bytes;
- não localizado: VB5DB.DLL;
- não localizado: DAO350.DLL;
- não localizado: DAO360.DLL.

Consequência: o contrato do ordinal 1 foi inferido pela chamada GetProcAddress e corroborado com catálogo público, mas a DLL exata não pode ser comparada byte a byte. MSJET40.DLL está preservada no repositório e passa a ser o próximo alvo de análise estática.

## 6. Erros de carregamento

FUN_660516EB traduz os resultados do carregamento/resolução:
- código 7 para HRESULT de falta de memória;
- -1 para E_FAIL;
- outros códigos para HRESULT no espaço de erro VB (0x800Axxxx).

O código de erro 0x20B é fornecido pelo caller FUN_660B78FE ao carregador genérico. Isso ajuda a explicar a mensagem de falha quando VB5DB.DLL ou o ordinal não está disponível.

## 7. Testes e limites

**PASS**
- 15/15 funções-alvo decompiladas;
- loader LoadLibraryA/GetProcAddress reconstruído;
- tabela de resolução com ordinal 1 e ponteiro de saída identificada;
- cache de módulo e cache do ponteiro resolvido identificados;
- relação VB5DB → DAO.DBEngine → objeto ICursor/Recordset documentada.

**Não executado**
- LoadLibraryA/GetProcAddress em ambiente Windows;
- carregamento de VB5DB.DLL;
- chamada de DnaNewCRCRecordset;
- ativação COM/DAO;
- acesso ao Registro ou conexão ODBC/SQL Server.

Estado REV32-BK: CONCLUÍDO para a resolução estática do loader; PARCIAL para a identidade/versionamento da DLL externa e contrato completo do objeto retornado.

## 8. Próximo marco — REV32-BL (MSJET40.DLL)

1. hashear e preservar MSJET40.DLL original do repositório;
2. rodar REA/Ghidra em análise estática, separando exportações, imports, COM/typelib e funções internas;
3. localizar o caminho Jet/ODBC e a relação com DAO 3.5/3.6;
4. mapear as chamadas associadas a OpenDatabase/OpenConnection/OpenRecordset e os objetos de cursor;
5. confrontar o contrato do Jet com os campos Nm_Server, Nm_Database, User, Password e StrConexao observados em AlteraConfig;
6. manter como pendência a ausência da VB5DB.DLL/DAO350.DLL/DAO360.DLL originais para validação de versão.
