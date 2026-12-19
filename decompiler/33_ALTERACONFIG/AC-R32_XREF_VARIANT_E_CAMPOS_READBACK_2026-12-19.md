# AC-R32 — varredura de referência direta ao Variant global e limites de xref

Data: 2026-12-19  
Branch: decompiler  
Binário: decompiler/utilitários/AlteraConfig.exe  
Blob Git: 4d85f6841e39be69c224c310b01ce9cf9d3063e3  
SHA-256 esperado no MARCO01: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1  
Tamanho lido após decodificação base64: 65.536 bytes.

## 1. Método reproduzível

- Recuperado o blob do PE em base64 da branch decompiler.
- Removidos espaços/quebras de linha da representação base64 e decodificados os bytes.
- Conferidos DOS/PE headers: PE em file offset 0xB8, PE32 magic 0x10B, ImageBase 0x00400000.
- Mapeadas as seções: .text RVA 0x1000, raw 0x1000; .data RVA 0xE000, raw 0xE000; .rsrc RVA 0x10000, raw 0xF000.
- Varredura integral dos 65.536 bytes pela sequência little-endian 38 E0 40 00, representação do endereço absoluto 0x0040E038.

## 2. Resultado do xref literal

Foi encontrada uma única ocorrência do DWORD 0x0040E038 no PE:
- file offset 0xB58A;
- seção .text;
- VA 0x0040B58A;
- bytes da instrução: B9 38 E0 40 00;
- instrução: mov ecx, 0040E038h;
- seguida por call [00401018h], identificado no fonte como __vbaVarMove.

O fonte desassemblado frmConfigura.frm confirma:
- 0040B586 lea edx, var_20
- 0040B589 mov ecx, 0040E038h
- 0040B58E call [00401018h] ; __vbaVarMove

A ocorrência é a publicação/movimentação do Variant produzido por Proc_0_6_40B130 para o global 0040E038. Ela é um escritor/produtor, não um consumidor identificado.

## 3. O que a varredura prova

Confirmado: existe exatamente uma referência literal direta ao endereço absoluto 0x0040E038 nos bytes do PE consultado, no callsite produtor acima.

Não provado: ausência de consumidores indiretos. O runtime pode receber/capturar o Variant por mecanismos que não contenham o endereço absoluto como DWORD no PE, por referência a uma estrutura, callback, cópia, ou estado interno. A busca por um DWORD literal não é equivalente a desassemblagem/xref semântico de todas as instruções.

## 4. Campos internos +0x48..+0x54

Esta etapa não promove um resultado de xref completo para os quatro campos. Os offsets são deslocamentos relativos a um ponteiro de objeto variável; uma varredura literal por DWORD absoluto não localiza de forma confiável acessos como [reg+0x48]. É necessário desassemblar e acompanhar a proveniência do registrador-base nos candidatos, distinguindo:
- objeto do formulário/configuração;
- objetos COM dos controles;
- wrappers e estruturas auxiliares do runtime;
- vtables e descritores.

O slot COM [eax+0x54] em 0040885E continua distinto do campo [ebx+0x54] (LayOutPlano) no objeto de configuração.

## 5. Estado

| Questão | Estado |
|---|---|
| Integridade estrutural básica do PE e tamanho | Confirmados contra o blob consultado e MARCO01 |
| Referências absolutas literais a 0040E038 | 1 ocorrência |
| Identidade do callsite encontrado | Produtor __vbaVarMove em 0040B589 |
| Consumidor direto do global | Não localizado nesta varredura |
| Consumidor indireto/runtime do Variant | Pendente |
| Xrefs semânticos dos campos +0x48..+0x54 | Pendente |
| Relação com EVENT_SINK/runtime | Não demonstrada |

## 6. Próxima etapa

AC-R33:
1. recuperar/desassemblar a rotina de publicação e o ciclo do Variant global, incluindo referências ao descritor/objeto que o contém;
2. localizar chamadas do runtime que possam consumir o Variant por endereço indireto ou registro de callback;
3. mapear instruções que acessam +0x48..+0x54 com análise de registrador-base e def-use;
4. não atribuir qualquer acesso aos controles EVENT_SINK sem prova de identidade do objeto.

Preservação: somente leitura do blob original; nenhum PE/DLL foi modificado, executado ou compilado.
