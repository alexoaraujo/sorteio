# REV31-C — CRIPTO: ciclo da chave e seleção do perfil

Data: 2026-12-17  
Branch: `decompiler`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`.

## 1. Ciclo da chave — agora confirmado

A sequência `0040A6B0–0040A855` fecha a semântica da chave:

- `var_30` é o índice da chave, inicializado em 1 em `0040A635`.
- A cada iteração, a chave é acessada por `__vbaVarVargNofree` + `rtcMidCharBstr`, com o índice atual.
- Após processar o caractere, o código compara o índice atual com `Len(chave)` usando `__vbaLenVar` e `__vbaVarTstEq` (`0040A7E9–0040A826`).
- Se forem iguais, o índice volta a 1 (`0040A82D–0040A83A`).
- Caso contrário, incrementa em 1 (`0040A83C–0040A851`).

Portanto, a chave é repetida ciclicamente. O laço do texto usa índice 1..Len(s), também confirmado por `0040A698–0040A6D0`.

## 2. Transformação por caractere

Para cada posição:
1. lê um caractere do texto com `rtcMidCharBstr`;
2. converte-o para valor ANSI com `rtcAnsiValueBstr`;
3. lê o caractere da chave no índice cíclico;
4. converte-o para valor ANSI;
5. executa XOR (`xor si, ax`, VA `0040A772`);
6. converte o resultado de volta para BSTR com `rtcVarBstrFromAnsi`;
7. concatena o caractere ao resultado.

Chave padrão: `CCLSW`, usada somente quando `rtcIsMissing` confirma que o argumento opcional não foi fornecido (`0040A646–0040A677`). Uma chave explicitamente vazia não é equivalente a argumento ausente; seu comportamento runtime ainda não foi validado.

## 3. Limites de equivalência

A estrutura matemática e o ciclo estão confirmados estaticamente. Ainda requerem teste no runtime VB6:
- página de código ANSI ativa e conversões para caracteres acentuados;
- resultado de `rtcAnsiValueBstr` para BSTR de comprimento zero;
- chave vazia explicitamente fornecida;
- caracteres nulos embutidos;
- eventuais erros de conversão e tratamento de erro VB6.

Não substituir automaticamente as rotinas do runtime por Unicode/.NET/Python sem fixar a página de código e testar os casos acima.

## 4. Identificação do seletor de perfil (+0x300)

O getter de formulário `+0x300` retorna um objeto cuja propriedade `Value` é consultada em `00408BFB–00408C46`. A condição resultante seleciona:
- `LOTOMANIA` quando verdadeira;
- `LOTO` quando falsa.

A declaração do formulário lista `optLotoMania` sem valor inicial True e `optLoto` com `Value = 255` (True), linhas 19–55 da declaração VB. A associação de `+0x300` com `optLotoMania` é, portanto, consistente com o estado inicial e com os dois ramos. **Classificação: inferência estrutural forte**, ainda não prova direta do mapeamento do getter por nome. Não promover a confirmado até localizar a tabela de membros/control binding correspondente.

## 5. Consequência para reconstrução

A função pode ser implementada como XOR ANSI com chave repetida, preservando:
- parâmetro opcional Variant;
- default `CCLSW` apenas quando ausente;
- processamento baseado em caracteres VB6;
- conversão ANSI em ambos os lados do XOR.

A implementação não deve ser declarada byte-a-byte equivalente até vetores comparados contra o executável/runtime VB6.

## 6. Estado REV31-C

| Item | Estado |
|---|---|
| Algoritmo XOR | **CONFIRMADO** |
| Conversão ANSI entrada/saída | **CONFIRMADA** |
| Chave default CCLSW | **CONFIRMADA** |
| Índice da chave cíclico | **CONFIRMADO** |
| Índice do texto 1..Len(s) | **CONFIRMADO** |
| +0x300 = optLotoMania | **INFERÊNCIA FORTE** |
| Chave explicitamente vazia | **PENDENTE** |
| Página ANSI e caracteres estendidos | **PENDENTE DE TESTE** |
| Equivalência runtime | **NÃO TESTADA** |
