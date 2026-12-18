# AUD-05 — Auditoria de integridade e proveniência dos artefatos AlteraConfig

Data: 2026-12-18  
Repositório: `alexoaraujo/sorteio`  
Branch de origem auditada: `decompiler`  
HEAD de origem fixado: `b28b3433c25c94fffea736aa7d25db0f26793ee6`  
Branch deste relatório: `audit/reconciliacao-aud01-aud03`

## 1. Objetivo e método

Auditoria estática e read-only da identidade dos artefatos AlteraConfig, usando a árvore Git recursiva fixada no HEAD acima, metadados de blobs (Git SHA e tamanho), manifestos SHA-256 existentes e checkpoints MARCO 01–06. Nenhum binário foi executado, nenhum projeto foi compilado e nenhum conteúdo de credencial foi reproduzido.

A árvore retornou `2456` entradas e `truncated=false`. O recorte por diretório e nomes relacionados ao AlteraConfig, incluindo manifestos e binário de utilitários, contém `169` blobs. O recorte inclui documentação, automação e checkpoints; não deve ser interpretado como contagem de binários ou de fontes.

## 2. Matriz de identidade dos artefatos

| Artefato | Caminho | Git blob SHA | Bytes | Resultado |
|---|---|---|---:|---|
| `AlteraConfig.exe` | `decompiler/utilitários/AlteraConfig.exe` | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` | 65536 | Presente no HEAD |
| `AlteraConfig.exe` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe` | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` | 65536 | Presente no HEAD |
| `Project.vbp` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/Project.vbp` | `1edd3935a3a442cb3a3f575dd63c378fe303012c` | 922 | Presente no HEAD |
| `frmConfigura.frm` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm` | `e65476180c7f320999b7c5a81c7363555dad4e5c` | 258205 | Presente no HEAD |
| `frmVBGuard.frm` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmVBGuard.frm` | `956c78b07974fe5f0e9faf6148a45c2225641834` | 75460 | Presente no HEAD |
| `frmVBGuard.frx` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmVBGuard.frx` | `b5b9a45f31f86ac6a9b80b0f0b50ee1e8e1ea6ab` | 5327 | Presente no HEAD |
| `modVBGuard.bas` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/modVBGuard.bas` | `862d056714fb7763a702cd33d4c6be1be7e79b4a` | 68610 | Presente no HEAD |
| `meta.ini` | `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/meta.ini` | `dd300053626fd2281cff3b78ef2963f7396226c4` | 307 | Presente no HEAD |
| `AlteraConfig_SemCripto.bas` | `decompiler/33_ALTERACONFIG/reconstruido/AlteraConfig_SemCripto.bas` | `51e84bb3dd5fdefa46cdca70450ccb2d415d413f` | 5300 | Presente no HEAD |
| `AlteraConfig_ComCripto.bas` | `decompiler/33_ALTERACONFIG/reconstruido/AlteraConfig_ComCripto.bas` | `c2ff4fe159f1acf64be894fbf6f300f55feed4d8` | 4739 | Presente no HEAD |
| `modCRIPTO.bas` | `decompiler/33_ALTERACONFIG/reconstruido/modCRIPTO.bas` | `7bb209a8d9d1ab00f2e96c834bb50a9e2954dda3` | 1357 | Presente no HEAD |
| `modPersistencia.bas` | `decompiler/33_ALTERACONFIG/reconstruido/modPersistencia.bas` | `717a8fc31d516a1c0c6c4211429faf1485afc80c` | 7389 | Presente no HEAD |
| `MARCO01_CHECKPOINT.json` | `decompiler/33_ALTERACONFIG/MARCO01_CHECKPOINT.json` | `f3a88f58eae2f0c99103a0f9c99e914ff1469a32` | 1762 | Presente no HEAD |
| `MARCO02_CHECKPOINT.json` | `decompiler/33_ALTERACONFIG/MARCO02_CHECKPOINT.json` | `77ad45522c050bee9d9d9d4ddf648d3bdd15d781` | 2377 | Presente no HEAD |
| `MARCO03_CHECKPOINT.json` | `decompiler/33_ALTERACONFIG/MARCO03_CHECKPOINT.json` | `518100a7507293ed185b468359625fd497554499` | 1629 | Presente no HEAD |
| `MARCO04_CHECKPOINT.json` | `decompiler/33_ALTERACONFIG/MARCO04_CHECKPOINT.json` | `e99c4035c2b90cc84682ccfdb9f1b57cea5ff3ba` | 1418 | Presente no HEAD |
| `MARCO05_CHECKPOINT.json` | `decompiler/33_ALTERACONFIG/MARCO05_CHECKPOINT.json` | `ad057f26b6169bc8ae3b14107de5e4ea2f17705b` | 6591 | Presente no HEAD |
| `MARCO06_CHECKPOINT.json` | `decompiler/33_ALTERACONFIG/MARCO06_CHECKPOINT.json` | `ee2bf954b6ed79b5f62c5ce38b30ccfcb3be58b7` | 983 | Presente no HEAD |

## 3. Duplicidade por conteúdo idêntico

