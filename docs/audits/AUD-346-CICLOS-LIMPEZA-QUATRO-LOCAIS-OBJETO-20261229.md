# AUD-346 — Ciclos repetidos de limpeza dos quatro locais de objeto — 2026-12-29

## Escopo

Continuação da análise estática de `main:Sorteio/Sorteio.exe`, no procedimento `004D0750–004D1A90`. Nenhuma execução do binário, acesso ao banco, alteração do executável ou operação de integração foi realizada.

Binário: 909.312 bytes; ImageBase `0x00400000`; SHA/blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

## 1. Cinco chamadas confirmadas de FreeObjList para o mesmo conjunto

A busca por chamadas `FF 15 58 10 40 00` no intervalo do procedimento encontrou oito referências à IAT `00401058`. A leitura dos argumentos separa cinco chamadas que fornecem a lista de quatro locais `[EBP-0x48]`, `[EBP-0x44]`, `[EBP-0x40]` e `[EBP-0x3C]`:

| Preparação da lista | Chamada | Contador | Locais fornecidos |
|---|---:|---:|---|
| `004D0B14` | `004D0B26` | 4 | -48, -44, -40, -3C |
| `004D0ECC` | `004D0EDE` | 4 | -48, -44, -40, -3C |
| `004D109D` | `004D10AF` | 4 | -48, -44, -40, -3C |
| `004D126E` | `004D1280` | 4 | -48, -44, -40, -3C |
| `004D1A16` | `004D1A28` | 4 | -48, -44, -40, -3C |

As ordens de preparação variam. Em `004D0B14` e `004D109D`, a ordem é -48, -44, -40, -3C; em `004D0ECC` e `004D1A16`, é -48, -44, -40, -3C via registradores diferentes; em `004D126E`, também são esses quatro endereços. A IAT está nominalmente resolvida em AUD-345 como `MSVBVM60.DLL!__vbaFreeObjList`.

## 2. Outras chamadas ao mesmo helper no mesmo frame

As demais referências à IAT no intervalo são:

- `004D0D08`: chamada de limpeza com contador 2, após preparação de `[EBP-0x40]` e `[EBP-0x3C]`.
- `004D1373`: chamada de limpeza com contador 2, também com dois endereços de locais.
- `004D19AD`: chamada de limpeza com contador 4, mas com outro conjunto de locais, não a lista -48/-44/-40/-3C.

Essas chamadas confirmam que o procedimento realiza ciclos de limpeza de listas de objetos em diferentes pontos do fluxo. Não se deve interpretar toda referência à IAT como liberação do mesmo conjunto.

## 3. Consequência para a hipótese de inicialização

A ocorrência de cinco chamadas de limpeza sobre o mesmo conjunto mostra que os quatro locais são reutilizados ao longo do procedimento e submetidos a limpeza em mais de um ponto de controle. Isso é compatível com blocos de execução/saída e com gerenciamento de referências temporárias pelo runtime VB.

Porém, uma chamada de `__vbaFreeObjList` não prova, isoladamente, que cada local contenha uma referência válida ou não nula. Tampouco identifica qual chamada anterior preencheu o local. O helper é de limpeza; não é evidência de produção do objeto.

## 4. Cadeia observada de EBP-48

As evidências anteriores continuam consistentes:

- `004D10DF`: endereço de `[EBP-0x48]` passado ao método COM por slot `+0x40`.
- `004D1135`: conteúdo de `[EBP-0x48]` copiado para `[EBP-0x110]`.
- `004D0D93` e `004D0F64`: cópias anteriores do local para `[EBP-0x110]`.
- `004D1280`: `[EBP-0x48]` incluído na lista de quatro locais passada a `__vbaFreeObjList`.

As referências por endereço em `004D09DB`, `004D0B14`, `004D0D3D`, `004D0F0E`, `004D109D`, `004D10DF`, `004D126E` e `004D1A16` indicam usos adicionais do local, mas não constituem, por si só, gravações de valor.

## 5. Limites

- Não foi demonstrada a primeira definição válida de `[EBP-0x48]`.
- Não foi provado que o método COM slot `+0x40` seja a origem do objeto.
- Não foram identificados IID, interface, coclass ou nome de método para esse slot.
- Não se conecta o objeto deste frame a locais homônimos de outros frames.
- `[EBP-0x34]` permanece trilha BSTR separada.

## Conclusão

O procedimento contém cinco ciclos de limpeza confirmados para o conjunto de quatro locais `[EBP-0x48]`, `[EBP-0x44]`, `[EBP-0x40]` e `[EBP-0x3C]`, além de outras limpezas de subconjuntos/listas distintas. A conclusão segura é que esses locais integram o gerenciamento de referências de objeto do runtime VB. A origem e a primeira inicialização do conteúdo de `[EBP-0x48]` continuam em aberto.

## Próxima sequência

AUD-347: mapear os produtores e consumidores imediatos dos quatro locais, incluindo os métodos COM nos slots `+0x40` e `+0x54`, e determinar se algum helper de runtime atribui valores por referência antes dos pontos de limpeza. Manter a análise restrita ao frame `004D0750`.
