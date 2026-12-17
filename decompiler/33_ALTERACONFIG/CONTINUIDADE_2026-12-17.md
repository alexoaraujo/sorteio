# Ponto de continuidade — Sorteio / AlteraConfig
Data: 2026-12-17
Branch de trabalho: `decompiler`
Branch de referência do pacote publicado: `main`

## Sincronização de referências

- `main`: `6d71e2628338a35b9429853f365157162c76d6c9` (publicação inicial do pacote `Sorteio/`).
- `decompiler`: sincronizada por commits atômicos; este documento é adicionado após a atualização de `ANALISE_FORENSE.md`.
- `Sorteio/Sorteio.exe` em `main`: 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- `decompiler/sorteio_original/Sorteio.exe`: mesmo blob Git. O PE é o mesmo artefato, não uma nova versão.
- `Sorteio/decompile/Sorteio.bas`: blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas, cabeçalho VB Decompiler 8.3.538. Segunda listagem descompilada; não é fonte VB6 original.
- `Sorteio/decompile/Sorteio.txt`: blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`, inventário de objetos/rotinas.
- `Sorteio/ctrlPainel.txt`: blob `7a83ccce81a73e6901e48a7b883d39309d19c095`, inventário de interface do OCX.

## Conclusões técnicas sincronizadas

1. **Conexão compartilhada por Registro:** AlteraConfig grava e Sorteio lê `User`, `Password`, `Nm_Server`, `Nm_Database`, `StrConexao` na seção `Conexao`. O consumidor identificado no Sorteio é `basRotinasBingo.Proc_5_0_485DD0`, rotulado `IniVarConexao`.
2. **Namespace condicional:** revisão 11 identifica `rtcImmediateIf` ordinal 681 escolhendo `LOTO`/`LOTOMANIA` no AlteraConfig. No Sorteio, o global `0x004DC0C4` recebe `LOTO` quando está vazio. A seleção é comum/condicional; não prova o valor do Registro em uma execução concreta nem todos os caminhos de inicialização.
3. **META.INI:** o literal `META.INI` também é AppName de chamadas VB6 ao Registro para chaves como `Cliente`. Isso não prova abertura de arquivo físico `meta.ini` pelo AlteraConfig. O arquivo físico versionado deve ser tratado separadamente; não reproduzir credenciais neste documento.
4. **ADO:** revisão 11 mapeia ConnectionString +24, Open +50 com argumentos BSTR vazios e Options=-1, State +88 e teste de estado. Isso não comprova conexão SQL ao vivo, execução SQL ou escrita no banco.
5. **CRIPTO:** AlteraConfig e Sorteio têm rotinas/call-sites próprios. Equivalência byte a byte, code page ANSI e caracteres acima de 0x7F ainda precisam de teste controlado sem credenciais reais.
6. **Mapa global `0x0040E038`:** produtor confirmado; consumidor externo ainda não confirmado. A integração de conexão não depende desse mapa, pois o Registro está observado em ambos os executáveis.
7. **VBGuard:** `+0x30C → TxtCondErro`, `+0x314 → TxtErro`; literal `0x004046B8` é BSTR UTF-16 `CRIPTO`. O significado semântico do marcador e o campo `+0x34` permanecem em aberto.

## Revisão 11 — escopo e limites

Readback `MARCO05_REV11_READBACK.md` registra CI 30 PASS nos runs 49391678673, 49391678352 e 49391678554; artefato 16808548871 verificado por SHA-256/CRC/conteúdo; quatro ZIPs de origem e manifestos verificados. O relatório registra 259 instruções/742 bytes nos callbacks de unwind, com delta normal de pilha zero dentro das premissas. `local_original_bytes_verified=false`, `live_sql_verified=false` e `semantic_equivalence=false`. Não elevar Marco 05 a concluído.

## Pendências prioritárias

| Prioridade | Tarefa | Critério de conclusão |
|---|---|---|
| P0 | Rastrear inicialização de `[0x004DC0C4]` no Sorteio | Callers e fluxo de seleção de produto demonstrados por CFG/def-use |
| P0 | Comparar CRIPTO entre os dois EXEs | Algoritmo, conversão ANSI, bytes e testes ASCII/acentos/>0x7F reproduzidos sem segredos |
| P1 | Investigar `frmVBGuard +0x34` e marcador `CRIPTO` | Origem, setter e todos os usos rastreados |
| P1 | Buscar consumidores de `0x0040E038` e quatro parâmetros extras | Receptor confirmado por fluxo de dados/call-site; ausência não inferida de busca linear |
| P1 | Correlacionar `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema` com Sorteio | Consumidores e persistência demonstrados |
| P2 | Atualizar matriz global de equivalência | Evidência de execução controlada em ambiente VB6/ADO, sem tocar banco real |

## Artefatos de referência

- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/ANALISE_FORENSE.md`
- `decompiler/33_ALTERACONFIG/MARCO05_REV11_READBACK.md`
- `decompiler/33_ALTERACONFIG/MARCO05_REV11_NAMESPACE_UNWIND.json`
- `decompiler/33_ALTERACONFIG/verify_marco05_rev11.py`
- Publicação principal: `main:Sorteio/decompile/Sorteio.bas`

## Estado de certificação

**Marco 05 permanece PARTIAL.** Não há comprovação de equivalência semântica integral, execução original, conexão SQL real, escrita em banco, nem consumidor do mapa global. As listagens descompiladas são evidência técnica, não fonte VB6 recompilável.


## Continuação da análise estática após a sincronização

### Namespace do Sorteio — conclusão mais restrita

