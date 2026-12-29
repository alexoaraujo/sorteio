# AUD-343 — CORREÇÃO DO DESLOCAMENTO DO RECEPTOR E RASTREAMENTO LOCAL — 2026-12-29

## Objetivo

Prosseguir a investigação do receptor usado nos despachos indiretos `vtable+0x54` no procedimento iniciado em `0x004D0750`, conferir a codificação dos operandos EBP e rastrear as atribuições observáveis do receptor.

## Fonte e método

- Repositório: `alexoaraujo/sorteio`.
- Binário de referência: `main:Sorteio/Sorteio.exe`.
- SHA do blob do executável: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- Tamanho: 909.312 bytes.
- ImageBase: `0x00400000`.
- Janela de procedimento: `0x004D0750–0x004D1A90`, delimitada em AUD-341.
- Análise estática dos bytes e dos deslocamentos x86; nenhuma execução do programa.

## Correção de endereçamento: `F0 FE FF FF` é −0x110

A sequência little-endian `F0 FE FF FF`, interpretada como inteiro de 32 bits com sinal, vale `0xFFFFFEF0 = -0x110`. Logo, as instruções que usam esse disp32 acessam `[EBP-0x110]`, não `[EBP-0xF0]`.

Esta distinção corrige a identificação do receptor feita em AUD-342. A referência textual a `[EBP-0xF0]` naquele relatório deve ser lida como `[EBP-0x110]` para as instruções com disp32 `F0 FE FF FF`. O campo de 8 bits `F0` não pode ser confundido com o disp32 assinado `F0 FE FF FF`.

## Evidência de atribuição e uso de `[EBP-0x110]`

No mesmo frame, foram localizadas estas ocorrências:

| VA | Bytes/instrução relevante | Leitura |
|---|---|---|
| `004D0D98` | `8B 55 B8 89 95 F0 FE FF FF` | carrega EDX de `[EBP-0x48]` e grava em `[EBP-0x110]` |
| `004D0E75` | `8B 85 F0 FE FF FF 8B 08 8B 95 F0 FE FF FF 52 FF 51 54` | carrega o receptor de `[EBP-0x110]` e despacha pelo slot `+0x54` |
| `004D0F69` | `8B 4D B8 89 8D F0 FE FF FF` | carrega ECX de `[EBP-0x48]` e grava em `[EBP-0x110]` |
| `004D1046` | `8B 4D CC 51 8B 95 F0 FE FF FF 8B 02 8B 8D F0 FE FF FF 51 FF 50 54` | passa a string local `[EBP-0x34]` e usa `[EBP-0x110]` como receptor no slot `+0x54` |
| `004D113A` | `8B 45 B8 89 85 F0 FE FF FF` | carrega EAX de `[EBP-0x48]` e grava em `[EBP-0x110]` |
| `004D1217` | `8B 45 CC 50 8B 8D F0 FE FF FF 8B 11 8B 85 F0 FE FF FF 50 FF 52 54` | passa a string local `[EBP-0x34]` e usa `[EBP-0x110]` no slot `+0x54` |

As três gravações observadas no local receptor usam o valor carregado de `[EBP-0x48]`. Isso estabelece uma relação de fluxo de dados local entre `[EBP-0x48]` e `[EBP-0x110]` nos pontos listados. Não estabelece, isoladamente, a identidade COM de longa duração do valor nem o nome da interface.

## Papel de `[EBP-0x34]`

As evidências de AUD-342 permanecem válidas quanto à classificação de `[EBP-0x34]` como armazenamento BSTR/string: o frame passa seu endereço a `__vbaStrMove` e `__vbaFreeStr`, e carrega seu conteúdo antes dos despachos observados. Nos despachos examinados, esse conteúdo é argumento; o receptor é o valor carregado de `[EBP-0x110]`.

## Limites e questões em aberto

- O armazenamento intermediário `[EBP-0x48]` ainda precisa de reconstrução completa de sua inicialização e de todas as atribuições ao longo do frame.
- Não foi identificado, nesta etapa, um IID, nome de interface, coclass ou nome simbólico do método associado ao slot `+0x54`.
- O fato de `[EBP-0x110]` receber `[EBP-0x48]` não autoriza inferir a semântica do objeto.
- A origem e o conteúdo semântico da string BSTR em `[EBP-0x34]` continuam pendentes.
- Não há evidência aqui que conecte este receptor a locais homônimos de outros frames.

## Correções aplicáveis aos relatórios anteriores

1. AUD-342 identificou corretamente que o receptor é distinto da string em `[EBP-0x34]`, mas errou a notação do deslocamento: o operando é `[EBP-0x110]`, não `[EBP-0xF0]`.
2. Os acessos do receptor nos endereços `004D0E75`, `004D1046` e `004D1217` devem ser descritos com deslocamento `-0x110`.
3. O fluxo observado `[EBP-0x48] → [EBP-0x110]` deve substituir qualquer afirmação não demonstrada de inicialização direta por outro local.

## Próxima etapa prioritária — AUD-344

Reconstruir todas as leituras e gravações de `[EBP-0x48]` no frame `004D0750–004D1A90`; localizar a primeira atribuição válida, identificar os helpers/IAT imediatamente envolvidos e determinar se o valor é criado, copiado ou obtido de uma chamada de interface. Em paralelo, mapear a origem da string BSTR `[EBP-0x34]`. Manter separados o fluxo do receptor e o fluxo da string.

## Segurança

Análise estática somente. Nenhuma execução de `Sorteio.exe`, conexão/operação de banco, DML, alteração de registro, registro de ActiveX/OCX, build, deploy, merge ou promoção para `main` foi realizada.
