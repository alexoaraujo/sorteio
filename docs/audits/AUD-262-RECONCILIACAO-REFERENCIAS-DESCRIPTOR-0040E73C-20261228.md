# AUD-262 — Reconciliação das referências ao descriptor 0040E73C

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Objetivo e método

Continuação da AUD-261 para classificar o contexto físico das referências DWORD alinhadas ao endereço `0040E73C`. Foram lidos os DWORDs adjacentes aos hits em offsets correspondentes do PE. A classificação abaixo distingue dados de ponteiros de instruções x86; a simples presença de um endereço dentro da seção executável `.text` não significa que os bytes sejam código.

Nenhuma execução do programa ou alteração do binário foi realizada.

## 2. Padrão repetido no intervalo 0040E9A8–0040ED4C

Os hits que pareciam referências isoladas aparecem em uma região com estrutura repetitiva. Exemplos:

| Slot inicial | DWORD +00 | +04 | +08 | +0C | +10 | +14 |
|---|---:|---:|---:|---:|---:|---:|
| 0040E9A8 | 0040E7F8 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |
| 0040E9F4 | 0040E820 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 0040ED80 |
| 0040EA50 | 0040E848 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |
| 0040EAC8 | 0040E870 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |
| 0040EB40 | 0040E898 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 0040EDC1 |
| 0040EB9C | 0040E8C0 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |
| 0040EBFC | 0040E8E8 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |
| 0040EC48 | 0040E910 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |
| 0040ECDC | 0040E938 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 0040ED9A |
| 0040ED38 | 0040E960 | 0040E73C | 0040CBCA | 0040CBD0 | 0040CBD6 | 00000000 |

Os registros apresentam ponteiros alinhados e valores nulos, com endereços de início de slot que variam conforme o espaçamento entre blocos. O contexto imediato é compatível com tabela/coleção de dados de ponteiros, não com uma sequência de instruções CALL. Esta conclusão é sobre a natureza dos bytes observados; o consumidor e a semântica da estrutura não foram identificados.

## 3. Relação com 0040E73C e 004180A4

A recorrência do descriptor `0040E73C` nos slots acima é uma referência a dados. A relação estrutural independente já confirmada na AUD-261 permanece:

- descriptor `0040E73C`, campo +18 → `004180A4`;
- registro `004180A4`, campo +00 → `0040E73C`;
- registro +08 → `004230C4`;
- registro +18 → `0041839C`;
- registro +20 → `00418258`.

O conjunto repetido também inclui os ponteiros `0040CBCA`, `0040CBD0` e `0040CBD6`. Não se atribuem nomes, tipos ou semântica a esses três alvos nesta etapa.

## 4. Referência em 00479970

A referência em `00479970` está em outro contexto. O descriptor `0040E73C` contém em +0C o ponteiro `0047996C`; no endereço apontado, o DWORD seguinte, em `00479970`, contém novamente `0040E73C`. A sequência observada a partir de `00479970` é:

| VA | DWORD |
|---|---:|
| 00479970 | 0040E73C |
| 00479974 | FFFFFFFF |
| 00479978 | 00000000 |
| 0047997C | 00000035 |
| 00479980 | 00000003 |
| 00479984 | 00479C80 |
| 00479988 | 00000000 |
| 0047998C | 00479E04 |
| 00479990 | 004796E0 |
| 00479994 | 00479724 |

Isso confirma uma segunda referência de dados ao descriptor, agora no bloco alcançado pelo campo +0C. Não determina a função dos campos seguintes nem a natureza do bloco em runtime.

## 5. Revisão da interpretação das referências

A expressão “referências em .text” nas auditorias anteriores descreve a localização física dos DWORDs na seção PE, não prova que cada ocorrência seja uma referência originada por instrução. Nesta sequência, os contextos examinados mostram dados de ponteiros repetidos. Portanto:

- não contar esses hits como chamadas diretas;
- não inferir dispatch de eventos;
- não inferir que o endereço de destino seja executado;
- manter separado o achado de estrutura de dados da análise de fluxo de código.

## 6. Conclusões

1. As ocorrências examinadas de `0040E73C` entre `0040E9A8` e `0040ED4C` fazem parte de estruturas repetitivas de DWORDs e ponteiros, não de instruções CALL.
2. O descriptor é acompanhado repetidamente pelos ponteiros `0040CBCA`, `0040CBD0` e `0040CBD6`; seus papéis permanecem desconhecidos.
3. A referência em `00479970` é coerente com o ponteiro `0047996C` armazenado no campo +0C do descriptor.
4. A associação descriptor↔registro da AUD-261 continua confirmada; não foi provado que a tabela repetida execute handlers ou represente eventos.
5. Não há evidência nova sobre comportamento dinâmico, banco de dados ou runtime VB6.

## 7. Próxima sequência prioritária

- Identificar, por inspeção estrutural comparativa, os alvos `0040CBCA`, `0040CBD0` e `0040CBD6`, sem inferir seu papel pelo formato.
- Decodificar o bloco em `00479970` e confrontá-lo com os campos do descriptor, distinguindo ponteiros e valores escalares.
- Comparar a coleção de slots com outras coleções já confirmadas, somente se limites e padrões forem demonstráveis.
- Manter `main` intacta; publicar novos achados apenas na branch de auditoria.

## 8. Integridade

O arquivo analisado é o mesmo blob versionado em `main`; não foi alterado. Este relatório registra leitura estática e classificação conservadora dos contextos de referência.
