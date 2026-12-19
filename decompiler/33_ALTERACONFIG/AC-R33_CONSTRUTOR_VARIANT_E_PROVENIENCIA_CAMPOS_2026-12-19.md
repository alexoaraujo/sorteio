# AC-R33 — reconciliação do construtor do Variant global e proveniência dos campos

Data: 2026-12-19  
Branch: decompiler  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
Fonte desassemblado: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
PE: 65.536 bytes; ImageBase `0x00400000`; blob Git `4d85f6841e39be69c224c310b01ce9cf9d3063e3`.

## 1. Resultado principal

A rotina `Proc_0_6_40B130` não é apenas um produtor genérico do Variant global: ela constrói um SAFEARRAY de 20 elementos (índices 0–19) com nomes de propriedades e referências ByRef para campos de um objeto recebido em `arg_8`. Ao final, converte o array para Variant via `rtcArray` e publica o resultado em `0x0040E038` por `__vbaVarMove` em `0x0040B589`.

Isso explica estruturalmente a forma do array observada em AC-R30 e confirma a base usada para os campos +0x48..+0x54 dentro desta rotina. Ainda não identifica o consumidor runtime do Variant.

## 2. Construção do array — evidência estática

Em `0x0040B15E–0x0040B1DE`, a rotina prepara `var_24` e chama `__vbaRedim` com descritores de array. O limite superior é carregado como `0x13` (19), coerente com 20 posições.

O ponteiro-base do objeto é carregado de `arg_8` para EBX em `0x0040B210`. O código então monta entradas alternadas:
- entrada de nome: BSTR (descritor `0x00000008`) e texto constante;
- entrada seguinte: referência ByRef ao campo do objeto, normalmente descritor `0x00004008`;
- a última referência, em +0x58, usa `0x00004002`, indicando tipo ByRef diferente (I2), não o mesmo Variant ByRef das anteriores.

As posições e offsets observados são:

| Índice | Nome da propriedade | Campo em `arg_8` | Evidência |
|---:|---|---:|---|
| 0 | Nm_Server | — | string BSTR em 0x0040B1E7 |
| 1 | — | +0x34 | endereço formado em 0x0040B21D |
| 2 | Nm_Database | — | string em 0x0040B24E |
| 3 | — | +0x38 | endereço formado em 0x0040B26D |
| 4 | User | — | string em 0x0040B299 |
| 5 | — | +0x3C | endereço formado em 0x0040B2B8 |
| 6 | Password | — | string em 0x0040B2EA |
| 7 | — | +0x40 | endereço formado em 0x0040B30F |
| 8 | StrConexao | — | string em 0x0040B347 |
| 9 | — | +0x44 | endereço formado em 0x0040B36B |
| 10 | AbreDialogoImpressao | — | string em 0x0040B3A0 |
| 11 | — | +0x48 | endereço formado em 0x0040B3C8 |
| 12 | ImprimeNotaAbaixoColorida | — | string em 0x0040B3F5 |
| 13 | — | +0x4C | endereço formado em 0x0040B422 |
| 14 | PathFotos | — | string em 0x0040B45A |
| 15 | — | +0x50 | endereço formado em 0x0040B482 |
| 16 | LayOutPlano | — | string em 0x0040B4B7 |
| 17 | — | +0x54 | endereço formado em 0x0040B4DF |
| 18 | Cd_Cliente | — | string em 0x0040B514 |
| 19 | — | +0x58 | endereço formado em 0x0040B53C; descritor 0x4002 |

A rotina usa EBX como cópia do ponteiro recebido em `arg_8`; as instruções `lea [ebx+offset]` demonstram a proveniência dos endereços de campo. O cálculo de endereço de cada elemento do SAFEARRAY usa base/dados do descritor, índice e escala de 16 bytes. As chamadas `__vbaVarCopy`/ `__vbaVarZero` preenchem os elementos de acordo com seus descritores.

## 3. Relação com AC-R30 e AC-R32

- AC-R30: a contagem correta é 20 posições, índices 0–19, formando dez pares nome/referência. AC-R33 confirma a sequência diretamente no construtor.
- AC-R32: a única referência literal ao global `0x0040E038` permanece o escritor em `0x0040B589`, após `rtcArray` e `__vbaErase`.
- A varredura adicional de instruções CALL rel32 no PE não encontrou chamada direta para `0x0040B130`. Isso não exclui invocação por tabela de procedimentos, descritor VB6, callback ou dispatcher do runtime.

## 4. O que fica confirmado e o que permanece aberto

| Questão | Estado |
|---|---|
| SAFEARRAY com 20 posições (0–19) | CONFIRMADO |
| Dez pares nome/referência | CONFIRMADO |
| Objeto-base da rotina | `arg_8`, preservado em EBX |
| Proveniência dos campos +0x48, +0x4C, +0x50 e +0x54 | CONFIRMADA NESTA ROTINA |
| +0x54 é campo LayOutPlano, distinto de slot de vtable COM | CONFIRMADO pelo uso `[ebx+0x54]` |
| +0x58 / Cd_Cliente | referência ByRef com descritor `0x4002`; tipo exato do campo precisa ser conciliado com declaração/uso |
| Consumidor de `0x0040E038` | NÃO LOCALIZADO |
| Quem invoca `Proc_0_6_40B130` | PENDENTE; sem CALL rel32 direto |
| Bind com os eventos Click / EVENT_SINK | NÃO DEMONSTRADO |

## 5. Próxima etapa

AC-R34 deve seguir a trilha do descritor do procedimento e do dispatcher VB6 que invoca `Proc_0_6_40B130`, e então identificar leitores/escritores independentes dos campos +0x48/+0x4C. AC-R35 tratará PathFotos (+0x50), AC-R36 LayOutPlano (+0x54), e AC-R37 cruzará os resultados com os descritores e o runtime.

Preservação: análise somente leitura. Nenhum executável/DLL foi modificado, executado ou compilado; nenhum Registro Windows foi acessado.
