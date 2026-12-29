# AUD-253 — Retomada da análise binária: descriptors de frmImgBola e frmConfigGeralRodada

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho validado:** 909.312 bytes  
**SHA-256 calculado:** `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

## 1. Correção do bloqueio AUD-252

A recuperação do arquivo não estava truncada. O conteúdo Base64 retornado pelo GitHub incluía quebras de linha; a tentativa anterior contou essas quebras como caracteres inválidos e produziu tamanho decodificado incorreto.

Nesta etapa, as quebras de linha foram removidas antes da decodificação. O resultado foi:
- Base64 normalizado: 1.212.416 caracteres;
- bytes decodificados: 909.312;
- cabeçalho PE válido no offset `0xB8`;
- assinatura `PE\0\0`;
- ImageBase `0x00400000`;
- seções PE `.text`, `.data` e `.rsrc` coerentes com a análise anterior;
- SHA-256 calculado igual ao hash de referência de AUD-245.

Assim, o binário recuperado do blob Git é idêntico, pelo SHA-256, ao executável de referência já auditado. AUD-252 fica superada quanto à disponibilidade dos bytes; seu registro histórico permanece preservado.

## 2. frmImgBola — descriptor e sub-bloco

O descriptor em `0040CF40` contém, entre outros campos:

| VA | DWORD |
|---|---:|
| `0040CF40` | `00070001` |
| `0040CF44` | `00417D20` |
| `0040CF4C` | `00479A6C` |
| `0040CF50` | `FFFFFFFF` |
| `0040CF58` | `00417EC4` |
| `0040CF5C` | `004DC164` |
| `0040CF64` | `00177728` |
| `0040CF74` | `0040CFB8` |
| `0040CF7C` | `0041CA44` |
| `0040CF84` | `0040CFB8` |
| `0040CF8C` | `0040CFC0` |

O campo em `0040CF58` aponta para o sub-bloco `00417EC4`. Seu início foi lido diretamente:

| VA | DWORD | Observação |
|---|---:|---|
| `00417EC4` | `0040CF40` | referência de retorno ao descriptor |
| `00417EC8` | `FFFFFFFF` | campo não decodificado |
| `00417ECC` | `0041CA8C` | ponteiro para bloco de dados/recursos |
| `00417ED0` | `00000000` | escalar |
| `00417ED4` | `00000000` | escalar |
| `00417ED8` | `00000000` | escalar |
| `00417EDC` | `0041831C` | ponteiro para pool nominal |
| `00417EE0` | `00000002` | campo/contagem não decodificado |
| `00417EE4` | `00418134` | ponteiro/região auxiliar |
| `00417EE8` | `0000FFFF` | escalar |
| `00417EEC` | `00018083` | flags/campo não decodificado |
| `00417EF4` | `0040CDB8` | referência a descriptor distinto |
| `00417EFC` | `0041CA98` | ponteiro para região de dados |
| `00417F04` | `004DC180` | endereço global associado |
| `00417F0C` | `00418328` | ponteiro para pool/região nominal |
| `00417F10` | `00000008` | campo/contagem não decodificado |
| `00417F24` | `0040D5F0` | referência a outro descriptor |

A leitura mostra que o sub-bloco contém mais de uma referência a descriptors e regiões auxiliares. Não se atribuiu tamanho total nem semântica universal ao bloco a partir dessa amostra parcial.

### 2.1 Classificação do bloco 0041CA8C

O conteúdo iniciado em `0041CA8C` contém campos binários e strings UTF-16, incluindo nomes como `Senha`, `_TabCod` e fragmentos SQL/consultas. O conteúdo é compatível com dados/recursos do formulário, não foi demonstrado como tabela de dispatch de eventos.

O pool em `0041831C` é distinto: contém nomes ANSI concatenados, incluindo `frmImgBola`. A presença de nomes de módulos nesse pool não demonstra, isoladamente, associação entre procedure e endereço.

## 3. frmConfigGeralRodada — correção do endereço de descriptor

A busca pela string ANSI `frmConfigGeralRodada` localizou o nome em `004182CC`. O registro correspondente contém:

| VA | DWORD | Interpretação sustentada |
|---|---:|---|
| `00417DEC` | `004182CC` | ponteiro para nome ANSI `frmConfigGeralRodada` |
| `00417DF0` | `0000000C` | campo/contagem ainda não decodificado |
| `00417DF4` | `004180EC` | ponteiro/região auxiliar |
| `00417DF8` | `0000FFFF` | escalar |
| `00417DFC` | `00018083` | flags/campo não decodificado |
| `00417E04` | `0040CCD8` | ponteiro para descriptor |
| `00417E0C` | `0041891C` | ponteiro/região auxiliar |
| `00417E14` | `004DC054` | bloco global associado |
| `00417E1C` | `004182E4` | ponteiro para pool nominal |

**Correção importante:** `00419C8C` não é o descriptor de `frmConfigGeralRodada`. O descriptor associado ao registro nominal encontrado é `0040CCD8`; seu campo +0x18 aponta para `00417E04`.

### 3.1 Descriptor 0040CCD8

| Offset | VA | DWORD |
|---|---|---:|
| +00 | `0040CCD8` | `00030001` |
| +04 | `0040CCDC` | `00417D20` |
| +08 | `0040CCE0` | `00000000` |
| +0C | `0040CCE4` | `FFFFFFFF` |
| +10 | `0040CCE8` | `FFFFFFFF` |
| +14 | `0040CCEC` | `00000000` |
| +18 | `0040CCF0` | `00417E04` |
| +1C | `0040CCF4` | `004DC04C` |
| +20 | `0040CCF8` | `00000000` |
| +24 | `0040CCFC` | `051DCFA8` |

O sub-bloco em `00417E04` inicia com referência ao descriptor `0040CCD8` e inclui referências adicionais a `0040D350`, `0040CC68`, além de pools/regiões e campos globais. O descriptor `0040CD10` aparece como referência encadeada no contexto, com +0x18 apontando a `00417FE4`; ele deve ser tratado como descriptor distinto, não como extensão automática de `0040CCD8`.

O pool `004182E4` contém nomes ANSI de módulos e recursos, incluindo `frmConfigGeralRodada`. Nenhum campo foi rotulado como índice de evento sem decodificação adicional.

## 4. Reclassificação do endereço 00419C8C

A região `00419C8C` começa com:
- `+0x00 = 2`;
- `+0x04 = 00419C6C`;
- `+0x08 = 00419C7C`;
- `+0x0C = 0`;
- `+0x10 = 0x1A`;
- `+0x14`: string UTF-16 `Form_Activate`.

Portanto, `00419C8C` é um registro de dados/nominal que contém o nome `Form_Activate` e dois ponteiros para estruturas de 16 bytes. Não é o início do descriptor de módulo de `frmConfigGeralRodada`.

O inventário lista `frmConfigGeralRodada.Form_Activate` em `0047D770`, mas a coincidência nominal, sem ligação de índice/campo entre o registro `00419C8C` e o descriptor `0040CCD8`, não basta para declarar a associação como provada. A correlação fica como candidata, pendente de decodificação do mecanismo de ligação.

## 5. Reconciliação com AUD-251 e AUD-252

1. AUD-252 é superada no ponto de acesso ao binário: as quebras de linha Base64 foram removidas, o tamanho foi validado e o SHA-256 coincide com a referência.
2. AUD-251 deve ser lida com esta correção: o descriptor de `frmConfigGeralRodada` é `0040CCD8`, e não `00419C8C`.
3. O descriptor de `frmImgBola` e seu sub-bloco foram reextraídos diretamente do binário de identidade confirmada.
4. `0041CA8C` não foi demonstrado como tabela de eventos; `0041831C` e `004182E4` são pools nominais distintos.
5. O registro `00419C8C` contém `Form_Activate`, mas não há associação estrutural provada ao handler `0047D770`.
6. Nenhum índice de evento, thunk ou caminho completo de dispatch foi decodificado nesta etapa.

## 6. Próxima sequência prioritária

- Delimitar os sub-blocos de `frmImgBola` e `frmConfigGeralRodada` por referências e limites efetivos, sem atravessar estruturas contíguas.
- Seguir os descriptors encadeados `0040CDB8`, `0040D5F0`, `0040D350` e `0040CC68` individualmente, identificando seus próprios sub-blocos.
- Localizar registros nominais de eventos e determinar se há um campo/índice que os conecte ao descriptor de cada módulo.
- Validar os VAs do inventário por prólogo/disassembly antes de qualquer atribuição.
- Manter `Form_Activate` → `0047D770` como correspondência nominal candidata, não como dispatch comprovado.

## 7. Segurança e integridade

Somente leitura do binário versionado e análise estática em memória. Nenhuma execução de `Sorteio.exe`, conexão do aplicativo ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, modificação do executável ou promoção para `main` foi realizada.
