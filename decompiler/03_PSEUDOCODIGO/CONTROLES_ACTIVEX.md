# Pseudocódigo parcial dos controles ActiveX

## `ctrlCartela15.Inicializa`

**Evidência:** assinatura em `ctrlCartela15.txt`, endereço `0x1100BB40`; desmontagem x86 gerada em `08_DESASSEMBLY/ctrlCartela15.Inicializa.asm.excerpt.txt`.

O código nativo inicializa variáveis locais e executa dois loops aninhados. A variável externa inicia em `10`, é comparada com `30` e incrementada em `10`. A variável interna inicia em `1`, é comparada com `5` e incrementada em `1`. O índice calculado é a soma das duas variáveis. Isso gera os índices 11–15, 21–25 e 31–35.

```text
PROCEDURE Inicializa(p_CorPadrao_Numero,
                     p_CorPadrao_Fundo,
                     p_CorSorteado_Numero,
                     p_CorSorteado_Fundo,
                     p_CorArmado_Numero,
                     p_CorArmado_Fundo)
    FOR grupo = 10 TO 30 STEP 10
        FOR posicao = 1 TO 5
            indiceControle = grupo + posicao
            controle = obter_controle_por_indice(indiceControle)
            // [INFERÊNCIA] atualizar propriedades de cor do controle.
            // A desmontagem mostra chamadas COM e atribuições a propriedades.
        NEXT posicao
    NEXT grupo
END PROCEDURE
```

A aritmética dos índices é observada na desmontagem; a interpretação como coleção de 15 células/controles é inferência consistente com o nome `ctrlCartela15`. Os nomes exatos das propriedades COM não foram mapeados.

## `ctrlPainel.Bola`

**Evidência:** assinatura `Bola(p_NumBola, p_Fl_Sorteada)` em `ctrlPainel.txt`, endereço `0x1100B230`; desmontagem em `08_DESASSEMBLY/ctrlPainel.Bola.asm.excerpt.txt`.

A rotina lê o segundo argumento como valor de 16 bits e ramifica quando ele é zero. Em seguida acessa objetos por interfaces COM e escreve propriedades. O nome do primeiro argumento é `p_NumBola`; o segundo é `p_Fl_Sorteada`.

```text
PROCEDURE Bola(p_NumBola, p_Fl_Sorteada)
    IF p_Fl_Sorteada = 0 THEN
        // [OBSERVADO] desvio para bloco em 0x1100B4F8
    ELSE
        // [OBSERVADO] caminho com chamadas COM; semântica não nomeada
    END IF
    // [NÃO RECUPERADO] nomes e valores exatos das propriedades visuais
END PROCEDURE
```

A associação da flag a “sorteada/não sorteada” decorre do nome do parâmetro, não de uma análise completa do comportamento visual.
