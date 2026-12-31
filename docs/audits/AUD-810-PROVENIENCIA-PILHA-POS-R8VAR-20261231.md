# AUD-810 — Continuação da proveniência de pilha após R8Var — 2026-12-31

## Objetivo

Continuar a análise estática do callsite 0049632B e localizar o destino imediato do DWORD remanescente após o retorno do wrapper R8Var. Esta auditoria complementa AUD-809; não altera a conclusão de que o dispatcher R8Var lê o primeiro ponteiro e termina com ret 4.

## Evidência primária

Arquivo de desmontagem PE_MAP_A_3.txt, branch audit/dbbingo-origem-2004-20261215, blob SHA-1 9ba3bf684baa6ad6703d36af49556887785a3179. Trecho relevante:

    00496320 lea edx, [ebp-0xCC]
    00496326 push edx
    00496327 lea eax, [ebp-0x58]
    0049632A push eax
    0049632B call dword ptr [004012D4] ; __vbaR8Var
    00496331 sub esp, 8
    00496334 fstp qword ptr [esp]
    00496337 push 0x0041D2BC
    0049633C lea ecx, [ebp-0x68]
    0049633F push ecx
    00496340 call dword ptr [004010A0]
    00496346 lea edx, [ebp-0x68]
    00496349 push edx
    0049634A call dword ptr [00401278]

## 1. Pilha na chamada R8Var

Imediatamente antes de 0049632B, os dois DWORDs empilhados são, em ordem (do topo para baixo): ponteiro para [ebp-0x58] e ponteiro para [ebp-0xCC]. A entrada 660E431E salta para o dispatcher 660E42C7, que lê [ebp+8] como ponteiro para VARIANT e consulta o VARTYPE. O caminho de retorno observado converge em 660E46A0, cujo epílogo é leave; ret 4.

Portanto, o dispatcher consome o ponteiro para [ebp-0x58]. O ponteiro para [ebp-0xCC] permanece no topo da pilha após o retorno. Isso não significa que seja descartado ou sem uso.

## 2. Destino imediato do DWORD remanescente

Após R8Var, o chamador reserva oito bytes e materializa ST0 com fstp qword ptr [esp]. Em seguida, executa push 0x0041D2BC e push do endereço [ebp-0x68], e chama o slot IAT 004010A0.

Na entrada do callee, a disposição física é: [esp+4] = ponteiro de resultado [ebp-0x68]; [esp+8] = constante 0x0041D2BC; [esp+0xC..0x13] = qword produzido por fstp; [esp+0x14] = ponteiro remanescente [ebp-0xCC]. O qword de 8 bytes não pode ser omitido. Portanto, o ponteiro remanescente é o quarto argumento físico, e não o terceiro. A sequência apresenta quatro argumentos: destino, ponteiro para intervalo, Double e ponteiro para data.

A chamada seguinte, 0049634A, empilha o endereço [ebp-0x68] e invoca o slot 00401278. Não atribuir semântica a essa chamada sem a resolução do respectivo IAT e sem rastrear a limpeza de pilha.

## 3. Correção de interpretação de AUD-809

A frase de AUD-809 que caracteriza o segundo DWORD como “sem consumidor comprovado” deve ser refinada: o dispatcher R8Var não o lê e ret 4 não o remove; entretanto, a sequência imediata do chamador demonstra que ele permanece na pilha e ocupa a posição física de terceiro argumento da chamada em 00496340. O contrato lógico desse argumento ainda está pendente.

## 4. Estado

| Questão | Resultado | Estado |
|---|---|---|
| Ponteiro consumido por R8Var | [ebp-0x58] | Confirmado |
| Ponteiro preservado após ret 4 | [ebp-0xCC] | Confirmado |
| Uso imediato do ponteiro preservado | Quarto argumento físico de chamada IAT 004010A0 | Confirmado |
| Símbolo de 004010A0 | Não consta no CSV de IAT resolvidas consultado | Pendente |
| Significado semântico dos três argumentos de 00496340 | Não inferido | Pendente |
| Contrato de 00401278 e limpeza subsequente | Pendente | Pendente |

