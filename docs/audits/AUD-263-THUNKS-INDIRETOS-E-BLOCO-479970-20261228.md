# AUD-263 — Thunks indiretos e bloco de dados 00479970

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-262: inspeção dos alvos `0040CBCA`, `0040CBD0`, `0040CBD6` e do bloco alcançado por `0040E73C + 0C = 0047996C`. Análise exclusivamente estática.

## 2. Alvos 0040CBCA, 0040CBD0 e 0040CBD6

Os três endereços caem em uma sequência de stubs x86 de seis bytes. Os bytes iniciais são:

| VA | Bytes | Decodificação conservadora |
|---|---|---|
| 0040CBCA | `FF 25 08 12 40 00` | `JMP DWORD PTR [00401208]` |
| 0040CBD0 | `FF 25 7C 11 40 00` | `JMP DWORD PTR [0040117C]` |
| 0040CBD6 | `FF 25 E8 11 40 00` | `JMP DWORD PTR [004011E8]` |

A forma `FF 25 imm32` é um salto indireto por memória. Os três alvos são endereços de stubs, não endereços de procedimentos VB6 identificados nesta auditoria. Não se atribui o destino final dos saltos sem inspecionar o conteúdo/estado dos slots absolutos `00401208`, `0040117C` e `004011E8`; também não se atribui natureza de import table sem evidência adicional.

Isso esclarece a função estrutural dos três DWORDs repetidos ao lado de `0040E73C` na coleção vista na AUD-262: eles apontam para stubs de salto indireto adjacentes, e não são, por si, nomes de handlers.

## 3. Bloco 00479970

O campo +0C do descriptor `0040E73C` contém `0047996C`; em `00479970` começa uma estrutura que repete o descriptor no primeiro DWORD. A inspeção revelou uma segunda estrutura semelhante em `004799B0`, com distância de `0x40` bytes:

| Offset | Estrutura A: 00479970 | Estrutura B: 004799B0 |
|---|---:|---:|
| +00 | 0040E73C | 00411288 |
| +04 | FFFFFFFF | FFFFFFFF |
| +08 | 00000000 | 00000000 |
| +0C | 00000035 | 00000005 |
| +10 | 00000003 | 00000000 |
| +14 | 00479C80 | 00479C34 |
| +18 | 00000000 | 00000000 |
| +1C | 00479E04 | 0047974C |
| +20 | 004796E0 | 004796E0 |
| +24 | 00479724 | 004796E0 |
| +28 | 00000000 | 00000000 |
| +2C | 00000000 | 00000000 |
| +30 | 00000000 | 00000000 |
| +34 | 0000006C | 000000F4 |
| +38 | 00000004 | 00000004 |
| +3C | 00000000 | 00000000 |

A segunda estrutura começa com descriptor `00411288`, já identificado na AUD-256 como associado ao registro `00417F54`. A semelhança de stride e de campos entre os dois blocos é observável, mas não autoriza concluir que representem instâncias ativas, objetos carregados ou uma tabela de dispatch. A estrutura A é ligada ao descriptor `0040E73C` pelo ponteiro +0C; a estrutura B contém outro descriptor no primeiro DWORD.

## 4. Limites

- O salto indireto foi decodificado apenas nos bytes do stub; o destino final e o estado dos slots de memória não foram determinados.
- Os campos escalares `0x35`, `0x03`, `0x05`, `0x6C` e `0xF4` não receberam semântica presumida.
- Os ponteiros internos `00479C80`, `00479E04`, `00479C34`, `0047974C`, `004796E0` e `00479724` permanecem sem decodificação.
- Nenhuma associação com evento, handler, formulário visível ou operação de banco foi demonstrada.

## 5. Conclusões

1. `0040CBCA`, `0040CBD0` e `0040CBD6` são inícios de stubs x86 `JMP [abs]` de seis bytes.
2. A coleção que referencia `0040E73C` contém ponteiros para esses stubs, não referências diretas a handlers VB6 comprovados.
3. `00479970` e `004799B0` são estruturas separadas por `0x40` bytes, cada uma iniciada por um descriptor diferente (`0040E73C` e `00411288`).
4. A estrutura em `00479970` está ligada ao descriptor `0040E73C` pelo campo +0C do descriptor; a estrutura em `004799B0` inicia com descriptor já conhecido da AUD-256.
5. O papel de runtime desses blocos continua não demonstrado.

## 6. Próxima sequência prioritária

- Ler os slots absolutos `00401208`, `0040117C` e `004011E8` como dados estáticos e mapear seus valores no arquivo, sem executar os stubs.
- Delimitar os alvos `00479C80`, `00479E04`, `00479C34`, `0047974C`, `004796E0` e `00479724` por bytes, referências e terminadores.
- Comparar os registros de `00479970` e `004799B0` com estruturas já confirmadas, sem atribuir estado runtime.
- Preservar `main` e seguir publicando apenas na branch de auditoria.

## 7. Integridade

Arquivo consultado: `Sorteio/Sorteio.exe`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Nenhum byte do original foi modificado e nenhuma execução dinâmica foi realizada.
