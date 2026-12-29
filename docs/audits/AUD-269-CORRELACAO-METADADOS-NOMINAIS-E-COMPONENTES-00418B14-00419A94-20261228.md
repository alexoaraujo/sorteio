# AUD-269 — Correlação de metadados nominais e componentes em 00418B14–00419A94

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo e método

Continuação da AUD-268. Foram examinados os destinos de ponteiros encontrados nos grupos da região `00479F30–00479FE4`. A inspeção compara bytes, DWORDs e cadeias ANSI contíguas. Nenhum código foi executado.

## 2. Registros estruturais e blocos nominais

Alguns destinos são registros de ponteiros e escalares, não strings:

| Início | Campos observados | Classificação limitada |
|---|---|---|
| 00418B68 | +00→00418B50; +08=00050002; +1C→00418B60; +20→004DCB08 | registro misto |
| 00418C4C | +00→00418C24; +0C=00000416; +14→00418C34; +18→004DCB0C | registro misto |
| 0041901C | +00→00418FD4; +08=3; +10→00418FE4; +14→00419004; +18→004DCB10 | registro misto |
| 004186C4 | +00→0041868C; +08=3; +10→0041869C; +14→004186BC; +18→004DCAF0 | registro misto |
| 00419948 | +00→004198E8; +08=5; +10→004198F8; +14→0041993C; +18→004DCB18 | registro misto |
| 00419A14 | +00→004199BC; +08=2; +10→004199CC; +14→004199B4; +18→004DCB1C | registro misto |

Os campos indicados são offsets relativos ao início da linha. O padrão é compatível com pequenos registros de metadados, mas os valores escalares não foram interpretados como tipos, contagens de controles ou eventos.

## 3. Cadeias nominais e identificadores GUID-like

Os seguintes blocos contêm 16 bytes iniciais com formato GUID-like e, em seguida, cadeias ANSI legíveis:

| VA | Cadeia(s) ANSI observada(s) |
|---|---|
| 00418C04 | `DataEnvironment` |
| 00418D8C | `conBingo`; mais adiante `qryCartela` |
| 004190E0 | `lblQt_CartJogador` |
| 00419104 | `chkHabilitarPreVenda` |
| 004197A4 | `tmrHora`; `SSPanel5`; mais adiante `tmrR...` (cadeia seguinte requer delimitação) |
| 004197D4 | `txtDt_Atual`; `Label8`; mais adiante `tmrS...` (cadeia seguinte requer delimitação) |
| 00419840 | `imgBolaSorteada` |
| 00419860 | `lblBolasRecentes` |
| 004198D0 | `Bilhete` |
| 004199A4 | `Painel` |
| 00419A94 | `CartelaOLD`; `pnlNBola` |

Os primeiros 16 bytes dos blocos citados incluem sequências com a disposição típica de GUID em memória (por exemplo, prefixos `33 AD 4E/4F ... 99 66 CF 11 B7 0C 00 AA 00 60 D3 93`). A classificação é apenas de formato. Não foi feita resolução contra registry, type library ou catálogo COM, e não se atribui ProgID/CLSID/interface específica.

Os nomes `conBingo`, `qryCartela`, `DataEnvironment`, `tmrHora`, `imgBolaSorteada`, `lblBolasRecentes`, `chkHabilitarPreVenda`, `txtDt_Atual`, `CartelaOLD` e `pnlNBola` são evidência nominal de componentes/objetos no modelo do aplicativo. O texto sozinho não confirma que cada componente seja instanciado ou visível em todas as execuções.

## 4. Blocos binários adicionais

- `00418B14` começa com campos binários e bytes que não formam string ANSI contínua. A região inclui posteriormente a cadeia parcial `rsqryJog...`; sem terminador/contexto suficiente, não se atribui um nome completo.
- `00418C04` inicia com 16 bytes GUID-like e cadeia `DataEnvironment`, seguida por outros bytes binários.
- `00418D8C` começa com valores binários e depois contém `conBingo`, terminador, e a cadeia `rsqryCartela` a partir de `00418DA8). A presença textual é confirmada; o significado da cadeia não é inferido.
- `00419104` contém 16 bytes GUID-like seguidos por `chkHabilitarPreVenda`.
- `004198D0` contém 16 bytes não classificados (não é o mesmo padrão GUID-like observado nos exemplos acima) e depois `Bilhete`. Não se generaliza a classificação de GUID a esse bloco.

## 5. Ligações com os grupos de 00479F30

Os ponteiros dos grupos da AUD-268 levam a esses blocos. A associação física entre grupo e destino é demonstrada pelos DWORDs; a relação nominal é demonstrada pelas cadeias dentro dos destinos. Isso permite afirmar que o conjunto de metadados contém nomes de objetos/componentes e registros associados.

Não permite concluir que:
- os três DWORDs de cada grupo representem, em todos os casos, descriptor, handler e variável;
- o nome de componente corresponda a uma coluna/tabela do banco;
- os GUID-like identifiquem classe COM sem resolução externa;
- um timer, controle ou componente seja efetivamente acionado em runtime.

## 6. Conclusões

1. A região referenciada pelos grupos de `00479F30–00479FE4` contém diversos blocos de metadados com cadeias nominais legíveis.
2. Há nomes explícitos de componentes/objetos, incluindo `DataEnvironment`, `conBingo`, `qryCartela`, timers, labels, painéis, imagem e checkbox.
3. Alguns blocos começam com 16 bytes GUID-like, mas não houve identificação de CLSID/ProgID.
4. Os destinos `00418B68`, `00418C4C`, `0041901C`, `004186C4`, `00419948` e `00419A14` são registros mistos com ponteiros/valores, não nomes em texto.
5. A estrutura sustenta a presença de metadados de componentes do aplicativo; não comprova dispatch, evento, rotina associada ou estado runtime.

## 7. Próxima sequência prioritária

- Delimitar completamente as cadeias seguintes a `tmrHora` e `txtDt_Atual` em `004197A4` e `004197D4`.
- Inspecionar os alvos `00418B50`, `00418B60`, `00418C24`, `00418C34`, `00418FD4`, `00418FE4`, `00419004`, `0041868C`, `0041869C`, `004186BC`, `004198E8`, `004198F8`, `0041993C`, `004199BC`, `004199CC` e `004199B4`.
- Fazer correlação exata dos GUID-like com os recursos/metadata internos, sem resolução externa não evidenciada.
- Manter `main` intacta e continuar na branch de auditoria.

## 8. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática, sem execução dinâmica ou modificação do arquivo.
