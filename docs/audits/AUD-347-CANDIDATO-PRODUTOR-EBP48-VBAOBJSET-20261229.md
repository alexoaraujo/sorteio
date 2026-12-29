# AUD-347 — Primeiro candidato produtor de EBP-48 via __vbaObjSet — 2026-12-29

## Escopo

Análise estática do frame `004D0750–004D1A90` no binário `main:Sorteio/Sorteio.exe`. Não houve execução do programa, acesso ao banco, alteração do binário ou promoção da branch.

Binário: 909.312 bytes; ImageBase `0x00400000`; SHA/blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

## 1. Resolução de helpers adicionais da IAT

A tabela de importação PE resolve:

- `004010FC` → `MSVBVM60.DLL!__vbaObjSet`
- `004013A8` → `MSVBVM60.DLL!__vbaFreeStr`
- `004013AC` → `MSVBVM60.DLL!__vbaFreeObj`
- `00401058` → `MSVBVM60.DLL!__vbaFreeObjList` (AUD-345)

A distinção é importante: `__vbaObjSet` está associado a operações de atribuição de referência de objeto; `__vbaFreeObj` e `__vbaFreeObjList` são helpers de liberação; `__vbaFreeStr` atua na trilha de strings.

## 2. Uso de EBP-48 como argumento de __vbaObjSet

Em `004D09DB–004D09E4`:

```
004D09DB  8D 55 B8             LEA EDX,[EBP-0x48]
004D09DE  52                   PUSH EDX
004D09DF  FF 15 FC 10 40 00    CALL DWORD PTR [004010FC]
004D09E5  89 85 00 FF FF FF    MOV [EBP-0x100],EAX
```

A chamada em `004D09DF` recebe explicitamente o endereço do local `[EBP-0x48]` como argumento. O retorno EAX é armazenado em `[EBP-0x100]`, não diretamente em `[EBP-0x48]`.

Interpretação limitada: este é um candidato relevante a ponto de leitura/atribuição de referência associado ao local, através do helper VB `__vbaObjSet`. O fato de o endereço ser passado ao helper não permite, sem o contrato exato do helper e a análise dos valores de entrada, afirmar que esta instrução inicializa o local com um novo objeto. A gravação visível em `004D09E5` é no temporário `[EBP-0x100]`.

## 3. Contexto anterior e posterior

O bloco imediatamente anterior inclui chamadas de acesso a objeto e preparação de outros temporários. Depois da chamada de `__vbaObjSet`, o fluxo usa `[EBP-0x100]` e segue por operações adicionais de objeto/COM.

Outras referências a `[EBP-0x48]` como endereço foram encontradas em:

- `004D0B14`: preparação para `__vbaFreeObjList`.
- `004D0D3D`: passagem de endereço em sequência que inclui chamada COM.
- `004D0ECC`: preparação para `__vbaFreeObjList`.
- `004D0F0E`: passagem de endereço em sequência de objeto.
- `004D109D`: preparação para `__vbaFreeObjList`.
- `004D10DF`: passagem do endereço ao método COM via slot `+0x40`.
- `004D126E`: preparação para `__vbaFreeObjList`.
- `004D1A16`: preparação para `__vbaFreeObjList`.

As cinco chamadas de lista foram detalhadas em AUD-346. O local também é copiado para `[EBP-0x110]` em `004D0D93`, `004D0F64` e `004D1135`.

## 4. Trilhas de limpeza separadas

A varredura identificou chamadas a `__vbaFreeObj` em `004D0820`, `004D09BE`, `004D0BF7`, `004D1493`, `004D1519`, `004D167F`, `004D1738` e `004D17CD`. A chamada isolada não foi usada para inferir que o argumento seja o local `[EBP-0x48]`; cada local precisa ser rastreado individualmente.

Chamadas a `__vbaFreeStr` incluem `004D08EE`, `004D0EC6`, `004D1097`, `004D1268`, `004D148A` e `004D1A61`. Em especial, as chamadas em `004D0EC6`, `004D1097` e `004D1268` são preparadas com `LEA ECX,[EBP-0x34]) ou local de string equivalente no contexto, mantendo a trilha BSTR separada da referência de objeto.

## 5. Conclusões e limites

1. `004D09DF` chama o helper nominalmente identificado `__vbaObjSet`.
2. O argumento empilhado imediatamente antes é o endereço `[EBP-0x48]`.
3. O retorno EAX é armazenado em `[EBP-0x100]`; não há nesta sequência uma gravação direta em `[EBP-0x48]`.
4. Portanto, `004D09DF` é um ponto prioritário para reconstruir a origem/uso da referência, mas ainda não é prova de primeira inicialização.
5. A primeira definição válida do conteúdo de `[EBP-0x48]` permanece não determinada.
6. `[EBP-0x34]` e as chamadas `__vbaFreeStr` pertencem à trilha de strings e não devem ser fundidas com o objeto.

## Próxima sequência

AUD-348: decodificar o bloco que prepara os argumentos antes de `004D09DF`, rastrear o estado do local e do objeto retornado, examinar todos os usos de `__vbaObjSet` no mesmo frame e correlacionar cada endereço passado ao helper com o local de destino real. Não inferir contrato COM nem atribuição efetiva apenas pela presença do endereço.
