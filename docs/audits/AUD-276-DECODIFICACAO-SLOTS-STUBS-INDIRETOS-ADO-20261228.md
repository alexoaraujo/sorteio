# AUD-276 — Decodificação dos slots consultados pelos stubs indiretos ADO

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Foram expandidos os sete stubs de salto indireto que aparecem nos blocos auxiliares da AUD-275. Para cada stub `FF 25 imm32`, foi lido o conteúdo estático do slot apontado pelo operando absoluto. A análise não atribui significado aos valores dos slots.

## 2. Mapeamento stub → slot

| Stub | Bytes | Instrução | Slot |
|---|---|---|---|
| 0040CBCA | `FF 25 08 12 40 00` | `JMP DWORD PTR [00401208]` | 00401208 |
| 0040CBD0 | `FF 25 7C 11 40 00` | `JMP DWORD PTR [0040117C]` | 0040117C |
| 0040CBD6 | `FF 25 E8 11 40 00` | `JMP DWORD PTR [004011E8]` | 004011E8 |
| 0040CC00 | `FF 25 D8 11 40 00` | `JMP DWORD PTR [004011D8]` | 004011D8 |
| 0040CC06 | `FF 25 BC 10 40 00` | `JMP DWORD PTR [004010BC]` | 004010BC |
| 0040CC0C | `FF 25 00 10 40 00` | `JMP DWORD PTR [00401000]` | 00401000 |
| 0040CC12 | `FF 25 54 10 40 00` | `JMP DWORD PTR [00401054]` | 00401054 |

As sete instruções são saltos indiretos absolutos de seis bytes. O destino final depende do valor que o slot contém; o slot não deve ser confundido com o endereço de destino.

## 3. Conteúdo estático dos slots

| Slot | Primeiros 16 bytes |
|---|---|
| 00401208 | `0D 58 0D 66 A0 7B 10 66 EA AD 10 66 86 8E 10 66` |
| 0040117C | `57 D3 01 66 D8 B3 0E 66 F8 B3 0E 66 DD 12 0E 66` |
| 004011E8 | `77 E2 02 66 0D 45 02 66 64 AC 10 66 5E 5B 0E 66` |
| 004011D8 | `78 5B 0D 66 51 5B 0E 66 D7 11 0E 66 1D 07 0E 66` |
| 004010BC | `70 5B 0D 66 16 AD 10 66 CB 10 0E 66 D4 86 0E 66` |
| 00401000 | `04 59 0D 66 00 AC 10 66 3E 90 10 66 9E 4A 0E 66` |
| 00401054 | `22 59 0D 66 C6 65 02 66 DF A5 0E 66 91 AA 0E 66` |

Os bytes exibem uma sequência repetitiva de palavras de 16 bits, com padrões como `xx xx 0E/10 66` e `xx xx 02 66`. Interpretar esses pares como endereços lineares x86 de 32 bits não produz destinos coerentes. Não há evidência suficiente para classificá-los como ponteiros, ordinais, tokens de VM, offsets segmentados ou outro formato.

## 4. Limites da resolução

- O operando do `JMP [slot]` está resolvido estaticamente.
- O conteúdo bruto do slot está documentado.
- O destino efetivo do salto não foi resolvido, pois o conteúdo observado não corresponde a um VA linear inequívoco da imagem.
- A imagem em disco não revela, por si só, valores que possam ser preenchidos por loader, runtime VB6 ou outro mecanismo durante a execução.
- Não se deve converter os valores em endereços ou chamar rotinas com base em suposição.

## 5. Conclusões

1. O conjunto contém sete stubs indiretos, não apenas os três inicialmente decodificados na AUD-263.
2. Os stubs apontam para sete slots distintos entre `00401000` e `00401208`.
3. Os valores estáticos dos slots foram recuperados, mas não permitem identificar o destino final.
4. O vínculo entre registros de objetos ADO e esses stubs é estrutural; não prova que cada stub represente um método ADO específico.

## 6. Próxima sequência prioritária

- Verificar referências aos sete slots e aos sete stubs fora dos blocos auxiliares já mapeados.
- Examinar a região `00401000–00401238` como estrutura compacta, sem interpretar os valores como VAs.
- Comparar a codificação com outros vetores/slots do executável.
- Prosseguir na delimitação de `0040EDDC` e `0040EE60`.
- Preservar o binário e manter `main` intacta.

## 7. Integridade

Binário de referência: `Sorteio/Sorteio.exe`, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática somente leitura; não houve execução do programa, acesso ao banco, DML, alteração de Registro ou registro de componentes.
