# AUD-432 — Readback do disassembly histórico: consumidores ED3C/ED40

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Artefato recuperado e integridade

Foi baixado o artifact GitHub Actions `16752856066`, nome `msvbvm60-historical`? **Não**: o ID corresponde a `recovery-MSVBVM60.DLL-disassembly`, run `49289183316`, conforme `historical-report.json` incluído no ZIP.

- ZIP: 12.130.230 bytes.
- SHA-256: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- CRC ZIP: válido.
- Membros: `capstone.asm`, `objdump.asm`, `edges.csv`, `checkpoint.json`, `imports.csv`, inventários e `inventory/recovery.sqlite`.
- `capstone.asm`: 12.838.690 bytes.
- `objdump.asm`: 39.086.952 bytes.
- O relatório histórico declara dois artefatos verificados, incluindo disassembly com status PASS e mesmo SHA-256 da DLL (ver AUD-431 e o manifesto histórico).
- O projeto Ghidra `16754611361` também foi baixado e conferido: 6.577.190 bytes, SHA-256 `6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c`, ZIP CRC válido, manifesto e arquivos internos íntegros. `analysis-status.txt` diz `timeout`; portanto o índice de funções é auxiliar e não certifica análise completa.

## ED3C — instruções efetivamente presentes no disassembly

A busca literal por endereço absoluto em `capstone.asm` recuperou as 21 referências de leitura já candidatas em AUD-428. As instruções e seus endereços foram confirmados no dump de instruções; não são apenas bytes soltos.

| Endereço | Instrução |
|---|---|
| `660CCDEE` | `cmp dword ptr [0x6610ED3C], esi` |
| `660CD332` | `cmp dword ptr [0x6610ED3C], edi` |
| `660CD38A` | `cmp dword ptr [0x6610ED3C], edi` |
| `660CDA0D` | `cmp dword ptr [0x6610ED3C], esi` |
| `660CDB73` | `cmp dword ptr [0x6610ED3C], edi` |
| `660D1D04` | `cmp dword ptr [0x6610ED3C], ebx` |
| `660DD141` | `cmp dword ptr [0x6610ED3C], ebx` |
| `660DD1AC` | `cmp dword ptr [0x6610ED3C], ebx` |
| `660DF17D` | `cmp dword ptr [0x6610ED3C], 0` |
| `660E105E` | `cmp dword ptr [0x6610ED3C], edi` |
| `660E11EF` | `cmp dword ptr [0x6610ED3C], ebx` |
| `660E12F4` | `cmp dword ptr [0x6610ED3C], esi` |
| `660E13AA` | `cmp dword ptr [0x6610ED3C], esi` |
| `660E1460` | `cmp dword ptr [0x6610ED3C], esi` |
| `660E14FF` | `cmp dword ptr [0x6610ED3C], esi` |
| `660E1642` | `cmp dword ptr [0x6610ED3C], eax` |
| `660E16A1` | `cmp dword ptr [0x6610ED3C], eax` |
| `660E1702` | `cmp dword ptr [0x6610ED3C], esi` |
| `660E1794` | `cmp dword ptr [0x6610ED3C], edi` |
| `660E1C9A` | `cmp dword ptr [0x6610ED3C], edi` |
| `660E4009` | `mov eax, dword ptr [0x6610ED3C]` |

## Delimitação preliminar por entradas de função

O índice `functions.tsv` e os bytes de prólogo próximos permitem delimitação preliminar para grande parte dos alvos. Os limites devem ser tratados como candidatos nos pontos em que a análise Ghidra histórica expirou:

- `660CCDEE`: função `rtcShell`, entrada `660CCD88`.
- `660CD332` e `660CD38A`: `FUN_660CD07A`, entrada `660CD07A`.
- `660CDA0D`: `FUN_660CDA02`, entrada `660CDA02`.
- `660CDB73`: `FUN_660CDABC`, entrada `660CDABC`.
- `660D1D04`: `FUN_660D1CFB`, entrada `660D1CFB`.
- `660DD141` e `660DD1AC`: `rtcEnvironBstr`, entrada `660DD021`.
- `660DF17D`: `FUN_660DF17C`, entrada `660DF17C`.
- `660E105E`: `FUN_660E1050`, entrada `660E1050`.
- `660E11EF`: `FUN_660E11E6`, entrada `660E11E6`.
- `660E12F4`: `FUN_660E12E6`, entrada `660E12E6`.
- `660E13AA`: `FUN_660E139C`, entrada `660E139C`.
- `660E1460`: `FUN_660E1452`, entrada `660E1452`.
- `660E14FF`: `FUN_660E14F1`, entrada `660E14F1`.
- `660E1642`: `FUN_660E1637`, entrada `660E1637`.
- `660E16A1`: `FUN_660E1696`, entrada `660E1696`.
- `660E1702`: `FUN_660E16F4`, entrada `660E16F4`.
- `660E1794`: `FUN_660E1786`, entrada `660E1786`.
- `660E1C9A`: `FUN_660E1C8C`, entrada `660E1C8C`.
- `660E4009`: `FUN_660E3FD3`, entrada `660E3FD3`.

A entrada de função é confirmada pelo índice histórico e, em vários casos, por prólogo x86 imediatamente anterior. Isso não identifica a semântica funcional dessas rotinas. A leitura de ED3C é um predicado/seleção de caminho em cada consumidor; não prova, isoladamente, que o global tenha um nome semântico específico.

## ED40 — resultado da busca exaustiva nos dois dumps

Busca literal por `6610ED40` em ambos os disassemblies:

1. `66004F24`: `and dword ptr [0x6610ED40], 0` — escrita/zeragem.
2. `66004F4D`: `mov dword ptr [0x6610ED40], 1` — escrita.
3. `6602035E`: `mov dword ptr [0x6610ED40], eax` — escrita.

Nenhuma instrução de leitura de ED40 apareceu em `capstone.asm` ou `objdump.asm`. Portanto, para a imagem disassemblada coberta por esses arquivos, não há leitor direto de ED40 identificado. Isso não exclui leitura indireta por ponteiro, alias, código gerado em runtime ou caminho omitido do dump.

## Consequência para a investigação

- A investigação de ED3C pode avançar função a função, priorizando `FUN_660E3FD3` (callback já relacionado ao callsite VirtualProtect), seguido do conjunto `660E1050–660E1C8C` e dos consumidores anteriores.
- ED40 permanece apenas como flag escrita no caminho de compatibilidade GetVersion, sem leitor direto identificado nos dois dumps.
- A próxima tarefa de maior valor é usar `edges.csv`/SQLite histórico para cruzar chamadas e referências dos donos listados, e comparar `66004A9F` com `660E401F` usando os bytes/instruções já preservados.
- O projeto Ghidra tem status de análise `timeout`; não usar a ausência de referências do seu índice como prova. O disassembly histórico foi verificado separadamente por hash e contém as instruções usadas acima.

## Segurança e escopo

Apenas download e leitura estática dos artifacts, validação de hash/CRC e busca textual. Nenhum binário/DLL foi executado ou carregado; nenhum banco/SQL acessado; nenhuma autoanálise Ghidra foi repetida; nenhum arquivo C#/Python modificado; `main` não foi alterada.
