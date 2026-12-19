# AC-R51 — reconciliação da raiz de registro e subdescritores

Data: 2026-12-19  
Branch: `decompiler`  
PE SHA-256: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`  
Proveniência: artefato Ghidra AC-R50 do run `50461314221` e bytes do PE preservado no mesmo ZIP.

## Evidência de bytes

O readback bruto confirma as seguintes palavras DWORD no bloco `.text`:

| Endereço | DWORD | Observação |
|---|---:|---|
| `00403200` | `00403C8E` | thunk com salto para `0040B130` |
| `00403208` | `00402E00` | referência à base do bloco de descritores |
| `0040320C` | `00402D80` | referência ao descritor auxiliar |
| `00403210` | `00401D50` | primeiro thunk IUnknown |
| `00403214` | `00401D56` | segundo thunk IUnknown |
| `00403218` | `00401D5C` | terceiro thunk IUnknown |
| `00403264` | `00402E28` | referência a endereço interno do bloco `00402E00` |
| `00403268` | `00402D80` | referência ao descritor auxiliar |
| `0040326C` | `00401D50` | primeiro thunk IUnknown |
| `00403270` | `00401D56` | segundo thunk IUnknown |
| `00403274` | `00401D5C` | terceiro thunk IUnknown |
| `004032B4` | `00402E50` | referência a outro endereço interno do bloco `00402E00` |
| `004032B8` | `00402D80` | referência ao descritor auxiliar |
| `004032BC` | `00401D50` | primeiro thunk IUnknown |
| `004032C0` | `00401D56` | segundo thunk IUnknown |
| `004032C4` | `00401D5C` | terceiro thunk IUnknown |

Os endereços `00402E00`, `00402E28` e `00402E50` são três pontos de entrada referenciados dentro da região bruta de 0x60 bytes exportada como `00402E00`. Não se assume que os três registros tenham o mesmo tamanho ou o mesmo tipo.

## Conteúdo identificável no bloco 00402E00

A exportação AC-R50 registra ponteiros/valores que incluem:
- `00403E88` e `00403F1C`: endereços que apontam para sequências binárias de 16 bytes compatíveis em tamanho com GUIDs/IIDs, sem identificação semântica atribuída nesta etapa;
- `00403E98`: string ASCII `Label3`;
- `00403F2C`: string ASCII `Frame2`;
- `00403204` e `00403264`: endereços referenciados pelos descritores;
- constantes `0x00120040`, `0x001F12B0`, `0x001F12C0`, `0x00030016`, `0x00030008` e `0x00030017`.

As strings confirmam nomes de controles presentes na região de metadados, mas não identificam por si sós a coclasse, interface ou propriedade COM correspondente. Os campos compactos permanecem sem tipagem.

## Separação do callback 0040B130

A primeira palavra em `00403200` aponta para o thunk `00403C8E`, cujo salto alcança `0040B130`. Esse registro aparece junto das referências aos descritores `00402E00` e `00402D80`, mas não é um dos seis valores documentados em campos `aux+0x18` na REV32-AD. Deve continuar separado dos seis callbacks de controles até que o registro externo e a semântica do descritor sejam demonstrados.

## Conclusão e limites

Há evidência estática de pelo menos três entradas/raízes de registro que apontam para a região `00402E00` (base e dois endereços internos), associadas ao descritor `00402D80` e ao trio IUnknown. Isso aproxima a cadeia de referências entre metadados, descritores auxiliares e thunks, mas ainda não demonstra a rotina do runtime que consome os registros nem a identidade completa dos objetos.

Não atribuir nomes de interfaces, coclasses, propriedades ou tipos aos GUIDs/constantes sem decodificação corroborada por typelib/documentação ou pelo caminho consumidor. Não declarar Advise/cookies/Unadvise fechados.

## Próximos passos

1. Exportar xrefs e contexto de leitura para `00402E28`, `00402E50`, `00403E88`, `00403E98`, `00403F1C`, `00403F2C`, `00403204` e `00403264`.
2. Localizar os consumidores dos registros em `00403200`, `00403260` e `004032B0`, distinguindo ponteiros diretos de endereços usados por indexação.
3. Comparar os GUIDs com typelibs/controles OCX efetivamente distribuídos pelo projeto antes de nomeá-los.
4. Manter a investigação runtime de EVENT_SINK e o consumidor de `0040E038` como trilhas independentes.

**Estado:** raiz de registro parcialmente delimitada; consumidores e semântica dos descritores permanecem pendentes.
