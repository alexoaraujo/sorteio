# AUD-35 — SQLOLEDB / REV32-BQ-R31: seleção dos sete perfis de DBPROP_ROWSET

**Data:** 2026-12-18  
**Escopo:** engenharia reversa estática da seleção de perfis dos descritores DBPROP_ROWSET.  
**Artefato:** SQLOLEDB.DLL, SHA-256 138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec.  
**Método:** pseudocódigo Ghidra 12.2, leitura direta de .rdata e rastreamento de chamadas. Nenhuma execução do binário.

## 1. Confirmação dos sete perfis e cobertura total

A tabela de cabeçalhos contém sete perfis. O subtotal 107 cobre apenas os cinco primeiros; a cobertura completa é 151 posições:

| Perfil | Lista | Count | Flags do cabeçalho | Classe numérica |
|---:|---:|---:|---:|---:|
| 0 | 0x753d9198 | 21 | 0x101 | 0 |
| 1 | 0x753d9248 | 21 | 0x023 | 0 |
| 2 | 0x753d91f0 | 21 | 0x011 | 1 |
| 3 | 0x753d92f8 | 22 | 0x081 | 3 |
| 4 | 0x753d92a0 | 22 | 0x043 | 2 |
| 5 | 0x753d93a8 | 22 | 0x080 | 3 |
| 6 | 0x753d9350 | 22 | 0x042 | 2 |
| **Total** | | **151** | | |

A classe numérica vem da tabela em 0x753d9458, lida por FUN_753776a9(profile), e não foi renomeada semanticamente. Os valores são [0,0,1,3,2,3,2].

## 2. Seleção de candidatos em FUN_7537697a

FUN_7537697a configura quantos perfis serão avaliados com base em flags do objeto e em um parâmetro de entrada:

- Se (byte em this+0x90 & 3) == 0:
  - this+0x8c recebe 7 quando param_4 é nulo ou param_4[2] < 2;
  - caso contrário, this+0x8c recebe 1.
- Se (byte em this+0x90 & 3) != 0, this+0x8c recebe 2.
- O bit 0x02 de this+0x90 determina o índice inicial: 0 quando ausente; 1 quando presente.

Assim, há caminhos que avaliam todos os sete perfis, caminhos limitados ao perfil 0 e caminhos limitados ao par de perfis 0/1 ou somente ao perfil 1. O número sete não é apenas um excedente estático: o fluxo de controle efetivamente pode percorrer os sete cabeçalhos.

A rotina zera a área de resultados this+0x34..this+0x87 (0x54 bytes), aplica as flags do cabeçalho ao registro de perfil e chama FUN_75376ae9(this, profile) para preparar os 36 registros auxiliares. Em seguida, compara os contadores por perfil e mantém/restaura snapshots dos campos de estado dos registros stride 0x28 para escolher o candidato.

## 3. Comparação por classe e modo em FUN_75377618

FUN_75377618 usa três auxiliares para comparar o perfil ativo com o estado solicitado:

- FUN_753776a9(profile) lê a classe numérica da tabela em 0x753d9458.
- FUN_753776b7(this, header_flags) retorna 1 se o bit 0x01 do byte de flags estiver ligado; caso contrário retorna 2 ou 3, conforme o DWORD em this+0x3b8 seja igual a 1.
- FUN_753776d7(param_1) e FUN_753776f8(param_1) leem bytes de modo/tipo da estrutura de entrada. O valor 4 do segundo byte é normalizado para 3.

A comparação do perfil ativo é feita pelo par:
1. classe numérica do perfil;
2. modo esperado calculado a partir das flags do cabeçalho e do estado do objeto.

Se o par não coincide, FUN_75377618 procura entre os perfis disponíveis aquele cuja classe e modo correspondam aos bytes de entrada. Isso confirma que os sete arrays são perfis alternativos do mesmo vocabulário DBPROP_ROWSET, e não sete conjuntos de propriedade independentes.

Os bytes em param_1+0x99, +0x9a, +0x9b e +0x9c ainda não recebem nomes de campo. A semântica comprovada é somente a comparação e a normalização descritas acima.

## 4. Efeito dos flags de cabeçalho

Os DWORDs de flags dos sete cabeçalhos são propagados para o campo de flags do perfil em this+profile*0x0c+0x34 por FUN_7537697a. FUN_75377618 e FUN_75376ae9 consultam/alteram bits desse campo.

O bit 0x01 participa diretamente do cálculo de modo em FUN_753776b7. Os bits 0x10, 0x20, 0x40, 0x80 e 0x100 aparecem nas flags dos cabeçalhos, mas seus nomes funcionais não estão fechados. Não atribuir rótulos como “modo rápido”, “compatibilidade” ou “versão” sem correlação adicional.

## 5. Relação com os 107 e os 151

A contagem correta é:
- perfis 0..4: 21 + 21 + 21 + 22 + 22 = 107;
- perfis 5..6: 22 + 22 = 44;
- cobertura completa: 107 + 44 = 151 posições.

Os sete perfis contêm 22 IDs DBPROP_ROWSET distintos, já nomeados em AUD-34. Os 151 slots são repetições/configurações desses IDs, com diferenças no índice de registro e no byte de flags. O índice alto, o ID da propriedade e as flags continuam sendo três campos independentes.

## 6. Pendências

1. Resolver os nomes semânticos dos sete perfis/classe numérica e dos bytes de modo em param_1+0x99..+0x9c.
2. Dar nomes aos bits de cabeçalho 0x10, 0x20, 0x40, 0x80 e 0x100 por seus consumidores.
3. Mapear todos os efeitos das flags inferiores dos descritores sobre os estados e contadores dos registros stride 0x28.
4. Continuar a busca do leitor final do bitmap principal +0x28.
5. Preservar a separação entre o bitmap principal +0x28 e o layout alternativo +0x18.

## 7. Referências cruzadas

- AUD-26: tabela estática de grupos e tokens, corrigida para sete perfis/151 posições.
- AUD-27: estrutura dos campos e matriz de bitmaps, corrigida para sete perfis.
- AUD-33: identificação do GUID DBPROPSET_DBINIT e dos 12 tokens.
- AUD-34: nomes dos 22 IDs DBPROP_ROWSET e correção da cobertura para 151 posições.

Pseudocódigo Ghidra é representação do decompilador, não código-fonte original. O binário e os checkpoints originais permaneceram intocados.