A busca integral na listagem VB Decompiler 8.3.538 encontrou 17 referências a `0x004DC0C4`, concentradas em `IniVarConexao`. A única atribuição explícita visível é o fallback `LOTO` quando o valor está vazio (`0x00485E8D`/`0x00485EBF`). Não foi encontrado literal `LOTOMANIA` nem outra atribuição explícita a esse global na listagem. A propagação de `LOTOMANIA` ao Sorteio permanece não demonstrada; não assumir que o binário principal seleciona esse AppName. Escritas indiretas, inicialização externa ou outra variante não foram excluídas.

### CRIPTO — dois corpos no Sorteio

- `basSenhaMes.Proc_8_1_48D1E0`: XOR de caracteres com chave opcional `CCLSW`, usando `Asc`/`Chr`; sem etapa hexadecimal explícita.
- `Rotinas.Proc_14_15_4AE070`: núcleo XOR com chave opcional `CCLSW`, com conversão hexadecimal de entrada controlada por `arg_1C` e conversão hexadecimal de saída controlada por `arg_20`.
- `IniVarConexao` chama a segunda rotina em vários pontos. Os flags efetivos por call-site ainda não foram recuperados.
- AlteraConfig usa `rtcAnsiValueBstr`/`rtcVarBstrFromAnsi`; equivalência do núcleo XOR é provável, mas bytes idênticos/code page ainda não foram certificados.

### META.INI — consumo incompleto

