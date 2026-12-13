# Pseudocódigo reconstruído — controles próprios Meta

Data: 2026-12-13  
Branch: `decompiler`

> **Revisão posterior:** [RECONSTRUCAO_NATIVA_XREFS_META.md](RECONSTRUCAO_NATIVA_XREFS_META.md) substitui a síntese dos quatro métodos abaixo quando houver divergência; contém os endereços e bytes dos dumps integrais.

> **Escopo e fidelidade:** este documento é uma tradução explicativa parcial dos excertos x86 versionados em `decompiler/08_DESASSEMBLY` e das assinaturas/TypeLibs. Não é código-fonte VB6 original. Tipos Variant, nomes de slots COM e semântica de negócio não demonstrados permanecem explicitamente desconhecidos.

## 1. ctrlPainel.ocx

### 1.1 Bola — VA 0x1100B230

Evidência: `ctrlPainel.Bola.asm.excerpt.txt`, endereços 0x1100B230–0x1100B61F.

Pseudocódigo de alto nível:

```text
Bola(numero, flagSorteada):
    obter/configurar referência COM associada ao número

    se flagSorteada != 0:
        aplicar CorUltimaSorteada ao número atual
        definir BackStyle=1 (slot +0x144); aplicar cor de fundo auxiliar +0x6C
        se última != 0, aplicar CorSorteada e cor de fundo auxiliar +0x4C à bola anteriormente armazenada
        armazenar numero como última bola (+0x8C)
    senão:
        aplicar CorNaoSorteada ao número indicado
        definir BackStyle=0 (slot +0x144)

    liberar temporários COM e propagar erros HRESULT
```

**Limites da inferência:**
- O argumento de flag é lido como WORD e comparado com zero.
- O trecho mostra chamadas COM indiretas; o slot `+0x144` foi correlacionado com `_Label.BackStyle` por IID e IDL externa.
- A interpretação exata da sequência de recoloração e do objeto usado em cada chamada depende da recuperação das vtables e dos blocos completos.
- Não inferir aqui regra de sorteio, persistência ou premiação.

### 1.2 ZeraPainel — VA 0x1100B630

Pseudocódigo sustentado pelo dump `.123` e pela assinatura recuperada:

```text
ZeraPainel():
    ultimaBola = 0
    para numero de 1 até 90:
        aplicar CorNaoSorteada ao controle do numero
        definir BackStyle do controle como 0
```

O dump integral disponível e seus bytes foram publicados em 08_DESASSEMBLY. As legendas dos números não são apagadas no trecho analisado.

## 2. ctrlCartela15.ocx

### 2.1 Inicializa — VA 0x1100BB40

Evidência: `ctrlCartela15.Inicializa.asm.excerpt.txt`, endereços 0x1100BB40–0x1100BE3C.

Pseudocódigo de alto nível:

```text
Inicializa(corPadraoNumero, corPadraoFundo,
           corSorteadoNumero, corSorteadoFundo,
           corArmadoNumero, corArmadoFundo):
    estadoInterno = 0                 // campo +0x58
    para base de 10 até 30, passo 10:
        para posicao de 1 até 5:
            indice = base + posicao
            configurar controle COM[indice]
                com as cores/estados recebidos
```

**Evidência concreta:**
- Campo interno em `+0x58` recebe zero.
- Contador externo começa em 10, incrementado de 10 em 10, com limite 30.
- Contador interno começa em 1, incrementado até 5.
- A soma dos contadores é passada a uma chamada COM indireta no slot `+0x40`.
- O trecho contém tratamento de overflow e estrutura de tratamento de exceções VB6/COM.

**Limites da inferência:**
- O excerto não identifica o nome do membro COM no slot `+0x40`.
- A associação individual dos seis argumentos às chamadas de configuração precisa ser validada no corpo completo.
- Não concluir que o índice é uma posição de negócio sem correlacioná-lo com o designer e os chamadores.

### 2.2 Outros métodos — estado da recuperação

| Método | Evidência atual | Próxima verificação |
|---|---|---|
| `TrocaCores` (0x1100BE90) | Stub registra testes `IsMissing` nos oito argumentos | Confirmar branches e campos escritos no dump completo |
| `NumerosCartela` (0x1100C730) | SAFEARRAY, limites, título, índice 1..15 e slot +0x7B0 | Resolver destino do slot |
| `Sorteado` (0x1100CB30) | Máscara de 15 bits, limiar >=4 por grupo de cinco, cores e imagens | Resolver getters de imagem |

## 3. Próximos passos técnicos

1. Gerar desmontagem completa das funções identificadas, incluindo blocos de destino dos branches.
2. Recuperar referências cruzadas para os slots COM `+0x40` e `+0x144`, identificando interfaces e DISPIDs.
3. Correlacionar os índices 11–15, 21–25 e 31–35 com o designer do controle e com `frmSorteioRandomico.frm`.
4. Comparar chamadas reais dos formulários com as assinaturas públicas, sem presumir tipos ou convenções de passagem.
5. Manter cada afirmação classificada como evidência direta, inferência ou hipótese.

## 4. Fontes versionadas

- `decompiler/08_DESASSEMBLY/ctrlPainel.Bola.asm.excerpt.txt`
- `decompiler/08_DESASSEMBLY/ctrlCartela15.Inicializa.asm.excerpt.txt`
- `decompiler/02_CODIGO_RECUPERADO/ctrlPainel.assinaturas.cls`
- `decompiler/02_CODIGO_RECUPERADO/ctrlCartela15.assinaturas.cls`
- `decompiler/02_CODIGO_RECUPERADO/ctrlPainel.123`
- `decompiler/02_CODIGO_RECUPERADO/ctrlCartela15.123`
- `decompiler/02_CODIGO_RECUPERADO/COM/ctrlPainel.typelib.md`
- `decompiler/02_CODIGO_RECUPERADO/COM/ctrlCartela15.typelib.md`
