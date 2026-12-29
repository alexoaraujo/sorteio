# AUD-268 — Expansão dos registros 00479F30 e correlação nominal

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-267. Foram expandidos os blocos que contêm referências ao endereço `00418808`, e reexaminados os dados binários em `0041CA74` e `00422BF8–00422C58`. A análise é estática; não houve execução do programa.

## 2. Padrão triplo em 00479F30–00479FBC

A região de `00479F30` contém grupos repetidos de três DWORDs. A leitura observada é:

| Início do grupo | Campo 0 | Campo 1 | Campo 2 |
|---|---:|---:|---:|
| 00479F30 | 00418808 | 0041879C | 004DCBE0 |
| 00479F48 | 00418B68 | 00418B14 | 004DCBE4 |
| 00479F54 | 00418C4C | 00418C04 | 004DCBE8 |
| 00479F60 | 00418B68 | 00418D8C | 004DCBEC |
| 00479F6C | 0041901C | 004190E0 | 004DCBF8 |
| 00479F84 | 00418808 | 004186C4 | 00419104 |
| 00479F90 | 004186C4 | 00419104 | 004DCBFC |
| 00479F9C | 00418808 | 004197A4 | 004DCC00 |
| 00479FA8 | 00418808 | 004197D4 | 004DCC04 |
| 00479FB4 | 00418808 | 00419840 | 004DCC08 |
| 00479FC4 | 00419860 | 004DCC0C | 00419948 |
| 00479FCC | 00419948 | 004198D0 | 004DCC10 |
| 00479FD8 | 00419A14 | 004199A4 | 004DCC14 |
| 00479FE4 | 00418808 | 00419A94 | 004DCC18 |

A tabela registra agrupamentos contíguos onde os limites podem ser lidos, mas não atribui um tipo universal a cada tripla: há grupos com campos diferentes e alinhamento variável. A recorrência de `00418808` e da faixa `004DCBE0–004DCC18` mostra um padrão de metadados/estado compartilhado em dados; não determina o tipo dos campos.

## 3. Cadeia nominal associada ao grupo em 00479F30

O DWORD em `00479F3C` inicia a cadeia ANSI `Fl_Cancelar`, que termina em `00479F47`. Isso é uma cadeia nominal inserida entre os DWORDs do bloco. A presença do nome e os ponteiros próximos não provam que o grupo represente um evento de cancelamento, nem que `00418808` seja o seu handler.

A região seguinte contém ponteiros para `00418B68`, `00418B14`, `00418C4C`, `00418C04`, `00418D8C`, `0041901C`, `004190E0`, `004186C4`, `00419104`, `004197A4`, `004197D4`, `00419840`, `00419860`, `00419948`, `004198D0`, `00419A14`, `004199A4` e `00419A94`. Seus conteúdos não foram classificados nesta auditoria.

## 4. Reexame de 0041CA74

A sequência de 16 bytes em `0041CA74` é:

`93 4F AD 33 99 66 CF 11 B7 0C 00 AA 00 60 D3 93`

Imediatamente depois, em `0041CA84`, está a cadeia ANSI `imgBola`. O restante do bloco inclui `0044000C`, campos zerados e uma sequência de inteiros pequenos (`0014001C`, `00040000`, `00010000`, `00010004`, `00010008`, `0001000C`). O formato dos 16 bytes é compatível com GUID, mas a auditoria não mapeia esse valor a uma interface/classe COM conhecida. A associação textual com `imgBola` é adjacência física, não prova de propriedade COM nem de controle carregado.

## 5. Reexame de 00422BF8–00422C58

Em `00422BF8` há outro bloco de 16 bytes GUID-like, seguido pela cadeia `Frame2` em `00422C08`. Em `00422C10` começa uma segunda sequência GUID-like, seguida de campos binários. Os primeiros DWORDs após a segunda sequência incluem:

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

O padrão continua com campos binários; não há fundamento para tratar `00422C20`, `00422C40` ou `00422C58` como strings. As referências alinhadas observadas para os blocos são `004E8F0`, `004E968`, `004E940`, `0047A0A0` e `0047A0AC`, conforme o destino específico. Não se atribui semântica a esses ponteiros.

## 6. Correção de escopo sobre as referências

A AUD-267 listou os endereços que apontam para `00418808`; a expansão nesta auditoria mostra que o contexto é uma coleção mista de DWORDs, cadeias ANSI e ponteiros. Portanto, a afirmação segura é que `00418808` é reutilizado por múltiplos registros/blocos. Não se deve converter automaticamente cada ocorrência em “referência a handler” ou “instância de controle”.

## 7. Conclusões

1. `00479F30–00479FBC` é uma região heterogênea com grupos de ponteiros/valores, nomes ANSI e referências repetidas a `00418808`.
2. `Fl_Cancelar` está fisicamente presente em `00479F3C`; seu papel funcional não foi demonstrado.
3. `0041CA74` e `00422BF8` contêm sequências de 16 bytes GUID-like associadas por adjacência a `imgBola` e `Frame2`, respectivamente; identidade de classe/interface não identificada.
4. `00422C10) inicia outro bloco GUID-like seguido por campos binários, não texto.
5. Nenhum handler, evento, classe COM ou comportamento runtime foi comprovado.

## 8. Próxima sequência prioritária

- Inspecionar individualmente os destinos `00418B68`, `00418B14`, `00418C4C`, `00418C04`, `00418D8C`, `0041901C`, `004190E0`, `004186C4`, `00419104`, `004197A4`, `004197D4`, `00419840`, `00419860`, `00419948`, `004198D0`, `00419A14`, `004199A4` e `00419A94`, separando strings, estruturas e código.
- Decodificar `00418808` em paralelo com os registros que o referenciam e preservar limites de cada subbloco.
- Verificar se os GUID-like têm correspondência exata em recursos/metadata do mesmo binário; não inferir por semelhança.
- Manter `main` intacta e continuar na branch de auditoria.

## 9. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática, sem execução dinâmica e sem modificação do original.
