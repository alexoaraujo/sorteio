# AUD-296 — Janela real e metadados carregados por envJogoBingo.Proc_1_1

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Janela confirmada

`envJogoBingo.Proc_1_1_47B890` começa em `0047B890` e termina no próximo entrypoint do inventário, `0047B960`. A janela examinada tem 208 bytes (`0xD0`).

O prólogo contém:
- `55 8B EC 83 EC 08`;
- carregamento do endereço-base `004016B8` em `0047B8B5`;
- referência a `00418F60`, texto UTF-16LE `Empty`.

## 2. Chamadas indiretas na janela

Foram observadas sete ocorrências do padrão `FF 15 imm32`:

| VA | Slot |
|---|---:|
| 0047B8D4 | 004011E0 |
| 0047B8FE | 00401330 |
| 0047B90C | 004011F8 |
| 0047B917 | 00401154 |
| 0047B925 | 00401028 |
| 0047B935 | 00401034 |
| 0047B941 | 004010C4 |

Não foi encontrada instrução `E8 rel32` nessa janela. Portanto, não há CALL direto demonstrado de `Proc_1_1` para `modVBGuard.Proc_16_0` ou `RotinasSQL.Proc_3_1`. As chamadas diretas anteriormente atribuídas a esse procedimento foram realocadas na AUD-295.

## 3. Estrutura 004016B8

O endereço-base carregado no prólogo inicia uma estrutura composta:

| VA | DWORD |
|---|---:|
| 004016B8 | 00040004 |
| 004016BC | 00000000 |
| 004016C0 | 00000000 |
| 004016C4 | 0047B932 |

A partir de `004016C8` há um descriptor interno:

| Offset relativo a 004016C8 | Valor |
|---|---:|
| +00 | 00140075 |
| +04 | 0047BC37 |
| +08 | 00000000 |
| +0C | 0047BC3E |
| +10 | 00401730 |
| +14 | 004016E8 |
| +18 | 00401740 |
| +1C | 00000000 |
| +20 | 0000000F |

A lista em `004016E8` contém 15 DWORDs:
`0047B9B5, 0047B9BC, 0047B9CB, 0047B9CB, 0047BA2F, 0047BA34, 0047BA34, 0047BAB1, 0047BAB6, 0047BC0F, 0047BC11, 0047BC20, 0047BC22, 0047BC31, 0047BC31`.

Todos os destinos ficam dentro da janela de `frmConfigGeralRodada.cboTipoRodada_UnknownEvent_10`, que começa em `0047B960` e termina no próximo entrypoint `0047BCB0`.

A tabela em `00401740` apresenta a mesma contagem de 15 WORDs. O bloco auxiliar em `00401730` começa por:
`00000001, 00000001, 0047BA34, 00000000, 0000000F, 00000000`.

O campo externo `004016C4 = 0047B932` aponta para dentro da janela curta de `Proc_1_1`, enquanto o descriptor interno e sua lista de 15 destinos apontam para a janela seguinte de `cboTipoRodada`.

## 4. Interpretação limitada

1. `Proc_1_1` é uma rotina curta com sete chamadas indiretas e referência a `Empty`.
2. Seu prólogo carrega a estrutura `004016B8`.
3. A estrutura é composta: um campo aponta para código dentro de `Proc_1_1`, enquanto o descriptor interno lista 15 destinos dentro de `frmConfigGeralRodada.cboTipoRodada`.
4. A relação exata pode representar metadados compartilhados, callbacks ou outra estrutura de controle; não há evidência suficiente para escolher uma semântica.
5. Não se deve atribuir a `Proc_1_1` o SQL-like text de `cmdAtualizar`, nem as chamadas diretas localizadas depois de `0047B960`.

## 5. Próxima sequência prioritária

- Inspecionar os consumidores dos campos `004016B8+0C`, `004016C8+04`, `+0C`, `+10`, `+14` e `+18`.
- Comparar a estrutura composta com os descriptors de `frmDtIniSorteio` e os mapas locais de `RotinasSQL`.
- Resolver os sete slots indiretos somente por evidência de codificação e consumidores, sem converter os valores 0x66xx em endereços presumidos.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — resolução dos slots da janela Proc_1_1 (AUD-300)

As sete chamadas indiretas da janela `0047B890–0047B960` resolvem para:
- `004011E0` = `__vbaRedim`;
- `00401330` = `__vbaVarCopy`;
- `004011F8` = ordinal `#601`;
- `00401154` = `__vbaErase`;
- `00401028` = `__vbaVarMove`;
- `00401034` = `__vbaFreeVar`;
- `004010C4` = `__vbaAryDestruct`.

A rotina usa helpers VB6 de arrays/Variants. Os nomes dos imports não definem, por si, o objetivo de negócio da rotina nem alteram a correção de limites da AUD-296.
