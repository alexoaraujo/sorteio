# Callback IEnumVARIANT — CFG e correção das atribuições de modo

Base c550c2f89f5906c6111bbd6db62ba6a52ed437a7. Binários originais: MSVBVM60.DLL blob 794c35890febf980e4d86402a72bb58d83139110; OLEAUT32.DLL blob 32fea239ac0fdd4cad7d8b8f344da42b77fecfad. PE x86 ImageBase 66000000h; .text RVA/raw 1000h. Desmontagem GNU objdump i386 Intel em recortes locais. Sem execução dinâmica.

## Imports OLEAUT32 cruzados por ordinal

660019D4=ordinal 7 SysStringLen; 660019D8=421 OleTranslateColor; 660019DC=8 VariantInit; 660019E0=9 VariantClear; 660019E8=6 SysFreeString; 66001A08=4 SysAllocStringLen. A atribuição de 660019E0 como VariantClear está confirmada; o modo do callback que efetivamente a alcança não deve ser inferido sem resolver o CFG.

## Call sites do callback +28h

- 6605114C (construtor): push 0, push ESI, push 0; call [EBX+28h]. Argumentos: selector=0, source=ESI, dest=0.
- 66051183 (destrutor): push 0, push EBX, push 1; call [ESI+28h]. selector=1, source=EBX, dest=0.
- 66051266 (Next): push EBX, push EDI, push 2; call [ESI+28h]. selector=2, source=EDI, dest=EBX.
- 660512E2 (rollback): push EBX, push 0, push 3; call [ESI+28h]. selector=3, source=0, dest=EBX.

## CFG literal em 66050EC1

Preamble: mov EAX,[EBP+8]; push ESI; sub EAX,0; JE 66050F12; JE 66050F04; JE 66050EE4; DEC EAX; JNE 66050EDD; push [EBP+10h]; CALL [660019E0]; retorno comum 66050EDD (xor eax,eax; pop esi; pop ebp; ret 0Ch).

Os três JEs usam o mesmo ZF produzido por SUB EAX,0. A primeira ramificação domina as duas seguintes no fluxo linear: selector=0 salta para 66050F12; selector!=0 falha nos três JEs e executa DEC/JNE. Selector=1 chega a VariantClear([EBP+10h]); selector>=2 retorna antes dessa chamada.

## Blocos sobrepostos / entradas alternativas

- 66050F12 cai no meio de mov esi,[ebp+0Ch] (66050F10) e decodifica OR AL,56h, seguido de push IID 66030710, leitura [ESI], chamada indireta no slot +0 e teste HRESULT; em falha segue para o bloco AddRef. O IID 66030710 é IDispatch; assinatura do slot +0 não foi provada como QueryInterface padrão.
- 66050F04 cai no meio de mov eax,[ebp+0Ch] (66050F03); a sequência alinhada em F03 termina com call [ECX+8] (Release-shaped), mas não há entrada alinhada demonstrada pelo dispatcher.
- 66050EE4 é um bloco coerente: VariantInit([EBP+10h]), escreve VT_DISPATCH=9, copia ponteiro de [EBP+0Ch] para +8 do VARIANT e chama AddRef [ECX+4]. Porém é dominado pelo primeiro JE e não é alcançado pelo fluxo linear desde a entrada.
- O modo 1 no call site de destruição passa dest=0, enquanto o fluxo linear de selector=1 chamaria VariantClear(NULL). Modos 2 e 3 passam buffers/destinos não nulos, mas o fluxo linear retorna antes de alcançar os blocos de cópia/limpeza.

## Correção obrigatória

A classificação anterior (modo 0=QI confirmado, modo 1=Release, modo 2=VT_DISPATCH, modo 3=VariantClear) fica RETIRADA. Os call sites, o import VariantClear e os blocos de instruções estão confirmados; o mapeamento semântico de modos permanece ABERTO devido ao CFG sobreposto/contraditório. Não promover para código equivalente até resolver a entrada real, possíveis patches/runtime code e a ABI do callback.

## Próximos passos

Validar byte/VA da imagem carregada ou outra cópia da MSVBVM60.DLL, procurar entradas alternativas em 66050F03/EE4, resolver contrato do slot +0 com IID IDispatch e comparar os quatro call sites. Manter 1470 avaliações previstas/0 executadas; DSX 23 pendentes; MethodLinks 2 pendentes.
