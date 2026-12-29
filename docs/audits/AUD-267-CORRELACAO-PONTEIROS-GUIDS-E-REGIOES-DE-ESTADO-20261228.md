# AUD-267 — Correlação de ponteiros, identificadores GUID-like e regiões de estado

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-266. Foram seguidos os ponteiros intercalados na região nominal, com foco em `0041CA74`, `004DCC20`, `00418808`, `00422BF8`, `004DCC28` e `00422C10`. Também foram levantadas referências reversas alinhadas. Análise estática, sem execução do programa.

## 2. Região 0041CA74

Os primeiros 16 bytes em `0041CA74` são:

`93 4F AD 33 99 66 CF 11 B7 0C 00 AA 00 60 D3 93`

Em seguida aparece a cadeia ANSI `imgBola` em `0041CA84`, terminada em zero. O bloco prossegue com comprimentos/campos pequenos e valores alinhados. A sequência inicial de 16 bytes tem a disposição binária usual de um identificador de 128 bits (GUID em ordem de bytes little-endian), mas não foi atribuída identidade COM específica. A referência reversa em `0047A07C` confirma que o ponteiro aparece no bloco nominal da AUD-266; há outra referência em `004CFC8`.

## 3. Região 00418808

O bloco inicia com:

| VA | DWORD |
|---|---:|
| 00418808 | 004187B4 |
| 0041880C | 00000000 |
| 00418810 | 00000006 |
| 00418814 | 00000009 |
| 00418818 | 004187C4 |
| 0041881C | 00418804 |
| 00418820 | 004DCAF8 |
| 00418824 | 00000000 |
| 00418828 | 00000000 |
| 0041882C | 0018B050 |
| 00418830 | 0058000C |
| 00418834 | 00000000 |
| 00418838 | 00000000 |
| 0041883C | 00000022 |

A partir de `00418840` aparecem bytes UTF-16LE iniciando `cmdC...`. O bloco contém ponteiros, escalares e texto UTF-16LE. Não é uma string simples. Foram encontradas referências reversas a `00418808` em `00479F30`, `00479F84`, `00479F9C`, `00479FA8`, `00479FB4`, `00479FE4`, `0047A084` e `0047A09C`. Isso sustenta reuso do bloco em múltiplos campos/registros, sem revelar sozinho sua função.

## 4. Região 00422BF8 e identificadores de controle

Em `00422BF8`, os primeiros 16 bytes são:

`EA 4E AD 33 99 66 CF 11 B7 0C 00 AA 00 60 D3 93`

A cadeia ANSI `Frame2` aparece em `00422C08`. Em `00422C10` inicia outra sequência de 16 bytes:

`F3 4E AD 33 99 66 CF 11 B7 0C 00 AA 00 60 D3 93`

A estrutura subsequente contém pares/campos pequenos, por exemplo:

| VA | DWORD |
|---|---:|
| 00422C20 | 00240020 |
| 00422C24 | 00050000 |
| 00422C28 | 2C040024 |
| 00422C2C | 00010004 |
| 00422C30 | 00010008 |
| 00422C34 | 0001000C |
| 00422C38 | 00010010 |
| 00422C3C | 00010014 |
| 00422C40 | 00180018 |
| 00422C44 | 00030000 |
| 00422C48 | 2C040018 |
| 00422C4C | 00010008 |

O formato dos 16 bytes iniciais é GUID-like, mas nenhuma identidade de classe foi afirmada. Os ponteiros `00422BF8` e `00422C10` aparecem também em `004E8F0`, `004E968`, `004E940` e nos campos da região nominal (`0047A0A0`, `0047A0AC`). Os endereços `00422C20`, `00422C40` e `00422C58` são offsets dentro dessa região binária, não strings ANSI, conforme a correção de interpretação da AUD-264.

## 5. Regiões 004DCC20 e 004DCC28

Os primeiros 16 DWORDs em `004DCC20` e em `004DCC28` são zero no arquivo. As referências diretas observadas são:

- `0047A080` → `004DCC20`;
- `0047A0A4` → `004DCC28`.

Esses endereços são compatíveis com áreas reservadas/zeradas na imagem, mas não se infere que sejam variáveis globais inicializadas em zero, campos de instância ou endereços de heap. A condição em runtime é desconhecida.

## 6. Referências reversas consolidadas

| Destino | Referências alinhadas observadas |
|---|---|
| 0041CA74 | 004CFC8; 0047A07C |
| 004DCC20 | 0047A080 |
| 00418808 | 00479F30; 00479F84; 00479F9C; 00479FA8; 00479FB4; 00479FE4; 0047A084; 0047A09C |
| 00422BF8 | 004E8F0; 004E968; 0047A0A0 |
| 004DCC28 | 0047A0A4 |
| 00422C10 | 004E940; 0047A0AC |

## 7. Conclusões e limites

1. A região nominal da AUD-266 aponta para blocos binários heterogêneos: GUID-like + nomes ANSI, descritores com ponteiros/UTF-16LE, e regiões zeradas.
2. `0041CA74` está associado no mesmo bloco à cadeia `imgBola`; `00422BF8` está associado à cadeia `Frame2`.
3. A presença de identificadores GUID-like sugere metadados de componentes/recursos, mas não identifica classes COM, controles específicos nem versões.
4. `00418808` é referenciado por vários registros e contém estrutura mista com texto UTF-16LE.
5. `004DCC20` e `004DCC28` estão zerados no arquivo; sem prova sobre seu estado em execução.
6. Nenhuma ligação de evento, handler, instância ativa ou comportamento de banco foi demonstrada.

## 8. Próxima sequência prioritária

- Decodificar os registros em torno de `00479F30–00479FE4` que referenciam `00418808`, e confrontá-los com a estrutura da AUD-265.
- Examinar o restante do bloco `0041CA74` e as referências em `004CFC8`, sem inferir identidade de classe por GUID.
- Delimitar a região `00422BF8–00422C58` por terminadores e referências adicionais.
- Preservar `main` e continuar na branch de auditoria.

## 9. Integridade

Binário analisado: `Sorteio/Sorteio.exe`, Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Nenhuma execução dinâmica ou alteração do arquivo original.