Sorteio contém `GetSetting("META.INI", ..., "Cliente", ...)` em `0x00483948). O AppName literal está confirmado; o argumento Section não está resolvido. Não há leitura literal confirmada de `CopyRight` ou chave `Sistema`. Não considerar provado que Sorteio consuma todos os metadados gravados por AlteraConfig.

### Próxima ação técnica

Priorizar desmontagem dos argumentos nos call-sites de `Proc_14_15_4AE070` dentro de `IniVarConexao`, em seguida resolver o Section de `GetSetting("META.INI", ..., "Cliente", ...)` e buscar o consumidor de `Cd_Cliente`/demais metadados. Manter `0x0040E038` sem consumidor confirmado e Marco 05 como PARTIAL.


### ABI das rotinas CRIPTO — nova evidência estática

No PE original `Sorteio.exe`, o epílogo de `basSenhaMes.Proc_8_1_48D1E0` contém `ret 8` em `0x0048D720` (dois argumentos de pilha). Já `Rotinas.Proc_14_15_4AE070` contém `ret 1Ch` em `0x004AE97F` (sete argumentos de pilha). A segunda rotina testa `arg_1C` e `arg_20` para habilitar etapas hexadecimais. A listagem simplificada não exibe todos os argumentos; não inferir os flags efetivos nas chamadas de `IniVarConexao` sem reconstruir os sete argumentos e a convenção de chamada. A revisão seguinte deve começar pela pilha dos call-sites em `0x004861C5`, `0x0048622A`, `0x00486643`, `0x004866B7`, `0x00486863`, `0x00486A5D`, `0x00486B85` e `0x00486BEC`.


### Flags de CRIPTO resolvidos nos call-sites de conexão

Nos oito call-sites de `Rotinas.Proc_14_15_4AE070` dentro de `IniVarConexao` (`0x004861C5`, `0x0048622A`, `0x00486643`, `0x004866B7`, `0x00486863`, `0x00486A5D`, `0x00486B85`, `0x00486BEC`), a pilha mostra dois DWORD zero imediatamente antes da reserva/preenchimento do bloco de quatro DWORDs Variant. Como o callee testa `arg_1C` e `arg_20` e termina com `ret 1Ch` (sete DWORDs), esses dois zeros são os dois últimos argumentos efetivos: `arg_1C=0` e `arg_20=0` em todos os oito sites. Logo, a rotina não ativa conversão hexadecimal de entrada nem de saída nesses call-sites; usa o núcleo XOR sem etapas hex. Ainda falta a prova byte a byte/code page contra `frmConfigura.CRIPTO` (`Asc`/`Chr` versus conversões ANSI explícitas).


### META.INI/Cliente — divergência de seção comprovada

O chamador em `0x004AD874` invoca `RotinasSQL.Proc_3_2_483880` com `("BINGO", "BINGO", "SORTEIO")`. Dentro da rotina, o primeiro argumento é dereferenciado e usado como Section de `GetSetting("META.INI", Section, "Cliente", ...)` em `0x00483934–0x00483948`. A leitura é, portanto, `META.INI\\BINGO\\Cliente`. O AlteraConfig, por outro lado, grava `Cd_Cliente`, `Cliente`, `CopyRight` e `Sistema` com AppName `META.INI` e Section literal `LOTO` (`0x00407C7B–0x00407CF6`, `0x00407D1C–0x00407D97`). Existe divergência literal: `META.INI\\LOTO\\Cliente` não é a chave lida pelo Sorteio (`META.INI\\BINGO\\Cliente`). A integração dos metadados não está comprovada; procurar outro produtor de Section `BINGO` ou identificar diferença de produto/versão.


### Confirmação do fluxo META.INI em RotinasSQL

A listagem `decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas` mostra `arg_8` dereferenciado e enviado como Section a `rtcGetSetting` em `0x0048393D`; o caller `0x004AD874` passa `BINGO` como primeiro argumento. O valor retornado é comparado a `META_SISTEMAS`. Uma varredura de fontes recuperados selecionados (Rotinas, RotinasSQL, basRotinasBingo, basSORTEIO, basSenhaMes, frmFundo, frmSelecConfig, inicialização e módulos de metadados/configuração) encontrou essa leitura, mas nenhum `SaveSetting` correspondente para Section `BINGO`. Escopo limitado aos módulos examinados; não declarar ausência global.


### REV12 — varredura ampliada do produtor de META.INI/BINGO/Cliente

**Resultado:** produtor ainda não localizado no conteúdo versionado examinado. A conclusão permanece limitada ao inventário recuperável, não equivale a provar inexistência no ambiente instalado.

Escopo adicional desta revisão:

- Inventário recursivo da árvore `main` em `6d71e2628338a35b9429853f365157162c76d6c9`: 39 blobs, incluindo `Sorteio.exe`, dependências VB6/OCX/DLL, `SETUP1.EXE`, `ST6UNST.EXE`, `decompile/Sorteio.bas`, `decompile/Sorteio.txt` e `decompile/Sorteio.vdd`. Não há fonte VB6 original, instalador MSI/INF/INI separado ou outro executável de aplicação listado nessa árvore. `SETUP1.EXE` permanece candidato não inspecionado para extração de scripts/ações de instalação.
- Leitura integral da listagem `Sorteio/decompile/Sorteio.bas` (24.574 linhas): a única leitura `META.INI` relevante é a função em `0x00483948`; não há `SaveSetting`/`GetSetting` adicional com `META.INI` que identifique um produtor local. As demais persistências observadas no executável concentram-se em `Conexao`, `EMail` e `ProgDiaria`.
- Releitura da rotina recuperada `RotinasSQL.bas`: `arg_8` é dereferenciado e passado como Section a `rtcGetSetting`; o chamador `0x004AD874` passa `BINGO` como primeiro argumento. O valor `Cliente` é comparado com `META_SISTEMAS`.
- Releitura dos módulos recuperados de inicialização, metadados e configuração não revelou `SaveSetting` correspondente para `META.INI/BINGO/Cliente`. O resultado é negativo apenas para esses arquivos e a listagem do executável examinados.

**Hipóteses ainda abertas:** (1) gravação por `SETUP1.EXE`/ação de instalação; (2) gravação por outro executável não versionado; (3) chave criada manualmente por instalador/administrador; (4) artefato de outra versão/produto; (5) dado legado que o Sorteio apenas consulta. Não há evidência suficiente para escolher entre elas.

**Próximo passo P0:** extrair e analisar estaticamente `SETUP1.EXE` e `ST6UNST.EXE` sem executar; procurar scripts, tabelas de instalação e strings de `META.INI`, `BINGO`, `Cliente`, `SaveSetting` e APIs de perfil/registro. Em paralelo, obter inventário de outros executáveis da distribuição original. Não criar valor de Registro nem simular produtor sem evidência.

### REV12 — limites da equivalência CRIPTO

A evidência estática fecha os argumentos hexadecimais dos oito call-sites de `IniVarConexao`: todos usam XOR sem pré-decodificação/pós-codificação hexadecimal. Isso ainda **não** certifica equivalência byte a byte entre VB6 e Python. O teste de referência deve comparar as três rotinas em ambiente Windows com `MSVBVM60.DLL` e code page controlada, cobrindo ASCII, caracteres acentuados representáveis na ACP, caracteres não representáveis, bytes acima de `0x7F` e chaves de comprimentos distintos. Até executar esse teste no runtime, a implementação Python é uma reprodução algorítmica provável, não equivalência certificada.


### REV13 — inspeção estática dos instaladores VB6

Os dois binários candidatos foram lidos como bytes via Git blob/base64 e submetidos a extração estática de sequências ASCII e UTF-16LE. Nenhum binário foi executado.

- `SETUP1.EXE`: SHA-1 Git blob `832edb9c8ed1b68d4e3c73fa32280e7a877d67ff`, 249.856 bytes. Strings identificam `Visual Basic 6.0 Setup Toolkit`, classes `frmSetup1`/`basSetup1` e a instrução de customização pelo `SETUP.LST` e `SETUP1.FRM`. Também contém APIs genéricas de perfil/registro e registro de componentes. Não foram encontradas strings `META.INI`, `BINGO`, `Cliente`, `LOTO` ou `LOTOMANIA` no binário.
- `ST6UNST.EXE`: SHA-1 Git blob `e146f38e3f5b637cbada0a9a46dcedc5c4d4d990`, 73.216 bytes. Strings correspondem ao `Visual Basic Setup Toolkit Uninstaller` e à remoção de entradas/componentes de instalação. Não foram encontradas as strings-alvo `META.INI`, `BINGO`, `Cliente`, `LOTO` ou `LOTOMANIA`.
- A árvore `main` não contém `SETUP.LST` nem `SETUP1.FRM` externo. O `SETUP1.EXE` é o toolkit genérico; a lógica personalizada descrita pelas próprias strings depende dos arquivos externos de instalação/formulário, que não estão presentes no inventário.

**Conclusão REV13:** `SETUP1.EXE` e `ST6UNST.EXE` não apresentam evidência textual de serem o produtor específico de `META.INI/BINGO/Cliente`. O `SETUP1.EXE` não pode ser descartado como hospedeiro de ação customizada sem o `SETUP.LST` e o `SETUP1.FRM` usados na distribuição. A hipótese instalador perde força, mas permanece aberta por ausência desses arquivos. O produtor continua **não localizado**.

Foi adicionado `decompiler/16_AUTOMACAO/scan_installer_strings.py`, scanner reprodutível, somente leitura, que calcula SHA-256 e extrai strings ASCII/UTF-16LE. O workflow `01-inventory.yml` foi atualizado para incluir `installer_strings.json` no artifact `recovery-inventory`. A validação de CI desta alteração deve ser conferida separadamente; a inspeção manual acima é a evidência já obtida.


### REV13 — readback da CI e artefato

- Workflow `Sorteio recovery inventory`, run `50001464505`, conclusão `success`, HEAD `35c952c9b30df9332445d172534ddf4ad4f828d1`.
- Artifact `recovery-inventory` ID `17091077637`, ZIP SHA-256 `b830e9897d2b250e64af63383c063d90fd919b6ea759c46c03e6b9f416150edb`.
- `installer_strings.json` SHA-256 `18776cd02338114a9d1e3fe73e63dbc2eb526d5fe551e11bb9ea6b6326f8dc28`; scanner contou 1.549 sequências em `SETUP1.EXE` e 786 em `ST6UNST.EXE`. Confirmou `contains_meta_ini=false`, `contains_bingo=false` e `contains_cliente=false` nos dois executáveis.
- O scanner foi executado no runner Linux, sem execução dos binários VB6. A CI comprova reprodutibilidade do scanner e inclusão do JSON no artifact; não comprova comportamento do instalador em Windows.


### REV14 — implementação Python do núcleo CRIPTO e testes

Foram adicionados:

- `decompiler/33_ALTERACONFIG/cripto_compat.py`: implementa as três interfaces recuperadas (`frmConfigura.CRIPTO`, `basSenhaMes.Proc_8_1_48D1E0` e `Rotinas.Proc_14_15_4AE070`) sobre o mesmo núcleo XOR ANSI de chave cíclica, default `CCLSW`. A interface `Rotinas` também aceita flags independentes para entrada hexadecimal e saída hexadecimal.
- `decompiler/33_ALTERACONFIG/test_cripto_compat.py`: cobre equivalência entre wrappers, round-trip ASCII, acentos CP1252, os cinco slots CP1252 sem mapeamento gráfico, entrada/saída hexadecimal, flags hex desligadas e rejeição de code page multibyte/hex inválido.

A rotina agora preserva os bytes indefinidos de Windows-1252 como controles C1 para manter o mapeamento reversível em todo o intervalo de 256 bytes. O codec CP1252 é uma hipótese de ACP apropriada para instalação brasileira, não uma medição do computador-alvo.

**Exemplos de uso:**

```bash
python decompiler/33_ALTERACONFIG/cripto_compat.py "SORTEIO-123"
python decompiler/33_ALTERACONFIG/cripto_compat.py "SORTEIO-123" --output-format hex
python decompiler/33_ALTERACONFIG/cripto_compat.py "100C1E07120A0C61626570" --input-format hex --output-format text
python decompiler/33_ALTERACONFIG/cripto_compat.py "414243" --input-format hex --output-format hex
```

**Validação:** workflow `Sorteio recovery inventory` run `50001786191` terminou `success` no commit `cabcef6006a73ecd11395265e216ba2672788192`. O step `CRIPTO compatibility tests (emulation only)` e os demais steps do job passaram. A CI valida a implementação Python e seus vetores, não a equivalência com o executável/runtime VB6.

**Limite de certificação:** equivalência byte a byte com `MSVBVM60.DLL` ainda **não certificada**. Não há teste de execução VB6 no Windows alvo; DBCS/multibyte foi deliberadamente rejeitado e o ACP real do sistema de destino não foi observado. O módulo é uma implementação operacional do XOR ANSI single-byte, com code page explícita, não uma declaração de identidade binária em todas as configurações.


**Correção do identificador de CI da REV14:** o run que contém simultaneamente a versão atualizada do módulo e os testes de slots CP1252 é `50001802338` (HEAD `0ff5e3e0e2dde71d29751962aa43805be41d1433`), conclusão `success`. O run `50001786191` validou a versão anterior do módulo antes da inclusão do último teste; considerar `50001802338` como validação final da REV14.



### REV15 — readback de IniVarConexao e correção formal da semântica META.INI (2026-12-17)

#### 1. Inicialização e namespace usado pelo Sorteio

A rotina basRotinasBingo.Proc_5_0_485DD0 (IniVarConexao, início 0x00485DD0) lê o global 0x004DC0C4, aplica Trim e, se estiver vazio, grava nele o literal LOTO (0x00485E49–0x00485EBF). Em seguida usa esse valor como primeiro argumento (AppName) das chamadas GetSetting/SaveSetting. O trecho examinado não contém atribuição alternativa LOTOMANIA para esse global. Portanto, o comportamento demonstrado para esse caminho do executável Sorteio é fallback LOTO; não se pode afirmar que o AlteraConfig configurado para LOTOMANIA seja consumido por esse caminho sem evidência adicional de quem inicializa 0x004DC0C4 antes da rotina.

#### 2. Registro de conexão: leitura, defaults e persistência

IniVarConexao consulta AppName=LOTO (ou o conteúdo previamente fornecido em 0x004DC0C4), Section=Conexao, nas chaves User, Password, Nm_Server, Nm_Database e StrConexao.

- User e Password são lidos do Registro. Quando User está vazio, o fluxo prepara defaults e persiste User/Password; os literais sensíveis não são reproduzidos neste relatório.
- Nm_Server vazio recebe o default literal sqlBINGO e é gravado em Conexao.
- Nm_Database vazio recebe dbBINGO e é gravado em Conexao.
- StrConexao vazio é montado com o driver ODBC SQL SERVER, campos server, UID, PWD e database, e então persistido em Conexao.
- Os valores de usuário e senha passam pela rotina 0x004AE070 (núcleo CRIPTO já analisado) durante a montagem/normalização da string. O relatório não publica os valores de credenciais nem a string completa.
- Quando StrConexao já existe, o fluxo procura os marcadores UID= e PWD= e recompõe trechos da string usando os valores carregados e CRIPTO; o fluxo também atualiza os campos de conexão mantidos em memória.

Isso demonstra que o Sorteio não é apenas leitor passivo: IniVarConexao também inicializa e grava defaults no Registro. Não demonstra, por si só, que a conexão ADO tenha sido aberta com sucesso, nem que uma consulta ou escrita SQL tenha ocorrido.

#### 3. Semântica correta de SaveSetting e correção do texto legado

A ordem dos argumentos VB6 é SaveSetting(AppName, Section, Key, Setting). No AlteraConfig, as instruções em 0x00407C7B–0x00407CF6 e 0x00407D1C–0x00407D97 passam:

- AppName = "META.INI"
- Section = "LOTO"
- Key = "Cd_Cliente", "Cliente", "CopyRight" ou "Sistema"

Logo, os dados são armazenados no ramo de Registro HKCU\Software\VB and VBA Program Settings\META.INI\LOTO, com as chaves citadas. Não são quatro seções distintas LOTO, Cliente, CopyRight e Sistema. Referências anteriores neste relatório que descrevam essas strings como seções devem ser lidas como corrigidas por este adendo.

No Sorteio, RotinasSQL.Proc_3_2_483880 usa GetSetting("META.INI", arg_8, "Cliente", ...) em 0x0048392D–0x00483948. O caller em 0x004AD874 passa BINGO como primeiro argumento da rotina, e a rotina dereferencia esse argumento como Section. Assim, a leitura é AppName=META.INI, Section=BINGO, Key=Cliente — ramo HKCU\Software\VB and VBA Program Settings\META.INI\BINGO, valor Cliente.

Divergência confirmada: AlteraConfig grava META.INI / LOTO / Cliente; Sorteio lê META.INI / BINGO / Cliente. A chave escrita pelo AlteraConfig não satisfaz diretamente essa leitura. A hipótese de outro produtor para META.INI/BINGO/Cliente permanece aberta; não foi encontrado produtor correspondente nos módulos examinados. O arquivo físico meta.ini versionado é um artefato auxiliar artificial e não participa desta conclusão.

#### 4. Arquivo físico meta.ini — correção de proveniência obrigatória

O arquivo decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini foi criado artificialmente durante a reconstrução. Não é o arquivo original do produto, não é evidência de arquivo usado em runtime e não deve ser usado como fonte de servidor, banco, usuário, senha ou string de conexão. A evidência recuperada aponta para GetSetting/SaveSetting do runtime VB6, isto é, persistência no Registro do Windows. Não foi demonstrada abertura/leitura/gravação de um INI físico pelo AlteraConfig ou pelo trecho de inicialização examinado no Sorteio.

#### 5. Evidências e referências de código

- decompiler/02_CODIGO_RECUPERADO/basRotinasBingo.bas: Proc_5_0_485DD0, 0x00485DD0–0x00486BF8; fallback LOTO, leituras e gravações de Conexao, defaults sqlBINGO/dbBINGO, montagem de StrConexao.
- decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas: 0x0048392D–0x00483948, leitura META.INI / [arg_8] / Cliente; arg_8 é a Section.
- decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm: 0x00407C7B–0x00407D97, argumentos literais de SaveSetting para META.INI / LOTO.

#### 6. Estado atualizado e próximos critérios

| Item | Estado | Observação |
|---|---|---|
| LOTO/Conexao no Registro | Confirmado estaticamente | Sorteio lê, preenche defaults e grava valores; AlteraConfig grava as mesmas chaves para AppName de produto. |
| LOTOMANIA/Conexao consumido pelo Sorteio | Não demonstrado | O global observado recebe fallback LOTO; inicialização alternativa não localizada. |
| META.INI/LOTO/Cliente | Confirmado como gravação | AlteraConfig usa AppName META.INI, Section LOTO, Key Cliente. |
| META.INI/BINGO/Cliente | Confirmado como leitura | Sorteio usa AppName META.INI, Section BINGO, Key Cliente. |
| Produtor de META.INI/BINGO/Cliente | Pendente | Não localizado no escopo versionado examinado. |
| Arquivo físico meta.ini original | Não comprovado | O arquivo presente no repositório é auxiliar/artificial. |
| Conexão SQL em runtime | Não verificada | Não há execução real do binário ou conexão ao banco nesta revisão. |

Próximos passos P0: (a) rastrear todos os escritores do global 0x004DC0C4 e a ordem de inicialização/callers de IniVarConexao; (b) ampliar a busca de SaveSetting para o universo completo de módulos e binários disponíveis, procurando especificamente AppName=META.INI, Section=BINGO, Key=Cliente; (c) identificar a origem do ConfSite.clsConfSite no projeto web separado antes de atribuir a ele a string de conexão ASP; (d) testar CRIPTO em Windows/ACP compatível, sem credenciais reais. Marco 05 permanece PARTIAL e Marco 06 BLOCKED.


### REV16 — análise de 15_SORTEIO_EXE/02_CODIGO (2026-12-17)

Foi analisado o conjunto principal de fontes ADO, inicialização, SQL e ciclo do Sorteio. O relatório detalhado está em decompiler/33_ALTERACONFIG/REV16_ANALISE_15_SORTEIO_EXE_02_CODIGO.md.

Novas correlações:
- Main (004ACC40) chama IniVarConexao (00485DD0), prepara o provider SQLOLEDB, trata falha de conexão e chama Dt_Servidor (004A1DE0); este executa o texto Select getDate() as Dt_Atual.
- basQryBingoContratos.bas consolida contratos ADO de procedures e consultas por VA. sp_SORTEIO tem sete parâmetros, quatro Output com copybacks; sp_AtuInfoRodada_Config tem três InputOutput.
- Foram catalogadas consultas textuais para data do servidor, pausa, programação, status da rodada, contagem de jogadores e rodada atual.
- O fluxo de finalização combina sp_FinalizaRodada, atualização cliente de Jogador.Premios e inserção em Rodada_EmailGanhador, mas a semântica do gate de email permanece pendente.
- Os corpos T-SQL de sp_SORTEIO, sp_NovaRodada, sp_FinalizaRodada e sp_Creditos continuam não recuperados. Nenhuma conexão ou execução SQL real foi feita.
- Os adaptadores bas*Recuperado.bas são reconstruções offline/mockáveis, não código de produção certificado.

Marco 05 permanece PARTIAL e Marco 06 BLOCKED. Prioridade imediata: recuperar corpos T-SQL de backups/scripts/instância autorizada, correlacionar parâmetros ADO ao catálogo real, rastrear a conexão Main/ADO e fechar os slots +7C0/+3AC.


## REV21 — conexão e identidade ADO (2026-12-17)

Relatório: `decompiler/33_ALTERACONFIG/REV21_IDENTIFICACAO_CLSID_IID_E_OPEN.md`  
Commit do relatório: `67823a4effc56fcf4d447e807dfb25da92a84f2a`.

- Main: slots ADO confirmados por TypeLib; Provider +84, ConnectionString +24, Open +50, State +88.
- Open: ordem física confirma ConnectionString/UserID/Password como Variant Missing e Options = -1.
- IniVarConexao: caminho de StrConexao vazia constrói e persiste a string; caminho com string existente procura os valores atuais de User e Password e os substitui por CRIPTO em memória. Corrige-se a descrição anterior: não há busca por literais UID=/PWD=; procura os valores das credenciais dentro da string.
- AlteraConfig grava Nm_Server, Nm_Database, User, Password e StrConexao na seção Conexao sob AppName selecionado LOTO/LOTOMANIA.
- Coclasse ainda não identificada: 0x00419654 é argumento descritor de __vbaNew2, não CLSID demonstrado. 0x00418F44 permanece ponteiro de IID/contrato não decodificado.
- Pendente: obter bytes originais do PE nas estruturas de dados, identificar o descritor VB6 e correlacionar o IID efetivo; testar Provider/ConnectionString somente em harness isolado, sem SQL de produção.
- Nenhuma execução de binário, ativação COM, alteração de Registro ou conexão SQL nesta revisão.


## REV22 — IID ADO e hipótese de coclasse (2026-12-17)

Relatório: `decompiler/33_ALTERACONFIG/REV22_IID_ADO_CONNECTION_COCLASSE.md`  
Commit do relatório: `cdbfe857d1b9eeee7a67a64fc617d9458f745fff`.

- `DE_INIT_IIDS.csv` resolve `0x00418F44` como IID `00000515-0000-0010-8000-00AA006D2EA4`, interface `Connection15`, TypeInfo 62.
- Quatro calls do Main estão correlacionadas com Connection15: Provider +84, ConnectionString +24, Open +50, State +88.
- `ADO_25_ORIGINAL.json` declara a coclasse `Connection`, CLSID `00000514-0000-0010-8000-00AA006D2EA4`. É candidato fortemente compatível, mas ainda não foi ligado estruturalmente ao descritor `0x00419654`.
- Não confundir a criação do Main (`0x004DC0A8 / 0x00419654`) com a análise anterior de `__vbaNew2` para DataEnvironment (`0x004DC064 / 0x0040EDDC`).
- O DataEnvironment `envJogoBingo` inicializa `Connections(0)`, configura Data Source, Initial Catalog, User ID e Password e chama Open; não há prova de que essa instância seja o global do Main.
- Próximo P0: decodificar bytes/estrutura de `0x00419654`, mapear RVA/offset PE, identificar o mecanismo de criação e rastrear alias/ownership do global `0x004DC0A8`.
- Análise somente estática; sem execução, COM ou SQL.


## REV23 — CLSID ligado estruturalmente ao descritor (2026-12-17)

Relatório: `decompiler/33_ALTERACONFIG/REV23_RECONSTRUCAO_DESCRITOR_COM_CLSID.md`  
Commit inicial: `61141ec4e5f1a6d2be9b29fd0782327fd446f8d4`; correção do relatório: `0d57d50dc86392a663a94554276c3781f90517f8`.

- Leitura dos bytes do PE original `Sorteio.exe` (blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`), sem execução.
- Mapeamento PE corrigido: ImageBase `0x00400000`; .text RVA/raw `0x1000`; conversão `raw = PointerToRawData + (RVA - Section.VirtualAddress)`.
- VA `0x00419644` contém CLSID little-endian `00000514-0000-0010-8000-00AA006D2EA4` (ADO coclasse Connection).
- Descritor passado ao `__vbaNew2` começa em `0x00419654`; DWORD em +4 aponta para `0x00419644`.
- Main: `push 0x004DC0A8`, `push 0x00419654`, chamada IAT `0x0040129C` em VA `0x004ACCBE`. Isso liga o descritor com CLSID e o global que recebe a instância.
- IID `0x00418F44` = `00000515-0000-0010-8000-00AA006D2EA4` (Connection15), confirmando interface e coclasse como identidades distintas e coerentes.
- Campos adicionais do descritor e lifetime/Release ainda pendentes. Compatibilidade de Provider/ConnectionString e conexão SQL real não testadas.
- Corrigida e revogada a leitura intermediária errada de offset raw que confundiu o descritor com dados de string.