Foram encontrados grupos de caminhos com o mesmo Git blob SHA dentro do recorte:
- Blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3` (2 caminhos): `decompiler/utilitários/AlteraConfig.exe`; `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe`.

A igualdade do blob Git demonstra identidade byte a byte do conteúdo armazenado nos caminhos daquele commit. Não demonstra que os caminhos tenham sido gerados de forma independente, nem prova equivalência funcional entre artefatos diferentes.

## 4. Reconciliação dos checkpoints

| Marco | Estado registrado | Evidência/observação relevante |
|---|---|---|
| MARCO 01 | `PASS` | Checkpoint registra SHA-256 esperado igual ao observado para `AlteraConfig.exe`, tamanho 65.536 bytes; blob Git atual `4d85f6841e39be69c224c310b01ce9cf9d3063e3`. |
| MARCO 02 | `PASS` / semântica `PARTIAL` | Desmontagem e verificação de arquivos de checkpoint; não promove interpretação semântica final. |
| MARCO 03 | `PASS` / equivalência `false` | Índice local/CI e integridade SQLite registrados; checkpoint declara explicitamente `semantic_equivalence=false`. |
| MARCO 04 | `PASS` / equivalência `false` | Grafo/CI e readback independente; `event_entry_mappings_confirmed=0`, equivalência semântica não demonstrada. |
| MARCO 05 | `PARTIAL` | 35 chamadas prioritárias, 29 sites de configuração, 14 chaves únicas e 6 candidatos de entrada de evento; despacho de evento não confirmado. `local_script_binary_recheck=false`. |
| MARCO 06 | `BLOCKED` | Preparação estática implementada, mas sem VM Windows isolada/compilador VB6 licenciado; `windows_vm_verified=false`, `licensed_compiler_verified=false`, `runtime_verified=false`, `smoke_compile_executed=false`, `original_executed=false`. |

Conclusão dos checkpoints: a cadeia de evidência estática e de automação é substancial, mas não há base para declarar equivalência semântica, compilação válida, execução em runtime ou comportamento equivalente ao original.

## 5. Manifestos SHA-256 e limites de validação

- `decompiler/00_INVENTARIO/MANIFESTO_SHA256.txt` — blob `038e57311af5b946419a2b4c3f5ab4d589e1b88c`, 1 linhas.
- `decompiler/00_INVENTARIO/MANIFESTO_SHA256_CONTINUIDADE_2026-12-18.txt` — blob `72d6e63dd9d9b85e7e838638180ff0bdd040b20f`, 1 linhas.
- O manifesto-base contém entrada SHA-256 para `Utilitarios/AlteraConfig.exe`; o manifesto de continuidade registra artefatos de workflows e o binário no caminho `decompiler/utilitários/AlteraConfig.exe`.
- MARCO 01 registra `sha256_matches=true` e o mesmo valor esperado/observado para o binário, enquanto a identidade Git do blob atual permanece estável no HEAD auditado.
- Este relatório não recalculou SHA-256 de todos os blobs porque a leitura de árvore fornece Git blob SHA, que não é intercambiável com SHA-256 do conteúdo. Não se deve inferir um a partir do outro.
- A validação SHA-256 independente dos ZIPs de Actions depende dos arquivos de artefato históricos e seus readbacks; não foi reexecutada nesta etapa.

## 6. Proveniência e divergências

1. O binário AlteraConfig.exe está presente em dois caminhos no HEAD, com o mesmo blob Git `4d85f6841e39be69c224c310b01ce9cf9d3063e3` e tamanho 65.536 bytes.
2. `AlteraConfig.stubs.bas` também aparece em duas localizações com o mesmo blob `30914826ac11b5229f8b5b70bc3287d552b8dd92` (962 bytes).
3. As reconstruções `AlteraConfig_SemCripto.bas` e `AlteraConfig_ComCripto.bas`, junto de `modCRIPTO.bas` e `modPersistencia.bas`, estão presentes como artefatos distintos; não há neste relatório uma validação de compilação ou de equivalência de comportamento.
4. `meta.ini` está presente no caminho de referência identificado no AUD-04. A cópia mascarada está na branch de auditoria e não é tratada como substituta do original.
5. MARCO 05 e MARCO 06 representam bloqueios objetivos para promoção de evidência: falta rechecagem binária local em MARCO 05 e faltam ambiente/licença/runtime em MARCO 06.

## 7. Veredito

**PARTIAL — integridade de identidade Git e presença dos artefatos confirmadas no HEAD fixado; proveniência histórica e equivalência funcional não integralmente demonstradas.**

### Aprovado
- Árvore Git completa no HEAD auditado.
- Presença e identidade por blob Git dos artefatos listados.
- Consistência do hash SHA-256 do executável conforme registrado no checkpoint MARCO 01.
- Reconhecimento explícito dos estados `PARTIAL` e `BLOCKED` dos marcos posteriores.

### Pendente
- Recalcular SHA-256 independentemente para cada artefato material a partir dos bytes originais, em ambiente controlado.
- Associar cada reconstrução ao artefato-fonte exato, commit de origem, ferramenta/versão e parâmetros de extração.
- Executar rechecagem binária independente indicada como ausente em MARCO 05.
- Obter ambiente Windows isolado e compilador VB6 licenciado para MARCO 06, somente após autorização e preservando originais.
- Validar equivalência funcional por testes diferenciais sem conectar sistemas produtivos.

## 8. Preservação e escopo

Nenhum arquivo da branch `decompiler` foi alterado. Nenhum checkpoint foi regravado. Nenhum binário, instalador ou projeto VB6 foi executado/compilado. Nenhuma conexão SQL foi aberta. Nenhum segredo foi copiado para este relatório.

Este documento é um relatório de auditoria e não autoriza merge, substituição de artefatos, registro COM, execução, compilação, conexão ao banco ou rotação de credenciais.

## 9. Próximo marco recomendado — AUD-06

Preparar matriz de cadeia de custódia por artefato: fonte primária, commit/árvore de origem, blob Git, SHA-256 independente, ferramenta e versão, workflow/run/artifact, arquivo extraído, transformação aplicada e revisão humana. Começar pelos quatro arquivos reconstruídos e pelo binário original; manter o `meta.ini` original fora de qualquer publicação e trabalhar apenas com cópias sanitizadas.