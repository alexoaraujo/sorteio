# Repositório histórico relacionado — alexoaraujo/loto

## Proveniência

A branch loto do repositório privado alexoaraujo/loto foi consultada em modo somente leitura.

- Branch: loto
- Commit observado: 53e5e573a06f91397d48d923c377052b27e44139
- Data do commit: 2026-12-12T22:09:11Z
- Comparação: os 39 arquivos da pasta Sorteio/ em loto@loto têm exatamente os mesmos Git blob SHA-1 e tamanhos dos 39 arquivos da raiz de escopo Sorteio em alexoaraujo/sorteio@main.
- Resultado: 39/39 arquivos idênticos. O repositório alexoaraujo/sorteio é uma extração idêntica da pasta Sorteio/ dessa revisão histórica.

A comparação é por Git blob SHA-1 e tamanho. Nenhum arquivo foi copiado ou alterado em loto.

## Gerencial.bas — leituras de BolasRodada

Arquivo:
- Caminho: Gerencial/Gerencial.bas
- Tamanho: 4.689.630 bytes
- Git blob SHA-1: f99358d5a888170a9496b21c73d8aff05ab415a6
- Linhas: 119.374

Foram encontradas duas consultas em rotinas de exportação que obtêm todas as bolas não canceladas de uma rodada:

    SELECT *
    FROM BolasRodada
    WHERE ID_Rodada = <ID_Rodada>
      AND Fl_Cancelada = 0
    ORDER BY BolaNum;

Referências:
- Proc_52_3_6F4CF0: linhas 57.138–57.142.
- Proc_56_3_70E2E0: linhas 63.551–63.555.

O texto SQL é construído por concatenação. As duas rotinas também usam GetSaveFileName, o que é compatível com um fluxo de exportação/relatório; o propósito exato do arquivo de saída ainda deve ser confirmado.

As duas consultas são somente leitura. A varredura do arquivo encontrou exatamente duas ocorrências de BolasRodada, ambas SELECT. Não foi encontrado INSERT/UPDATE/DELETE literal para essa tabela nesse BAS.

O ORDER BY BolaNum sem direção explícita usa a ordenação ascendente padrão do SQL Server. As duas rotinas também atribuem o campo BolaSorteada ao relatório rptResumoRodada (linhas 57.206 e 63.619; rptResumoRodada na linha 57.271). Em conjunto com a consulta do executável Sorteio.exe que filtra BolaNum > ? e ordena DESC, isso fornece forte suporte à interpretação de BolaNum como ordinal/posição na sequência e BolaSorteada como valor da bola. A confirmação definitiva depende de recuperar o writer e seus parâmetros.

## AlteraConfig.exe

Arquivo auxiliar encontrado fora da pasta Sorteio:
- Caminho: Utilitarios/AlteraConfig.exe
- Repositório/branch: alexoaraujo/loto@loto
- Tamanho: 65.536 bytes
- Git blob SHA-1: 4d85f6841e39be69c224c310b01ce9cf9d3063e3
- SHA-256 recalculado: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1
- Formato: PE32 x86; seções .text, .data e .rsrc.
- Import estático: MSVBVM60.DLL.

Strings recuperadas:
- META.INI e WIN.INI.
- Nm_Server, Nm_Database, User e Password.
- String de conexão com driver SQL Server e campos server, UID, PWD e database.
- CRIPTO e SMTP:.

Essas strings identificam campos/configuração e integração esperada. Não comprovam, isoladamente, o formato efetivo do arquivo INI, a forma de armazenamento em runtime ou um algoritmo criptográfico. A varredura não demonstrou XOR; não se deve repetir essa hipótese como fato.

Link: https://github.com/alexoaraujo/loto/blob/loto/Utilitarios/AlteraConfig.exe

## Scripts de sondagem read-only de metadados

Na branch loto existem:
- tests/legacy-equivalence/dbBingo-readonly-metadata.sql — 4.447 bytes; blob 11efa274f36f7a87477e0b53c7ceaaa71001e2de.
- tests/legacy-equivalence/dvVideoBingo-readonly-metadata.sql — 5.689 bytes; blob 53373f131a9091bae1b0450980a93ca2d5023d76.

Os scripts consultam metadados de catálogo SQL Server 2000: identidade/compatibilidade do banco, tipos de objetos, tabelas/colunas, nulabilidade, identity, defaults, índices, chaves estrangeiras e alguns contratos específicos.

Verificações focadas incluem TransFinan.Cd_Transacao, BoletoWeb.ID_Boleto e, no probe VideoBingo, os nomes f_RetornaData e sp_Transferencia.

Os scripts não foram executados nesta etapa. São probes de metadados, não definições de procedures, nem prova de que os objetos existam no banco real. Não realizam DDL/DML.

## Limite de escopo

O material de loto@loto é fonte histórica complementar. A branch audit/sorteio-readonly-20261212 documenta as referências, mas não modifica loto@loto nem adiciona binários externos ao repositório alexoaraujo/sorteio.


## Cruzamento com evidências .NET históricas de lotogames-next

Foi consultado o commit 4c5e6d80b42c0d341d56268b0a75cc50309dd23b do repositório alexoaraujo/lotogames-next. Esses artefatos descrevem DLLs .NET e modelos de VideoBingo; não são o executável VB6 Sorteio.exe e não devem ser tratados como implementação equivalente sem comparação adicional.

