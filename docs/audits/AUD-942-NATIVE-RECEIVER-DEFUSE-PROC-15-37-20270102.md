# AUD-942 — Proveniência nativa do receiver em Proc_15_37_4CFD50

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Executável:** `Sorteio/Sorteio.exe`  
**SHA-256:** `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`  
**ImageBase:** `0x00400000`  
**Janela:** `0x004CFD50–0x004D0743` (inclui o epílogo e o handler de saída; último RET em `004D0740`)  
**Fonte de nomes ADO:** AUD-941 / inventário ADO de 113 callsites  
**Ferramentas:** Capstone x86-32 e pefile; análise estática, sem execução do binário.

## 1. Construção do objeto

O disassembly nativo confirma a cadeia de construção e armazenamento:

| VA | Instrução | Evidência |
|---|---|---|
| 004CFDC1 | `push 0x41a6ec` | descritor de classe como argumento |
| 004CFDC6 | `call dword ptr [0x4011ec]` | IAT resolve para `MSVBVM60!__vbaNew` |
| 004CFDCC | `push eax` | retorno de `__vbaNew` |
| 004CFDCD | `lea ecx,[ebp-0x24]` | endereço do temporário |
| 004CFDD1 | `call dword ptr [0x4010fc]` | IAT resolve para `__vbaObjSet` |
| 004CFDDE | `mov edx,[ebp-0x24]` | recupera a referência temporária |
| 004CFDE2 | `lea eax,[ebp-0xe4]` | endereço do local de objeto |
| 004CFDE9 | `call dword ptr [0x401108]` | IAT resolve para `__vbaObjSetAddref` |

Conclusão desta cadeia: o descritor `0041A6EC` é passado a `__vbaNew`; o objeto retornado é transferido para o local de frame `[EBP-0xE4]`, correspondente a `var_E4` na listagem decompilada.

## 2. Def-use dos 12 callsites

A janela nativa contém 559 instruções decodificadas e 12 chamadas indiretas de vtable. Para cada chamada foram rastreados:
- registrador que contém o ponteiro de vtable;
- registrador do argumento `this` empilhado imediatamente antes da chamada;
- definições EBP-relativas desses registradores;
- igualdade ou divergência entre os dois frame slots.

| Frame slot do receiver/this | Quantidade | Interpretação |
|---|---:|---|
| `[EBP-0xE4]` | **8** | objeto criado pelo descritor `0041A6EC` |
| `[EBP-0xD4]` | 1 | outro local de objeto |
| `[EBP-0xDC]` | 1 | outro local de objeto |
| `[EBP-0xD0]` | 1 | outro local de objeto |
| `[EBP-0xD8]` | 1 | outro local de objeto |

Todos os 12 callsites tiveram a cadeia receiver/frame-slot e argumento `this`/frame-slot resolvida. O resultado detalhado está no CSV AUD-942.

## 3. Associação direta com Recordset15.Open

O callsite `004D0108` usa o slot `0xA0`. O join exato AUD-941 identifica-o como `Recordset15.Open`.

A cadeia nativa desse callsite é:

```asm
004D00F9: mov edx, dword ptr [ebp - 0xe4]
004D00FF: mov eax, dword ptr [edx]
004D0101: mov ecx, dword ptr [ebp - 0xe4]
004D0107: push ecx
004D0108: call dword ptr [eax + 0xa0]
```

Assim, tanto o ponteiro de vtable quanto o argumento `this` derivam do mesmo local `[EBP-0xE4]`, cujo valor foi criado pelo caminho `__vbaNew(0041A6EC)`. Isso liga diretamente o objeto construído por esse descritor ao receiver do callsite catalogado como `Recordset15.Open`.

## 4. Liberação do objeto no epílogo

A janela ampliada também recupera a limpeza do caminho de erro/saída:

| VA | Instrução | Efeito |
|---|---|---|
| 004D06FE | `lea ecx,[ebp-0xe4]` | endereço do objeto `var_E4` |
| 004D0704 | `call dword ptr [0x4013ac]` | IAT resolve para `MSVBVM60!__vbaFreeObj` |
| 004D070A | `lea ecx,[ebp-0x24]` | endereço do temporário |
| 004D070D | `call dword ptr [0x4013ac]` | libera a referência temporária |

Isso confirma que o local que recebe o objeto construído por `__vbaNew(0041A6EC)` também é explicitamente passado a `__vbaFreeObj` no caminho de limpeza. O handler termina em `RET 0xC` em `004D0740`; o disassembly anterior havia sido cortado antes desse epílogo, e a janela AUD-942 foi ampliada.

## 5. Conclusão e limites

**Resultado:** evidência nativa forte de que o objeto construído por `__vbaNew(0041A6EC)` expõe/recebe a chamada de interface `Recordset15.Open`. A hipótese `ADODB.Recordset` passa de associação contextual para associação direta entre construção e receiver no callsite.

Ainda não é uma prova independente do CLSID/coclass exato: o nome `Recordset15.Open` vem do join TypeLib/ADO por VA e slot; o código nativo prova o receiver e o slot, não o nome do método por si só. Também não houve QueryInterface trace ou inspeção COM em runtime.

## 6. Próximos passos

1. Resolver a entrada do descritor de classe `0041A6EC` na metadata VB6 e ligá-la à coclass/CLSID.
2. Fazer CFG path-sensitive das chamadas e stores para excluir aliasing ou reatribuições não locais.
3. Investigar separadamente os quatro frame slots `D4/DC/D0/D8` e as interfaces associadas.
4. Reconciliar os resultados com o inventário ADO e atualizar os dossiês dos procedimentos.

