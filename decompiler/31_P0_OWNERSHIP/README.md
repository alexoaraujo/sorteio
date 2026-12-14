# Marco 05 — ownership, auxiliares e blocos frios

Base 9d4bd34e5a6025d448079146882aa0e4fe518a3e. Workflow 16: 49350630057, job 151870612856, artifact 16791765104 (34382689 bytes; digest SHA-256 publicado pelo GitHub e5dd1387cd1118a96e114484522f1712fd263bc9d6c33c59a28dbcd7f788b024). Logs: 3 testes, 10 regiões/2893 bytes, 0 novos CFG, 16/32 controles por entrada, 122 ponteiros MethodLinks, 3 candidatos, 3 contextos IStream, 23 DSX pendentes. O ZIP ainda será verificado byte a byte pelo novo workflow; metadados e logs já consultados.

## Pseudocódigo recuperado (não código-fonte VB6 original)

```text
6609825A(this, arg):
    this[4] = 0
    this[0] = 6602CF10
    this[8] = arg
    return this                 # RET 4

66098139(this, arg1, arg2):
    this[4] = arg1
    this[0] = 6602CEF0
    this[C] = arg2
    this[8] = 1
    return this                 # RET 8

660996DE(obj):
    obj[28] += 1
    return obj[28]              # RET 4

660996F0(obj):
    obj[28] -= 1
    if obj[28] == 0:
        if obj != 0: call 66096F94(this=obj, 1)
        return 0
    return obj[28]

6604C559(a,b,c):
    return 6604C56F(a,b,c,1)    # RET 0C
```

A tabela 6602CE10 contém +00=66099675, +04=660996DE, +08=660996F0, +0C=66096FB7. +04/+08 possuem comportamento estrutural de contador de referências; identidade IUnknown e destrutor ainda não provados. Tabela 6602CEF0: +08=66098205 (decremento +08, liberação por HeapFree no caminho zero); tabela 6602CF10: +08=660982F0 (decremento saturado +04). Os campos são distintos. Não confundir esses três contadores. 6609879E seleciona ESI=arg2 ou [arg1+D0] se arg2 zero; 66098A38 grava novo objeto em EDI+D0; 66098A40/+43 limpam ESI+2C/+E4 com EBX (zero no trecho de entrada); 66098A49 chama [vtable+8]. No ramo de falha 66098A5C chama import CoDisconnectObject(ESI,EBX). O vínculo dinâmico de ESI à tabela 6602CE10 ainda não comprovado.

6604C56F: testa flags e campos +24/+30/+3C/+50, usa retângulo local de 16 bytes e imports InflateRect (66001410), OffsetRect (66001520), InvalidateRect (6600147C), além de chamadas internas. Trata atualização visual, não evidência de criação de objeto COM. Ret 10.

6600811E: prefixo desmontado até 66008256. HeapAlloc(0x114) em 66008143; lstrlenA em 66008175/7D; buffer para prefixo + '.' + nome, campos +24/+20, cópias de quatro descritores de 16 bytes em +9C/+AC/+BC/+CC, 66008239 instala registro de entrada em [EBX]. Saltos explícitos para 6601C675/689/6A6/6BD/6C9. Não demonstra consumo do campo +14 do registro. Não rotular o corpo integral.

## Próximo gate

Workflow 17 revalida os locks, imports, 12 ponteiros, explora CFG estrutural com intervalos disjuntos (blocos frios), revisita 16 sites residuais usando entradas candidatas e mantém separada a análise de valores/ownership. Revalida MethodLinks e busca referências brutas de 0040D8FC e 0040EDDC separadamente; para cada DSX guarda observações de descritor/ControlInfo/binder, não promove coincidência de bytes a call. Preserva três contextos IStream e 23 DSX. Sem equivalência VB6. Arquivos históricos e binários originais não modificados. CI pendente de readback.
