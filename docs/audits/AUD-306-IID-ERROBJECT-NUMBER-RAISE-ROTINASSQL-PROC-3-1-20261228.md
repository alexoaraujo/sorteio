# AUD-306 — Identificação do IID _ErrObject e chamadas Number/Raise em RotinasSQL.Proc_3_1

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Procedimento:** `RotinasSQL.Proc_3_1_4833F0`, janela `004833F0–00483880`

## 1. IID recuperado

Os bytes em `004188D4` são:

```text
B8 66 C4 A4 9F 49 1B 10 BB 78 00 AA 00 38 3C BB
```

Interpretados como GUID little-endian:
`{A4C466B8-499F-101B-BB78-00AA00383CBB}`.

O dump público da type library do runtime VB6 identifica esse GUID como a dispinterface `_ErrObject`, com os membros `Number`, `Source`, `Description`, `HelpFile`, `HelpContext`, `Raise`, `Clear` e `LastDllError`. Fonte: https://www.vbforums.com/showthread.php?912383-VB6-LinkAlchemy-Embedding-MSVBVM60-DLL-into-EXE-DLL=&p=5694386 (trecho da IDL em torno das linhas 1341–1390 da página aberta).

## 2. Contrato de __vbaHresultCheckObj

A documentação de análise de VB6 da Symantec descreve os parâmetros de `__vbaHresultCheckObj` como:
`(HRESULT, offsetof(Interface_object), offsetof(ClassID), method_dispatch_offset)`.

Fonte: Symantec Security Response, *W32.Changeup: How the Worm was Created*: https://docs.broadcom.com/doc/w32-changeup-12-en#page=64.

Isso permite interpretar os imediatos passados antes da chamada como offsets de método na interface, em vez de identificadores de banco ou parâmetros SQL.

## 3. Chamada em 00483706 — offset 0x1C

Sequência observada:

```text
6A 1C
68 D4 88 41 00
8B 95 38 FF FF FF
52
8B 85 34 FF FF FF
50
FF 15 A8 10 40 00
```

- `004010A8` = `__vbaHresultCheckObj` (AUD-300).
- GUID = `_ErrObject`.
- Offset de método = `0x1C`.

Na ordem da interface COM (7 entradas padrão de IUnknown/IDispatch antes dos membros próprios), `0x1C` corresponde ao primeiro membro próprio: `Number` (propget, DISPID 7). A correspondência é consistente com a IDL pública.

## 4. Chamada em 0048376D — offset 0x44

Sequência observada:

```text
6A 44
68 D4 88 41 00
8B 85 30 FF FF FF
50
8B 8D 2C FF FF FF
51
FF 15 A8 10 40 00
```

- `004010A8` = `__vbaHresultCheckObj`;
- GUID = `_ErrObject`;
- Offset de método = `0x44`.

Pela mesma ordem de vtable, `0x44` corresponde ao membro `Raise` (DISPID 17), conforme a IDL. A sequência é, portanto, consistente com leitura de `Err.Number` e chamada de `Err.Raise` em tratamento/propagação de erro VB6.

## 5. Consequência para Proc_3_1

A interpretação anterior de `004188D4` como GUID genérico sem identidade fica substituída: é o IID de `_ErrObject` do runtime VB6. As duas chamadas de `__vbaHresultCheckObj` são compatíveis com operações sobre o objeto de erro VB6 (`Number` e `Raise`), não com criação de objeto ADO/SQL.

A janela também contém referências a `FormataData` e `hhmmss`, e a chamada a `modVBGuard.Proc_16_0` recebe strings `FormataData` e `RotinasSQL`. Isso pode representar contexto de erro/procedimento ou lógica de formatação, mas a finalidade global de `Proc_3_1` não é determinada apenas por essas referências.

A rotina grava quatro DWORDs no ponteiro de saída recebido em `[EBP+08]` (AUD-297). Os tipos e significados desses quatro campos continuam desconhecidos.

## 6. Limites

1. A identidade do GUID como `_ErrObject` é sustentada pela correspondência exata com a IDL pública do runtime VB6.
2. A correspondência de offsets `0x1C` e `0x44` com `Number` e `Raise` segue a ordem da interface e o contrato documentado de `__vbaHresultCheckObj`.
3. A interpretação é de interação com o objeto de erro VB6; não demonstra por si só o texto da exceção, o número do erro, nem o fluxo completo de recuperação.
4. Não se atribui a `Proc_3_1` execução SQL ou operação de banco.

## 7. Próxima sequência prioritária

- Rastrear a origem dos quatro DWORDs retornados e sua relação com os locais usados nas chamadas `Number`/`Raise`.
- Seguir `FormataData` e `hhmmss` até seus consumidores para decidir se são nomes de procedimento, formatos ou dados de entrada.
- Correlacionar a chamada a `modVBGuard.Proc_16_0` com os parâmetros `FormataData`/`RotinasSQL` e o caminho de erro.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
