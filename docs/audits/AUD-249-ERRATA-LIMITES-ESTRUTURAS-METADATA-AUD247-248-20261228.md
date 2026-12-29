# AUD-249 — Errata de offsets e limites da comparação de metadata (AUD-247/248)

**Data:** 2026-12-28  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`  
**SHA-256:** `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

## 1. Motivo da errata

Uma revisão dos endereços absolutos e dos limites entre estruturas contíguas identificou uma imprecisão de indexação em AUD-247: o valor `0040E73C` atribuído à posição `+0x48` do registro iniciado em `0041805C` não é um campo desse registro. O endereço `0041805C + 0x48 = 004180A4` já é o início do bloco seguinte, cujo primeiro DWORD é `0040E73C`. Esse bloco pertence ao descriptor `modVBGuard`.

Esta errata corrige a leitura sem apagar os relatórios históricos AUD-247 e AUD-248.

## 2. Limites exatos das estruturas

O registro iniciado em `0041805C` e o sub-bloco apontado pelo descriptor `0040CDF0` são estruturas contíguas, porém distintas.

### Registro em 0041805C

Campos relevantes do registro, por endereço absoluto:

| VA | Valor | Interpretação sustentada |
|---|---:|---|
| `0041805C` | `0041837C` | ponteiro para nome ANSI `frmSorteioRandomico` |
| `00418060` | `00000031` | campo escalar ainda não decodificado |
| `00418064` | `00418194` | ponteiro/região auxiliar ainda não classificada |
| `00418068` | `0000FFFF` | campo escalar |
| `0041806C` | `00018083` | campo/flags não decodificados |
| `00418074` | `0040CDF0` | ponteiro para descriptor |
| `0041807C` | `004188C0` | ponteiro para bloco com metadata nominal/eventos |
| `00418084` | `004DC024` | endereço de estado global/escalar; instância não provada |
| `0041808C` | `00418390` | ponteiro para pool de nomes |
| `00418090` | `00000005` | campo/contagem não decodificado |

O endereço `004180A4` não pertence ao registro acima.

### Sub-bloco do descriptor 0040CDF0 em 00418074

A leitura DWORD a DWORD confirma:

| VA | Valor |
|---|---:|
| `00418074` | `0040CDF0` |
| `00418078` | `FFFFFFFF` |
| `0041807C` | `004188C0` |
| `00418080` | `00000000` |
| `00418084` | `004DC024` |
| `00418088` | `00000000` |
| `0041808C` | `00418390` |
| `00418090` | `00000005` |
| `00418098` | `0000FFFF` |
| `0041809C` | `00018001` |

Este sub-bloco termina antes de `004180A4`; portanto, `0040E73C` não deve ser descrito como um campo interno dele.

### Sub-bloco seguinte em 004180A4

`004180A4` começa com `0040E73C`, seguido por `FFFFFFFF`, `004230C4`, zeros, `0041839C`, `00000015` e `00418258`. Esse é o bloco associado ao descriptor `modVBGuard` `0040E73C`, como comparação estrutural documentada em AUD-248.

## 3. Correção explícita a AUD-247

A linha de AUD-247 que apresenta `+48 | 0040E73C | descriptor de modVBGuard` como se fosse um campo do registro `0041805C` está revogada. O que se observa é:

- `0041805C + 0x48 = 004180A4`;
- DWORD armazenado em `004180A4` = `0040E73C`;
- `004180A4` inicia outro bloco, associado a `modVBGuard`.

Também deve ser lida com precisão a frase sobre os ponteiros repetidos: `0040E73C` aparece no bloco contíguo seguinte, não como campo do sub-bloco `00418074` de `frmSorteioRandomico`.

Os campos do registro e do sub-bloco em `00418074` que foram efetivamente observados continuam válidos; esta errata não altera o endereço do descriptor, o entrypoint de `Form_Load` nem os nomes encontrados em `004188C0`.

## 4. Correção de escopo à AUD-248

A comparação diferencial entre `00418074`, `00417EC4` e `004180A4` continua útil como comparação de sub-blocos associados a descriptors distintos. Entretanto, a proximidade física entre `00418074` e `004180A4` não deve ser interpretada como evidência de que o primeiro contenha um campo apontando para o descriptor do segundo. São estruturas contíguas.

A descrição de `00417EC4` como bloco associado ao descriptor `0040CF40` e a descrição de `004180A4` como bloco associado ao descriptor `0040E73C` permanecem compatíveis com os ponteiros observados nos descriptors correspondentes.

## 5. O que permanece comprovado e o que continua aberto

Comprovado por bytes e inventário:

1. O descriptor `0040CDF0` aponta para o sub-bloco `00418074`.
2. O sub-bloco contém referências a `004188C0`, `004DC024` e `00418390`.
3. `004188C0` contém nomes UTF-16 `cmdOk_Click`, `Form_Load` e `Fl_Cancelar`.
4. O inventário `Sorteio/decompile/Sorteio.txt` lista `frmSorteioRandomico.Form_Load` em `004B4F50`; AUD-245 validou o prólogo nesse endereço sobre o binário de identidade confirmada.
5. `004180A4` é um bloco distinto associado ao descriptor `0040E73C`.

Ainda não comprovado:

- associação direta de cada nome de evento em `004188C0` ao respectivo VA;
- índice de evento, estrutura de thunk ou tabela de dispatch;
- se `004DC024` representa instância viva;
- materialização do formulário e receptor/semântica do slot `+0x7A8`.

## 6. Próximo passo

A próxima análise deve evitar inferir relações por contiguidade. O caminho correto é correlacionar cada descriptor com o sub-bloco apontado por seus próprios campos, então localizar separadamente as tabelas de nomes/metadata e validar as associações com entrypoints do inventário. A amostra de handlers conhecidos em `Sorteio/decompile/Sorteio.txt` deve ser usada como conjunto de validação, sem tratar o inventário nominal como prova de mecanismo de dispatch.

## 7. Segurança

Análise estática de bytes já versionados. Não houve execução de `Sorteio.exe`, conexão do aplicativo ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.