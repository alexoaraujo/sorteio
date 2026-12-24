# Execução da sequência técnica prioritária 1–6
Data: 2026-12-24
Projeto: Sorteio Decompiler

## Resultado executivo

A sequência foi executada até onde a evidência disponível permite. Foram localizados exports não vazios para módulos vazios na cópia reconstruída, corrigido o contexto da suíte Python, executados testes ampliados e verificada a disponibilidade do compilador VB6. Exports decompilados não foram copiados para o projeto principal como se fossem fonte VB6, pois isso criaria uma falsa recuperação.

## 1. Recuperação e classificação dos módulos vazios

A cópia `sorteio\` declara `basCONST.bas`, `basSORTEIO.bas` e `Rotinas.bas`, mas os três arquivos estão vazios (0 bytes). A busca encontrou artefatos decompilados correspondentes:

| Módulo | Export encontrado | Linhas | Bytes | Procedimentos | Estado |
|---|---|---:|---:|---:|---|
| `basCONST.bas` | `decompiler\vb decompiler\basCONST.bas` | 193 | 7.129 | 1 | Inicializador/estrutura descompilada |
| `basSORTEIO.bas` | `decompiler\vb decompiler\basSORTEIO.bas` | 135 | 5.146 | 1 | Inicializador/estrutura descompilada |
| `Rotinas.bas` | `decompiler\vb decompiler\Rotinas.bas` | 3.512 | 135.058 | 18 | Export descompilado |

Há variantes menores em `02_CODIGO_RECUPERADO` e cópias históricas. Os hashes diferem; não foram mescladas automaticamente. Os exports contêm endereços, temporários e chamadas de baixo nível; não são substitutos diretos do fonte VB6.

**Decisão:** manter os arquivos vazios no snapshot sem sobrescrita. A recuperação semântica exige mapear procedimentos, argumentos, globais, referências COM e efeitos laterais para VB6 legível e compilável.

## 2. Comparação e proveniência

Os pseudocódigos em `sorteio\` têm hashes distintos dos exports. Também existem versões divergentes de `basRotinasBingo`, `RotinasSQL` e `qryBINGO`. A consolidação deve escolher a versão primária por origem, data, integridade e correspondência ao executável — não apenas pelo tamanho.

## 3. Dependências e compilação VB6

O `Project.vbp` declara referências COM/ActiveX, controles OCX e DataEnvironment. A verificação não encontrou `VB6.EXE` no PATH nem as chaves esperadas de instalação do Visual Basic 6. Portanto, não foi possível compilar neste ambiente. Isso não prova que o compilador inexista em outro volume ou máquina.

## 4. Testes

Executado da raiz `decompiler`, com `PYTHONPATH` configurado:

```
py -3 -m pytest -q python_qt\tests --ignore=python_qt\tests\sqlserver\test_legacy_procedures.py
34 passed in 1.09s
```

- 34 testes passaram.
- O único arquivo excluído depende de `pyodbc` e SQL Server; o ambiente não possui `pyodbc`.
- `py -3 -m compileall -q python_qt`: aprovado.
- Os nove testes direcionados de `SenhaMes` estão incluídos nos 34.
- Não são testes diferenciais contra o executável legado.
- Artefatos `__pycache__` removidos; `git status --short` ficou limpo.

## 5. Contratos não sensíveis de SenhaMes

Foi preservada a separação entre metadados estruturais, apresentação/coleta de entrada, serviço externo legítimo de autorização e persistência/integração. Não foi inferido nem implementado algoritmo de geração, derivação, validação ou contorno de credenciais. O contrato funcional pendente deve ser documentado por requisitos legítimos e testes autorizados.

## 6. Matriz atualizada

| Área | Evidência | Estado |
|---|---|---|
| Inventário | 4.918 arquivos listados | Concluído no escopo da varredura |
| Referências VBP | 423 referências; 14 ausentes em projetos Probe; 11 arquivos vazios | Parcial |
| basCONST | Export com 1 rotina | Semântica pendente |
| basSORTEIO | Export com 1 rotina | Semântica pendente |
| Rotinas | Export com 18 rotinas | Semântica pendente |
| Suíte Python não SQL | 34 aprovados | Aprovado |
| Teste SQL Server | Bloqueado por dependência/ambiente | Pendente |
| Compilação VB6 | Compilador não localizado | Pendente |
| Equivalência com legado | Não executada | Pendente |

Critérios de fechamento: baseline imutável; resolver VBP e dependências; reconstruir procedimentos com rastreabilidade; compilar com toolchain VB6/OCX corretos; testar SQL em banco isolado; executar comparação diferencial; calcular percentuais somente após critérios de aceite.

**Conclusão:** etapas 1–6 avançaram com evidência. O sistema permanece não liberável até compilação VB6, testes SQL e equivalência funcional.


## 7. Verificação complementar de componentes ActiveX

A busca dirigida confirmou que os oito controles OCX declarados no `Project.vbp` estão presentes em `C:\Windows\SysWOW64` e também existem cópias de referência nos diretórios `sorteio_original` dos três workspaces analisados. O runtime `MSDERUN.DLL` foi encontrado nas cópias de referência, mas não foi confirmado em `System32/SysWOW64` por esta busca.

Controles localizados: `tidate6.ocx`, `titime6.ocx`, `tinumb6.ocx`, `ssa3d30.ocx`, `ctrlPainel.ocx`, `ssdw3bo.ocx`, `todg6.ocx` e `ctrlCartela15.ocx`.

**Interpretação:** as dependências binárias ActiveX principais estão disponíveis no sistema. Isso não comprova registro COM correto, compatibilidade de versão, presença das licenças de design-time nem substitui a instalação do compilador VB6. O bloqueio de compilação permanece por ausência de evidência do toolchain VB6.


## 8. Continuação da análise de toolchain, VBP e semântica dos módulos — 24/12/2026

### 8.1 Busca de compilador

Foi realizada nova busca dirigida por `VB6.EXE` nos diretórios `C:\\Program Files (x86)`, `C:\\Program Files` e diretórios selecionados de ferramentas/análise em `D:\\Ghidra_Loto`. Nenhuma ocorrência foi retornada. A busca não cobre todos os volumes nem prova inexistência absoluta do compilador.

### 8.2 Dependências declaradas no descritor

Leitura direta de `D:\\Ghidra_Loto\\_analysis_sql_serialization_20261223\\sorteio\\Project.vbp` confirmou:
- Referência OLE Automation (`stdole2.tlb`).
- Referência Data Environment Runtime (`MSDERUN.DLL`) apontando para o caminho legado `C:\\Arquivos de programas\\Arquivos comuns\\Designer\\MSDERUN.DLL`.
- Oito objetos OCX: `tidate6.ocx`, `titime6.ocx`, `tinumb6.ocx`, `ssa3d30.ocx`, `ctrlPainel.ocx`, `ssdw3bo.ocx`, `todg6.ocx` e `ctrlCartela15.ocx`.
- Seis módulos e nove formulários declarados; `Rotinas.bas` e `RotinasSQL.bas` não constam neste descritor.

Os oito OCX foram localizados anteriormente em `C:\\Windows\\SysWOW64`; cópias de referência também existem nos workspaces. A localização física não demonstra que o COM esteja registrado corretamente, que a versão seja a esperada ou que as licenças de design-time estejam disponíveis. A busca automatizada ampla no Registro não foi concluída; portanto o estado de registro COM permanece **não verificado**. Não foi feita alteração de Registro nem registro de componentes.

### 8.3 Evidência semântica inicial de basSORTEIO

A leitura de um trecho do export `basSORTEIO.bas` encontrou a consulta SQL `Select getDate() as Dt_Atual`, leitura do campo `Dt_Atual` e referências a `Dt_Servidor` obtidas por chamada associada a `qryBINGO`. O trecho também contém caminhos de tratamento de erro e chamadas COM de baixo nível. Isso sustenta uma hipótese de rotina relacionada à obtenção/comparação de data local e data do servidor, mas não permite afirmar a regra de negócio completa, a assinatura VB6 original nem o comportamento integral. Classificação: **indício semântico parcial; sem reconstrução aprovada**.

### 8.4 Limites do export Rotinas

A leitura do final do export `Rotinas.bas` mostra instruções de baixo nível, chamadas de propriedade/método e tratamento de erro; aparece referência textual a `padZero`, mas o fragmento não basta para fixar assinatura, contrato ou semântica da rotina. Não transformar esse pseudocódigo em fonte VB6 sem rastrear caller/callee, argumentos e efeitos observáveis.

### 8.5 Decisões de segurança e integridade

- Nenhum arquivo original, executável, módulo vazio ou dependência foi sobrescrito.
- Nenhum componente COM foi registrado/desregistrado.
- Nenhum banco foi modificado ou usado para teste destrutivo.
- A compilação VB6, validação de registro/licenças ActiveX, testes SQL Server e equivalência diferencial permanecem pendentes.

**Estado desta continuação:** avanço de inventário e interpretação preliminar; nenhum gate de compilação ou equivalência funcional foi fechado.


## 9. Inventário procedimento-a-procedimento dos exports — 24/12/2026

Foi feita leitura integral em memória dos três exports, sem alterar os arquivos originais, e extração automatizada dos cabeçalhos de procedimento, literais SQL, ramos `GoTo loc_`, chamadas COM de vtable e slots de argumento observados.

| Export | Procedimentos encontrados | Evidência adicional |
|---|---:|---|
| `basCONST.bas` | 1 | 45 referências a ramos, 18 chamadas COM de vtable; nenhum literal SQL extraído; presença de slot `arg_C`. |
| `basSORTEIO.bas` | 1 | 32 referências a ramos, 11 chamadas COM de vtable; literal SQL `Select getDate() as Dt_Atual`. |
| `Rotinas.bas` | 18 | 786 referências a ramos e 252 chamadas COM de vtable no total; 4 procedimentos contêm literais SQL extraídos. |

Os 18 cabeçalhos de `Rotinas.bas` são: `Proc_14_0_4A25E0`, `Proc_14_1_4A3230`, `Proc_14_2_4A3EE0`, `Proc_14_3_4A4860`, `Proc_14_4_4A5D70`, `Proc_14_5_4A7190`, `Proc_14_6_4A7BA0`, `Proc_14_7_4A8C20`, `Proc_14_8_4A9530`, `Proc_14_9_4AA570`, `Proc_14_10_4AAF50`, `Proc_14_11_4AB930`, `Proc_14_12_4AC310`, `Proc_14_13_4ACC40`, `Proc_14_14_4ADD10`, `Proc_14_15_4AE070`, `Proc_14_16_4AE990` e `Proc_14_17_4AF690`.

### Literais SQL localizados em Rotinas

1. `Proc_14_0_4A25E0`: consulta `Rodadas_Pausadas` com `LEFT JOIN Usuarios` e alias `UsuPausa`, filtrando `ID_Rodada = ?`. Evidência sugere leitura de rodada pausada e apelido do usuário associado; ainda falta rastrear origem do parâmetro e destino do recordset.
2. `Proc_14_5_4A7190`: consulta `TOP 8` em `ID_Programacao`, com formatação de `Data` em data/hora. A finalidade de UI/ordenação não foi comprovada no trecho.
3. `Proc_14_7_4A8C20`: consulta `COUNT(DISTINCT Cd_Jogador)` em `Cartelas`. Evidência de contagem de jogadores distintos; filtro/escopo devem ser recuperados do contexto restante.
4. `Proc_14_12_4AC310`: consulta `TOP 1` em campos `ID_Rodada`, `Cd_Rodada`, `Dt_IniRodada`, `TipoRodada` e campos subsequentes truncados pelo limite de extração. A finalidade exata permanece em aberto.

A extração encontrou 18 procedimentos em `Rotinas`, 1 em `basCONST` e 1 em `basSORTEIO`; isso é cobertura de cabeçalhos no export, não prova que sejam todos os procedimentos do módulo original. O número de ramos e chamadas COM é métrica estática de instruções, não medida de complexidade funcional ou percentual de recuperação.

### Próxima etapa por procedimento

Para cada um dos 20 procedimentos, correlacionar endereço inicial e referências com Ghidra/callers, recuperar argumentos e variáveis globais, mapear objetos COM/recordsets, SQL completo, efeitos de escrita e tratamento de erro. Somente depois elaborar implementação VB6 legível e testes diferenciais. Não copiar pseudocódigo decompilado para a reconstrução.

**Status:** mapeamento estrutural aprofundado; semântica parcial; nenhum módulo declarado 100% reconstruído.


## 10. Instalação VB6 confirmada e tentativa de compilação isolada — 24/12/2026

A informação de instalação foi confirmada no próprio Windows por chave de instalação e entrada de desinstalação:
- Produto: Microsoft Visual Basic 6.0 Professional Edition.
- Diretório registrado: `D:\\Program Files (x86)\\Microsoft Visual Studio\\VB98`.
- Executável localizado: `D:\\Program Files (x86)\\Microsoft Visual Studio\\VB98\\VB6.EXE`.

A leitura direta do `Project.vbp` usado para a tentativa identificou **8 módulos** (não 6): `RotinasSQL`, `basRotinasBingo`, `basSenhaMes`, `qryBINGO`, `basCONST`, `basSORTEIO`, `Rotinas` e `modVBGuard`; além de 9 formulários e do designer `envJogoBingo.dsr`. Essa evidência corrige a contagem anterior e também corrige a afirmação de que `Rotinas.bas`/`RotinasSQL.bas` não constavam desse VBP específico. A presença de arquivos com esses nomes no projeto não comprova que estejam preenchidos ou semanticamente recuperados.

### Tentativa de build

Foi criada uma cópia de validação em `D:\\Ghidra_Loto\\_build_validation_20261224\\project`, copiando os arquivos do projeto, exceto o executável legado, para que o build não pudesse sobrescrever `C:\\loto\\Sorteio.exe` nem o snapshot-fonte. O primeiro build com `VB6.EXE /make` parou com código 1 porque a referência DataEnvironment aponta para o caminho legado inexistente `C:\\Arquivos de programas\\Arquivos comuns\\Designer\\MSDERUN.DLL`.

Foi localizada uma cópia de `MSDERUN.DLL` em `D:\\Ghidra_Loto\\_analysis_sql_serialization_20261223\\decompiler\\sorteio_original\\MSDERUN.DLL` (136.192 bytes; versão 6.00.8804; SHA-256 `B49A5BDD1FD88DE34D807D68A8E18068EF906844D925D3A486F5BEA4A031EE84`; PE x86). Em uma segunda tentativa, somente a cópia de staging do VBP foi ajustada para apontar para esse arquivo. O VB6 ainda retornou código 1 e informou que a referência `DERuntime` não pôde ser carregada. Nenhum registro COM foi alterado, nenhuma DLL foi registrada e nenhum arquivo do projeto original foi modificado.

### Estado do gate

- [x] Instalação VB6 confirmada e executável encontrado.
- [x] Build tentado em staging isolado, sem sobrescrever o executável original.
- [ ] Referência DataEnvironment resolvida e carregável.
- [ ] Build VB6 concluído com sucesso.
- [ ] Validação dos OCX, registro COM e licenças design-time.

**Conclusão:** o bloqueio deixou de ser “compilador não localizado” e passou a ser “dependência DataEnvironment DERuntime não carregável”. Não existe build aprovado nesta etapa; a tentativa falhou antes de validar o restante do projeto. O sistema continua BLOCKED / NÃO LIBERAR.


## 11. Diagnóstico dirigido da referência DataEnvironment — 24/12/2026

A inspeção do `envJogoBingo.dsr` confirma que se trata de um designer DataEnvironment (designer CLSID `{C0E45035-5775-11D0-B388-00A0C9055D8E}`) e que o recurso binário é carregado de `envJogoBingo.dsx`. O export do designer contém propriedades de conexão (Data Source, Initial Catalog, User ID e Password); valores de conexão/credenciais não foram reproduzidos nem divulgados.

Consulta dirigida ao Registro, nas chaves `HKCR\\CLSID\\{C0E45035-5775-11D0-B388-00A0C9055D8E}`, `InprocServer32` e chaves TypeLib relacionadas, não encontrou registro para esse CLSID nas visões consultadas. Isso é compatível com a falha de carregamento do DataEnvironment, mas não identifica por si só todos os componentes faltantes nem autoriza registrar DLLs sem validar a origem/versão.

A DLL de referência encontrada no workspace tem assinatura Authenticode ausente. Isso não determina, isoladamente, integridade ou legitimidade; por isso ela foi usada somente para tentativa de leitura/build em staging e não foi instalada nem registrada. Próxima ação: identificar o pacote oficial compatível do Data Environment Designer/Runtime e sua procedência, comparar hashes/versões e só então planejar a instalação controlada. Não registrar DLL de origem incerta nem alterar a máquina de trabalho para forçar o build.

**Resultado:** dependência DataEnvironment e registro do designer continuam bloqueando o build. Projeto original preservado.

## 12. Correção explícita do inventário VBP

A leitura direta do `Project.vbp` localizado em `_analysis_sql_serialization_20261223\\sorteio` mostrou oito declarações `Module=`, incluindo `RotinasSQL` e `Rotinas`. As menções anteriores neste documento a “seis módulos” e à ausência de `Rotinas.bas`/`RotinasSQL.bas` referem-se a um descritor/pasta diferente ou foram incompletas; não devem ser aplicadas a este VBP. O inventário canônico deve manter o caminho do descritor junto da contagem para evitar misturar snapshots.


## 13. Verificação de presença e tamanho dos módulos do VBP canônico — 24/12/2026

Varredura direta dos oito caminhos `Module=` no VBP `_analysis_sql_serialization_20261223\\sorteio\\Project.vbp` confirmou que todos os oito arquivos existem. Três estão vazios:

| Módulo | Bytes | Estado físico |
|---|---:|---|
| `RotinasSQL.bas` | 14.725 | Presente, não vazio |
| `basRotinasBingo.bas` | 10.996 | Presente, não vazio |
| `basSenhaMes.bas` | 25.681 | Presente, não vazio |
| `qryBINGO.bas` | 74.118 | Presente, não vazio |
| `basCONST.bas` | 0 | **Vazio** |
| `basSORTEIO.bas` | 0 | **Vazio** |
| `Rotinas.bas` | 0 | **Vazio** |
| `modVBGuard.bas` | 3.627 | Presente, não vazio |

Os nove formulários declarados também existem no diretório do projeto. A presença física não significa que o conteúdo seja fonte VB6 original: os arquivos não vazios deste snapshot são exports recuperados/decompilados já classificados como baixo nível, e ainda não passaram por compilação. Os três módulos vazios continuam como lacunas explícitas. Nenhum deles foi preenchido com pseudocódigo.


## 14. Reconciliação dos 18 procedimentos do módulo lógico Rotinas — 24/12/2026

A reconciliação do `MAPA_PROCEDIMENTOS_142.csv` com os exports e os auxiliares já existentes confirmou 18 entradas do arquivo lógico `Rotinas.bas`, cada uma associada a uma VA e a um artefato de recuperação. A classificação atual é:

- **14 adaptadores de caminho normal**: `rsPausa`, `sp_AtualizaSituacaoProgramacao`, `sp_FinalizaRodada`, `rsAcompProgramacao`, `VerStatusRodada`, `rsQtJogadorRodada`, `sp_AtuStatusRodada`, `sp_InterrompeRodada`, `sp_RestartaVendaRodada`, `sp_AtuTempoRodada`, `rsInfoRodadaAtual`, `StrZero`, `fSQL` e `padZero`.
- **4 parciais**: `sp_AtuInfoRodada_Config`, `sp_CompraCartelas`, `Main` e `CRIPTO`.

O mapa liga essas rotinas a artefatos separados sob `15_SORTEIO_EXE\\02_CODIGO`: binders de consulta/comando, copybacks ADO, finalização de rodada, inicialização e rotinas utilitárias. Isso evita duplicar os 18 corpos de baixo nível dentro de `Rotinas.bas`: o arquivo no snapshot principal permanece vazio e o export bruto é evidência não compilável, não fonte VB6 restaurado. Os adaptadores são isolados para testes com mocks; não devem ser ligados diretamente ao banco real. Em particular, `sp_FinalizaRodada` tem um adaptador de caminho normal, mas transações, handler e corpo T-SQL do servidor continuam pendentes; `sp_CompraCartelas` mantém retorno Variant não recuperado; `CRIPTO` não foi reconstruída integralmente.

### Revalidação dos testes Python

Reexecutados no workspace local:
- `py -3 -m pytest -q python_qt\\tests --ignore=python_qt\\tests\\sqlserver\\test_legacy_procedures.py`: **34 passed**.
- `py -3 -m compileall -q python_qt`: exit code 0.
- Diretórios `__pycache__` removidos após a execução; `git status --short` não apresentou alterações.

O teste SQL Server continuou excluído por depender de `pyodbc`/instância SQL configurada. Esses testes Python validam a suíte existente, não compilam os módulos VB6 nem demonstram equivalência do aplicativo legado.


## 15. Verificação estática do pacote MDAC legado — 24/12/2026

Foi localizado o instalador `MDAC_TYP.EXE` no conjunto original do Sorteio. Metadados locais: versão 2.50.4403.12, 7.856.352 bytes, assinatura Authenticode **Valid**, SHA-256 `B4893E0FBAE52C19E0DA0CD699FCF6CE066C91B7C1C12E36095709A32E3AF6C0`. A listagem do CAB extraído e dos sub-CABs `mdacone.cab`, `mdactwo.cab` e `mtxfiles.cab` não encontrou `MSDERUN.DLL` nem nomes DataEnvironment. Nenhum instalador foi executado.

Isso diferencia a dependência ausente do pacote MDAC 2.5 encontrado: o pacote disponível é autenticado e identificável, mas não fornece o runtime/design-time DataEnvironment que o VB6 requer para carregar `DERuntime`. A cópia separada `MSDERUN.DLL` permanece sem assinatura digital; não foi instalada nem registrada. Próxima ação segura é localizar a mídia/instalador original de Visual Studio/VB6 que contenha o componente DataEnvironment compatível, ou recuperar seu CLSID/TypeLib/registro de uma instalação de referência confiável.

## 16. Diagnóstico conclusivo do Data Environment e nova tentativa de build — 24/12/2026

### 16.1 Correção de interpretação COM

Os GUIDs das linhas `Object=` do VBP identificam TypeLibs (bibliotecas de tipos), não CLSIDs de coclasses. A consulta inicial desses GUIDs sob `HKCR\\CLSID` foi, portanto, uma verificação no ramo incorreto. A consulta correta à visão Registry32 confirmou que os oito TypeLibs ActiveX estão registrados, que suas entradas `InprocServer32`/coclasses correspondentes existem e que os caminhos registrados apontam para arquivos existentes com hashes iguais aos OCX copiados para staging. Esta correção substitui a hipótese anterior de que os oito controles não estariam registrados.

### 16.2 Referências recuperadas e staging

Foi comparado o VBP de validação com `decompiler\\02_CODIGO_RECUPERADO\\Project.vbp`. O descritor recuperado contém a referência `DERuntime` com TypeLib `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}`, versão `1.0`, e os oito `Object=` com GUIDs/versões válidos. A cópia de staging foi atualizada para usar essa referência e os oito registros canônicos. Foram criados backups `Project.vbp.pre_deruntime_fix.bak` e `Project.vbp.pre_ocx_fix.bak`.

Os oito OCX foram copiados para o diretório de staging a partir de `decompiler\\sorteio_original`. Quatro cópias independentes do workspace apresentaram hash idêntico por componente. Não foram sobrescritos os controles originais nem o executável legado.

### 16.3 Evidência do bloqueio real

Após a correção das referências e a disponibilização dos OCX no diretório do projeto, o VB6 gerou `envJogoBingo.log` com o diagnóstico:

- `Class {C0E45035-5775-11D0-B388-00A0C9055D8E} of control envJogoBingo was not a loaded control class.`
- `envJogoBingo.dsr` não pôde ser carregado.

A consulta Registry32 confirmou:
- TypeLib Data Environment `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}` presente.
- Coclass de runtime `{3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}` presente, apontando para `MSDERUN.DLL` cuja versão/hash coincidem com a cópia do workspace.
- CLSID de designer `{C0E45035-5775-11D0-B388-00A0C9055D8E}` ausente na visão de 32 bits.

Foi encontrada `MSDE.DLL` em `Common Files\\Designer`, versão `6.00.3005`, metadados Microsoft Corporation, 509.440 bytes, SHA-256 `2BECFA27E398DB7A31E7664909F830A387DD4851ED71661CC6973D43768E74CC`. A inspeção estática encontrou strings `DllRegisterServer`, `DllUnregisterServer`, `C0E45035` e `Data Environment`, o que a torna candidata ao componente de design-time. A assinatura Authenticode consta como `NotSigned`; isso não prova adulteração, mas exige validação de procedência antes de instalar/registrar.

### 16.4 Limite de privilégios e resultado de compilação

A conta Windows da sessão remota não pertence ao grupo local Administrators. Uma tentativa de registro não elevada de `MSDE.DLL` com o registrador x86 terminou com código 5 (acesso negado), sem criar a chave do designer em HKCU. Não foi executado registro elevado nem alteração global do Registro. Tentativas não elevadas com os OCX também não criaram novas chaves correspondentes em HKCU.

Após as correções em staging, `VB6.EXE /make` continuou retornando código 1; não foi produzido `Sorteio.exe`. Uma nova execução iniciada pelo fluxo de elevação também retornou código 1, sem artefato executável. O build permanece **BLOCKED**. A causa diretamente documentada pelo log é a classe de designer Data Environment não carregada; a origem oficial/compatibilidade de `MSDE.DLL` e o registro design-time ainda precisam ser validados.

### 16.5 Integridade e próxima ação

- `C:\\loto\\Sorteio.exe` e demais arquivos originais não foram modificados.
- Nenhuma DLL foi registrada globalmente; nenhum instalador foi executado.
- Alterações limitadas ao VBP e às cópias OCX do diretório de staging, com backups do VBP.
- Nenhuma conexão SQL foi aberta e nenhum banco foi alterado.
- Próxima ação: localizar/validar a mídia oficial compatível do Data Environment Designer para VB6, confirmar a procedência de `MSDE.DLL` e executar a instalação/registro sob conta administrativa autorizada; depois repetir o build em staging e examinar o próximo erro do compilador.

**Conclusão:** a dependência de runtime `DERuntime` e os TypeLibs dos OCX estão identificados; o bloqueio remanescente está no CLSID do Data Environment Designer. Não há compilação aprovada nem equivalência funcional demonstrada.

## 17. Inventário estático dos comandos do DataEnvironment — 24/12/2026

Foi extraída a sequência de strings UTF-16 do `envJogoBingo.dsx`, sem reproduzir os valores da string de conexão. Foram identificados 34 comandos/objetos SQL:

| Tipo | Quantidade |
|---|---:|
| SELECT | 18 |
| UPDATE | 6 |
| INSERT | 1 |
| DELETE | 1 |
| Stored procedures | 8 |
| **Total** | **34** |

### Consultas e comandos

- SELECT: `qryNRodadaAtual`, `qryVerBolaSorteada`, `qryCartelasRodada`, `qryJogadoresBaterLinha`, `qryJogadoresBaterBingo`, `qryBuscaConfigRodada`, `qryVerStatusRodada`, `qryCadConfigGeralPreVenda`, `qryCadConfigGeralRodada`, `qryBuscaVlConfigRodadaGeral`, `qryCadTipoJogada`, `qryCadJogoRodadaAtual`, `qryBuscaJogoRodada`, `qryBuscaCadJogada`, `qrySeleJogadorPreVenda`, `qryAchaVlArrecRodada`, `qryBuscaValoresRodada` e `qrySeleTodasCartelas`.
- UPDATE: `qryAtuConfigRodadRES`, `qryAtuStatusRodada`, `qryAtuConfigGeralPreVenda`, `qryAtuConfigGeralRodada`, `qryAtuJogoRodadaAtual` e `qryAtuConfigRodada`.
- INSERT: `qryInserirGanhadorRodada`.
- DELETE: `qryExcluirJogadorPreVenda`.
- Stored procedures: `sp_NovaRodada`, `sp_BolaSorteada`, `sp_IniciarVenda`, `sp_ProvaveisCartelas_OLD`, `sp_VenderCartelasPreVenda`, `sp_Chat`, `sp_AtuInfoRodada_Config` e `sp_AtuConfigRodadaEmVenda`.

### Correlação preliminar com o código

Busca literal dos nomes dos comandos nos BAS/FRM do staging encontrou duas referências explícitas em `qryBINGO.bas`: `sp_NovaRodada` e `sp_AtuInfoRodada_Config`. A ausência de outras strings não significa que os comandos não sejam usados: o DataEnvironment pode expor comandos via IDispatch/objetos COM e chamadas indiretas. A correlação ainda exige rastrear slots vtable, nomes de propriedades, parâmetros e consumidores dos recordsets.

O `DSX` também contém nomes de parâmetros e parâmetros posicionais para vários comandos; exemplos confirmados incluem os dois parâmetros de `sp_NovaRodada`, três de `sp_BolaSorteada`, dez de `qryAtuConfigRodadRES`, três de `qryAtuStatusRodada` e quatro de `qryInserirGanhadorRodada`. A lista completa de parâmetros deve ser vinculada por comando antes de gerar wrappers VB6/ADO.

**Limite:** 34 é a quantidade de comandos extraídos do blob DSX nesta cópia, não prova que o DataEnvironment seja o único acesso SQL do aplicativo nem que o inventário cubra todas as procedures do banco. Nenhuma consulta foi executada no SQL Server; nenhum banco foi alterado.

## 18. Correlação estrutural da interface frmSenhaMes com basSenhaMes — 24/12/2026

A leitura do formulário de staging confirma uma interface pequena e separada da lógica do módulo:

- Form `frmSenhaMes`, diálogo fixo, não exibido na barra de tarefas.
- Controles: `txtSenha` (TextBox) e `cmdOK` (CommandButton).
- Campo público `Tentativa` do tipo Integer.
- `Form_Load` usa `Tentativa` para ajustar o texto do título quando aplicável.
- `cmdOK_Click` lê o texto de `txtSenha`, transfere o valor para o global compartilhado `global_004DC180` e descarrega o formulário.

A correlação estática com o export `basSenhaMes.bas` mostra que o módulo chama `frmSenhaMes.Show` em modo modal e referencia o mesmo global compartilhado. Isso comprova o caminho de entrada UI → global → módulo. A variável `global_004DC038`, em contraste, aparece como Variant de metadados/diagnóstico; no formulário `frmSenhaMes` recebe o descritor `Array("Tentativa")`.

### Limites e decisão de reconstrução

Esta evidência permite especificar o contrato de apresentação e transferência de entrada, mas não documenta nem autoriza reproduzir a regra interna de credencial. Não foram extraídos valores, constantes, transformações ou critérios de autorização. A futura implementação deve manter a UI separada de um serviço legítimo de autorização e não tratar o export decompilado como fonte VB6 compilável.

**Status:** fluxo de apresentação/coleta de entrada identificado; serviço de autorização, persistência e equivalência permanecem separados e pendentes.
