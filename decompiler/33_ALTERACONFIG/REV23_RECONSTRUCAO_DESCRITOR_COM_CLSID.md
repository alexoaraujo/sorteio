# REV23 — reconstrução do descritor COM e identificação do CLSID

Data: 2026-12-17  
Branch: `decompiler`  
Binário: `decompiler/sorteio_original/Sorteio.exe`  
SHA-blob Git: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
Método: leitura dos bytes PE em base64 via GitHub, sem execução do executável.

## 1. Resultado executivo

**A coclasse do objeto criado no Main foi identificada estruturalmente como ADO Connection.** O descritor aponta para a interface `_Connection`; o código também usa o contrato de chamadas `Connection15`, cujos slots relevantes coincidem com o prefixo de `_Connection`.

- CLSID em VA `0x00419644`: `00000514-0000-0010-8000-00AA006D2EA4`.
- Descritor passado ao `__vbaNew2`: VA `0x00419654`.
- O DWORD no deslocamento `+4` do descritor contém `0x00419644`, ponteiro para o CLSID.
- IID passado aos checks HRESULT: VA `0x00418F44`, IID `00000515-0000-0010-8000-00AA006D2EA4` (`Connection15`).
- A TypeLib ADO 2.5 registra CLSID `00000514-...` para coclasse `Connection` e IID `00000515-...` para interface `Connection15`.

Isso fecha a ligação descritor -> CLSID -> coclasse, em conjunto com o uso da interface Connection15 nos calls do Main.

## 2. Mapeamento PE validado

Cabeçalho PE:
- ImageBase: `0x00400000`;
- máquina: PE32 / i386;
- seção `.text`: RVA `0x1000`, VirtualSize `895816`, PointerToRawData `0x1000`, SizeOfRawData `897024`;
- seção `.data`: RVA `0xDC000`, PointerToRawData `0xDC000`.

Como `.text` tem RVA inicial e offset raw iguais, para os endereços analisados:
`file_offset = VA - ImageBase`.

| VA | RVA | Seção | Offset físico |
|---|---:|---|---:|
| `0x00419644` | `0x19644` | .text | `0x19644` |
| `0x00419654` | `0x19654` | .text | `0x19654` |
| `0x00418F44` | `0x18F44` | .text | `0x18F44` |
| `0x004ACCBE` | `0xACCBE` | .text | `0xACCBE` |

Os espaços na notação hexadecimal da última linha são apenas separadores visuais: o valor correto é `0xACCBE`.

## 3. Bytes da coclasse e do descritor

Dump hexadecimal a partir de VA `0x00419644`:

```text
14 05 00 00 00 00 10 00 80 00 00 AA 00 6D 2E A4
00 00 00 00 44 96 41 00 B4 8E 41 00 94 8E 41 00
6C 62 6C 41 76 69 73 6F ...
```

Os primeiros 16 bytes formam um GUID em representação little-endian:
- Data1 = `0x00000514`;
- Data2 = `0x0000`;
- Data3 = `0x0010`;
- Data4 = `80 00 00 AA 00 6D 2E A4`.

GUID normalizado:
`00000514-0000-0010-8000-00AA006D2EA4`.

O descritor começa em `0x00419654`:
- `+0x00`: DWORD zero;
- `+0x04`: DWORD `0x00419644`, ponteiro para o GUID/CLSID;
- `+0x08`: DWORD `0x00418EB4`, ponteiro para o IID `_Connection`;
- `+0x0C`: DWORD `0x00418E94`, ponteiro para metadados cujo layout integral ainda não foi identificado;
- campos posteriores contêm bytes associados aos metadados/nomes do objeto; sua semântica completa ainda não foi estabelecida.

O ponteiro em `+4` é o vínculo estrutural que faltava entre o argumento passado ao helper VB6 e o CLSID.

## 4. Callsite no Main

Bytes originais em VA `0x004ACCB4`:

```asm
004ACCB4  68 A8 C0 4D 00       push 004DC0A8
004ACCB9  68 54 96 41 00       push 00419654
004ACCBE  FF 15 9C 12 40 00    call dword ptr [0040129C]
```

A chamada é o ponto de criação condicional do objeto global `0x004DC0A8`. O ponteiro `0x00419654` é passado ao helper `__vbaNew2`, conforme identificação da IAT já estabelecida na desmontagem. A estrutura referenciada começa por um DWORD nulo e contém em +4 o ponteiro para o CLSID.

