# AUD-06 — Matriz de cadeia de custódia dos artefatos reconstruídos

Data: 2026-12-18  
Repositório: `alexoaraujo/sorteio`  
Branch auditada: `decompiler`  
HEAD fixado: `b28b3433c25c94fffea736aa7d25db0f26793ee6`  
Branch do relatório: `audit/reconciliacao-aud01-aud03`

## 1. Escopo

Registro de proveniência e integridade para quatro fontes reconstruídas e o executável AlteraConfig. A coleta foi somente leitura, usando Git blob SHA no HEAD fixado e SHA-256 calculado independentemente sobre os quatro textos recuperados pela API GitHub. Nenhum executável foi materializado ou executado nesta etapa; por isso, o SHA-256 do binário é referenciado ao checkpoint MARCO 01, sem novo cálculo local.

## 2. Matriz de cadeia de custódia

| Artefato | Caminho no HEAD | Git blob SHA | SHA-256 independente | Estado |
|---|---|---|---|---|
| `AlteraConfig_ComCripto.bas` | `decompiler/33_ALTERACONFIG/reconstruido/AlteraConfig_ComCripto.bas` | `c2ff4fe159f1acf64be894fbf6f300f55feed4d8` | `610fb17ed3f473e42e3ebeb5dcd69249bdbc1f35febd18b37d7e7dcdb277f498` | `PASS` para texto obtido |
| `AlteraConfig_SemCripto.bas` | `decompiler/33_ALTERACONFIG/reconstruido/AlteraConfig_SemCripto.bas` | `51e84bb3dd5fdefa46cdca70450ccb2d415d413f` | `fab888707fd1ea152688535dc9ff5e9752e3458498399188f3c034bf067bc898` | `PASS` para texto obtido |
| `modCRIPTO.bas` | `decompiler/33_ALTERACONFIG/reconstruido/modCRIPTO.bas` | `7bb209a8d9d1ab00f2e96c834bb50a9e2954dda3` | `46eab41460cef1437931e63b1b59129b36f139bb293840957792c3902ff99101` | `PASS` para texto obtido |
| `modPersistencia.bas` | `decompiler/33_ALTERACONFIG/reconstruido/modPersistencia.bas` | `717a8fc31d516a1c0c6c4211429faf1485afc80c` | `6ae9e8dbb3ae62b37c6adeb358c095819c4fdce22431ac21c7b453c58a587031` | `PASS` para texto obtido |
| `AlteraConfig.exe` | `decompiler/utilitários/AlteraConfig.exe` | `4d85f6841e39be69c224c310b01ce9cf9d3063e3` | `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1` (checkpoint MARCO 01) | `PARTIAL` — não recalculado nesta etapa |

## 3. Como interpretar os hashes

- Git blob SHA identifica o objeto Git e inclui o cabeçalho Git `blob <tamanho>\0` antes dos bytes. Não é SHA-256 e não deve ser comparado diretamente com o SHA-256 do conteúdo.
- Os SHA-256 das quatro fontes foram calculados sobre os textos retornados pelo endpoint de conteúdo, com codificação UTF-8. Eles representam a serialização textual entregue pela API; não substituem uma verificação independente dos bytes brutos do objeto Git se houver diferenças de normalização de fim de linha ou codificação.
- O executável tem SHA-256 registrado no checkpoint MARCO 01, com `sha256_matches=true`, mas não foi recalculado a partir de bytes brutos durante AUD-06.

## 4. Ferramentas e cadeia de extração

| Etapa | Método | Limitação |
|---|---|---|
| Identidade do commit | Árvore Git recursiva no SHA fixado | Não estabelece quem originou o arquivo antes de entrar no repositório. |
| Identidade Git | SHA de blob fornecido pela árvore | Não é hash criptográfico de conteúdo equivalente ao SHA-256. |
| Recuperação das fontes | Leitura do conteúdo dos quatro arquivos via API GitHub | A API retornou texto UTF-8; não foram recuperados bytes brutos neste passo. |
| SHA-256 das fontes | Implementação independente SHA-256 em JavaScript sobre o texto recuperado | Não valida compilação, execução ou semântica. |
| Binário original | Checkpoint MARCO 01 e readback REA | Recalcular hash diretamente sobre bytes permanece pendente. |

## 5. Relação com workflows e artefatos históricos

O manifesto `MANIFESTO_SHA256_CONTINUIDADE_2026-12-18.txt` registra três ZIPs do workflow histórico de AlteraConfig: disassembly, contracts e decompilation, associados ao run `50129726218`. Os ZIPs não foram baixados/recalculados em AUD-06. Os valores existentes no manifesto são referências de cadeia de custódia, não uma nova validação nesta etapa.

Não foi possível associar com segurança cada uma das quatro fontes reconstruídas a um membro específico dos ZIPs, arquivo-fonte de origem ou transformação de extração. Essa relação requer inventário dos arquivos internos dos artefatos e mapeamento explícito entre entrada extraída, caminho de destino e commit que a introduziu.

## 6. Controles de segurança

- Não reproduzir valores de configuração, credenciais, hosts ou strings de conexão.
- `AlteraConfig_SemCripto.bas` documenta persistência de senha em texto puro; deve ser tratado como artefato de laboratório, nunca como recomendação de implantação.
- A presença do modo `ComCripto` não prova segurança criptográfica moderna; a rotina legada deve ser avaliada separadamente.
- Nenhum artefato foi substituído, renomeado, compilado ou executado.

## 7. Veredito

**PARTIAL — hashes Git e SHA-256 dos quatro textos reconstruídos registrados; associação arquivo-a-arquivo aos artefatos de workflow ainda não demonstrada; SHA-256 do binário não recalculado nesta etapa.**

### Concluído
- Identidade Git dos quatro módulos reconstruídos e do executável no HEAD fixado.
- SHA-256 independente para os quatro textos UTF-8 recuperados.
- Referência ao SHA-256 previamente registrado do executável.

### Pendente
- Recuperar os ZIPs de workflow em modo somente leitura e inventariar conteúdo interno.
- Calcular SHA-256 de bytes brutos dos quatro blobs Git e reconciliar com hashes textuais, documentando encoding e finais de linha.
- Recalcular SHA-256 do executável diretamente sobre os bytes do blob.
- Vincular cada fonte reconstruída à origem, commit, workflow/run/artifact, transformação e revisão humana.
- Só depois, preparar testes diferenciais isolados, sem conexão a bancos ou sistemas produtivos.

## 8. Preservação

A branch `decompiler` e seus arquivos originais permanecem intocados. Este relatório é aditivo e pertence exclusivamente à branch de auditoria. Nenhum merge ou promoção de reconstrução foi realizado.

## 9. Próximo marco — AUD-07

Inventário interno dos três ZIPs históricos de AlteraConfig e construção do mapa `artifact ZIP -> membro interno -> SHA-256 -> fonte/reconstrução -> commit`. Manter a coleta sem execução e sem impressão de segredos.