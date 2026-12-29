# AUD-256 — Confirmação estrutural do módulo frmProgramacao e retomada dos registros adjacentes

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**Git blob do binário (main):** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Tamanho validado:** 909.312 bytes

## 1. Método e integridade

A análise foi feita estaticamente sobre a cópia integral do executável obtida do blob Git em `main`. O conteúdo Base64 foi decodificado após remoção de whitespace. O tamanho recuperado foi 909.312 bytes, compatível com o tamanho já estabelecido nas auditorias anteriores e com o blob de referência acima.

PE32 x86; ImageBase `0x00400000`. A conversão VA→file offset foi feita pela tabela de seções, não por uma fórmula global presumida. Seção `.text`: RVA `0x1000`, RawPointer `0x1000`, RawSize `0xDB000`.

Nenhum código foi executado. Não houve acesso ao banco, alteração do executável, build ou alteração de configuração.

## 2. Decodificação de 00411288

O DWORD inicial do registro em `00417F54` é `00411288`. A leitura do endereço apontado mostra uma estrutura coerente com os descriptors já documentados:

| Offset | DWORD | Observação |
|---|---:|---|
| +00 | `000A0001` | Campo inicial/tipo, compatível com a família de descriptors já observada; sem atribuir semântica além do padrão |
| +04 | `00417D20` | Referência comum já vista em outros descriptors |
| +08 | `00000000` | Zero |
| +0C | `004799AC` | Ponteiro presente; papel funcional não determinado nesta auditoria |
| +10 | `FFFFFFFF` | Marcador |
| +14 | `00000000` | Zero |
| +18 | `00417F54` | Ponteiro exato para o registro examinado |
| +1C | `004DC1A8` | Referência de estado |
| +20 | `00000000` | Zero |
| +24 | `07C73678` | Valor/pointer observado; sem interpretação funcional |
| +28..+30 | zeros | Campos zerados |

A correspondência exata entre descriptor `00411288` e registro `00417F54` por meio do campo `+18` confirma que o primeiro DWORD do registro não é um endereço arbitrário nem um descriptor desconhecido: é a referência ao descriptor desse registro.

## 3. Confirmação nominal de frmProgramacao

O registro em `00417F54` contém:

| Offset | DWORD | Observação |
|---|---:|---|
| +00 | `00411288` | Descriptor confirmado |
| +04 | `FFFFFFFF` | Marcador |
| +08 | `0041CF60` | Referência a metadata; conteúdo começa com estrutura/dados UTF-16, não interpretado aqui como tabela de dispatch |
| +0C..+14 | zeros | Campos zerados |
| +18 | `00418340` | Pool nominal |
| +1C | `00000013` | Comprimento/valor associado ao pool |
| +20 | `00418148` | Referência adicional; sem semântica estabelecida |
| +24 | `0000FFFF` | Marcador |
| +28 | `00018083` | Valor observado |
| +2C | zero | Campo zerado |

O pool em `00418340` começa com a string ANSI `frmProgramacao`, seguida por outras strings nominais, entre elas `qryBINGO`, `basCONST`, `basSORTEIO` e `Rotinas`. A combinação de (a) descriptor +18→registro, (b) registro +00→descriptor e (c) registro +18→pool cujo início é `frmProgramacao` confirma a associação estrutural nominal de `frmProgramacao`.

**Atualização da conclusão da AUD-255:** a antiga ressalva sobre `00411288` está resolvida. A linha `00417F54` deve ser classificada como registro associado ao descriptor `00411288` e ao pool nominal iniciado por `frmProgramacao`. Não é necessário inferir essa relação apenas pela proximidade com outros registros.

## 4. Limites da conclusão

A associação acima é estrutural e nominal. Ela não demonstra, isoladamente:

- que `004799AC` seja o entrypoint de `Form_Load` ou de qualquer outro evento;
- que os bytes em `0041CF60` representem uma tabela de eventos;
- que `00418148` seja uma tabela de handlers;
- o mecanismo de dispatch VB6 nem o vínculo operacional entre nomes de eventos e endereços de rotinas.

O inventário decompilado já registra `frmProgramacao.Form_Load` em VA `004975C0` e `Form_Unload` em VA `00499870`. Esses endereços permanecem referências nominais do inventário; esta auditoria não os conecta ao descriptor por uma cadeia de dispatch comprovada.

## 5. Registro adjacente em 00418044

A leitura a partir de `00418044` mostra outro registro, cujo primeiro DWORD é `004151B0`, com referência de pool em `0041837C`. Esse endereço de pool é distinto do pool `00418340` confirmado para `frmProgramacao`. O descriptor `004151B0` e o pool `0041837C` não foram decodificados integralmente nesta etapa; portanto, nenhuma associação nominal nova é declarada para esse registro.

A estrutura adjacente reforça a necessidade de tratar cada registro pelos seus próprios ponteiros, sem assumir stride fixo ou que todo DWORD inicial seja automaticamente um descriptor válido antes de conferir o alvo e a referência reversa.

## 6. Próxima sequência prioritária

1. Decodificar `004151B0` e verificar se o campo de referência reversa aponta para `00418044`.
2. Identificar o conteúdo inicial e o comprimento do pool `0041837C`, sem inferir associação pelo nome isolado.
3. Continuar os registros seguintes, confirmando individualmente descriptor↔registro↔pool.
4. Só depois investigar os campos de metadata e a possível ligação a procedures/handlers; manter separados os matches nominais do inventário e as provas de dispatch.

## 7. Segurança e escopo

Somente leitura estática. `Sorteio.exe` não foi executado. Não houve DML, conexão ao banco, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`. O binário original e a branch principal permanecem preservados.

---
