# AUD-270 — Delimitação de registros ADO, DataEnvironment e referências VB6

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-269. Foram delimitados os destinos de registros em `00418B50–00418B8C`, `00418C24–00418C70`, `00418FD4–00419040`, `0041868C–004186F8`, `004198E8–00419978` e `004199BC–00419A14`. Análise estática do arquivo versionado, sem execução.

## 2. Bloco ADO em 00418B50

A região contém:

- `00418B50`: bytes iniciais `05 02 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4`.
- `00418B60`: cadeia ANSI `ADODB`, terminada em `00418B66).
- `00418B68`: registro com +00→`00418B50`, +08=`00050002`, +1C→`00418B60`, +20→`004DCB08).
- `00418B90`: início da cadeia ANSI `rsqryBuscaJogoRo...`; a cadeia continua além da janela examinada.

O rótulo `ADODB` está comprovado como texto no bloco. O padrão binário anterior não foi identificado como CLSID/ProgID. A relação física entre o registro `00418B68` e os textos é observável; não prova instância de conexão ativa nem execução de consulta.

## 3. DataEnvironment e TypeLib

- `00418C24` contém 16 bytes binários `A0 48 A5 FB AF 99 E6 4D A9 78 E1 F1 AB 42 CD CF`.
- `00418C34` inicia a cadeia `DataEnvironmentTypeLib`, terminada em `00418C4A).
- `00418C4C` é registro com +00→`00418C24`, +0C=`00000416`, +1C→`00418C34), +20→`004DCB0C).

O nome `DataEnvironmentTypeLib` é literal e inequívoco. Os 16 bytes anteriores não foram resolvidos contra uma type library conhecida; portanto, não se atribui GUID/CLSID nem versão. O registro contém uma associação física entre o bloco binário e a cadeia nominal.

## 4. Caminhos de componentes VB6 em 00418FD4 e 0041868C

Dois blocos exibem caminhos de instalação de componentes:

- `00418FD4`: 16 bytes binários seguidos de `C:\WINNT\system32\ssdw3bo.oca`; após o terminador, `SSDataWidgets_B_OLEDB` em `00419004).
- `0041868C`: 16 bytes binários seguidos de `C:\WINNT\system32\ssa3d30.oca`; após o terminador, `Threed` em `004186BC).

Os registros adjacentes:
- `0041901C`: +00→`00418FD4`, +08=3, +10→`00418FE4`, +14→`00419004), +18→`004DCB10`.
- `004186C4`: +00→`0041868C`, +08=3, +10→`0041869C`, +14→`004186BC), +18→`004DCAF0`.

Os caminhos `.oca` e os nomes `SSDataWidgets_B_OLEDB`/ `Threed` são evidência de referências nominais a artefatos de componentes OCX/type-library cache do ambiente VB6. Não provam que os arquivos estejam presentes na máquina atual, que tenham sido registrados, nem que o runtime os carregue com sucesso. Não executar registro de componentes.

## 5. Metadados de formulário e caminho de desenvolvimento

- `004198E8` contém 16 bytes binários e a cadeia `C:\Arquivos de programas\Microsoft Visual Studio\...`.
- `004198F8` continua o caminho, incluindo `Visual Studio\VB98\vbc30881.oca`.
- `0041993C` inicia a cadeia `Cartela15`.
- `00419948` é registro com +00→`004198E8`, +08=5, +10→`004198F8`, +14→`0041993C), +18→`004DCB18`.
- `00419970` começa a cadeia `Label3`; em seguida há mais nomes de controles na região seguinte, ainda não delimitada nesta auditoria.

Outro bloco:
- `004199BC` contém 16 bytes binários.
- `004199CC` inicia caminho `C:\Arquivos de programas\Microsoft Visual Studio\VB98\ctrlPanel...`.
- `004199B4` contém a cadeia `Painel`.
- `00419A14` é registro com +00→`004199BC`, +08=2, +10→`004199CC`, +14→`004199B4), +18→`004DCB1C`.

Esses textos mostram que o binário conserva referências nominais a componentes e caminhos de um ambiente de desenvolvimento VB6. O caminho é conteúdo histórico do executável; não é uma instrução para acessar ou modificar esses arquivos.

## 6. Correlação e limites

1. Os grupos da AUD-269 apontam para registros e blocos que contêm nomes de tecnologias/componentes e caminhos de arquivos.
2. `ADODB`, `DataEnvironmentTypeLib`, `SSDataWidgets_B_OLEDB`, `Threed`, `Cartela15` e `Painel` são cadeias observadas diretamente.
3. Os caminhos `.oca` apontam para artefatos associados a componentes VB6, mas não demonstram disponibilidade/registro em runtime.
4. Os registros usam ponteiros para blocos binários, nomes e variáveis em `004DCA...`; não foi provada a semântica universal dos campos.
5. Nenhuma associação a handler, evento, conexão ativa, consulta executada ou comportamento do banco foi estabelecida.

## 7. Próxima sequência prioritária

- Delimitar a continuação dos nomes de controles a partir de `00419970` e os blocos adjacentes.
- Expandir a cadeia `rsqryBuscaJogoRo...` a partir de `00418B90` e verificar seus limites/terminador.
- Inspecionar os conteúdos referenciados em `004DCB08`, `004DCB0C`, `004DCB10`, `004DCAF0`, `004DCB18` e `004DCB1C` como dados estáticos, sem assumir semântica.
- Continuar a correlação entre nomes de componentes e o inventário de procedures, exigindo evidência de referência exata antes de associar handlers.
- Preservar `main` e o binário original.

## 8. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Nenhuma execução do programa, alteração de Registro, registro OCX, DML ou modificação do binário foi realizada.
