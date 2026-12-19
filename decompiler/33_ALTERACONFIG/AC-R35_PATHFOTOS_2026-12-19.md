# AC-R35 — rastreamento de PathFotos (+0x50)

Data: 2026-12-19  
Branch: decompiler  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
Blob Git do PE: `4d85f6841e39be69c224c310b01ce9cf9d3063e3`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`

## 1. Evidência no construtor

Em `Proc_0_6_40B130`:
- `0x0040B210`: EBX recebe `arg_8`, base do objeto passado à rotina;
- `0x0040B45A`: o descritor recebe o nome `PathFotos`;
- `0x0040B482`: `lea ecx, [ebx+0x50]`, formando o endereço do campo;
- `0x0040B490`: descritor `0x4008` para a referência ByRef;
- índice 14 contém o nome e índice 15 contém a referência ao campo, no SAFEARRAY de 20 elementos.

## 2. Busca por leitores/escritores independentes

A busca integral por `PathFotos` no arquivo desassemblado retornou uma única ocorrência: a entrada de nome no construtor. Não foi localizado nesse artefato um segundo uso textual que demonstre leitura ou escrita independente do campo.

A conclusão é estritamente limitada ao arquivo consultado. Não demonstra ausência de acessos por deslocamento, dispatch, ponteiros, consumidores runtime ou outros módulos que não estejam representados nesse desassemblado.

## 3. Estado

| Questão | Estado |
|---|---|
| Proveniência de `arg_8+0x50` | Confirmada no construtor |
| Associação com `PathFotos` | Confirmada |
| Tipo/descritor ByRef `0x4008` | Confirmado |
| Leitor independente | Pendente |
| Escritor independente | Pendente |
| Consumidor do Variant global `0x0040E038` | Pendente |
| Invocador/dispatcher do construtor | Pendente |

Estado: `PARTIAL`.

## 4. Próxima etapa

AC-R36 — rastrear `LayOutPlano` (+0x54), distinguindo o campo `[EBX+0x54]` do slot COM `[EAX+0x54]` observado em outro contexto. Depois, AC-R37 cruza descritores e dispatch/runtime.

Preservação: somente leitura. Nenhum binário ou DLL foi modificado, executado ou compilado; Registro do Windows não foi acessado.