A seguir, o Main copia a referência global para variável local, chama `IniVarConexao` e executa os quatro membros ADO mapeados:
- Provider put;
- ConnectionString put;
- Open;
- State get.

## 5. IID e CLSID: associação final

| Tipo | VA | GUID | Identidade |
|---|---|---|---|
| CLSID | `0x00419644` | `00000514-0000-0010-8000-00AA006D2EA4` | Coclasse ADO `Connection` |
| IID | `0x00418F44` | `00000515-0000-0010-8000-00AA006D2EA4` | Interface `Connection15` |

A TypeLib ADO 2.5 confirma o CLSID da coclasse `Connection`, o IID `_Connection` apontado pelo descritor e o IID `Connection15` associado aos metadados das chamadas. Os contratos `_Connection` e `Connection15` compartilham o prefixo de slots usado no Main (`ConnectionString`, `Open`, `Provider`, `State`). A coclasse deixa de ser apenas candidata: o CLSID está presente na estrutura apontada pelo descritor efetivamente passado ao helper de criação.

## 6. Rastreamento do objeto global

O endereço `0x004DC0A8` está inicialmente zerado na imagem PE, coerente com o teste de nulo feito no Main. O callsite de criação passa esse global ao helper junto ao descritor. A imagem estática não contém o valor runtime do ponteiro COM, pois ele só será escrito na execução.

A varredura de referências absolutas encontra o global em múltiplos procedimentos, incluindo a sequência do Main e outros consumidores. Isso sustenta que o objeto é reutilizado por várias rotinas, mas a varredura de referências por si só não reconstrói todos os caminhos de ownership, AddRef/Release ou lifetime.

## 7. Correção de interpretação anterior

Uma leitura intermediária usou incorretamente a conversão de RVA para offset raw na seção `.text`, deslocando o dump e interpretando bytes de outra região como strings. A conversão correta é:
`raw = PointerToRawData + (RVA - Section.VirtualAddress)`.
Como ambos os campos da seção `.text` começam em `0x1000`, o offset do arquivo para VA `0x00419644` é `0x19644`, não `0x1A644`.

A interpretação anterior de que `0x00419654` seria apenas um endereço de string está revogada. O endereço é o início do descritor; o CLSID está em `0x00419644`, apontado pelo DWORD em descritor +4.

## 8. Estado atualizado

| Questão | Estado |
|---|---|
| IID de Connection15 | Confirmado |
| CLSID ADO Connection | Confirmado por bytes originais |
| Ponteiro descritor +4 -> CLSID | Confirmado |
| Callsite Main -> __vbaNew2 com descritor | Confirmado |
| Global alvo da criação | Confirmado: `0x004DC0A8` |
| Semântica de todos os campos do descritor | Parcial |
| Ownership/AddRef/Release/lifetime | Pendente |
| Compatibilidade operacional Provider/ConnectionString | Não testada |
| Conexão SQL real | Não testada |

## 9. Próxima etapa P0

1. Identificar os campos `+8`, `+0xC` e demais membros do descritor por comparação com outros descritores de objetos COM no mesmo PE.
2. Decodificar o contrato do helper `__vbaNew2` chamado pela IAT `0x0040129C`, confirmando o tratamento do CLSID e do ponteiro global.
3. Rastrear os usos de `0x004DC0A8` em todos os procedimentos e identificar chamadas de cleanup / Release.
4. Verificar a relação com `conBingo` do DataEnvironment sem assumir identidade de instância.
5. Manter qualquer teste operacional em ambiente isolado, sem banco de produção.

## 10. Limites

Análise somente estática do PE e dos artefatos TypeLib. Nenhum executável foi iniciado; nenhum COM foi ativado; nenhuma configuração do Registro foi alterada; nenhuma conexão SQL foi tentada. Não foram extraídas nem publicadas credenciais.


## Adendo REV24 — refinamento do IID no descritor

A leitura do DWORD em `0x00419654 + 8` confirma o ponteiro `0x00418EB4`, cujo GUID é `00000550-0000-0010-8000-00AA006D2EA4` (`_Connection`). O IID `00000515-0000-0010-8000-00AA006D2EA4` (`Connection15`) está em `0x00418F44` e aparece na correlação dos calls/checks HRESULT, mas não é o IID apontado pelo campo +8 do descritor. A TypeLib ADO 2.5 mostra que `_Connection` e `Connection15` compartilham os slots usados pelo Main até `State`; `_Connection` ainda expõe `Cancel` no slot +0x90. Assim, não se deve rotular o campo +8 como Connection15.
