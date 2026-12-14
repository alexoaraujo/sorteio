# Marco 05 — continuação P0 (2026-12-14)

Base consultada: ea1c93ab685f72e6698d281ee692dfb523b7ef6e. Binário original: `decompiler/sorteio_original/MSVBVM60.DLL`, Git blob `794c35890febf980e4d86402a72bb58d83139110`. Bytes obtidos do GitHub e desmontados localmente com objdump para o construtor, segundo chamador e laço indexado. O lock contém também regiões adicionais, a validar pelo workflow. O checkpoint anterior é preservado.

## Código recuperado — pseudocódigo x86 conservador (não VB6 compilável)

`66096912` recebe this em ECX e um argumento de pilha. Inicializa dez ponteiros consecutivos +00..+24, mais +E0=6602CE38; chama 6609825A com ECX=this+E8. Reinstala dez ponteiros finais (base 6602CE10, +04 6602CDE8, +08 6602CDA8, +0C 6602CD88, +10 6602CD60, +14 6602CD50, +18 6602CD40, +1C 6602CD30, +20 6602CD20, +24 6602CD10). +2C recebe argumento, +E4=0, +34=1; zera outros campos e ajusta bit 0 de +70 a partir de arg+28->+2A bit 7 se disponível. Aloca 0x14 bytes via 660010D0, escreve prefixo heap, soma 4, chama 66098139, guarda resultado em +DC (zero se alocação falha); zera +D4/+D8, chama 660996DE, retorna this (RET 4). Não atribuir IID aos ponteiros por endereço.

```text
factory 6609871E(owner, &result):
    # contrato anterior: alocação 0xFC, constructor 66096912, +E4=owner
    # result publicado em 66098760
caller fragment 66098A26:
    if [EBP+10h] != EBX:
        if factory(EDI, &stack[EBP+8]) != 0:
            [EDI+D0h] = stack[EBP+8]        # 66098A38
            [ESI+2Ch] = EBX
            [ESI+E4h] = EBX                # 66098A43
            call [ [ESI] + 8 ] (ESI)       # 66098A49, identity not proven
        else:
            call [660019A8] (ESI, EBX)
        call 6604C559(EDI, EBX, 1)
    goto 660987CC
```

Dois CALL rel32 à factory: 66084C09 e 66098A2B. O segundo caminho publica +D0 e limpa +2C/+E4 de ESI, mas não prova que ESI seja a instância antiga nem a ABI/ownership global. 

`66008097` lê tabela de 43 entradas 6601A2C0 por EDI. Índice 38 = 6610DCB8 (6610DCF8 ausente nesta tabela); ambos os registros têm +14h=66085131. Máscara em argumento +0C seleciona índice; cache 6610F080[EDI] é lido em 660080B9. Cache miss: chama 66008109(record,index) em 660080CA; guarda EAX no cache em 660080DD; cache hit vai a 6601B6BE. 66008109 é wrapper com RET 8; o dispatch efetivo pelo campo +14 ainda não comprovado. Nenhuma promoção de receptor.

`66033098` e `66074B39`: novas regiões brutas travadas, incluindo epílogos e destinos candidatos; não rotular como corpos completos até confirmar todas as arestas fora da janela, incluindo blocos frios. `66033098` contém caminho de alocação de buffers e epílogo RET; `66074B39` possui chamadas de despacho e conversão de falhas. Não inferir efeitos de chamadas indiretas.

## Validação e continuidade

Workflow 16 fixa artifact 16787213123, verifica hash do ZIP, identidade PE e locks, SQLite, reavalia os 16 sites lineares com entradas candidatas e os 16 controles DSX não alcançados; revalida 122 MethodLinks, observa os descritores 0040D8FC/0040EDDC separadamente e preserva três contextos IStream e fila de 23 DSX. Não afirmar execução antes de readback da CI. Nenhum comando adicional resolvido. Sem equivalência VB6; manter Marco 05 PARTIAL. Não alterar arquivos históricos indexados nem binários.
