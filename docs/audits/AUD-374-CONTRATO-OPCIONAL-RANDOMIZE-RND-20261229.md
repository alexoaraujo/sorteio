# AUD-374 — Recuperação do contrato opcional de Randomize/Rnd no frame SortearTodasBolas

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Fonte primária:** Sorteio.exe original, desassemblado frmSorteioRandomico.frm  
**Corroboração:** outro callsite VB6 em SessaoJogo.cls  
**Escopo:** determinar se rtcRandomize/rtcRandomNext recebem semente explícita ou argumento opcional omitido.

## 1. Evidência no callsite de SortearTodasBolas

Em frmSorteioRandomico.frm:

### rtcRandomize
- 004BC945: grava 0x80020004 em var_44.
- 004BC94C: grava 0x0000000A em var_4C.
- 004BC953: LEA EDX, var_4C.
- 004BC956: PUSH EDX (endereço da VARIANT).
- 004BC957: CALL [004010E8] ; rtcRandomize.

### rtcRandomNext
- 004BC9B4: grava 0x80020004 em var_44.
- 004BC9BB: grava 0x0000000A em var_4C.
- 004BC9C2: LEA EDX, var_4C.
- 004BC9C5: PUSH EDX (endereço da VARIANT).
- 004BC9C6: CALL [004010D8] ; rtcRandomNext.

A estrutura local é uma VARIANT de 16 bytes iniciada em EBP-0x4C:
- DWORD inicial 0x0000000A: WORD vt = 10 (VT_ERROR), com campos reservados zerados;
- DWORD em +8, localizado em var_44: 0x80020004, o SCODE DISP_E_PARAMNOTFOUND;
- o endereço da estrutura inteira é passado ao helper.

A combinação VT_ERROR + DISP_E_PARAMNOTFOUND representa o argumento opcional não fornecido, e não o número 10 como semente. Portanto, o literal 0x0A observado no primeiro DWORD é o discriminador de tipo da VARIANT, não um argumento numérico de Randomize/Rnd.

## 2. Corroboração independente

Em D:\PROJETO-AUDITORIA\novo-projeto\decompiler-original\LotoMania\SessaoJogo.cls, linhas 3179–3184:
- var_48 recebe 0x80020004;
- var_50 recebe 0x0A;
- o endereço de var_50 é passado a rtcRandomNext em 0x1102F719.

A estrutura de VARIANT é a mesma, reforçando a leitura do argumento opcional ausente. Esse segundo executável é apenas corroborativo; a conclusão principal continua baseada no callsite do Sorteio.exe.

## 3. Semântica documentada compatível

A documentação Microsoft Learn informa:
- Randomize sem argumento inicializa o gerador com valor derivado do timer do sistema;
- Rnd sem argumento retorna o próximo valor da sequência;
- Rnd retorna Single em [0,1).

Isso corresponde ao padrão de chamadas observado:
1. rtcRandomize com argumento opcional ausente;
2. repetidas chamadas rtcRandomNext também com argumento opcional ausente;
3. produto pelo índice corrente, Fix e soma de 1 conforme AUD-372.

Fontes:
- https://learn.microsoft.com/pt-br/office/vba/language/reference/user-interface-help/randomize-statement
- https://learn.microsoft.com/pt-br/office/vba/language/reference/user-interface-help/rnd-function

## 4. Consequência para a reconstrução

O modelo correto de alto nível para a rotina é:
- inicializar o estado do gerador via Randomize sem argumento (semente baseada no timer);
- obter cada amostra via Rnd sem argumento (próximo Single da sequência);
- mapear a amostra r para o índice j = Fix(i*r)+1;
- efetuar a troca entre os slots i e j.

Não usar 10 como seed. Não assumir que Randomize foi chamado com uma seed fixa. Não atribuir uma semente de relógio de alta resolução nem algoritmo específico sem evidência adicional.

## 5. Limite remanescente

Este achado fecha a semântica do argumento opcional e a origem conceitual da semente. Ainda não reconstrói o algoritmo interno, a transformação do Timer em estado, o estado mantido entre chamadas ou a sequência bit a bit produzida por MSVBVM60. O RNG permanece não equivalente em C# e Python até esses pontos serem validados.

## 6. Segurança

Somente inspeção estática do desassemblado e leitura de arquivos. Sorteio.exe e MSVBVM60.DLL não foram executados nem carregados para esta análise. Nenhum ActiveX foi registrado/carregado, nenhum banco foi conectado e nenhuma stored procedure/DML foi executada. Nenhum arquivo de main foi alterado.
