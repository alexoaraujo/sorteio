# AUD-790 — Confirmação estática de IDispatch::Invoke na cadeia LateId — 2026-12-31

## Objetivo

Continuar AUD-789 examinando a rotina auxiliar `660D8DBC`, chamada por `66107922`, para identificar o contrato de despacho COM sem atribuir prematuramente os argumentos de cada callsite.

## Fontes e integridade

- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- Run: `49289183316`.
- Artifact: `recovery-MSVBVM60-DLL-disassembly`, ID `16752856066`.
- SHA-256 do ZIP conferido: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Arquivo interno analisado: `capstone.asm`.
- Endereço de entrada: `660D8DBC`.

A inspeção foi feita sobre desmontagem estática já publicada. Nenhuma DLL foi carregada ou executada.

## 1. Corpo de 660D8DBC

Trecho relevante:

```asm
660D8DBC  push ebp
660D8DBD  mov  ebp, esp
...
660D8E03  mov  eax, [ebp+08]
660D8E06  mov  ecx, [eax]
...
660D8E08  push [ebp+28]
660D8E0B  push [ebp+24]
660D8E0E  push [ebp+20]
660D8E11  push [ebp+1c]
660D8E14  push [ebp+18]
660D8E17  push [ebp+14]
660D8E1A  push [ebp+10]
660D8E1D  push [ebp+0c]
660D8E20  push eax
660D8E21  call dword ptr [ecx+18]
...
660D8E4B  leave
660D8E4C  ret 24h
```

## 2. Identificação do contrato COM

O objeto recebido em `[ebp+08]` é desreferenciado para obter sua vtable. A rotina chama o ponteiro na posição `+0x18` da vtable e retorna limpando `0x24` bytes de argumentos.

Na interface COM padrão `IDispatch`, o offset `+0x18` corresponde a `Invoke` (sétimo ponteiro da vtable contando `IUnknown` e os métodos anteriores de `IDispatch`). A chamada empilha o ponteiro `this` mais oito argumentos, e `ret 0x24` confirma nove DWORDs de argumentos na pilha, consistente com a assinatura ABI de `IDispatch::Invoke`.

Mapeamento dos parâmetros da função auxiliar, conforme offsets do frame:

| Offset no frame de 660D8DBC | Parâmetro ABI | Interpretação |
|---|---|---|
| `[ebp+08]` | `this` | Ponteiro para objeto IDispatch |
| `[ebp+0c]` | `DISPID` | Identificador do membro |
| `[ebp+10]` | `REFIID` | IID reservado para Invoke |
| `[ebp+14]` | `LCID` | Contexto regional |
| `[ebp+18]` | `WORD wFlags` | Tipo de invocação |
| `[ebp+1c]` | `DISPPARAMS*` | Estrutura de argumentos |
| `[ebp+20]` | `VARIANT* pVarResult` | Resultado |
| `[ebp+24]` | `EXCEPINFO* pExcepInfo` | Dados de exceção |
| `[ebp+28]` | `UINT* puArgErr` | Índice do argumento inválido |

O código também contém tratamento estruturado de exceção e um caminho opcional de instrumentação/telemetria. Esses detalhes não alteram a identificação do slot COM chamado.

## 3. O que está comprovado e o que não está

**Comprovado estaticamente:**
- `660D8DBC` faz dispatch por `IDispatch::Invoke`.
- O primeiro parâmetro é o ponteiro do objeto IDispatch.
- Os demais oito parâmetros ocupam as posições ABI documentadas na tabela.
- A chamada indireta usa o slot `+0x18`.
- O epílogo limpa `0x24` bytes, compatível com nove parâmetros DWORD na pilha.

**Ainda pendente:**
- Mapear cada argumento produzido por `66107922` para os nove parâmetros de `660D8DBC`.
- Determinar de onde vêm o DISPID, o RIID, o LCID, o `wFlags` e a estrutura `DISPPARAMS` em cada callsite.
- Decodificar o papel da constante `6601AB38` por evidência de dados/relocações, sem assumir que seja `IID_NULL`.
- Confirmar, para cada um dos 15 callsites de `cmdProcessar`, se o `wFlags` efetivo representa propriedade de leitura ou outro tipo de invocação.
- Identificar o DISPID e o membro individual de cada controle.

## 4. Impacto na reconstrução

AUD-789 recuperou o wrapper `__vbaLateIdCallLd` em `66108B65` e a rotina `66107922`. AUD-790 fecha o próximo elo: a rotina auxiliar efetua uma chamada `IDispatch::Invoke` usando o contrato padrão COM.

Isso transforma a próxima tarefa em um problema de def-use rastreável: seguir os seis parâmetros que entram em `66107922`, as estruturas temporárias e as chamadas auxiliares até os campos DISPID/`wFlags`/`DISPPARAMS` entregues a `660D8DBC`. Não se deve atribuir propriedades aos controles antes de concluir esse mapeamento.

## 5. Próxima etapa — AUD-791

1. Reconstruir a correspondência entre os argumentos do wrapper `66108B65`, os parâmetros de `66107922` e os argumentos de `660D8DBC`.
2. Inspecionar estaticamente `660E42A2` e os temporários locais envolvidos, determinando a forma de construção de `DISPPARAMS`.
3. Resolver a constante `6601AB38` por bytes e referências estáticas.
4. Aplicar o mapeamento aos 15 callsites, registrando DISPID/`wFlags`/argumentos como confirmados somente quando houver cadeia completa de evidência.

## Salvaguardas

- Nenhum EXE/DLL/OCX/TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhum banco foi acessado ou alterado.
- Nenhuma credencial foi consultada ou exposta.
- Nenhum merge foi realizado.
- Nenhum nome de propriedade, DISPID ou `invkind` foi inferido por coincidência numérica.

## Conclusão

A cadeia estática agora alcança inequivocamente o método `IDispatch::Invoke`. O contrato ABI de nove parâmetros está identificado. A semântica dos 15 getters permanece em aberto até o rastreamento dos valores e estruturas construídos por `66107922`.
