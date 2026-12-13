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
