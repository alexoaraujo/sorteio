# AUD-334 — Identificação do helper IAT na conversão de StatusRodada

**Data:** 2026-12-29
**Repositório:** `alexoaraujo/sorteio`
**Branch:** `docs/aud-242-form-descriptor-20261228`
**Binário de referência:** `Sorteio/Sorteio.exe`, ref `main`
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, VA `004CE2B0`.

## 1. Achado novo: slot IAT identificado

A inspeção do diretório PE de imports identificou o endereço IAT `0040127C` como o símbolo **`__vbaI2Var`**, importado de `MSVBVM60.DLL`.

No chamador, a sequência em torno de `004CE90A–004CE918` é:

```asm
004CE90A  LEA EDX, [EBP-0x68]
004CE90D  PUSH EDX
004CE90E  CALL DWORD PTR [0040127C] ; MSVBVM60.__vbaI2Var
004CE914  MOV WORD PTR [EBP-0xCC], AX
```

A chamada não é uma função de aplicação desconhecida: é o helper de runtime VB6 `__vbaI2Var`, usado para conversão de Variant para inteiro de 16 bits. O retorno em `AX` é então gravado no local que AUD-331 associou ao argumento ADO `StatusRodada`.

## 2. Cadeia de dados atualizada

A cadeia agora demonstrada é:

1. O Variant/local `[EBP-0x68]` é passado por endereço a `__vbaI2Var`.
2. O helper retorna um inteiro de 16 bits em `AX`.
3. O chamador grava `AX` em `[EBP-0xCC]`.
4. `[EBP-0xCC]` é passado como primeiro argumento de `Rotinas.Proc_14_8_4A9530`.
5. O wrapper associa o primeiro argumento ao parâmetro ADO `StatusRodada` (`adTinyInt`, input).

Isso confirma que o valor é uma conversão VB6 de Variant para Integer antes de ser entregue ao wrapper. Não revela, por si só, o conteúdo original do Variant nem o valor numérico resultante em cada execução.

## 3. Limite que permanece

A origem de `[EBP-0x68]` ainda não está fechada. A rotina contém a string SQL `Select StatusRodada From Rodadas Where ID_Rodada = `, mas a mera presença da string não basta para provar que o Variant passado a `__vbaI2Var` seja preenchido por esse SELECT.

Para fechar essa relação, é necessário seguir os caminhos de atribuição e os objetos Recordset/Fields, identificando a chamada de leitura de campo e os stores que alimentam o Variant. Também é necessário verificar os caminhos de controle e a compatibilidade de faixa entre o inteiro VB6 convertido e o parâmetro ADO `adTinyInt`; não se infere ausência de overflow/truncamento sem rastrear o runtime e os valores.

## 4. Não inferências

- Não se atribui rótulo de negócio ao valor de `StatusRodada`.
- Não se afirma que o SELECT foi executado nem que seu resultado alimenta esse Variant.
- Não se conclui valor persistido, sucesso do UPDATE ou commit.
- A identificação do helper de conversão não resolve a inicialização do Variant.

## 5. Próxima etapa prioritária

Rastrear todas as operações que escrevem no Variant `[EBP-0x68]` dentro de `AchaJogoRodadaAtual`, correlacionando-as com os objetos ADO, chamadas `Fields/Item/Value`, consultas SQL e ramos de controle. Em paralelo, conferir o mapeamento completo dos imports e os demais usos de `__vbaI2Var` na mesma rotina para evitar atribuição errada de contexto.

## 6. Segurança e integridade

Inspeção estática somente leitura do PE e do repositório. O executável não foi iniciado; nenhum banco foi conectado; nenhum SQL/DML foi executado; não houve alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`.


### Resolution addendum ? Variant input identified (AUD-924)

The Variant consumed by `__vbaI2Var` at `004CE90A` is written by `Field20.get_Value` from `Fields15.get_Item("Cd_Jogada")` at `004CE8C0`. This resolves the source field for the `StatusRodada` conversion, but not the business semantics of the field value. See AUD-924.
