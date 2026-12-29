# AUD-297 — Direção do argumento de RotinasSQL.Proc_3_1 chamado por cmdAtualizar

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-295. Foi inspecionada a chamada de `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` em `0047CACA` para `RotinasSQL.Proc_3_1_4833F0`, comparando o argumento preparado pelo chamador com o uso de `[EBP+08]` no procedimento chamado.

## 2. Argumento preparado pelo chamador

O contexto imediatamente anterior à chamada contém:

```text
8D 8D 34 FF FF FF
51
E8 21 69 00 00
```

A sequência `8D 8D 34 FF FF FF` calcula o endereço local `[EBP-0xCC]`; `51` o empilha como único argumento explícito; o `E8 rel32` seguinte chega a `004833F0`.

Portanto, o chamador passa um ponteiro para uma estrutura/local de saída, não o endereço imediato de uma das strings SQL-like de `Rodada_Config`.

## 3. Uso do argumento pelo procedimento chamado

No fim da janela de `RotinasSQL.Proc_3_1`, em `0048384C`, aparecem as instruções:

```text
8B 55 08
8B 45 D0
89 02
8B 4D D4
89 4A 04
8B 45 D8
89 42 08
```

A sequência:
- carrega o argumento em `EDX` a partir de `[EBP+08]`;
- grava em `[EDX+00]` o DWORD local de `[EBP-30]`;
- grava em `[EDX+04]` o DWORD local de `[EBP-2C]`;
- grava em `[EDX+08]` o DWORD local de `[EBP-28]`.

Isso demonstra que `Proc_3_1` preenche pelo menos três DWORDs na estrutura apontada pelo argumento do chamador. O procedimento também contém outras chamadas indiretas, cujos destinos permanecem sem resolução.

## 4. Consequência para a interpretação de cmdAtualizar

A chamada em `0047CACA` não deve ser descrita como passagem direta do texto `Update Rodada_Config Set ...` para `Proc_3_1`. A evidência atual mostra um ponteiro para uma estrutura local, preenchida pelo procedimento chamado.

A cadeia correta e limitada é:
1. `cmdAtualizar` contém referências a fragmentos SQL-like de `Rodada_Config`;
2. `cmdAtualizar` chama `RotinasSQL.Proc_3_1`;
3. o chamador passa o endereço de uma estrutura local;
4. `Proc_3_1` grava pelo menos três DWORDs nessa estrutura;
5. o conteúdo e a finalidade desses três valores ainda não foram identificados.

A coexistência dos fragmentos SQL-like e da chamada ao módulo RotinasSQL não prova que esse procedimento execute o UPDATE. É necessário resolver as chamadas indiretas e acompanhar o uso dos três campos produzidos.

## 5. Limites

1. O argumento explícito e as três gravações são demonstrados pelos bytes listados.
2. Não foram atribuídos tipos aos três DWORDs; podem ser ponteiros, handles, valores de estado ou campos de outra estrutura.
3. Não foi demonstrada a execução de SQL, abertura de conexão ou alteração de dados.
4. Não se atribui ao procedimento o nome funcional de executor de UPDATE.

## 6. Próxima sequência prioritária

- Acompanhar os três campos escritos por `Proc_3_1` no chamador `cmdAtualizar`.
- Identificar quais slots indiretos produzem esses valores e se algum deles consome o texto SQL-like.
- Separar a construção textual do UPDATE da criação/obtenção de objetos ou estruturas retornadas por RotinasSQL.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.


## Errata — extensão correta da estrutura de saída

A inspeção da sequência final em `0048384C` foi estendida e identificou uma quarta gravação, omitida na primeira leitura:

```text
8B 55 08
8B 45 D0
89 02
8B 4D D4
89 4A 04
8B 45 D8
89 42 08
8B 4D DC
89 4A 0C
```

Logo, `RotinasSQL.Proc_3_1` grava **quatro DWORDs** no endereço recebido em `[EBP+08]`, nos offsets `+00`, `+04`, `+08` e `+0C`, provenientes dos locais `[EBP-30]`, `[EBP-2C]`, `[EBP-28]` e `[EBP-24]`. A afirmação anterior de “pelo menos três DWORDs” é substituída por esta delimitação de quatro gravações observadas (16 bytes).

Os tipos e significados dos quatro campos continuam desconhecidos. A correção não altera a conclusão de que o argumento do chamador é um ponteiro para estrutura de saída, não um ponteiro direto para o texto SQL-like.


## Errata — destinos indiretos da Proc_3_1 (AUD-300)

Os slots indiretos usados por `RotinasSQL.Proc_3_1` são entradas da IAT de `MSVBVM60.DLL`, e não destinos sem resolução. Em particular, `004010A8` é `__vbaHresultCheckObj`. A semântica dos demais slots e o significado do identificador em `004188D4` devem ser interpretados no contexto de seus argumentos; a presença de um GUID-like não prova criação de objeto ou interface específica.


## Errata — IID _ErrObject e caminho de erro (AUD-306)

O bloco `004188D4` corresponde ao GUID `{A4C466B8-499F-101B-BB78-00AA00383CBB}`, identificado na type library MSVBVM60 como dispinterface `_ErrObject`. Os dois usos de `__vbaHresultCheckObj` em `Proc_3_1` passam offsets `0x1C` e `0x44`, compatíveis com `Err.Number` e `Err.Raise`, respectivamente, pela ordem de métodos da interface. A interpretação anterior de GUID genérico sem identidade fica substituída. Isso reforça que `Proc_3_1` participa de tratamento/propagação de erro VB6; não demonstra SQL.
