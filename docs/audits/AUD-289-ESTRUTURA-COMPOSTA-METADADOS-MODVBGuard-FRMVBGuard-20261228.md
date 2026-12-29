# AUD-289 — Estrutura composta de metadados do módulo modVBGuard/frmVBGuard

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário decompilado:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Continuação da AUD-288. Foi examinada a estrutura iniciada em `0040C598`, carregada no prólogo de `modVBGuard.Proc_16_0_4D89D0`, e comparada com os endereços-base carregados nos prólogos de outros procedimentos de `modVBGuard` e `frmVBGuard`.

## 2. Referência à estrutura principal

No prólogo de `004D89D0`, a instrução em `004D89FC` contém:

```text
C7 45 EC 98 C5 40 00
```

Ela grava o VA `0040C598` em variável local. A varredura DWORD absoluta encontrou essa referência em `004D89FC`; não foram encontradas outras referências diretas ao início `0040C598` no arquivo.

A estrutura principal começa com:
- `+00 = 00140026`;
- `+04 = 00000000`;
- `+08 = 004D9553`;
- `+0C = 004D9496`;
- `+10 = 00000000`;
- `+14 = 0040C5B0).

Em `0040C5B0` há contagem `0x0C`, seguida por 12 DWORDs de endereços de código, de `004D8A0E` a `004D948C`. Esses endereços ficam dentro da região de procedimentos do módulo de guard.

## 3. Subestruturas e procedimentos que as carregam

A estrutura principal contém ou referencia blocos menores que são carregados diretamente nos prólogos de outros procedimentos. As correspondências observadas são:

| Base carregada | Local da referência no código | Procedimento no inventário |
|---|---:|---|
| 0040C5E8 | 004D95A5 | `modVBGuard.Proc_16_1_4D9580` |
| 0040C5F8 | 004D9718 | `modVBGuard.Proc_16_2_4D96F0` |
| 0040C608 | 004D9B88 | `frmVBGuard.cmdEmail_Click` |
| 0040C630 | 004DA2D5 | `frmVBGuard.Proc_17_6_4DA2B0` |
| 0040C640 | 004DA655 | `frmVBGuard.cmdAcao_Click` |
| 0040C650 | 004DA785 | `frmVBGuard.SetProgrammerData` |
| 0040C660 | 004DA8C5 | `frmVBGuard.ErrDetails` |
| 0040C670 | 004DA985 | `frmVBGuard.cmdImprimir_Click` |
| 0040C678 | 004DAA15 | `frmVBGuard.Form_Load` |

Cada local contém uma instrução que carrega o endereço-base indicado para uma variável local. Isso conecta os blocos a procedimentos nomeados no inventário, não apenas a endereços próximos.

## 4. Exemplos dos campos das subestruturas

Os primeiros DWORDs de alguns blocos ilustram a variação de formato:

| Base | DWORDs iniciais |
|---|---|
| 0040C5E8 | `0008000E, 00000000, 004D96C0, 004D9694` |
| 0040C5F8 | `0008000E, 00000000, 004D9B28, 004D9ADE` |
| 0040C608 | `00100017, 004DA1A8, 004DA22D, 004DA1AF, 0040C620` |
| 0040C630 | `00040006, 00000000, 004DA606, 004DA5D6` |
| 0040C640 | `00080007, 004DA726, 004DA737, 004DA72D` |
| 0040C650 | `00080005, 004DA857, 00000000, 004DA85E` |
| 0040C660 | `00080005, 004DA920, 00000000, 004DA927` |
| 0040C670 | `00080001, 004DA9C8` |
| 0040C678 | `00080005, 004DAB84, 00000000, 004DAB8B` |

O bloco `0040C608` referencia `0040C620`; o endereço `0040C620` contém valores pequenos e um ponteiro para `004DA022`. A região prossegue até `0040C68C), com zeros finais. Em `0040C690` começa código, com bytes `FF 25 6C 11 40 00`, marcando a transição observada entre dados e stub.

## 5. Relação com a hipótese de metadados locais

A estrutura principal reúne:
- uma lista contada de 12 endereços de código;
- subestruturas referenciadas individualmente por procedimentos;
- campos pequenos variáveis;
- endereços de código pertencentes a `modVBGuard` e `frmVBGuard`.

Esse padrão é compatível com metadados de estado/controle de fluxo e tabelas auxiliares por procedimento, como as comparadas nas AUD-287/AUD-288. A semântica dos campos não está demonstrada; não se atribui o nome de tabela de eventos, vtable COM ou tabela de métodos.

A rotina `modVBGuard.Proc_16_0` também referencia `004185A8` em `004D8C92`, conforme AUD-285/AUD-286. A relação entre o bloco opaco de 49 bytes e esta estrutura de metadados permanece sem resolução.

## 6. Limites

1. A associação de `0040C598` a `modVBGuard.Proc_16_0` é sustentada pela instrução de carregamento no prólogo.
2. As subestruturas listadas são carregadas por procedimentos específicos conforme os locais e bytes registrados.
3. Os valores e endereços foram documentados sem atribuir semântica aos campos pequenos ou aos destinos internos.
4. A semelhança com estruturas de controle de fluxo não prova que se trate de metadados de exceção VB6, embora essa hipótese permaneça plausível.
5. Nenhum handler de evento, método COM ou comportamento runtime foi inferido apenas pela tabela.

## 7. Próxima sequência prioritária

- Comparar a estrutura `0040C598` com outros contêineres de módulos e formulários para separar o que é padrão global do que é específico de `modVBGuard/frmVBGuard`.
- Examinar os campos de cada subestrutura em seus procedimentos consumidores.
- Continuar a correlação dos slots indiretos sem converter valores compactados em VAs presumidos.

## 8. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
