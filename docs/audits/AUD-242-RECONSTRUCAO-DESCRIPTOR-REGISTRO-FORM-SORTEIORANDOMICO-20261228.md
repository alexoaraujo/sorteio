# AUD-242 — Descriptor e registro de módulo de frmSorteioRandomico

Data: 2026-12-28

## Integridade do binário

- Arquivo: `Sorteio.exe`
- Tamanho: 909.312 bytes
- SHA-256: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`
- Formato: PE32 x86
- ImageBase: `0x00400000`

## 1. Descriptor em 0x0040CDF0

Dump estático dos primeiros 0x50 bytes:

| Offset | Valor |
|---|---:|
| +0x00 | 0x00100001 |
| +0x04 | 0x00417D20 |
| +0x08 | 0 |
| +0x0C / +0x10 | 0xFFFFFFFF |
| +0x14 | 0 |
| +0x18 | 0x00418074 |
| +0x1C | 0x004DC01C |
| +0x20 | 1 |
| +0x24 | 0x0040CE28 |
| +0x28 / +0x2C / +0x30 | 0 |
| +0x34 | 0x0040CE28 |
| +0x38 | 1 |
| +0x3C | 7 |
| +0x40 | 0x00423070 |
| +0x44 | 7 |
| +0x48 | 0x00423024 |
| +0x4C | 7 |

O descriptor é metadado estático de módulo/formulário. O campo +0x18 aponta para a região de registro em `0x00418074`; +0x1C aponta para o bloco global associado em `0x004DC01C`. Esses campos não são ponteiros de instância viva.

## 2. Registro de módulo em 0x0041805C

Campos observados:

- +0x00 = `0x0041837C`: nome ANSI do módulo `frmSorteioRandomico`.
- +0x04 = `0x31`: valor numérico de metadata, sem semântica conclusiva.
- +0x08 = `0x00418194`.
- +0x0C = `0x0000FFFF`.
- +0x10 = `0x00018083`.
- +0x18 = `0x0040CDF0`: descriptor.
- +0x20 = `0x004188C0`: pool compartilhado de nomes/procedimentos.
- +0x28 = `0x004DC024`: campo escalar, não instância.

A região iniciada em `0x00418074` prossegue com ponteiros e contadores de metadata; inclui `0x004DC01C`, `0x00418390`, `0x0040E73C` e estruturas adicionais. Não foi possível estabelecer o limite exato de cada subestrutura nem rotular todos os campos sem parser VB6 validado.

## 3. Referências cruzadas

Busca por ponteiros absolutos no código PE:

| Alvo | Ocorrências no .text | Observação |
|---|---:|---|
| `0x0040CDF0` | 0 | Duas ocorrências no arquivo, ambas em dados/metadata: self-reference e registro `0x00418074`. |
| `0x0041805C` | 0 | Nenhuma referência absoluta no .text. |
| `0x004DC01C` | 0 | Uma ocorrência no descriptor, em +0x1C. |
| `0x0041837C` | 0 | Uma ocorrência no registro, como ponteiro do nome. |
| `0x0042C0F0` | 0 | String/caption de recurso distinta do nome ANSI do módulo. |
| `0x0040CE28` | 0 | Referências internas do descriptor/estrutura de imports MAPI, conforme AUD-237. |

A ausência de referências absolutas no .text não exclui carregamento indireto pelo runtime VB6, tabelas relativas ou inicialização genérica.

## 4. Comparação com descriptor de modVBGuard

O descriptor `0x0040E73C` tem estrutura inicial semelhante (assinatura/flags, ponteiros de registro e bloco global), mas contém valores distintos e metadata de controles/GUIDs documentados em AUD-228. A semelhança confirma uma família de descriptors; não permite atribuir a mesma semântica a todos os offsets nem deduzir a instância de `frmSorteioRandomico`.

## 5. Conclusões e limites

1. `0x0040CDF0` é descriptor estático associado ao módulo `frmSorteioRandomico`.
2. `0x0041805C` é registro de módulo; `0x00418074` é a região referenciada pelo descriptor em +0x18.
3. `0x004DC01C` é bloco global associado; `0x004DC024` é campo escalar dentro do contexto, já classificado em AUD-234/235.
4. Não há ponteiro de instância viva identificado nesses campos.
5. Não foi encontrada sequência `push 0x0040CDF0; call __vbaNew2`; portanto não atribuir ao formulário o mecanismo lazy de classe usado por modVBGuard.
6. A instância que recebe o timer e sua vtable permanecem não resolvidas; slot `+0x7A8` continua pendente.

## 6. Errata — busca da cadeia de chamadas direta

Busca adicional por instruções CALL rel32 cujo destino fosse exatamente:

- `0x004B6CC4` — `Form_Load`
- `0x004B9E10` — `tmrSorteio_Timer`
- `0x004B6F90` — `Form_Unload`
- `0x004B0420` — evento de cancelamento

Nenhum CALL rel32 direto foi encontrado no .text para esses quatro endereços. O resultado é compatível com dispatch/eventos pelo runtime VB6 e chamadas indiretas/virtuais; não demonstra ausência de execução desses handlers. A cadeia de carregamento deverá ser rastreada a partir dos thunks e tabelas de eventos do runtime, sem presumir callsite direto.

## Segurança

Somente leitura e desmontagem estática. Nenhuma execução do aplicativo, DML, alteração de Registro, registro de OCX/ActiveX, build ou deployment.

## Próxima etapa

Investigar as rotinas genéricas de inicialização/carregamento de formulários VB6 e a cadeia de eventos que invoca `Form_Load` em `0x004B6CC4`, usando a estrutura de metadata como mapa. Se o carregamento não revelar endereço de instância estática, registrar que a instância é materializada pelo runtime e requer resolução dinâmica em ambiente isolado sem conexão de produção; não iniciar esse runtime sem aprovação específica.
