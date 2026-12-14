# Produtores da coleção filha — 6605A11F / 660A5B6A / 660A5CD0

Base 8e7b1aead9691278575f836ca2160b730a77403a; MSVBVM60.DLL blob 794c35890febf980e4d86402a72bb58d83139110. Desmontagem estática x86 dos call sites e destinos.

## Classificação dos endereços
6605A3E8 e 6605A403 são call sites dentro da rotina 6605A11F, não inícios de função. 6605A11F é chamado diretamente por 6605A425 e 6605AC87.

## 660A5B6A — construtor de coleção filha
Assinatura efetiva: três argumentos, RET 0Ch. Aloca 2Ch bytes com HeapAlloc flags 8 (HEAP_ZERO_MEMORY); o ponteiro do objeto exposto é heap base +4. Instala vtables 6602D3D8 e 6602D3C8, chama 66009740 para inicialização base COM, e inicializa campos:
- +0 = 6602D3D8; +4 = 6602D3C8 (duas interfaces/subobjetos).
- +0C = parent (arg1).
- +14 = arg3.
- +20 = arg2.
- +1C = antigo parent+60.
- atualiza parent+60 = novo filho.
Os campos +10/+18 começam zerados pela alocação zeroed. O IID da segunda interface ainda não foi identificado.

Call site 6605A403 dentro de 6605A11F passa EBX como parent, [EBP+18] como arg2 e [EAX+38] como arg3. O retorno é ligado pelo helper 6604DDDF.

## 660A5CD0 — registro de filho existente
Assinatura efetiva: dois argumentos, RET 8. Recebe child e parent-table. Lê child+CC (índice WORD) e child+CE (seletor BYTE); compara com count em parent+10, cresce a tabela por 660A5C58 se necessário, grava o child em parent+18[index], grava child+34 = parent e atualiza o estado em parent+24. Isso confirma a relação count/array/backpointer no layout da coleção.

Call site 6605A3E8 dentro de 6605A11F chama 660A5CD0 com ESI (child) e [EBP+10] (parent table).

## Relação entre os dois caminhos
6605A11F escolhe entre registrar um filho já existente (660A5CD0) e criar um novo filho (660A5B6A). A rotina é compartilhada por chamadores 6605A425 e 6605AC87. O descriptor 0040D8FC foi identificado separadamente como CLSID DataEnvironment, mas ainda não foi provado que seja o argumento específico [EBP+18] deste caminho.

## Limites
A análise fecha os produtores imediatos dos campos +10/+18/+34 do parent-table e a construção do objeto filho, mas não prova o IID da interface secundária, o significado nominal dos args2/arg3, nem a ligação direta ao IStream/0040D8FC. Sem execução dinâmica.
