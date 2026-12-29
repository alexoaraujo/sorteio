# AUD-277 — Expansão do descritor 0040EDDC e da coleção de objetos ADO

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

A inspeção de `0040EDDC` e `0040EE60` foi ampliada para delimitar a coleção referenciada pelo descritor. A varredura DWORD alinhada e a leitura de strings confirmaram um nome adicional que não constava do inventário AUD-271/AUD-272: `rsqryJogadoresBaterBingo`.

## 2. Descritor 0040EDDC

DWORDs observados:

| VA | Valor |
|---|---:|
| 0040EDDC | 00010001 |
| 0040EDE0 | 00417D20 |
| 0040EDE4 | 00000000 |
| 0040EDE8 | 00479B6C |
| 0040EDEC | FFFFFFFF |
| 0040EDF0 | 00000000 |
| 0040EDF4 | 00417DA4 |
| 0040EDF8 | 004DC05C |
| 0040EDFC | 00000000 |
| 0040EE00 | 001A8238 |
| 0040EE04 | 00000000 |
| 0040EE08 | 00000000 |
| 0040EE0C | 00000000 |
| 0040EE10 | 0040EE54 |
| 0040EE14 | 00000002 |
| 0040EE18 | 00418AD4 |
| 0040EE1C | 00000000 |
| 0040EE20 | 0040EE54 |
| 0040EE24 | 00000001 |
| 0040EE28 | 0040EE60 |
| 0040EE2C | 00000000 |
| 0040EE30 | 0040EE5C |
| 0040EE34 | 00000015 |
| 0040EE38 | 0040EE60 |
| 0040EE3C | 00000002 |
| 0040EE40 | 00000000 |
| 0040EE44 | 0040F1A8 |
| 0040EE48 | 004E0618 |

As referências internas ligam o descritor a `0040EE54`, `0040EE5C`, `0040EE60) e `0040F1A8). O significado dos contadores `2`, `1), `0x15) e dos demais campos ainda não foi atribuído. A estrutura não deve ser rotulada como uma classe COM específica sem resolver seus metadados.

## 3. Cabeçalho e início da coleção

Em `0040EE60) há oito DWORDs iniciais:

| Deslocamento | Valor |
|---|---:|
| +00 | 000B0008 |
| +04 | 00000034 |
| +08 | 00418B14 |
| +0C | 00000501 |
| +10 | 00000000 |
| +14 | 00000000 |
| +18 | 0040F1B0 |
| +1C | 05181D30 |

A primeira entrada nominal da coleção começa em `0040EE80), com stride `0x28). Seus campos incluem:
- +00 `00418B34` — nome `rsqryJogadoresBaterBingo`;
- +04 `00000501`;
- +08 `000B0008`;
- +0C `00000038`;
- +10 `00418B14`;
- +14 `00000583`;
- +18 e +1C zero;
- +20 `0040F204`;
- +24 `05181D30`.

A entrada seguinte começa em `0040EEA8) e aponta para `rsqryBuscaJogoRodada`, confirmando continuidade com a sequência documentada na AUD-274.

## 4. Nome adicional confirmado

A cadeia `rsqryJogadoresBaterBingo` começa exatamente em `00418B34). Há uma referência DWORD alinhada para esse VA em `0040EE80). A string está imediatamente após 32 bytes de metadados binários em `00418B14–00418B33).

O bloco de 16 bytes em `00418B14) é:
`66 02 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4`

Os 16 bytes seguintes, antes do nome, são:
`8F D8 02 FF 60 1A D4 42 AB DE C2 D4 9B A4 39 A4`

Ambos têm aparência de identificadores binários de 16 bytes. Não foi atribuída identidade COM/IID/CLSID a nenhum deles.

## 5. Inventário ampliado e limites

Com a nova cadeia, o conjunto nominal conhecido passa a conter 19 nomes qry/rssp, além dos objetos `DataEnvironment) e `conBingo). O novo nome deve ser acrescentado ao inventário, mas não prova que exista uma consulta SQL ativa ou que tenha sido executada.

O descritor `0040EDDC) é referenciado por múltiplos blocos auxiliares já vistos na AUD-275. Isso sustenta compartilhamento estrutural entre a coleção e os registros, sem identificar a semântica do descritor nem o papel de cada thunk.

## 6. Correção de escopo para AUD-274

A sequência nominal completa não começa em `0040EEA8). O cabeçalho está em `0040EE60), e os 20 registros com stride `0x28) começam em `0040EE80) e terminam em `0040F1A0). A AUD-274 foi atualizada para incluir o primeiro registro e corrigir esse limite. A entrada terminal `0040F1A0) permanece um caso especial, não um registro regular de dez DWORDs.

## 7. Próxima sequência prioritária

- Decodificar o cabeçalho `0040EE60) e os campos apontados por `0040F1B0), `0040F204) e `0040F1A8).
- Inspecionar `00418AD4) e `004E0618) sem inferir seu papel.
- Comparar os identificadores binários em `00418B14), `00418C04) e `00418D8C) por referências e bytes.
- Ampliar a busca por nomes qry fora da região `00418B34–00418DBC), para verificar se há mais objetos não inventariados.
- Preservar `main` e o executável original.

## 8. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do programa, conexão ao banco, DML, alteração de Registro ou registro de OCX/ActiveX.
