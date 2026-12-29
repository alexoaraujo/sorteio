# AUD-248 — Comparação diferencial dos blocos de módulo VB6

**Data:** 2026-12-28  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe` — SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`  
**Método:** inspeção estática PE32 x86, ImageBase `00400000`.

## 1. Objetivo

Comparar os blocos de metadata alcançados a partir de descriptors conhecidos, para testar se a estrutura do módulo `frmSorteioRandomico` em `00418074` é reproduzida em outros módulos e se a comparação permite decodificar os nomes de eventos observados em AUD-247.

## 2. Bloco de frmSorteioRandomico

O descriptor `0040CDF0` aponta em +18 para `00418074`. O bloco contém, entre outros, os valores:

- +00 `0040CDF0` (descriptor)
- +08 `004188C0` (bloco de metadata com nomes de eventos)
- +10 `004DC024` (estado global/escalar; instância não comprovada)
- +18 `00418390` (pool de nomes)
- +1C `00000005`
- +30 `0040E73C` (descriptor modVBGuard)

O registro externo começa em `0041805C`; seu campo +18 aponta para `0040CDF0`, +20 para `004188C0`, +30 para `00418390`. Esses vínculos são referências diretas observadas nos bytes.

## 3. Comparação com frmImgBola

O descriptor `0040CF40` aponta em +18 para `00417EC4`. O bloco em `00417EC4` começa:

| Offset | Valor |
|---|---:|
| +00 | `0040CF40` |
| +04 | `FFFFFFFF` |
| +08 | `0041CA8C` |
| +18 | `0041831C` |
| +1C | `00000002` |
| +20 | `00418134` |
| +24 | `0000FFFF` |
| +28 | `00018083` |
| +30 | `0040CDB8` |

O pool em `0041831C` começa com nomes ANSI como `frmImgBola`, `basSenhaMes`, `frmSenhaMes`, `frmProgramacao`, `qryBINGO`, `basCONST`, `basSORTEIO` e `Rotinas`, seguindo para `frmSorteioRandomico` em `0041837C`. A área `00418134` examinada começa zerada.

A semelhança estrutural de alto nível (descriptor apontando para bloco que contém ponteiros e campos escalares) é real, mas os offsets/valores não são iguais aos do bloco `00418074`. Não é seguro presumir um layout universal apenas com esses dois exemplos.

## 4. Comparação com modVBGuard

O descriptor `0040E73C` aponta em +18 para `004180A4`. O bloco começa:

| Offset | Valor |
|---|---:|
| +00 | `0040E73C` |
| +04 | `FFFFFFFF` |
| +08 | `004230C4` |
| +18 | `0041839C` |
| +1C | `00000015` |
| +20 | `00418258` |
| +24 | `0000FFFF` |
| +28 | `00018083` |
| +38 | `00000000` |
| +40 | `00418DD8` |

O ponteiro `0041839C` cai no pool de nomes e aponta para a string ANSI `frmVBGuard`, enquanto `00418258` começa em região majoritariamente zerada. O descriptor `0040E73C` também possui a sua própria região de controles/componentes em `0040E7B8` e referências a estruturas `0040E9A4` etc., já tratadas em auditorias anteriores. Isso mostra que referências a pools de nomes e a blocos de componentes podem coexistir, mas não decodifica o registro de eventos de `frmSorteioRandomico`.

## 5. Achado diferencial

Os três blocos observados não são cópias byte a byte de uma estrutura uniforme:

- `frmSorteioRandomico`: `00418074`, com ponteiro explícito para `004188C0`, onde estão os nomes UTF-16 `cmdOk_Click`, `Form_Load` e `Fl_Cancelar`.
- `frmImgBola`: `00417EC4`, com ponteiro para pool de nomes `0041831C`, contador/campo `2` e região `00418134` inicialmente zerada.
- `modVBGuard`: `004180A4`, com ponteiro para pool `0041839C`, campo `0x15` e região `00418258` inicialmente zerada.

O pool `0041831C` e o pool `00418390` são regiões de strings ANSI concatenadas, não uma tabela de endereços de procedures. O nome `frmSorteioRandomico` aparece no mesmo pool global compartilhado. A sequência de nomes de eventos em `004188C0` é um bloco distinto.

## 6. Limites

A comparação não identifica o significado semântico de cada DWORD, não revela um índice de dispatch, não estabelece o endereço de handler de `frmImgBola` ou `modVBGuard`, e não permite inferir que o campo `004DC024` seja instância de formulário. Os trechos de regiões zeradas podem representar armazenamento inicializado em runtime ou áreas reservadas; a imagem PE isolada não permite decidir.

Não foi possível, com os blocos comparados, demonstrar uma correspondência endereço↔nome para `Form_Load` ou `Fl_Cancelar`. A associação nominal de `Form_Load` com o entrypoint `004B4F50` permanece coerente com AUD-245, porém sem tabela de dispatch decodificada.

## 7. Próxima sequência

A próxima etapa de maior valor é correlacionar os nomes de evento a entrypoints conhecidos por uma amostra maior de formulários, incluindo blocos de metadata cujos handlers já tenham sido localizados por inventário e disassembly. Procurar padrões repetidos em blocos que apontem para tabelas de procedures e validar cada associação por endereço, não por semelhança de nome. Depois, retomar a trilha de materialização da instância do formulário e o slot `+0x7A8`.

## 8. Segurança

Análise exclusivamente estática. Não houve execução de `Sorteio.exe`, conexão do aplicativo ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.