# AUD-337 — Preparação da chamada tardia e objeto COM em AchaJogoRodadaAtual

**Data:** 2026-12-29
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário de referência:** `Sorteio/Sorteio.exe`, ref `main`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual`, VA `004CE2B0`.

## 1. Import corrigido e confirmado

A enumeração integral da tabela IAT confirmou os símbolos exatos usados no bloco:

| IAT | Símbolo |
|---|---|
| `004011D4` | `MSVBVM60.__vbaLateIdCallLd` |
| `004011C4` | `MSVBVM60.__vbaCastObjVar` |
| `004010FC` | `MSVBVM60.__vbaObjSet` |
| `0040127C` | `MSVBVM60.__vbaI2Var` |
| `004012E8` | `MSVBVM60.__vbaI4Var` |

A distinção entre `__vbaCastObjVar` e `__vbaObjSet` é relevante: o retorno da chamada tardia é convertido/extraído como objeto e atribuído a uma variável objeto local antes das chamadas indiretas por vtable.

## 2. Cadeia de preparação observada

No bloco que contém a referência a `[EBP-0x68]`, a sequência de operações é:

1. Empilha o descritor constante `00419CBC`, seguido dos valores imediatos `0` e `0x583`.
2. Empilha o conteúdo de `[EBP-0xF4]`, usado como receptor/valor de contexto da chamada tardia.
3. Empilha o endereço de `[EBP-0x68]`.
4. Chama `MSVBVM60.__vbaLateIdCallLd`.
5. Passa o retorno por `MSVBVM60.__vbaCastObjVar`.
6. Usa `MSVBVM60.__vbaObjSet` para atribuir o objeto resultante ao local `[EBP-0xD8]`.
7. Em seguida, o objeto local `[EBP-0xD8]` é dereferenciado para obter sua tabela virtual e recebe chamada indireta no deslocamento `+0x34`.

O valor `0x419CBC` é tratado aqui somente como descritor constante usado pelo helper. Sem decodificar a estrutura de metadados VB6 correspondente, não se atribui a ele um nome de membro legível.

## 3. Receptor das chamadas vtable +0x34

Os blocos em torno de `004CE8AF` e `004CEAAD` copiam o objeto de `[EBP-0x44]` para `[EBP-0xE8]`, empilham o endereço do Variant `[EBP-0x68]` e fazem chamada indireta por `[vtable+0x34]`. Isso permite estabelecer:

- as duas chamadas usam o mesmo local objeto de origem, `[EBP-0x44]`;
- o objeto é mantido temporariamente em `[EBP-0xE8]`;
- o endereço do Variant é passado como argumento;
- o método COM específico ainda não foi resolvido.

O objeto produzido pelo late-binding em `[EBP-0xD8]` é um objeto local distinto daquele copiado de `[EBP-0x44]`. Não se presume que ambos tenham a mesma identidade ou interface.

## 4. O que esta etapa acrescenta — e o que não fecha

A sequência prova que o Variant participa de uma chamada tardia que retorna um objeto e de chamadas COM por vtable. Ela não prova que o membro tardio seja `Fields`, `Item`, `Value` ou qualquer outro membro ADO específico. Tampouco prova que o objeto de `[EBP-0x44]` seja um Recordset, Field ou Command.

A cadeia `__vbaI2Var` → `[EBP-0xCC]` → argumento `StatusRodada` do wrapper permanece válida. A chamada `__vbaI4Var` sobre o mesmo Variant, cujo retorno vai a `[EBP-0xB0]`, também está confirmada, mas o destino semântico desse inteiro de 32 bits não foi estabelecido nesta etapa.

## 5. Próxima etapa prioritária

Resolver o descritor VB6 em `00419CBC` por meio da estrutura de metadados/procedimento e acompanhar a proveniência de `[EBP-0xF4]`, `[EBP-0x44]` e `[EBP-0xD8]`. Depois, identificar a interface concreta do objeto que recebe `vtable+0x34` e os argumentos de entrada/saída. O objetivo é distinguir inequivocamente leitura de propriedade, navegação de coleção e outras operações COM, sem inferir nomes a partir apenas da posição da vtable.

## 6. Não inferências e segurança

- Não se atribui nome ao descritor `00419CBC`.
- Não se identifica a chamada `vtable+0x34` como método ADO específico.
- Não se afirma que o SELECT de `StatusRodada` seja executado ou alimente o Variant.
- Não se declara valor numérico, UPDATE executado, sucesso do servidor ou commit.
- Auditoria estática somente leitura. O executável não foi iniciado; nenhum banco foi conectado; nenhum SQL/DML foi executado; não houve alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`.


### Resolution addendum ? exact ADO receiver chain at 004CE8C0 (AUD-924)

The call at `004CE8C0` is not a generic unidentified COM member: the receiver `var_E8` is a `Field20` object obtained from `Fields15.get_Item("Cd_Jogada")`; slot `+0x34` is `get_Value` per AUD-307. The Recordset object is the receiver of `get_Fields` at `004CE7C3` (slot `+0x54`). The earlier call at `004CE593` is a different site and remains unresolved. See AUD-924.