### IL/BD — crazybingo.dll e SuperBingo.dll

O arquivo legacy-evidence/il_bd_v9.csv registra, em ambos os módulos:
- BD.Sorteio → sp_Sorteio (NonQuery).
- BD.BolaSorteada → sp_BolaSorteada (NonQuery).
- BD.SortearBolas → sp_SortearBolas (NonQuery).
- BD.BolasJaSorteadas → Reader sobre JogoSorteio e Jogo.
- BD.BolasNaoSorteadas → Reader sobre Bolas, IndiceBolas, Cartelas, CartelasAux, JogoSorteio e Jogo.

Isso fornece uma pista semântica para os nomes de procedures no ecossistema de jogos, mas não prova que o sp_BolaSorteada usado por esses módulos grava a tabela BolasRodada do banco dbBingo.

### IL/BD — VideoBingo.dll

O mesmo inventário registra:
- VideoBingoOp.SortearTodasBolas: 257 bytes de IL, 128 instruções, sem ADO call listado para esse método.
- VideoBingoOp.CriaInfraEstrutura: 1.717 bytes de IL, 546 instruções; strings de procedures sp_InicializarSessao, sp_InsereJogo, sp_Sorteio, sp_BolaSorteada, sp_VerPremiosObtidos, sp_ConfirmarJogada e sp_ValidarSessao.

A separação é compatível com geração de sequência em memória e persistência/avaliação em operações distintas, mas permanece uma hipótese arquitetural para comparação, não uma conclusão sobre o VB6.

### Modelo separado: Projeto_VideoBingo.dbo.JogoSorteio

O arquivo dvVideoBingo.sql fornecido na auditoria define JogoSorteio com:
- Cd_Sorteio int NOT NULL
- Cd_Jogo int NOT NULL
- Ordem tinyint NOT NULL
- BolaSorteada char(2) NOT NULL

O dicionário semântico v10 de lotogames-next classifica JogoSorteio.Ordem como posição do registro no sorteio e JogoSorteio.BolaSorteada como número registrado como char(2). O mapa de campos v10 mantém esses mapeamentos como candidatos para o modelo novo.

Importante: esse é o modelo Projeto_VideoBingo, distinto de Projeto_Auditoria.dbo.BolasRodada. O mapa de tabelas v10 mantém BolasRodada em BLOQUEADO com a observação “resultado de rodada; modelo específico pendente”, enquanto JogoSorteio também permanece BLOQUEADO como candidato. Não há autorização para copiar o mapeamento entre tabelas.

Referências:
- [il_bd_v9.csv](https://github.com/alexoaraujo/lotogames-next/blob/4c5e6d80b42c0d341d56268b0a75cc50309dd23b/legacy-evidence/il_bd_v9.csv)
- [mapa_tabelas_v10.csv](https://github.com/alexoaraujo/lotogames-next/blob/4c5e6d80b42c0d341d56268b0a75cc50309dd23b/legacy-evidence/mapa_tabelas_v10.csv)
- [mapa_campos_v10.csv](https://github.com/alexoaraujo/lotogames-next/blob/4c5e6d80b42c0d341d56268b0a75cc50309dd23b/legacy-evidence/mapa_campos_v10.csv)
- [dicionario_semantico_v10.csv](https://github.com/alexoaraujo/lotogames-next/blob/4c5e6d80b42c0d341d56268b0a75cc50309dd23b/legacy-evidence/dicionario_semantico_v10.csv)
- [avm1_domain_functions_v10.tsv](https://github.com/alexoaraujo/lotogames-next/blob/4c5e6d80b42c0d341d56268b0a75cc50309dd23b/legacy-evidence/avm1_domain_functions_v10.tsv)


### Binários .NET originais encontrados em loto@loto

Além do inventário IL/BD, a árvore histórica contém os binários usados como origem dos registros:
- lotogames/bin/crazybingo.dll — 45.056 bytes; Git blob SHA-1 4614d67b1f98ca2df5f220e607c8c3deb2adb4f6.
- lotogames/bin/SuperBingo.dll — 45.056 bytes; Git blob SHA-1 49fa1c087e4424babaa7f40f04585820e968da13.
- lotogames/bin/VideoBingo.dll — 21.504 bytes; Git blob SHA-1 dcf774cbc8d6993c0cb4fa2b466bce534fe1a632.
- lotogames/bin/VideoBingoOp.dll — 9.728 bytes; Git blob SHA-1 b1f7114009943d8afb80f4d91112ad63b8091f8e.
- lotogames/bin/CrazyBingoOp.dll — 12.800 bytes; Git blob SHA-1 52aa7392826bc3afb79dc3c756c1eae691f67372.
- lotogames/bin/SuperBingoOp.dll — 12.800 bytes; Git blob SHA-1 55b1ffb5bcfa17410d029c158dd74e9c04384a27.
- lotogames/bin/bingonet.dll — 14.336 bytes; Git blob SHA-1 bb98d22307e5d35f7187ac1c5a77a6f78cffb7d5.

Esses são assemblies .NET do site/jogos e não os controles VB6 de Sorteio/. O inventário IL/BD v9 fornece a relação método/procedure, mas não o corpo IL descompilado. Há também cópias de versões em bin/new e bin/res com hashes diferentes; não misturar as variantes sem reconciliação.
