# Continuidade da engenharia reversa — 2026-12-18

**Repositório de referência:** `alexoaraujo/sorteio`  
**Branch auditada:** `decompiler`  
**HEAD observado:** `1fb70f4395148ec6fe1fa84ac502a2d4087b62b2`  
**Árvore:** `938196c3b9041553460a0a4e259a6d634d0bbb53`  
**Escopo:** leitura estática de fontes, metadados PE, artefatos REA/Ghidra e evidências SQL/COM. Nenhum binário original foi executado ou modificado.

## 1. Estado atual e proveniência

A branch `decompiler` está 48 commits à frente do commit `7a3f992d8d2095252adb739620bf8b3ae46835e2`, que serviu de base aos artefatos REA/Ghidra de AlteraConfig. O artefato continua aplicável ao mesmo binário porque o SHA-256 de origem é idêntico ao inventário atual. O marcador `decompiler/21_RECOVERY_CONTROL/roadmap.json` declara `as_of=2026-12-15`; portanto, é um retrato histórico e não deve ser tratado como estado integral de 18/12.

O último avanço documental de AlteraConfig na branch é `REV32-AT`. Esse relatório delimita o produtor de um registro TLS e seus campos, mas não demonstra que o recurso seja um connection point ou um EVENT_SINK. O próximo passo ali registrado é REV32-AU: abrir os wrappers internos `0x660ECB25`, `0x660ECDA0` e `0x660ECE92` no disassembly preservado de MSVBVM60.DLL.

## 2. AlteraConfig.exe — leitura estática adicional dos artefatos

Identidade do alvo: PE32 x86, 65.536 bytes, SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

Artefatos Actions associados ao workflow de disassembly (run `50129726218`), base `7a3f992d8d2095252adb739620bf8b3ae46835e2`:

- Disassembly Capstone/objdump e inventário: 18.779 instruções reportadas, 116 imports, 2.380 arestas lineares; 16.161 bytes classificados como fronteira igual e 2.618 como fronteira diferente/ausente na comparação usada pelo workflow. Esses números são métricas do pipeline, não cobertura semântica.
- Ghidra 12.2: 24 funções inventariadas; cinco pseudocódigos exportados (`0x00401D68`, `0x004071F0`, `0x00408BA0`, `0x0040CE80`, `0x0040D5C0`). No mapa focal, 14 referências têm função proprietária candidata e três permanecem sem proprietário resolvido.
- Contratos PE: 116 imports, zero exports e cinco recursos. Imports incluem `EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef`, `EVENT_SINK_Release`, `DllFunctionCall`, `rtcGetSetting`/helpers VB6 e rotinas de persistência. Isso é inventário de importações, não prova de chamadas executadas.

Observações diretas nos pseudocódigos Ghidra:
- `FUN_00408BA0` contém chamadas `rtcGetSetting` para ler configurações, incluindo a seção `Conexao`; não comprova conexão SQL ao vivo.
- `FUN_004071F0` contém múltiplas chamadas `rtcSaveSetting`; os nomes/argumentos completos devem continuar sendo vinculados aos call-sites no disassembly, sem inferir semântica a partir de cada chamada isolada.
- `FUN_0040CE80` monta caminho para `Erros.txt`, grava campos obtidos pelos accessors do objeto de formulário em offsets `+0x314` e `+0x30C`, e compara um campo com o literal `CRIPTO`. Isso sustenta um caminho de registro de erro, não o significado completo do marcador.
- `FUN_0040D5C0` referencia `WIN.INI`, `MAPI` e `MAIL` por conversões ANSI e chamada de configuração do sistema. A finalidade exata dos controles envolvidos ainda exige correlação com o formulário e seus descritores.

Limite: o artefato de pseudocódigo foi produzido a partir de cópia temporária e não é fonte VB6 original. A análise dinâmica, compilação e equivalência continuam não executadas.

## 3. VideoBingo.dll — readback Ghidra mais recente encontrado

Alvo: PE32 x86, 430.080 bytes, SHA-256 `741ff9d6247b87ced999b6730138b294e3585c69029d1c113ac00c4e619f2afd`.

O artefato `rea-videobingo-ghidra-50160459190-1` (ID `17166481078`) foi lido independentemente nesta continuidade. O checkout de origem registrado no artefato é `aae41b57be355c0568227c6a45b48971732537d2`. O decompile-all terminou com exit code 0: 328 funções selecionadas, 215 pseudocódigos gravados, 113 itens externos, zero falhas e zero pendentes no inventário do provider.

Os seis dossiers focados permanecem nos endereços:
- `0x11016cd0` — login/jogador;
- `0x1101e9e0` — saldo e saque de premiação;
- `0x1102a380` — ciclo de sessão;
- `0x1102f610` — validação de sessão;
- `0x110348f0` — transação financeira;
- `0x1103f9c0` — máquina.

A exportação não transforma pseudocódigo em fonte original. O resumo do provider registra limitações de def-use intrafuncional, aliases de memória, efeitos colaterais e chamadas indiretas não resolvidas. O fluxo de validação que constrói UPDATE por concatenação continua merecendo rastreamento de dados, mas não é declarado vulnerabilidade sem análise de origem/destino e contexto.

