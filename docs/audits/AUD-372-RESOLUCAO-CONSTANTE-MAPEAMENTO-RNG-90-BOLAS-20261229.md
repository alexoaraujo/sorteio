# AUD-372 — Resolução da constante de mapeamento do embaralhamento de 90 bolas

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Fonte:** Sorteio.exe original, inspeção estática do PE e desassemblado frmSorteioRandomico.frm  
**Escopo:** resolver o valor em VA 004090DC e a transformação aritmética usada para selecionar o índice aleatório.

## 1. Identidade do binário e leitura da constante

Arquivo inspecionado: D:\Ghidra_Loto\_receiver_exe_cab_extract_20261223\Sorteio.exe

Identidade reconciliada com main:Sorteio/Sorteio.exe:
- tamanho: 909.312 bytes;
- SHA-256: 73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3;
- hash-object Git: 5019e05de395fb5f3878bb2cc6ec959b7fc03f49;
- ImageBase: 0x00400000.

A VA 0x004090DC corresponde ao RVA 0x90DC. A leitura dos cabeçalhos PE localizou o RVA na seção .text; o mapeamento resultou no offset bruto 0x90DC. Os quatro bytes são:

    00 00 80 3F

Interpretados como IEEE-754 little-endian float32, representam exatamente **1.0** (0x3F800000). Portanto, o operando em 004090DC é o valor unitário.

## 2. Sequência de instruções e fórmula

No desassemblado de frmSorteioRandomico.frm, linhas 16965–16984, rotina Proc_15_20_4BC830:

| VA | Instrução/ação | Evidência |
|---|---|---|
| 004BC9C6 | chamada rtcRandomNext | produz o valor pseudoaleatório em ST(0) |
| 004BC9CC | grava ST(0) em var_C0 como real4 | preserva o valor Single |
| 004BC9D2–004BC9E8 | carrega o índice corrente i e converte para ponto flutuante | var_2C → var_104 |
| 004BC9EE | multiplica i × r | fmul |
| 004BC9FE | chama __vbaFPFix | aplica a operação VB de truncamento/Fix |
| 004BCA04 | soma o float32 1.0 em 004090DC | fadd |
| 004BCA14 | chama __vbaFpI2 | converte o valor integral para inteiro de 16 bits |
| 004BCA1A | grava o índice escolhido em var_24 | resultado consumido pelas trocas |

A expressão reconstruída é:

    j = Fix(Single(i) * r) + 1

em que i é o índice corrente do loop descendente (90 até 1) e r é o Single retornado por rtcRandomNext.

A documentação Microsoft para Rnd especifica um valor maior ou igual a zero e menor que um, e documenta a expressão Int((upperbound - lowerbound + 1) * Rnd + lowerbound) para mapear esse valor a um intervalo inteiro. Essa documentação é compatível com o intervalo observado, mas não substitui a prova binária do algoritmo interno/estado de rtcRandomNext.

Assumindo o contrato de intervalo 0 ≤ r < 1, o produto é não negativo e menor que i; portanto Fix(i*r) coincide com o piso matemático nesse domínio. A soma de 1 produz 1 ≤ j ≤ i. __vbaFpI2 recebe então um valor já integral, sem fração remanescente para arredondar.

## 3. Consequência para o algoritmo

A seleção de índice é agora resolvida como:

    for i = 90 down to 1:
        r = rtcRandomNext()
        j = Fix(i * r) + 1
        swap(vector[i], vector[j])

A sequência de inicialização "1"… "90", o percurso descendente e as trocas in-place já documentadas em AUD-370 permanecem válidos. O intervalo inclusivo do seletor é [1, i], inclusive quando i = 1.

Isso fecha o mapeamento aritmético do valor aleatório para o índice. Não fecha a reprodução bit a bit do gerador: ainda não foram reconstruídos o algoritmo interno, a largura/estado da semente, a semântica exata do argumento passado à chamada rtcRandomNext nem a sequência efetiva produzida por rtcRandomize no runtime VB6/MSVBVM60.

## 4. Decisão de implementação C# e Python

- A fronteira de seleção já existente deve permanecer injetável para testes determinísticos.
- A transformação pode ser implementada separadamente como função pura que valida 0 ≤ r < 1, calcula Fix(i*r)+1 com semântica Single compatível e valida 1 ≤ j ≤ i.
- Não substituir o gerador legado por Random.Shared, System.Random, random.random ou biblioteca de shuffle e chamar isso de equivalência VB6.
- Não alterar ainda a geração/semente aleatória nos dois projetos. A equivalência do algoritmo interno do RNG é uma investigação separada.
- Adicionar testes de fronteira para r=0, valores imediatamente abaixo de 1, i=1, i=90, precisão Single e rejeição de valores fora de [0,1).

## 5. Limites e segurança

Análise estática e leitura de bytes do PE somente. Sorteio.exe não foi executado; nenhum OCX/ActiveX foi registrado ou carregado; nenhum banco foi conectado; nenhuma stored procedure ou DML foi executada. Nenhum arquivo de main foi alterado. Este relatório é aditivo na branch de auditoria.

## Referências

- Binário: main:Sorteio/Sorteio.exe, identidade acima.
- Desassemblado: frmSorteioRandomico.frm, linhas 16965–16984, VA 004BC9C6–004BCA1A.
- AUD-370: docs/audits/AUD-370-RECONSTRUCAO-EMBARALHAMENTO-MATBOLASSORTEADAS-20261229.md.
- Microsoft Learn — Rnd: https://learn.microsoft.com/pt-br/office/vba/language/reference/user-interface-help/rnd-function
