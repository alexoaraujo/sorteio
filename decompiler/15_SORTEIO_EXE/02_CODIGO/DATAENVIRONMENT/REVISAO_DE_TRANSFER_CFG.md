# Desmontagem alinhada — transferência tipada e conversão por descritor

Base c550c2f89f5906c6111bbd6db62ba6a52ed437a7; runtime blob 794c35890febf980e4d86402a72bb58d83139110. Seção .text com RVA/raw 1000h; VA->raw direto após validação dos cabeçalhos PE. Recortes desmontados com GNU objdump -D -b binary -m i386 -Mintel. Análise estática, sem execução.

## Limites de função e contratos

| Função | Intervalo [início,fim) | Bytes | Instruções | Branches | Calls | Ret |
|---|---|---:|---:|---:|---:|---|
| 6606C74D | 6606C74D–6606CACD | 896 | 307 | 71 | 20 | RET 14h |
| 6606CACD | 6606CACD–6606CAFB | 46 | 18 | 0 | 1 | RET 0Ch |
| 6606CAFB | 6606CAFB–6606CFF3 | 1272 | 429 | 94 | 34 | RET 10h |

As contagens excluem as funções adjacentes que estavam incluídas nas janelas brutas anteriores.

## Relação de chamadas

6606CAFB é a camada externa: lê descriptor flags em [arg4+4], extrai type code com AND 3Fh, trata sentinel descriptor 660100A0 retornando 800A017Ch e despacha conversões/atribuições. Em caminhos de propriedade chama 6606CACD.

6606CACD recebe três argumentos, inicializa local com 1, obtém a tabela em [arg1+28h], dereferencia a estrutura e lê a tabela de descriptors em [vtable+1Ch], indexada pelo arg2. Encaminha receiver, index, output pointer, descriptor selecionado e local para 6606C74D.

6606C74D recebe cinco argumentos. Lê descriptor em [EBP+14h], flags em [descriptor+4], type code = flags & 3Fh, e destino em [EBP+10h]. Trata o sentinel 660100A0 com 800A017Ch. A tabela de caminhos observa códigos 01,02,04,06,07,0B,0D,11,12,15,19,1A,20,21; são códigos internos observados, não nomes VB6 promovidos. Faz conversões escalares, strings e interfaces, com calls de vtable e helpers.

## Imports e conversões

6606CAFB usa 660019E8=SysFreeString, 660019D4=SysStringLen, 66001A08=SysAllocStringLen e 660019D8=OleTranslateColor. 6606C74D também usa SysStringLen e SysAllocStringLen. Há caminho de interface com IID IDispatch (66030710), mas a assinatura do slot +0 deve ser provada separadamente; não rotular automaticamente como QueryInterface padrão.

## Estado

Os corpos selecionados estão desmontados em alinhamento de instruções e seus limites foram separados. A semântica completa de todos os ramos, ownership de cada temporário e equivalência com VB6 ainda não foram validados dinamicamente. 23 DSX pendentes, 2 MethodLinks pendentes, 1470 avaliações previstas e zero executadas. Fontes funcionais e binários originais preservados.
