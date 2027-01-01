# AUD-885 — Startup header, descriptor table e GUID do parser case-6
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`

## 1. Custódia dos binários

| Binário | SHA-256 | ImageBase |
|---|---|---:|
| `Sorteio.exe` | `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` | `0x00400000` |
| `MSVBVM60.DLL` bundled | `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` | `0x66000000` |

A análise usa os mesmos binários identificados em AUD-882/AUD-884. Não usa o MSVBVM60 de SysWOW64.

## 2. Entry do EXE e passagem do header

No EXE original, o stub em `0040CC20` contém `push 0040CEAC` antes da transferência para o runtime. O header VB5 começa em `0040CEAC`; seu campo DWORD em `+0x4C` contém `0040D8AC`.

No runtime:
- `6600357C` é a entrada `ThunRTMain`; lê o primeiro argumento em `[EBP+8]` para ESI e o publica em `6610E76C`.
- `660035D3` chama `66003634`, passando ESI (header) como primeiro argumento.
- `66003634` carrega EDI de `[EBP+8]`, grava o ponteiro em `[runtime_context+0x120]` e chama `6600386D` com esse header.
- `6600386D` chama `660079C3`; este chama `66007A6B`, que chama `66007BDA`.
- `66007BDA` chama `66007C30` para construir o objeto de contexto e depois chama diretamente `66008D68`, passando o header e o contexto recém-produzido.

Os rel32 e os argumentos foram conferidos no binário bundled. O fluxo é estático e condicionado aos gates de inicialização; não é afirmação de execução dinâmica bem-sucedida.

## 3. Criação do objeto de contexto e entrada em 66008D68

Em `66007C30`:
- solicita alocação de `0x114` bytes;
- inicializa o objeto por `66007D73`;
- instala a referência ao header em `[object+0x10]` (`66007CD5`);
- configura campos de estado/coleções e devolve o objeto pelo out-parameter em `66007D65–66007D69`.

Em `66007BDA`, o retorno é passado como segundo argumento para `66008D68`; o header original é o primeiro argumento. O corpo em `66008D68` confirma:
- `ESI = [EBP+8]` — header;
- `ECX = [EBP+0Ch]` — objeto de contexto;
- `[ECX+0x94] = [ESI+0x2C]`;
- `EBX = [ESI+0x4C]` — início da tabela de descritores;
- `[ESI+0x44]` e `[ESI+0x4C]` controlam contagem e iteração dos descritores.

Portanto, o argumento chamado de contexto em AUD-884 é um objeto alocado/inicializado por `66007C30` a partir do caminho de inicialização do header do EXE. Isso ainda não o identifica, por si só, como a instância COM pública do DataEnvironment.

## 4. Prova do registro 0040D8FC e do CLSID consultado

A tabela apontada pelo header em `0040CEAC+0x4C` começa em `0040D8AC`. São dez registros contíguos de `0x50` bytes. O segundo registro está em `0040D8FC`.

Campos do registro `0040D8FC`, decodificados a partir dos bytes do EXE:

| Offset | Valor | Interpretação limitada |
|---|---|---|
| `+0x00` | `0x50` | tamanho do registro |
| `+0x04` | `EE42864D-B17A-4963-A5C4-2B75BD3A2894` | GUID de registro |
| `+0x14` | GUID zero | segundo GUID |
| `+0x24` | `1` | índice/flag observado |
| `+0x28` | `6` | nibble de tipo 6 |
| `+0x2C` | `0` | campo observado |
| `+0x30` | `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` | CLSID armazenado no registro |
| `+0x40` | `0x3C9D` | campo observado |
| `+0x44` | `0` | contagem/flag observada |
| `+0x48` | `004283EC` | ponteiro VA no layout do EXE |
| `+0x4C` | `0x9C` | campo observado |

O hash SHA-256 dos primeiros `0x80` bytes do header em `0040CEAC` é `9ac20e49dff87dd4f9b2510095c522531dd6e56f708e809736e35be1e973df3e`.

## 5. Ligação do descritor à chave de lookup do case-6

Em `66008D68`, o loop usa EBX como ponteiro do registro e seleciona o nibble baixo de `[EBX+0x28]`. Para o registro `0040D8FC`, o tipo é 6. O bloco de despacho preserva EBX como ponteiro do registro e chama o slot `+0x30` do wrapper em `6601F900`, com EBX empilhado como argumento.

No parser `6606DF91`:
- o argumento de registro é recuperado em EBP após a chamada do construtor;
- `6606E001–6606E01C` copia os GUIDs de `[EBP+4]` e `[EBP+0x14]` para os campos do objeto filho;
- o ramo 6 em `6606E054` prepara `LEA EAX,[EBP+0x30]` e chama `6606DA5B` com categoria `0x20`;
- portanto, a chave de 16 bytes passada ao lookup é exatamente o campo `record+0x30`, isto é, o CLSID `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` do registro `0040D8FC`;
- o resultado é salvo em `child+0x74` e passado a `66008A7E` usando o mesmo objeto de contexto.

A correspondência do CLSID não é inferida por proximidade: resulta do ponteiro EBX do registro, do argumento de registro recuperado em EBP e do LEA do campo +30h usado como chave.

## 6. Conclusão atualizada

Fechada estaticamente a cadeia:

`EXE entry/header 0040CEAC -> descriptor table 0040D8AC -> record 0040D8FC (type 6) -> parser 6606DF91 -> key record+30h / CLSID -> lookup 6606DA5B (category 0x20) -> child+74h -> registration 66008A7E in context created by 66007C30`.

Isso confirma que o lookup case-6 consulta o CLSID literal armazenado em `0040D8FC+0x30`, e que o contexto passado à factory é o objeto de contexto criado no caminho de inicialização do header. Não prova que o registro encontrado seja uma instância COM pública específica, nem que o contexto seja semanticamente a instância pública do DataEnvironment. Também não prova execução dinâmica, novo callsite DSX, ou conclusão dos objetivos 6/7.

## 7. Próximos pontos

1. Determinar a semântica concreta do objeto de contexto criado em `66007C30` e o vínculo (se houver) com a instância COM pública.
2. Seguir o registro encontrado em `6606DA5B` até os consumidores posteriores, preservando os limites de identidade.
3. Validar o caminho de criação/registro de candidatos do tipo `0x20`, sem confundir o CLSID com o GUID de registro em `+0x04`.
4. Manter os 23 DSX pendentes e objetivos 6/7 abertos até evidência de callsite/execução adequada.


## 8. Verificação da recuperação do argumento de registro

A chamada indireta em `6601F900` é precedida por `push EBX`; EBX é o ponteiro do registro corrente do loop de `66008D68`. No método `6606DF91`, o argumento é encaminhado a `66050C2A` por `push EBX`. O construtor termina no caminho de sucesso/erro com `ret 4`, removendo exatamente esse argumento. Assim, em `6606DFB4`, após os quatro registradores salvos pelo método terem sido restaurados ao topo esperado, `mov EBP,[ESP+0x14]` recupera o argumento original do método, isto é, o ponteiro do registro. Isso confirma que o `LEA EAX,[EBP+0x30]` do case-6 endereça o campo +30h do registro, e não uma variável local independente.
