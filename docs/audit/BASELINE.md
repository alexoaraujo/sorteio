# Baseline, proveniência e inventário

## Referência Git

- Repositório: alexoaraujo/sorteio
- Branch: main
- Commit: 6d71e2628338a35b9429853f365157162c76d6c9
- Total: 39 blobs; 20.706.438 bytes.
- Árvore: somente a pasta Sorteio/ e seus arquivos. Não há pastas Gerencial/Utilitarios neste repositório.
- Manifesto completo: FILE-MANIFEST.csv.

Os valores git_blob_sha1 do manifesto são identificadores Git de conteúdo (hash SHA-1 do objeto blob), não SHA-256. O SHA-256 do executável Sorteio.exe foi recalculado separadamente e registrado abaixo.

## Inventário de código

| Arquivo | Tamanho | Git blob SHA-1 | Observação |
|---|---:|---|---|
| Sorteio/decompile/Sorteio.bas | 976.972 | 633dd994a7db6d281533b3d517be53262a5ba8e3 | Código descompilado; 24.573 linhas |
| Sorteio/decompile/Sorteio.txt | 7.429 | eeb2d5dda63c9fad5c6292e595de07ac8e269f5c | Inventário de objetos e procedimentos |
| Sorteio/decompile/Sorteio.vdd | 1.359.436 | 106a6ccb43e27048530cf7dbfcd9096cf6715b0e | Dados do projeto de descompilação |
| Sorteio/ctrlPainel.txt | 549 | 7a83ccce81a73e6901e48a7b883d39309d19c095 | Inventário de interface do controle |

O inventário decompilado lista 18 objetos e 142 entradas de procedimentos. Sorteio.bas tem 24.573 linhas de texto; a divisão de linhas em memória inclui uma linha terminal vazia.

Não foram encontrados na árvore main os arquivos-fonte de projeto VB6 .vbp, .frm, .frx e .cls. Portanto, o código descompilado não substitui os fontes originais e pode perder nomes, tipos, assinaturas, atributos e contexto de designer.

## Sorteio.exe

- Caminho: Sorteio/Sorteio.exe
- Tamanho: 909.312 bytes
- Git blob SHA-1: 5019e05de395fb5f3878bb2cc6ec959b7fc03f49
- SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
- Formato: PE32, máquina 0x14c (x86), subsistema Windows GUI.
- Seções: .text, .data, .rsrc.
- Import estático direto observado: MSVBVM60.DLL.
- ImageBase: 0x00400000; AddressOfEntryPoint RVA 0x0000CC20 (VA 0x0040CC20).
- Tabela de imports: um descritor estático, MSVBVM60.DLL, com 237 entradas.
- Seções PE: .text (RVA 0x001000; virtual 895.816 bytes), .data (RVA 0x0DC000; virtual 19.812 bytes) e .rsrc (RVA 0x0E1000; virtual 2.244 bytes).
- A tabela estática não enumera necessariamente componentes COM/ADO carregados dinamicamente por IDispatch, ProgID ou pelo runtime VB6.

O SHA-256 foi recalculado a partir dos bytes obtidos do GitHub nesta auditoria e coincide com o valor registrado anteriormente.

Uma varredura complementar UTF-16LE recuperou a consulta rsAcompanhaRodada para BolasRodada, além de 24 nomes sp_* (incluindo sp_BolaSorteada e sp_SORTEIO). Os offsets e contratos pendentes estão documentados em SORTEIO-ALGORITHM.md e SQL-DEPENDENCIES.csv.

## Fontes SQL fornecidas fora da árvore Git

Os arquivos dbBingo.sql e dvVideoBingo.sql foram examinados como anexos do projeto/conversas anteriores. Não fazem parte dos 39 arquivos da árvore main e não foram copiados para o repositório nesta alteração documental.

| Fonte | Linhas | Tabelas | Colunas | Limitação |
|---|---:|---:|---:|---|
| dbBingo.sql | 3.148 | 177 | 1.279 | DDL; sem corpos de procedures |
| dvVideoBingo.sql | 1.924 | 105 | 779 | DDL; sem corpos de procedures |

A análise não deve ser interpretada como inventário de dados, banco em execução ou prova de que os scripts correspondem exatamente à mesma versão de produção.

## Repositório histórico relacionado

A branch loto do repositório alexoaraujo/loto foi consultada em modo READ-ONLY:
- Commit: 53e5e573a06f91397d48d923c377052b27e44139.
- Os 39 arquivos de loto/Sorteio/ têm exatamente os mesmos Git blob SHA-1 e tamanhos dos 39 arquivos de alexoaraujo/sorteio@main.
- Detalhes e referências externas: RELATED-REPOSITORY.md.

### AlteraConfig.exe

O arquivo foi localizado e revalidado em alexoaraujo/loto@loto/Utilitarios/AlteraConfig.exe:
- Tamanho: 65.536 bytes.
- Git blob SHA-1: 4d85f6841e39be69c224c310b01ce9cf9d3063e3.
- SHA-256: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1.
- PE32 x86; seções .text, .data e .rsrc; import MSVBVM60.DLL.
- Strings: META.INI, WIN.INI, Nm_Server, Nm_Database, User, Password, string de conexão SQL Server, CRIPTO e SMTP:.

As strings demonstram campos e integrações previstos, mas não provam como o arquivo INI é lido/escrito nem um algoritmo criptográfico. A varredura não demonstrou XOR; essa hipótese não deve ser tratada como fato. O arquivo permanece fora da árvore main de alexoaraujo/sorteio e não foi copiado para este repositório.

## Contagens anteriores que exigem reconciliação

- Um inventário anterior registrou 73 entradas de SQL inline, 12 dependências/procedures e 28 contratos. Esses números não são adotados como contagens certificadas nesta baseline.
- A revarredura atual de Sorteio.bas identificou 45 linhas descompiladas com tokens SQL, incluindo fragmentos concatenados e repetições. A unidade de contagem difere da contagem anterior; os números precisam ser reconciliados.
- Não se transportam para esta auditoria métricas ou matrizes de LotoGames/LGM. O repositório SORTEIO é tratado como escopo independente.
- Não há fontes ASP/SOAP na árvore main deste repositório. Qualquer inventário de operações ASP/SOAP precisa de arquivos próprios e evidência rastreável antes de ser atribuído ao SORTEIO.
