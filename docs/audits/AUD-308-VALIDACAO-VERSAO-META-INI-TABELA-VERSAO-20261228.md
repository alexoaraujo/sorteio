# AUD-308 — Validação de versão por META.INI e tabela Versao

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Procedimento:** `RotinasSQL.Proc_3_2_483880`

## 1. Identificação funcional

A rotina `RotinasSQL.Proc_3_2` não é apenas um wrapper genérico de Recordset. As strings e o fluxo ADO mostram uma rotina de consulta/validação de metadados de versão:
- lê referências a `META.INI`, `Cliente` e `META_SISTEMAS`;
- monta uma consulta à tabela `Versao`;
- lê os campos `VersaoMaior`, `VersaoMenor` e `Revisao`;
- contém mensagem de erro `Informe o administrador de Sistemas.`.

## 2. Argumentos confirmados pelo chamador

O único CALL rel32 encontrado para `00483880` está em:
- site `004AD874`;
- caller `Rotinas.Proc_14_13_4ACC40`.

O caller cria duas strings:
- local `[EBP-2C]` = `SORTEIO` (VA `0041EA0C`);
- local `[EBP-28]` = `BINGO` (VA `0041D390`).

Em seguida, empilha primeiro o ponteiro para `SORTEIO` e depois o ponteiro para `BINGO`. Pela convenção x86 de argumentos empilhados da direita para a esquerda, `Proc_3_2` recebe:
- argumento 1 `[EBP+08]` = `BINGO`;
- argumento 2 `[EBP+0C]` = `SORTEIO`.

## 3. SQL reconstruído

String de prefixo:
- VA `0041A700`: `Select * From Versao Where Modulo = '`.

O código em `00483AB0` carrega `[EBP+0C]` (segundo argumento, `SORTEIO`) e concatena ao prefixo via `__vbaStrCat` (slot IAT `00401084`). Em seguida, usa a string de fechamento:
- VA `0041A750`: `'`.

Portanto, a consulta construída é:

```sql
Select * From Versao Where Modulo = 'SORTEIO'
```

A consulta é consumida pela sequência ADO Recordset documentada na AUD-307.

## 4. Metadados locais

Referências diretas de `Proc_3_2`:
- `0041A694` — `META.INI`, site `00483939`;
- `0041A6AC` — `Cliente`, site `0048392E`;
- `0041A6C0` — `META_SISTEMAS`, site `00483950`;
- argumento 1 `BINGO` é usado na mesma sequência de acesso a metadados.

A análise confirma que esses nomes e o primeiro argumento participam de uma sequência de acesso a metadados. Não foi estabelecido aqui o mapeamento exato de cada string para seção/chave do INI.

## 5. Campos de versão lidos

A rotina referencia os seguintes nomes de campo duas vezes cada:
- `VersaoMaior` (VA `0041A758`): sites `00483CF7` e `004848D0`;
- `VersaoMenor` (VA `0041A774`): sites `00483E5F` e `00484A24`;
- `Revisao` (VA `0041A790`): sites `00483FC7` e `00484B78`.

Pela AUD-307, a rotina abre `Recordset15`, testa BOF/EOF, obtém `Fields15.get_Item` e lê `Field20.get_Value`. Assim, esses nomes são usados no acesso aos campos do Recordset. As referências duplicadas podem refletir duas leituras/estruturas de versão, mas a origem exata de cada conjunto ainda precisa ser rastreada.

## 6. Mensagem de falha

Strings referenciadas pela rotina:
- `0041A7E0`: ` (`;
- `0041A888`: `).`;
- `0041A894`: `Informe o administrador de Sistemas.`.

A presença da mensagem, em conjunto com a leitura de versões e metadados, é compatível com uma validação que informa divergência/ausência de versão ou metadados. A condição exata que leva à mensagem não foi reconstruída nesta auditoria.

## 7. Conclusões limitadas

1. `Proc_3_2` consulta `Versao` para `Modulo = 'SORTEIO'`.
2. A rotina acessa metadados relacionados a `META.INI`, `Cliente`, `META_SISTEMAS`, usando o argumento `BINGO`.
3. Lê `VersaoMaior`, `VersaoMenor` e `Revisao` via ADO Recordset/Fields.
4. A mensagem `Informe o administrador de Sistemas.` integra um caminho de validação de metadados/versão.
5. Não foi demonstrado se a comparação é local-vs-banco, cliente-vs-módulo, ou outra regra exata; nem se a consulta foi executada em runtime.

## 8. Próxima sequência prioritária

- Rastrear as chamadas late-bound que usam `META.INI`, `Cliente` e `META_SISTEMAS` para determinar a operação de leitura e a ordem seção/chave.
- Seguir os dois conjuntos de leituras de `VersaoMaior`, `VersaoMenor`, `Revisao` até as comparações e o ramo da mensagem.
- Localizar os chamadores de `Rotinas.Proc_14_13` por referências estruturais, pois não foi encontrado CALL rel32 direto ao entrypoint.

## 9. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