## REV24 — rastreamento do global ADO e ciclo de vida (2026-12-17)

Relatório: `decompiler/33_ALTERACONFIG/REV24_RASTREAMENTO_GLOBAL_ADO_LIFETIME.md`  
Commit do relatório: `1dc359e362075bdaa222a13a070b2d9f33003e5b`.  
REV23 refinada quanto ao IID do descritor: `01992573ed964c40fe12f89a4ecfd9a7cde88b6b`.

- Rastreados os mapas `PE_MAP_A_1..A_4` e `PE_MAP_B_1..B_6`: 60 blocos CMP/PUSH/MOV/MOV de criação condicional para o global `0x004DC0A8` (240 linhas de instrução correspondentes).
- No export `qryBINGO.bas`, 17 procedimentos contêm referências ao global, totalizando 120 linhas de instrução.
- Padrão: criação lazy por `__vbaNew2` com descriptor `0x00419654`, seguida de cópia da referência global para variáveis locais e reutilização.
- Correção importante: descriptor +8 aponta a `0x00418EB4`, IID `_Connection` (`00000550-...`), não a `Connection15`. O IID `Connection15` (`00000515-...`) aparece nos metadados dos checks/calls. Os dois contratos compartilham os slots usados pelo Main até `State`.
- O CLSID em `0x00419644` continua confirmado como coclasse ADO `Connection`.
- Os frees encontrados para variáveis locais (`__vbaFreeObj` / `__vbaFreeObjList`) não provam liberação do global. Não foi identificado nos mapas A/B um free explícito passando `0x004DC0A8` ou store explícito de zero nesse global.
- Ownership interno do `__vbaNew2` para este descriptor e cleanup do global no encerramento permanecem pendentes. Não transferir a análise do descriptor `0x0040EDDC`/global `0x004DC064` para este objeto.