O relatório anterior `decompiler/analysis/VideoBingo-REA-Analysis.md` já registra Type Library MSFT, exports COM padrão, interfaces de negócio, SQLOLEDB e nomes de procedures. O artefato 50160459190 é uma nova coleta de pseudocódigo e dossiers; não é execução dinâmica da DLL.

## 4. Sorteio.exe e Gerencial.exe

### Sorteio.exe
- Arquivo versionado em `decompiler/sorteio_original/Sorteio.exe`: 909.312 bytes.
- SHA-256: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- A listagem descompilada sincronizada no histórico contém 24.574 linhas e não é fonte VB6 original.
- O marcador `decompiler/15_SORTEIO_EXE/ULTIMO_PONTO.md` registra 142 VAs únicas, 132 estruturalmente abordados e zero certificados. O fluxo cliente de `sp_SORTEIO` e vários contratos ADO estão documentados; corpos T-SQL não foram recuperados.

### Gerencial.exe
O executável não está na árvore do repositório `alexoaraujo/sorteio`. Foi localizado em `alexoaraujo/loto`, branch `loto`, caminho `Gerencial/Gerencial.exe`: 4.120.576 bytes, Git blob SHA-1 `0788f394f1786611b15a11214ae0f83f399e5411`. O código descompilado `Gerencial/Gerencial.bas` está no mesmo repositório, blob `f99358d5a888170a9496b21c73d8aff05ab415a6`.

O blob SHA-1 do Git não é SHA-256. Não foi calculado SHA-256 do executável nesta etapa porque o conteúdo binário não foi materializado para hashing. A matriz SQL já registra joins explícitos do Gerencial, mas isso não equivale à desmontagem do executável.

## 5. SQL — contratos conhecidos e lacunas

A reconciliação documentada do catálogo `dbBingo_AUDIT` registra 177 tabelas e 1.279 colunas, sem PK/FK/UNIQUE/índices formais, e correspondência estrutural com o dump Neon. O dump de auditoria é schema-only e não contém procedures, views, triggers ou dados de negócio.

Contratos de cliente documentados incluem `sp_SORTEIO`, `sp_FinalizaRodada`, `sp_NovaRodada`, `sp_AtuStatusRodada`, `sp_InterrompeRodada`, `sp_RestartaVendaRodada`, `sp_AtuTempoRodada`, `sp_AtuInfoRodada_Config`, `sp_AtualizaSituacaoProgramacao` e `sp_CompraCartelas`. Os corpos T-SQL não foram recuperados; não inferir DML, atomicidade, concorrência ou idempotência a partir do binder ADO.

A próxima coleta SQL permitida é READ-ONLY sobre cópia autorizada, preservando saídas de catálogo e profiling. Não executar procedures de negócio e não alterar Neon ou bancos originais.

## 6. COM/ActiveX — separação de conclusões

- Em AlteraConfig, REV32-Z identifica os thunks `EVENT_SINK_QueryInterface/AddRef/Release` por imports e os correlaciona a cabeçalhos auxiliares e callbacks de controles.
- REV32-AT demonstra um registro variável referenciado por slot TLS, com payload em `+0x38`, e descreve wrappers internos de registro/remoção. Não há evidência suficiente para equipará-lo ao EVENT_SINK, cookie de Advise ou connection point.
- A cadeia completa de criação, conexão, Advise/cookie e Unadvise permanece pendente até o caminho específico ser rastreado.

## 7. Manifesto de evidências desta continuidade

Os hashes SHA-256 dos arquivos ZIP dos artefatos lidos nesta etapa estão em `decompiler/00_INVENTARIO/MANIFESTO_SHA256_CONTINUIDADE_2026-12-18.txt`. Os binários originais não foram modificados.

## 8. Estado de encerramento desta etapa

**Concluído:** readback de branch/HEAD; verificação dos artefatos estáticos AlteraConfig e VideoBingo; confirmação de identidade e proveniência dos binários versionados; revisão dos contratos SQL e COM já documentados; atualização deste checkpoint e manifesto.

**Pendente / bloqueado para a próxima etapa:**
1. REV32-AU exige o disassembly de MSVBVM60.DLL que contém os wrappers `0x660ECB25`, `0x660ECDA0` e `0x660ECE92`; o artefato desse disassembly não foi encontrado na coleção de artefatos Actions disponível nesta leitura.
2. Análise nativa/dinâmica e compilação VB6 exigem VM/runner Windows isolado e compilador VB6 licenciado verificados. O checkpoint Marco 06 continua BLOCKED; não executar PE original no ambiente Linux/Codex.
3. Gerencial.exe exige coleta binária read-only própria e hashing SHA-256 antes de análise; por ora há identidade Git blob e fonte descompilada, não análise do PE.
4. Procedures SQL exigem backup/script histórico autorizado ou catálogo da instância/cópia de auditoria que contenha os corpos. Não executar procedures de negócio.
5. A equivalência semântica do Sorteio continua sem certificação; as 1.470 avaliações previstas não devem ser reportadas como executadas.

**Conclusão:** etapa de readback estático e documentação concluída. Engenharia reversa integral, análise dinâmica e certificação permanecem PARTIAL/BLOCKED nos pontos acima.
