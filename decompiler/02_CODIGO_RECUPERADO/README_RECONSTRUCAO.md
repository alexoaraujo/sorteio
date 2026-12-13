# Código recuperado — notas de reconstrução

## Natureza dos artefatos

Esta pasta mistura exports do VB Decompiler, listagens x86, stubs documentais,
assinaturas COM e arquivos de designer. Nem todo arquivo com extensão .bas/.frm
é fonte VB6 original ou compilável.

## Atualizações desta revisão

- `basSORTEIO.reconstrucao.bas`: helper VB6 funcional de referência para a
  permutação 1..90, com Fisher–Yates descendente. É uma reconstrução própria,
  não o corpo original, e não foi adicionado ao `Project.vbp`.
- `basSORTEIO.stubs.bas`: atualizado com a evidência de `Proc_15_20_4BC830`
  e `Proc_15_38_4D0750`; remove a instrução antiga de não inferir o algoritmo,
  pois o Fisher–Yates já foi demonstrado em x86.
- `basSORTEIO.bas`: continua placeholder; comentários documentam a ausência
  do módulo original e apontam para o helper separado.
- `qryBINGO.bas`: cabeçalho de auditoria registra a fronteira ADO e o
  copyback estático dos quatro parâmetros Output.
- `frmSorteioRandomico.frm`: preservado sem alteração; é export/listagem
  descompilada. Os trechos relevantes estão nas linhas 16.884–17.053
  (gerador), 34.829–35.655 (consumidor/call site) e 41.858–41.915
  (mapa de estado).

## Reconstrução do fluxo

```text
Proc_15_20_4BC830 (VA 0x004BC830)
    inicializa BSTR[1..90]
    Randomize() sem argumento
    Fisher-Yates: i=90..1; j=Fix(i*Rnd())+1
                 |
                 v
matBolasSorteadas (Me+0x90)
                 |
                 v
Proc_15_38_4D0750 (contexto SortearBola)
    QtBolaSorteada++ (Me+0x9C)
    NBolaAtual = A[QtBolaSorteada] (Me+0xA0)
    converte a bola para UI1
                 |
                 v
call 0x004D13CF -> Proc_11_0_49EF10
    CommandText = sp_SORTEIO
    CommandType = adCmdStoredProc (4)
    3 Input + 4 Output
    Execute: 0x0049FC95 / 0x004A08EB
    copyback Output: 0x004A0AB0 / 0x004A0C30 /
                     0x004A0DB6 / 0x004A0F30
```

A relação entre o gerador e o consumidor é por estado compartilhado, não por
uma chamada direta observada de `Proc_15_20` para `Proc_15_38`.

## Correção de evidência: copyback

A auditoria READ-ONLY em `audit/sorteio-readonly-20261212` ainda classificava
o copyback final como pendente. A revisão direta da listagem `qryBINGO.bas`
na branch `decompiler` permitiu fechar essa lacuna estática:

| Output | Leitura ADO | Conversão/cópia para o argumento ByRef |
|---|---|---|
| `Cd_Jogada` | `Parameters.Item` / `get_Value` | `__vbaI2Var` @`0x004A0AB4`; WORD em `*arg_14` @`0x004A0ABD` |
| `Qt_JogadoresParaBater` | `Parameters.Item` / `get_Value` | `__vbaI2Var` @`0x004A0C30`; WORD em `*arg_18` @`0x004A0C39` |
| `Cartela` | `Parameters.Item` / `get_Value` | `__vbaStrVarMove` @`0x004A0DAE`; `__vbaStrMove` grava BSTR em `*arg_1C` @`0x004A0DB9` |
| `FimRodada` | `Parameters.Item` / `get_Value` | `__vbaBoolVar` @`0x004A0F31`; WORD em `*arg_20` @`0x004A0F3A` |

Os argumentos são confirmados pela ordem de pushes no call site
`0x004D13CF`. Os ramos de inicialização e reutilização do Command convergem
para o bloco de readback iniciado em `0x004A095E`.

**Limite:** isso comprova a conversão/cópia estática do cliente para as
referências ByRef; não prova execução bem-sucedida do provider nem o conteúdo
ou os efeitos da procedure no SQL Server.

## Próxima etapa

O próximo bloqueio técnico de maior valor é recuperar o corpo real de
`sp_SORTEIO` a partir de backup histórico `.BAK`, script de implantação ou
fonte SQL compatível com a versão. Depois, demonstrar DML em `BolasRodada`,
geração de `Chave`, derivação de `BolaNum`, conversão
`Fl_Cancelar`/`Fl_Cancelada` e transação. Não substituir isso por hipótese
nem tratar `sp_BolaSorteada` como writer sem call site.

A seguir vêm os gates P0.3 (cálculos financeiros), P0.4 (crédito/saque) e
P0.5 (inventário integral de SQL). Equivalência funcional continua HOLD até
testes reproduzíveis em ambiente isolado.
