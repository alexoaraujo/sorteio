# Índice da desmontagem completa dos controles ActiveX próprios

## Escopo

Foi gerado um suplemento com desmontagem x86 por faixa de endereço de 25 métodos/acessores públicos dos controles próprios. A desmontagem foi produzida por GNU `objdump -D -Mintel` sobre os binários originais PE32. O suplemento contém assembly nativo, não fonte VB6 nem pseudocódigo decompilado pelo Ghidra.

## ctrlCartela15.ocx

| Método/acessor | VA inicial | VA final (limite exclusivo) |
|---|---:|---:|
| `Inicializa` | `0x1100BB40` | `0x1100BE90` |
| `TrocaCores` | `0x1100BE90` | `0x1100C730` |
| `NumerosCartela` | `0x1100C730` | `0x1100CB30` |
| `Sorteado` | `0x1100CB30` | `0x1100D3C0` |
| `CorTitulo Let` | `0x1100D3C0` | `0x1100D480` |
| `CorTitulo Get` | `0x1100D480` | `0x1100D4F0` |
| `CorTitulo_Fundo Let` | `0x1100D4F0` | `0x1100D5B0` |
| `CorTitulo_Fundo Get` | `0x1100D5B0` | `0x1100D620` |
| `CorPadrao_Numero Let` | `0x1100D620` | `0x1100D790` |
| `CorPadrao_Numero Get` | `0x1100D790` | `0x1100D800` |
| `CorPadrao_Fundo Let` | `0x1100D800` | `0x1100D970` |
| `CorPadrao_Fundo Get` | `0x1100D970` | `0x1100D9E0` |
| `CorSorteado_Numero Let` | `0x1100D9E0` | `0x1100DA40` |
| `CorSorteado_Numero Get` | `0x1100DA40` | `0x1100DAB0` |
| `CorSorteado_Fundo Let` | `0x1100DAB0` | `0x1100DB10` |
| `CorSorteado_Fundo Get` | `0x1100DB10` | `0x1100DB80` |
| `CorArmado_Numero Let` | `0x1100DB80` | `0x1100DBE0` |
| `CorArmado_Numero Get` | `0x1100DBE0` | `0x1100DC50` |
| `CorArmado_Fundo Let` | `0x1100DC50` | `0x1100DCB0` |
| `CorArmado_Fundo Get` | `0x1100DCB0` | `0x1100DD20` |

## ctrlPainel.ocx

| Método/acessor | VA inicial | VA final (limite exclusivo) |
|---|---:|---:|
| `CorSorteada Let` | `0x1100B0E0` | `0x1100B150` |
| `CorUltimaSorteada Let` | `0x1100B150` | `0x1100B1C0` |
| `CorNaoSorteada Let` | `0x1100B1C0` | `0x1100B230` |
| `Bola` | `0x1100B230` | `0x1100B630` |
| `ZeraPainel` | `0x1100B630` | `0x1100B7BC` |

## Limites

- As fronteiras são baseadas nos endereços dos métodos nos dumps de metadados e no método adjacente.
- Alguns bytes de alinhamento/padding podem aparecer no fim de uma faixa.
- Eventos privados `UserControl_UnknownEvent_*` não estão incluídos neste pacote de 25 métodos/acessores.
- Assembly nativo completo não restaura nomes de variáveis locais, comentários nem sintaxe VB6.
- Para reconstruir pseudocódigo completo, ainda é necessária análise de CFG, chamadas COM/vtable e tipos Variant/SAFEARRAY com ferramenta de decompilação apropriada.

O suplemento de desmontagem foi gerado para esta sessão como arquivo `activex_custom_controls_disassembly.zip`.

## Correlação TypeLib/frm — 2026-12-13

| Controle | Método | Native VA | DISPID | Slot TypeLib | Chamador |
|---|---|---:|---:|---:|---|
| ctrlCartela15 | Inicializa | 1100BB40 | 60030009 | 07A4 | Proc_15_21_4BCDF0 |
| ctrlCartela15 | TrocaCores | 1100BE90 | 6003000A | 07A8 | sem chamada direta localizada |
| ctrlCartela15 | NumerosCartela | 1100C730 | 6003000D | 07AC | Proc_15_41_4D38A0 |
| ctrlCartela15 | Sorteado | 1100CB30 | 6003000E | 07B0 | chamada interna de NumerosCartela/TrocaCores |
| ctrlPainel | Bola | 1100B230 | 60030005 | 07B0 | Proc_15_38_4D0750 |
| ctrlPainel | ZeraPainel | 1100B630 | 60030006 | 07B4 | Proc_15_21_4BCDF0 |

VAs de helpers, getters do formulário e bytes originais estão no relatório \`CORRELACAO_CONTROLES_FRM_TYPELIB.md\` e em \`08_DESASSEMBLY/XREF_META_DISPID_EXE.csv\`.