## REV25 — descritor ADO e dispatcher __vbaNew2 (2026-12-17)

Relatório: `decompiler/33_ALTERACONFIG/REV25_DESCRITOR_ADO_E_DISPATCHER_NEW2.md`  
Commit do relatório: `cc75f3fb556950456b6a9d45e22bed3acd5cc954`.

- Readback dos bytes do PE original confirmou descriptor `0x00419654` em raw offset `0x19654`, com DWORD inicial zero, ponteiro CLSID em +4, IID `_Connection` em +8 e ponteiro para bloco de metadados em +0x0C.
- Em +0x10 há texto ASCII `lblAviso`; +0x18 é zero; +0x1C contém DWORD `0x32`. O significado formal desse DWORD permanece pendente.
- O bloco `0x00418E94` começa com comprimento `0x16` e texto UTF-16LE `Data Source`, seguido por GUIDs de interfaces ADO.
- Entrada ordinal 340 de `MSVBVM60.DLL` em `0x660D9CAF` foi lida diretamente: zera 0x20 bytes locais, chama dispatcher `0x660E3763`, chama helper `0x660D8F9A` e retorna com `ret 8`.
- O dispatcher zera o destino global e testa o bit 0 do primeiro byte do descriptor. Para `0x00419654`, o bit está zero, então o fluxo desvia do ramo bit-0-set que lê +0x1C. API COM exata, HRESULTs e ownership seguem pendentes.
- O descriptor ADO não deve herdar o layout/ownership do descriptor DataEnvironment `0x0040EDDC`.
- Nenhuma execução, ativação COM, conexão SQL ou alteração do Registro foi realizada.

