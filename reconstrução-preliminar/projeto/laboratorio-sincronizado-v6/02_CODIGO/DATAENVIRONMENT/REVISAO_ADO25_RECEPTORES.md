# ADO — origem local dos receptores e cópia de esquema
Base 1080fd75ef57b1c47dc25aed6c37169112aac3fe. Análise estática do PE original. 1102 sites do inventário ADO, 711 correspondências locais entre ponteiro this empilhado e carga da vtable, 391 não resolvidos pelo padrão. Cada sufixo aceito é contíguo e conferido byte a byte. Expressões M(x) representam leitura de memória, não nomes de variáveis. Classificação não comprova identidade ao longo do CFG nem ausência de aliases. Sem execução.

## Classes
- frame_local: 644
- unresolved: 391
- Me_slot: 47
- ADO_cache_slot: 20

## Clone
004918E8: Me+34h; 004A2F20: cache [004DC138]+30h (rsPausa, ADO_CACHE_LAYOUT.csv); 004B8124: Me+68h. Todos LockType=-1 e ponteiro de saída. Não confundir Me+34h/+68h de formulários com os offsets de recordsets do designer. Nenhum novo comando DSX.

## 0049BB10 — cópia do esquema
0049C456 Field20.Name -> [EBP-38h]; 0049C5AB Type -> [EBP-150h]; 0049C700 DefinedSize -> [EBP-154h]; 0049C855 Attributes -> [EBP-158h]. Em 0049C95E, empilha Attributes, DefinedSize, Type, Name, após Variant omitido (VT_ERROR/80020004) de 16 bytes. Receptor Fields obtido por Recordset15.Fields 0049C8A9 de Me+34h, salvo [EBP-7Ch] e copiado [EBP-1B0h]. A segunda chamada 0049CAA4 tem receptor Fields obtido em 0049C9FD de Me+34h, Type=11, DefinedSize=0, Attributes=-1, FieldValue omitido. Caminho normal, nomes VB6 originais e caminhos excepcionais não resolvidos. A primeira chamada copia metadados de campo, não defaults fixos.

## Próxima etapa
Ampliar def-use através de locais e retornos COM (incluindo cópias e branches); resolver identidade de Me+34h e Me+68h, verificar origem do recordset fonte, limites do loop, argumentos físicos de Open/CreateParameter/Execute. Preservar 23 DSX pendentes e 1445 avaliações previstas. Nenhuma modificação funcional VB6 nesta revisão.