## 5. Próximas ações

1. Recuperar a entrada PE import correspondente ao IAT VA 004010A0 e 00401278 diretamente do inventário binário completo, sem depender apenas do CSV parcial de slots resolvidos.
2. Inspecionar os wrappers runtime candidatos e comparar quantidade de argumentos, retorno e limpeza de pilha.
3. Rastrear o estado de ESP até a próxima instrução que o restaura ou reutiliza, incluindo a chamada 0049634A.
4. Atualizar AUD-809/AUD-810 com os símbolos apenas quando a correspondência PE estiver confirmada.

## Salvaguardas

Análise estática apenas. Nenhum executável ou DLL foi carregado/executado. Nenhuma ativação COM, conexão/escrita em banco ou reconstrução de algoritmo de credenciais. Originais preservados; nenhum merge realizado. Nenhuma alteração semântica em C# ou Python.


## 6. Resolução adicional dos slots IAT adjacentes (artefato PE)

Foi recuperado o artefato do workflow de inventário PE, run 52968309270, artifact 18331053121, e inspecionado pe-import-inventory/imports.json. O arquivo registra o executável PE32 com image base 0x400000. As entradas pertinentes são:

| IAT VA | IAT RVA | Import MSVBVM60.DLL | Estado |
|---|---:|---|---|
| 004010A0 | 0x10A0 | ordinal 661, sem nome no lookup | ordinal confirmado; símbolo pendente |
| 00401204 | 0x1204 | __vbaVarAnd | nome confirmado |
| 00401278 | 0x1278 | __vbaDateVar | nome confirmado |
| 004012D4 | 0x12D4 | __vbaR8Var | nome confirmado |
| 004012F0 | 0x12F0 | __vbaVarCmpEq | nome confirmado |

Assim, a chamada em 0049634A é __vbaDateVar, não um slot desconhecido. A chamada imediatamente anterior em 00496340 permanece identificada apenas como ordinal 661; não atribuir nome por semelhança de endereço ou assinatura.

A sequência reforça a conclusão física de AUD-810: o DWORD remanescente de [ebp-0xCC] permanece na pilha durante a preparação da chamada 00496340. A identificação do slot seguinte como __vbaDateVar não prova, por si só, como esse helper recebe ou consome os argumentos, porque a limpeza e o fluxo completo após 00496340 ainda precisam ser reconciliados.

Proveniência do artefato: workflow run 52968309270 / artifact 18331053121; inventário PE corresponde ao executável SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3. Nenhum binário foi executado.


## 7. Retificação AUD-811 — qword intermediário e candidato de export

A conferência completa da pilha corrige a descrição anterior: o qword reservado em 00496331 e preenchido por fstp em 00496334 é um argumento de 8 bytes da chamada ordinal 661. Com ele incluído, a chamada tem quatro argumentos físicos: ponteiro de resultado [ebp-0x68], ponteiro/constante 0x0041D2BC, Double qword e ponteiro residual [ebp-0xCC]. O ponteiro residual é o quarto argumento.

Catálogos públicos independentes identificam o ordinal 661 de MSVBVM60.DLL como rtcDateAdd, com forma de chamada DateAdd(string, Double, date) e parâmetro de saída para a data resultante. A correspondência estrutural com o callsite é forte: a constante 0x0041D2BC ocupa a posição de string/intervalo, o qword x87 ocupa a posição Double, o ponteiro residual ocupa a posição date, e [ebp-0x68] é o destino. Referências externas consultadas: https://docs.rs/visualbasic/latest/src/visualbasic/vb/exports.rs.html ; https://hvoidcode.wordpress.com/2016/02/06/vb-function-description-for-reversing/ ; https://www.dllview.com/detail/25759/msvbvm60dll/ .

**Status revisado por AUD-812:** rtcDateAdd está confirmado diretamente na export directory da DLL 6.00.9782 do projeto: ordinal 661, RVA 0x0D211A, VA 0x660D211A. O epílogo do export é ret 0x14, compatível com os 20 bytes físicos dos quatro argumentos descritos nesta auditoria. Semântica completa dos intervalos e caminhos de erro permanece em análise.