### Próxima prioridade após REV25

1. Resolver as chamadas indiretas do ramo bit-0-zero em `0x660E3763` e a tabela de ponteiros usada.
2. Desmontar o helper `0x660D8F9A` sem confundir cleanup local com Release do global.
3. Correlacionar o bloco `Data Source` com os contratos ADO 2.5.
4. Continuar a busca pelo cleanup de `0x004DC0A8` no encerramento do projeto.


### REV25 — complemento: API de ativação COM identificada

Readback adicional do ramo efetivo de `0x660E3763`:
- Para descriptor com bit 0 zero e metadados +0x0C não nulos, o fluxo alcança `0x660E3A5F`.
- A chamada indireta em `0x660E3A6F` é identificada como `CoGetClassObject`.
- Argumentos reconstruídos: CLSID pointer = descriptor+4; `dwClsContext=5`; `pServerInfo=NULL`; `riid=IID_IClassFactory` (`00000001-0000-0000-C000-000000000046`); ponteiro de saída local.
- O código verifica o HRESULT antes de prosseguir. Isso confirma solicitação da class factory, não sucesso de ativação nem criação final da instância.
- Relatório REV25 atualizado no commit `e9ec1653d1aedcd1dd6f7ce84bad581cea0dde11`.

Próximo foco: decodificar as chamadas seguintes da class factory, identificar CreateInstance/QI/Release e fechar o helper `0x660D8F9A`, sem atribuir ownership global antes de provar o caminho.


