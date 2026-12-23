# R65 — inventário estrutural de call frames em basSenhaMes

Data: 2026-12-23  
Fonte: `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`  
Blob da fonte: `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`  
Escopo: chamadas diretas explícitas entre as sete entradas catalogadas em R63.

## 1. Resultado

Foram extraídas **30 chamadas diretas** para as sete entradas. A tabela registra:
- site e chamador;
- destino;
- bytes de limpeza de pilha do RET do destino e slots equivalentes;
- instruções PUSH encontradas na janela de oito instruções não vazias imediatamente anterior ao CALL.

**A janela de PUSH é uma pista estrutural, não uma assinatura de parâmetros.** Pode conter saves de registradores, argumentos preparados para chamadas anteriores ou pushes em caminhos alternativos. Não inferir tipo, ordem completa de argumentos, ByRef/ByVal, subtipo Variant ou semântica a partir dessa janela.

## 2. Contagem de arestas

- Proc_8_0_489B40 → 0048FEA0: 1
- Proc_8_0_489B40 → 0048D1E0: 16
- Proc_8_0_489B40 → 0048F4B0: 8
- Proc_8_0_489B40 → 0048D730: 3
- Proc_8_2_48D730 → 0048DDD0: 1
- Proc_8_3_48DDD0 → 0048F850: 1

## 3. Call sites e limpeza de pilha

| CALL site | Chamador | Destino | RET cleanup (bytes) | Slots equivalentes | PUSHes na janela anterior |
|---|---|---|---:|---:|---|
| 00489BA8 | Proc_8_0_489B40 | 0048FEA0 | 0 | 0 | 00489B8C:imm |
| 0048A65F | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048A64F:other, 0048A65A:reg, 0048A65E:reg |
| 0048A6A4 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048A698:reg, 0048A69F:reg, 0048A6A3:reg |
| 0048A7DB | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048A7D2:reg, 0048A7D6:reg, 0048A7DA:reg |
| 0048A7FE | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048A7DA:reg, 0048A7EF:reg, 0048A7F6:reg, 0048A7FD:reg |
| 0048A9D9 | Proc_8_0_489B40 | 0048D730 | 4 | 1 | 0048A9D8:reg |
| 0048AA0D | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048AA08:reg, 0048AA0C:reg |
| 0048AC58 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048AC53:reg, 0048AC57:reg |
| 0048ADA9 | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048AD8A:reg, 0048ADA0:reg, 0048ADA4:reg, 0048ADA8:reg |
| 0048AF36 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048AF19:reg, 0048AF31:reg, 0048AF35:reg |
| 0048B0AC | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048B08D:reg, 0048B0A3:reg, 0048B0A7:reg, 0048B0AB:reg |
| 0048B239 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048B21C:reg, 0048B234:reg, 0048B238:reg |
| 0048B73B | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048B72F:reg, 0048B736:reg, 0048B73A:reg |
| 0048B76D | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048B761:reg, 0048B768:reg, 0048B76C:reg |
| 0048B806 | Proc_8_0_489B40 | 0048D730 | 4 | 1 | 0048B7E1:imm, 0048B805:reg |
| 0048B83A | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048B835:reg, 0048B839:reg |
| 0048BA85 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048BA80:reg, 0048BA84:reg |
| 0048BBD6 | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048BBB7:reg, 0048BBCD:reg, 0048BBD1:reg, 0048BBD5:reg |
| 0048BD63 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048BD46:reg, 0048BD5E:reg, 0048BD62:reg |
| 0048BED9 | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048BEBA:reg, 0048BED0:reg, 0048BED4:reg, 0048BED8:reg |
| 0048C066 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048C049:reg, 0048C061:reg, 0048C065:reg |
| 0048C437 | Proc_8_0_489B40 | 0048D730 | 4 | 1 | 0048C412:imm, 0048C436:reg |
| 0048C46B | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048C466:reg, 0048C46A:reg |
| 0048C6B6 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048C6B1:reg, 0048C6B5:reg |
| 0048C807 | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048C7E8:reg, 0048C7FE:reg, 0048C802:reg, 0048C806:reg |
| 0048C994 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048C977:reg, 0048C98F:reg, 0048C993:reg |
| 0048CB0A | Proc_8_0_489B40 | 0048F4B0 | 12 | 3 | 0048CAEB:reg, 0048CB01:reg, 0048CB05:reg, 0048CB09:reg |
| 0048CC97 | Proc_8_0_489B40 | 0048D1E0 | 8 | 2 | 0048CC7A:reg, 0048CC92:reg, 0048CC96:reg |
| 0048D794 | Proc_8_2_48D730 | 0048DDD0 | 8 | 2 | 0048D77C:imm, 0048D78B:imm, 0048D793:reg |
| 0048E278 | Proc_8_3_48DDD0 | 0048F850 | 12 | 3 | 0048E269:reg, 0048E270:reg, 0048E277:reg |

## 4. Limites de interpretação

1. O cleanup do RET indica quantos bytes o callee remove da pilha ao retornar; não é necessariamente igual ao número de parâmetros VB6 de alto nível.
2. As instruções PUSH listadas não foram provadas como um conjunto completo de argumentos; o contexto pode incluir preservação de registradores e preparação de chamadas auxiliares.
3. O listing é desassemblado, não fonte VB6. Não estabelece nomes, tipos, ByRef/ByVal ou subtipos Variant.
4. O inventário não inclui chamadas COM/vtable, IAT, callbacks ou indiretas; o grafo R64 permanece parcial.
5. Nenhum algoritmo de autorização, fórmula, credencial ou transformação de senha é reconstruído neste relatório.

## 5. Próximo gate estrutural

- Para cada aresta, recuperar o bloco básico completo e confirmar o caminho que chega ao CALL.
- Separar saves de registradores dos pushes de argumentos por análise do frame e de todos os caminhos de controle.
- Recuperar callers externos às sete entradas e registrar dispatch indireto sem presumir identidade.
- Manter a análise em nível estrutural; não promover as rotinas de autorização a código operacional.

## 6. Resultado

O inventário amplia R64 com sites de chamada, cleanup e pistas de preparação da pilha. **Não certifica assinaturas VB6 nem equivalência funcional.** A classificação completa das instruções CALL dentro das sete fronteiras foi acrescentada em [R67 — classificação de chamadas](RECOVERY_R67_CLASSIFICACAO_CALLS.md).