### REV26 — ativação COM licenciada via IClassFactory2

- Complemento incorporado ao relatório REV25, commit `483020e9c8d3a590db89dedf405369d18fe01270`.
- GUID `0x660307D0` = `00000001-0000-0000-C000-000000000046` (`IID_IClassFactory`), usado em `CoGetClassObject`.
- GUID `0x660307C0` = `B196B28F-BAB4-101A-B69C-00AA00341D07` (`IID_IClassFactory2`), passado ao primeiro slot da factory via QueryInterface.
- Após QI, o código chama vtable offset `+0x1C`, que no contrato `IClassFactory2` corresponde a `CreateInstanceLic`.
- Sequência agora comprovada estaticamente: `CoGetClassObject -> QueryInterface(IClassFactory2) -> CreateInstanceLic`.
- Permanecem pendentes a identificação precisa dos argumentos/chave de licença e IID de saída, os HRESULTs completos e os Releases de cada interface.
- Nenhum COM foi ativado; nenhuma licença/chave foi extraída ou exibida; nenhum executável foi rodado.

Próxima prioridade: rastrear o buffer de argumentos de `CreateInstanceLic`, mapear o IID final e as chamadas Release nos caminhos de sucesso/erro; depois identificar cleanup global `0x004DC0A8`.



## REV27 — desmontagem de IClassFactory2/CreateInstanceLic (2026-12-17)

Relatório: `decompiler/33_ALTERACONFIG/REV27_DESMONTAGEM_ICLASSFACTORY2_CREATEINSTANCELIC.md`  
Commit do relatório: `49c6dda91ea2348ebe393bb3e1cfafb46fe4c2f1`.

- A DLL original `decompiler/sorteio_original/MSVBVM60.DLL` foi relida como blob Git `794c35890febf980e4d86402a72bb58d83139110`, 1.386.496 bytes, ImageBase `0x66000000`; nenhuma execução.
- No ramo efetivo do dispatcher, `CoGetClassObject` usa CLSID pointer `[EBX+4]`, CLSCTX=5, pServerInfo=NULL e IID_IClassFactory. O HRESULT é testado.
- O ponteiro da factory recebe QueryInterface com IID_IClassFactory2 (`B196B28F-BAB4-101A-B69C-00AA00341D07`); HRESULT testado. A factory original recebe Release pelo slot +8 após QI no caminho linear.
- A interface IClassFactory2 recebe chamada pelo slot +0x1C (CreateInstanceLic). EDI foi zerado no prólogo; os dois argumentos passados por EDI são NULL.
- A sequência de argumentos contém `[EBX+8]`, `[EBP-0Ch]` e ESI. O descriptor conhecido coloca em +8 o ponteiro para IID _Connection; +0C aponta para bloco de metadados. O código chama OLEAUT32 ordinal 4 com dados desse bloco e guarda o resultado em [EBP-0Ch].
- Há uma anomalia de correspondência entre os campos do descriptor e a assinatura de CreateInstanceLic; a semântica exata de bstrKey/riid não foi fechada. Não declarar que a chave de licença foi recuperada ou que a ativação funciona.
- O HRESULT de CreateInstanceLic é testado; há Release da IClassFactory2 no caminho linear examinado. Todos os caminhos de erro e ownership do objeto retornado permanecem pendentes.
- Helper 0x660D8F9A contém manipulação de temporários/estruturas; ainda não é comprovado como destrutor do objeto global. Cleanup/ownership de 0x004DC0A8 continua pendente.

**Próximo P0:** confirmar o nome do ordinal 4 na OLEAUT32 correspondente; reconstruir prólogo e origem de EBX/ESI; mapear todos os ramos HRESULT/Release; seguir o ponteiro de saída até o global 0x004DC0A8; só depois correlacionar com DataEnvironment conBingo. Nenhuma execução COM/SQL ou alteração de Registro.


### REV27.1 — ordinal OLEAUT32 confirmado

- Leitura estática de `decompiler/sorteio_original/OLEAUT32.DLL`, blob `32fea239ac0fdd4cad7d8b8f344da42b77fecfad`, tabela de exports confirmou ordinal 4 = `SysAllocStringLen`.
- No ramo do dispatcher, a origem é `[EBX+0C]+4` e o comprimento é `DWORD([EBX+0C])/2`. Para o bloco estático `0x00418E94`, o DWORD inicial é zero; o BSTR resultante é vazio.
- Esse BSTR é armazenado em `[EBP-0Ch]` e participa da chamada `CreateInstanceLic`. Pela assinatura padrão, os campos aparentam não compor uma combinação plausível de bstrKey/riid: `[EBX+8]` aponta ao IID `_Connection`, e o outro argumento é BSTR vazio. Tratar como anomalia não resolvida, sem inferir sucesso/falha da ativação.
- Relatório REV27 atualizado no commit `12e64155148fd9049972498c45212254872593fa`. Próximo passo permanece reconstruir EBX/ESI, todos os ramos HRESULT/Release e destino de saída antes de tirar conclusão sobre ativação licenciada.


### REV28 — correção do ramo BSTR e qualificação do slot +0x1C

- Releitura byte a byte de `0x660E3AA0–0x660E3AD3` corrigiu a interpretação do `JZ`: ele usa as flags do `CMP EAX, EDI` após `SysAllocStringLen`, com EDI zerado. Portanto, testa retorno NULL da alocação BSTR; não testa diretamente o DWORD inicial do bloco de metadados.
- A OLEAUT32 versionada confirma ordinal 4 = `SysAllocStringLen`. Sua implementação em `0x65341449` calcula tamanho mínimo e tenta alocar mesmo com cch=0; o retorno depende da alocação/helper, logo comprimento zero não prova BSTR NULL.
- Se o BSTR não for NULL, o fluxo prepara argumentos e executa `call [ecx+0x1C]` em `0x660E3AD1`. O slot é compatível com `IClassFactory2::CreateInstanceLic` apenas se ECX for a vtable esperada.
- Contradição: imediatamente antes, ECX é carregado de `[EBX+0x0C]`; com EBX apontando ao descriptor original, esse campo leva ao bloco `0x00418E94`, cujo DWORD inicial é zero. A região é seção `.text` (características `0x60000020`, sem bit de escrita). Assim, não se pode declarar chamada COM válida ou ativação licenciada efetiva sem provar o receptor e a origem dos registradores.
- Estado revisado: CoGetClassObject/IID_IClassFactory e QI/IID_IClassFactory2 confirmados; instrução indireta no slot +0x1C confirmada; identificação como CreateInstanceLic é compatível, mas execução com ECX válido não demonstrada. BSTR vazio não é comprovado como chave válida.
- Relatório REV27/REV28 atualizado no commit `4b970aadfc5abc46501745f00014e8436c7aef30`.
- Próximo P0: rastrear EBX/ECX/EAX desde o prólogo do dispatcher, analisar todos os branches/HRESULTs e validar boundaries do ramo alternativo; depois seguir a saída até `0x004DC0A8` e comparar com `conBingo`.


#### REV28.1 — xrefs do descriptor

- Varredura byte a byte no PE original `Sorteio.exe`: DWORD `0x00418E94` aparece uma vez, em `0x00419660` (campo +0x0C do descriptor); DWORD `0x00419654` aparece 60 vezes, em linha com os 60 call-sites lazy catalogados na REV24.
- Não há referência absoluta adicional ao bloco de metadados no executável. Isso não exclui referências indiretas ou cópias em runtime; não foi encontrada evidência estática de inicialização direta do DWORD zero do bloco.
- Relatório complementado no commit `f68ef3a3bf2fdbd21319432f321156f29031b139`. A inconsistência de ECX/receptor continua sem resolução.
