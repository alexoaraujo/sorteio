# Auditoria estática da resolução ProgID — v41

Data: 2026-12-22  
Branch: `integration/p0-descriptor-clean-20261222`  
PR: #22 (Draft)  
Base binária: `MSVBVM60.DLL`, SHA-1 `794c35890febf980e4d86402a72bb58d83139110`

## Resumo consolidado

A origem imediata do ProgID foi rastreada até um argumento BSTR recebido por uma rotina de despacho COM. O texto concreto desse BSTR não está no PE estático e não foi obtido em runtime. O caminho de resolução é `CLSIDFromProgIDEx` com fallback `CLSIDFromProgID`.

## v37/v38 — resolver ProgID→CLSID

O readback v37/v38 identificou:

| Endereço | Resolução |
|---|---|
| `0x66001070` | `kernel32!GetModuleHandleA` |
| `0x660011F4` | `kernel32!GetProcAddress` |
| `0x66001954` | `ole32!CLSIDFromProgID` (fallback IAT) |
| `0x66019A24` | `ole32.dll` (ANSI) |
| `0x66019A10` | `CLSIDFromProgIDEx` (ANSI) |

O CFG limitado de `0x6607009A` mostra cache global em `0x66110930`, tentativa de `GetModuleHandleA("ole32.dll")`, resolução de `CLSIDFromProgIDEx` por `GetProcAddress`, e fallback para a IAT `ole32!CLSIDFromProgID` se o ponteiro permanecer nulo. A função selecionada é invocada com ponteiro de entrada em `[EBP+8]` e endereço de saída em `[EBP+0Ch]`.

- Run v37: `51191604396`, sucesso.
- Artefato v37: `17604310605`, SHA-256 `48c6c9561797ea4cbfb6d617e436b31ce5f206bbfaaecbffee4c654be04c4d03`.
- Run v38: `51192804724`, sucesso.
- Artefato v38: `17605100677`, SHA-256 `eebf1ee55f88261c235722ebcb8f8236302144d92d4290c47248505997e29bf9`.

A hipótese `CLSIDFromString` está descartada para esse caminho.

## v39 — handoff do argumento ProgID

- Run `51194059870`: sucesso.
- Artefato `17603737924`, SHA-256 `4e42943977b64493bb534cf05f9f4fafd184e6746a8c8fe74855385f766fb44b`.
- O relatório v39 foi baixado e parseado localmente.

O CFG candidato iniciado em `0x6606796A` alcança o callsite `0x66067B7E` com 202 instruções e 218 arestas. O callsite direto `0x66067B70` chama `0x66071147` após empilhar o local `[EBP-14h]` como primeiro argumento e o ESP corrente como segundo. O helper `0x66071147` chama `kernel32!WideCharToMultiByte` (IAT `0x66001224`) para uma operação auxiliar, mas no retorno carrega o primeiro argumento em EAX e executa `RET 8`. Em seguida, o chamador empilha esse EAX como terceiro argumento de `0x6605AA98`.

Assim, o helper é pass-through do primeiro argumento para a cadeia relevante; ele não é o produtor do texto ProgID. O local `[EBP-14h]` ainda precisava ter sua origem tipada.

## v40 — origem do BSTR na chamada de despacho

- Run `51194538651`: sucesso em todas as etapas, incluindo upload.
- Artefato `17605631102`, nome `sorteio-descriptor-provenance-v40`.
- SHA-256 declarado `bdf9a1814395d62a675cf1c1e2cc4e0c5cf9c9ac3085fe6e2353756fc870d602`.
- O ZIP foi baixado e `report_v40.json` parseado localmente.

Em `0x6606796A`, o wrapper prepara três VARIANTs e chama a função importada em `0x66001A10` três vezes. A chamada no endereço `0x660679AC` empilha:
- arg1: EBX, obtido de `[EBP+8]` (estrutura de parâmetros de despacho);
- arg2: índice 0;
- arg3: 8 (`VT_BSTR`);
- arg4: endereço de VARIANT local `[EBP-1Ch]`;
- arg5: `[EBP+10h]` (`UINT* puArgErr`).

O union BSTR desse VARIANT ocupa `[EBP-14h]` (offset +8). A rotina consulta seu comprimento pela IAT `0x660019D4` e compara com `0x27` (39). O mesmo valor é então encaminhado por `0x66071147` e `0x6605AA98` para `0x6605C3AC`, que o fornece ao resolver ProgID→CLSID.

As chamadas adjacentes recuperam um segundo BSTR no índice 1 (`VT_BSTR`) e um IDispatch no índice 2 (`VT_DISPATCH`). Eles são entradas separadas e não foram confundidos com o ProgID.

O cruzamento de IATs v40 identificou:
- `0x66001A10`: OLEAUT32 ordinal 28;
- `0x660019DC`: OLEAUT32 ordinal 8;
- `0x660019E0`: OLEAUT32 ordinal 9;
- `0x660019D4`: OLEAUT32 ordinal 7;
- `0x66001224`: `kernel32!WideCharToMultiByte`.

## v41 — crosswalk dos exports OLEAUT32

- Run `51194781270`: sucesso em todas as etapas.
- Artefato `17604981494`, SHA-256 `4a4683965edd692735a5ecd30861c9af0af694e857775c7efdee9c1b190d6a5d`.
- ZIP e `report_v41.json` baixados e parseados localmente.
- SHA-256 do `OLEAUT32.DLL` versionado: `baeb2f7c1b8be56738d34e1d1ddf8e0eebd3a633215dc1575e14656be38b939d`.

O crosswalk confirma ordinal 28 = `DispGetParam`, ordinal 8 = `VariantInit`, ordinal 9 = `VariantClear` e ordinal 7 = `SysStringLen`. Portanto, a identificação do produtor do BSTR como argumento de despacho COM está confirmada por IAT e export table do runtime versionado.

## v42 — referências estáticas ao wrapper de despacho

- Run `51195058626`: sucesso em todas as etapas.
- Artefato `17603808552`, SHA-256 `1431321fb5c6070dd72a5e39feab0ee0320d2e0d3857bbb9edb2249ec2fb3a95`.
- ZIP e `report_v42.json` baixados e parseados localmente.

A entrada `0x6606796A` possui um chamador direto rel32 conhecido em `0x6606773D`; a varredura de referências absolutas no `MSVBVM60.DLL` não encontrou ponteiros estáticos para a entrada. A ausência de referências absolutas não exclui dispatch indireto, registro em runtime ou referência em outro módulo. A próxima auditoria v43 examina a preparação dos argumentos no chamador `0x6606773D`.

## v43 — caller do wrapper

O validador `validate_v43.py` foi adicionado para recuperar CFG limitado e argumentos imediatamente anteriores à chamada `0x6606773D`. O CI do commit mais recente está em andamento; aguardar readback antes de promover qualquer interpretação.

## v43 — caller direto do wrapper de despacho

- Run `51195243100`: sucesso em todas as etapas.
- Artefato `17604594719`, SHA-256 `f2a8b5482a4954f28941ebae93976650a5e3375696015aa041baf9a8cbb07106`.
- ZIP e `report_v43.json` baixados e parseados localmente.

O único chamador direto de `0x6606796A` encontrado na auditoria v42 é `0x6606773D`. O CFG limitado do candidato `0x660675C2` alcança esse callsite (142 instruções/158 arestas). A sequência empilha `[EBP+28h]`, `[EBP+20h]` e `ESI`, antes da chamada. No mesmo candidato, `ESI` é carregado de `[EBP+1Ch]`, o slot de `DISPPARAMS*` no layout de `IDispatch::Invoke`.

## v44 — reconciliação ABI e correção de parâmetro

- Run `51195641213`: sucesso em todas as etapas.
- Artefato `17605996571`, SHA-256 `4fd1baf12b4cf996a0afe3d0714937c20defbc9347caa05937cba97e76dc9bda`.
- ZIP e `report_v44.json` baixados e parseados localmente.

O candidato `0x660675C2` tem nove slots de argumento no frame e `RET 24h`; os offsets observados correspondem à ABI `IDispatch::Invoke`: `this`, DISPID, REFIID, LCID, flags, DISPPARAMS*, VARIANT*, EXCEPINFO* e `UINT* puArgErr`. O chamador compara 16 bytes do REFIID com o conteúdo em `0x6601AB38` e delega por vtable slot `+18h` (`IDispatch::Invoke`).

O readback v44 mostrou os 16 bytes em `0x6601AB38` como todos zero. O campo booleano `matches_IID_NULL` no relatório v44 ficou falso porque o script usou uma representação incorreta de IID_NULL; v45 corrige a constante para o GUID all-zero e assertará a correspondência. A correção do parâmetro `DispGetParam` já foi aplicada em `validate_v40.py`: o quinto parâmetro é `UINT* puArgErr`, não `EXCEPINFO*`.

## v45 — comparação IID_NULL confirmada

- Run `51195830419`: sucesso em todas as etapas.
- Artefato `17605281725`, SHA-256 `d9fb19c2df6bb0ea58f5da20537e1e832eda316839ed627c6974f453c04722e9`.
- ZIP e `report_v45.json` baixados e parseados localmente.

Os 16 bytes em `0x6601AB38` são zero e decodificam para `IID_NULL` (`00000000-0000-0000-0000-000000000000`). O validador v45 corrigiu a comparação e obteve `matches_IID_NULL=true`. Com o layout de argumentos, `RET 24h` e a chamada delegada pelo slot `+18h`, a classificação de `0x660675C2` como implementação de `IDispatch::Invoke` está sustentada estaticamente.

## v46 — condição de despacho e DISPID

- Run `51196154428`: sucesso em todas as etapas.
- Artefato `17606430050`, SHA-256 `02716a6b2ab4edd232d95171b4be4b0a3820317c78311865e538b916f085c233`.
- ZIP e `report_v46.json` baixados e parseados localmente.

O wrapper `0x6606796A` é chamado pelo candidato `IDispatch::Invoke` `0x660675C2` apenas no ramo em que:
1. `[EBP+0Ch]` (DISPID) é igual a 7;
2. o bit 0 de `[EBP+18h]` está definido, isto é, `DISPATCH_METHOD`.

Nesse ramo, são encaminhados `DISPPARAMS*` original (`ESI=[EBP+1Ch]`), `pVarResult` (`[EBP+20h]`) e `puArgErr` (`[EBP+28h]`). O wrapper extrai `DISPPARAMS` índice 0 como `VT_BSTR` via `DispGetParam`. O nome semântico do método associado ao DISPID 7 não foi recuperado.

## v47 — referências do Invoke e do wrapper

- Run `51196456042`: sucesso em todas as etapas.
- Artefato `17604483297`, SHA-256 `983b9a992a7a920bd37b6f70109318676f2245fc566e57f9bbc2363d57be46e5`.
- ZIP e `report_v47.json` baixados e parseados localmente.

A função `0x660675C2` não possui chamadores `E8 rel32` encontrados, mas há uma referência absoluta à sua entrada no endereço `0x6601ACC8`. O wrapper `0x6606796A` tem o chamador direto `0x6606773D` e nenhuma referência absoluta identificada. O padrão é compatível com a entrada `Invoke` sendo publicada em uma vtable.

## v48 — tabela IDispatch candidata

- Run `51196653554`: sucesso em todas as etapas.
- Artefato `17606670860`, SHA-256 `6b0967c9c29ed467d69faad6791ebe9d29d676bd5ad341f37eb89aad41ae6749`.
- ZIP e `report_v48.json` baixados e parseados localmente.

A célula `0x6601ACC8` contém `0x660675C2`, e a base candidata da tabela é `0x6601ACB0` (offset `+18h`). Os sete ponteiros correspondem estruturalmente à ordem de vtable IDispatch: `660349A5`, `6604F380`, `6604F397`, `660653DC`, `66065440`, `66065AF8` e `660675C2`. A base `0x6601ACB0` tem uma referência em `0x66009AAD`.

## v49 — local de instalação da vtable

- Run `51196840230`: sucesso em todas as etapas.
- Artefato `17604219931`, SHA-256 `55d69c0d0c1b2f4b83349f0ae8f16b5a901dff5ffd2b9166510f0a8f65fd76c9`.
- ZIP e `report_v49.json` baixados e parseados localmente.

O local `0x66009AAD` é o imediato da instrução em `0x66009AAB`, bytes `C7 07 B0 AC 01 66`, que grava `0x6601ACB0` em `[EDI]`. A varredura encontrou 13 padrões candidatos de prólogo no intervalo, mas nenhum CFG limitado alcançou esse local. Assim, a instalação da tabela está provada por bytes; a entrada da função/construtor que contém a instrução ainda não está identificada.

O TypeLib `MSDERUN_TYPELIB_ORIGINAL.json` atualmente catalogado não lista membro com DISPID 7: os membros públicos de `_HDataEnvironment` observados usam DISPIDs `0A`, `0B`, `0C`, `0D` e `14`. Isso não exclui outro objeto/interface ou uma interface não catalogada; portanto, o nome semântico do DISPID 7 permanece desconhecido. A string `DataEnvironment_Initialize` encontrada no executável também não foi ligada a esse DISPID.

## v50 — decodificação do bloco instalador

O validador `validate_v50.py` foi adicionado para decodificar o bloco a partir de `0x66009AAB` e inspecionar a tabela adjacente em `0x6601ACA0`. CI/readback v50 ainda pendente.

## v50 — bloco instalador e interfaces adjacentes

- Run `51197070826`: sucesso em todas as etapas.
- Artefato `17606371033`, SHA-256 `c5c3e748bdd91e4645c87d54803290fa81052dc3c99c06970bd1f5de11f02ccf`.
- ZIP e `report_v50.json` baixados e parseados localmente.

O bloco em `0x66009AAB` grava a vtable IDispatch candidata em `[EDI]` e `0x6601ACA0` em `[EDI+4]`. Também grava tabelas em `ESI+0xDC`, `ESI`, `ESI+4`, `ESI+0C`, `ESI+10`, `ESI+14`, `ESI+18` e `ESI+1C`; uma tabela adicional em `ESI+0x78` aparece imediatamente antes. A tabela `0x6601ACA0` tem layout distinto e permanece sem classificação semântica.

## v51 — entrada do construtor e relação EDI/ESI

- Run `51197292144`: sucesso em todas as etapas.
- Artefato `17606312496`, SHA-256 `4c1e71682cd9f525b2caedf15821ab79080be2d075e2f6cc64832220da46b9d2`.
- ZIP e `report_v51.json` baixados e parseados localmente.

A sequência coerente inicia em `0x66009A5E`: `PUSH ESI; PUSH EDI; MOV ESI,ECX; CALL 0x66009740`; inicializa campos do objeto; em `0x66009A82` executa `LEA EDI,[ESI+84h]`; passa EDI em ECX ao helper `0x66009740`; instala `0x6601ACB0` em `[EDI]` e `0x6601ACA0` em `[EDI+4]`; retorna `EAX=ESI` e restaura EDI/ESI. A relação `EDI=ESI+84h` coincide exatamente com o ajuste inverso `this-84h` em `0x660675C2`.

Chamadores diretos conhecidos do construtor candidato: `0x660099FE`, `0x6604DE9C`, `0x660884E9` e `0x6608EB5F`. Isso sustenta que o `IDispatch::Invoke` examinado é uma interface em subobjeto do objeto inicializado por `0x66009A5E`. A identidade funcional do objeto e os contratos dos quatro chamadores continuam em análise.

## v52 — proveniência dos quatro chamadores

- Run `51197533366`: sucesso em todas as etapas.
- Artefato `17604734405`, SHA-256 `4f26d47107af6481d4ff76a951a4bee126bbc2d8224d3c92e598fab71953ecfc`.
- ZIP e `report_v52.json` baixados e parseados localmente.

O helper `0x66009740` recebe `this` em ECX, grava ponteiros de tabela em `[ECX]` e `[ECX+4]` e retorna. O construtor o chama tanto para o objeto-base quanto para o subobjeto `ESI+84h`.

Entre os quatro chamadores diretos, o caminho `0x660099FE` é o mais informativo: o candidato de função `0x6600993D` obtém um bloco com `HeapAlloc` (ainda pendente de cross-check v53), grava um DWORD de cabeçalho, avança o ponteiro em 4 e chama o construtor com `ECX` apontando para o início ajustado. Os chamadores `0x660884E9` e `0x6608EB5F` também têm padrão de inicialização em que preservam ESI e chamam o construtor; o chamador `0x6604DE9C` ainda não teve uma entrada de função delimitada por CFG.

## v53 — validação da alocação HeapAlloc

- Run `51197741825`: sucesso em todas as etapas.
- Artefato `17606161558`, SHA-256 `d0f1bd0b8352d2a350fbe21450190e7cb8a59220b0af572a8b7317397fe5f1f5`.
- ZIP e `report_v53.json` baixados e parseados localmente.

A IAT `0x660010D0` é `kernel32!HeapAlloc`. A rotina candidata `0x6600993D` aloca `0x104` bytes com flags `0x8` (`HEAP_ZERO_MEMORY`) usando o handle global em `0x6610E6C8`; grava o DWORD de cabeçalho e chama `0x66009A5E` com `ECX=EAX+4`. Os chamadores diretos de `0x6600993D` são `0x66009924` e `0x6603227F`.

## v54 — chamadores do alocador

- Run `51197976730`: auditoria e upload concluídos com sucesso.
- Artefato `17607305017`, SHA-256 `290c41c987523946988b70a74553410de1e7eb64720ec319d8a362ec9ccdb764`.
- ZIP e `report_v54.json` baixados e parseados localmente.

O alocador `0x6600993D` tem dois chamadores diretos:
- `0x66009924`, em rotina candidata a partir de `0x66009914`, que empilha quatro argumentos derivados de `[ESI+34h]`, `[ESI+0Ch]` e constantes zero;
- `0x6603227F`, em CFG candidato `0x66032156`, que chama antes `0x66032009` e depois empilha `[EBP+8]`, EBX, `&[EBP+14h]` e `1` para o alocador.

O segundo callsite está na região de código próxima do leitor serializado/selector, mas a auditoria não encontrou operandos diretos para `0x66031F20`, `0x660327D8` ou `0x66032855` dentro do CFG candidato. Portanto, a proximidade é evidência contextual, não prova de que o objeto alocado seja o mesmo receptor usado no caminho de descritor. A próxima etapa examina o corpo do alocador `0x6600993D`, o helper `0x66032009` e as referências de chamada entre eles.

## v55 — corpo do alocador e helper de descriptor

- Run `51198367926`: sucesso em todas as etapas após correção do resolvedor de IATs do auditor.
- Artefato `17607296015`, SHA-256 `fbb250f80b23150a71dd72c8a1abc70535e0e49f7b06c43ec9436da2e577604a`.
- ZIP e `report_v55.json` baixados e parseados localmente.

O corpo de `0x6600993D` é um wrapper de `0x660099B4`: encaminha quatro argumentos, recebe o objeto por `[EBP+10h]`, verifica `[obj+58h]`, chama AddRef pelo slot `+4`, define `[obj+A8h]=1` e ativa o bit 3 em `[obj+22h]`. O construtor/alocador efetivo é `0x660099B4`, que executa `HeapAlloc` e `0x66009A5E`.

O CFG de `0x66032009` alcança 130 instruções/130? arestas e chama `0x66054754` em vários ramos. Ele examina WORDs em `[EBX+2]`, compara `0x2E`, `0x2F` e `0x30`, e copia blocos para offsets como `EDI+44h` e `EAX+54h`. O nome semântico desse helper não está provado.

No caller `0x66032156`, a sequência confirmada é `0x66031F79` (parser/selector após a tabela) → `0x66032009` (transformação de campos) → `0x6600993D` (wrapper de alocação). Isso conecta a construção do objeto IDispatch ao caminho de processamento do selector/descritor; ainda não prova identidade com o campo `child+74h`.

A rotina `0x660099B4` também chama o slot 0 da interface em `[ESI+1Ch]` (`vtable 0x6601AB70`) com três argumentos após `this`. O contrato dessa interface e o destino do objeto criado estão sendo analisados em v56.

## v56 — interface de inicialização e pós-fluxo

- Run `51198696043`: sucesso em todas as etapas.
- Artefato `17606062370`, SHA-256 `911c01f9be77b5355241d6ec9f8f84d0f66d115aeb32c566f8260244b630fe32`.
- ZIP e `report_v56.json` baixados e parseados localmente.

A interface em `[ESI+1Ch]` usa vtable `0x6601AB70`, referenciada em `0x66009AEE`. Seus slots observados são `+00=66009BF6`, `+04=6600CB1A`, `+08=6604DF57`, `+0C=66048B4B`, `+10=66048B4B`, `+14=6604E94C`, `+18=6604E992`, `+1C=6604E99A`. Não é a vtable IDispatch e o nome da interface continua desconhecido.

O slot 0 (`0x66009BF6`) é chamado pelo alocador `0x660099B4` para inicializar o objeto recém-criado. O método guarda arg1 em `[ESI+10h]`, exige arg2 nulo, estabelece referências internas em `[ESI+60h]`, `[ESI+64h]` e `[ESI+C8h]`, e cria uma estrutura de 255 entradas em `[ESI+CCh]` por `0x66009C70` (tamanho calculado como `16 + 36*n`). Isso confirma uma etapa de inicialização interna, sem nome semântico.

No caller descriptor-adjacent `0x66032196`, o ponteiro de saída do alocador fica no slot `[EBP+14h]` e é encaminhado a `0x6600C9B4` e `0x660329D1`; o fluxo também consulta/atualiza `[EBX+80h]`. Ainda não há prova de que `[EBX+80h]` seja o campo `child+74h`: é necessário rastrear a origem/base de EBX e os contratos desses helpers.

## v57 — helpers pós-alocação e origem de EBX

- Run `51199149520`: auditoria e upload concluídos com sucesso.
- Artefato `17607081477`, SHA-256 `08142e04d7bc9ee5715382af30529e747a417e716824dddc016fa4e6a00db34a`.
- ZIP e `report_v57.json` baixados e parseados localmente.

O helper `0x66007FC4` aloca `0x434` bytes com `HeapAlloc`, flags `0x8`, guarda um argumento em `[obj+400h]` e zera campos `+424h`, `+428h`, `+42Ch`. No caminho descriptor-adjacent, seu retorno é gravado em `[EBX+80h]`. É uma estrutura diferente do objeto IDispatch de `0x104` bytes; não atribuir a mesma identidade.

`0x6600C9B4` manipula flags do objeto recebido (`[ESI+20h]`, `[ESI+21h]`) e executa chamadas auxiliares; seu contrato semântico ainda não foi nomeado. `0x660329D1` recebe quatro argumentos, consulta `[ESI+A0h]`, chama `0x66032BBD`/`0x66032C79` e grava resultados em offsets como `ESI+148h`.

Os chamadores diretos de `0x66032156` são `0x6604E7B3`, `0x660647DC` e `0x660685DA`. No chamador delimitado `0x66068595`, `EDI=ECX`, `EAX=[EDI+30h]` e o segundo argumento encaminhado a `0x66032156` é `[EAX+58h]`; esse valor torna-se EBX em `0x66032196`. Assim, `[EBX+80h]` é um campo de um objeto apontado por `[EAX+58h]`, não uma referência direta a `[EAX+74h]`. A equivalência com `child+74h` continua não provada.

## v58 — origem do objeto pai e comparação de offsets

- Run `51199454357`: sucesso em todas as etapas.
- Artefato `17607790825`, SHA-256 `f4c23ab8fa25d1ac3fffc79143897cf654623e8debfd0b24193d0cda164577ca`.
- ZIP e `report_v58.json` baixados e parseados localmente.

A rotina `0x66068595` usa `EDI=ECX`, lê `EAX=[EDI+30h]`, consulta `[EAX+34h]` e encaminha `[EAX+58h]` como arg2 para `0x66032156` (que vira EBX). Ela não possui referências absolutas encontradas para a entrada e não acessa `+74h` no CFG delimitado. Chamadores diretos de `0x66068595` incluem `0x6606865B`, `0x66068746`, `0x6606877A` e `0x660687B0`.

Os outros dois chamadores de `0x66032156` (`0x6604E7B3` e `0x660647DC`) ainda não têm entrada de função recuperada no intervalo de varredura. O resultado v58 confirma a cadeia de ponteiros `EDI -> [EDI+30h] -> [EAX+58h] -> EBX -> [EBX+80h]`, mas não demonstra equivalência com `child+74h`.

## v59 — chamadores internos de 66068595

- Run `51199712944`: sucesso em todas as etapas.
- Artefato `17607516116`, SHA-256 `cd1e34133b465e8370377cfb62289c0abddaf5efc535befbc575d28b189b8985`.
- ZIP e `report_v59.json` baixados e parseados localmente.

Dos quatro callsites diretos de `0x66068595`, três não tiveram CFG de caller recuperado (`0x6606865B`, `0x66068746`, `0x6606877A`). O callsite `0x660687B0` pertence ao candidato de função `0x660687A4`, que faz `EAX=[EBP+8]`, `ESI=EAX-14h`, `ECX=ESI` e chama `0x66068595`. Isso revela outro ajuste de subobjeto (`-14h`) na cadeia do objeto pai. Nenhum acesso `+74h` apareceu no CFG recuperado.

Os callsites `0x6604E7B3` e `0x660647DC` de `0x66032156` continuam sem candidato alcançável mesmo ampliando a busca para `0x1000` bytes. A ligação com `child+74h` permanece não demonstrada.

## v60 — vtable do wrapper de subobjeto +14h

- Run `51199964198`: auditoria e upload concluídos com sucesso.
- Artefato `17607462283`, SHA-256 `270a54147d5408365e9bc1cfda37e2009d55bff746b1379f479406cdec0358f1`.
- ZIP e `report_v60.json` baixados e parseados localmente.

A entrada `0x660687A4` tem 34 referências absolutas, todas em células que aparecem no offset `+30h` de tabelas candidatas com métodos vizinhos comuns. Uma tabela representativa começa em `0x6602818C`; a sequência inclui `6606873C` em `+28h`, `66068770` em `+2Ch`, `660687A4` em `+30h`, `66068854` em `+40h` e `660687E3` em `+50h`. Não foram encontrados chamadores diretos `E8 rel32` para `660687A4`, consistente com uso por vtable.

O wrapper `660687A4` recebe um ponteiro em `[EBP+8]`, ajusta `ESI=EAX-14h`, chama `66068595` e, se o resultado for zero, chama `66058D44` com `ESI` e o endereço do argumento original. O slot +30h e o ajuste -14h estão sustentados por bytes; a identidade da interface permanece desconhecida.

## v61 — métodos vizinhos e offsets do objeto pai

- Run `51200241721`: sucesso em todas as etapas.
- Artefato `17607147265`, SHA-256 `c52d6bcc1ed5f5299600bfd514abc5688ab83c3aad379364dc17807886f90ecc`.
- ZIP e `report_v61.json` baixados e parseados localmente.

A tabela candidata `0x6602818C` contém 23 alvos de método únicos. O slot `+40h` aponta para `0x66068854`; sua listagem linear termina em `RET 10h` em `0x6606886D`, após um wrapper que ajusta `this-10h` e chama `0x66097ACE`.

O CFG v61, porém, reportou instruções adicionais em `0x66068884`/`0x66068887` (`MOV EAX,[EAX+58h]`; `MOV EAX,[EAX+74h]`) após o RET da listagem linear. Esse resultado é suspeito e não será tratado como acesso pertencente ao método até validação com uma travessia que interrompa explicitamente em RET. O validador v62 foi criado para resolver essa ambiguidade.

## v62 — correção do CFG e revalidação dos limites de função

- Run `51200929191`: sucesso em todas as etapas.
- Artefato `17607870951`, SHA-256 `4aff1d38b1a9dfbc152678948e7eae7c8bc0ae852f846554b64d05c3c53287d6`.
- ZIP e `report_v62.json` baixados e parseados localmente.

**Erratum importante:** a rotina `bounded_cfg_listing` usada nas revisões anteriores não interrompia a travessia ao encontrar `RET`. A implementação em `validate_v37.py` foi corrigida para terminar em `RET`, `INT3` e `UD2`; o validador v62 também recebeu terminação explícita. Por isso, alguns CFGs antigos atravessavam limites de função e atribuíam instruções à função errada.

Correções verificadas no relatório regenerado:
- `0x6600993D` é wrapper; o alocador real é `0x660099B4`. A IAT `0x660010D0=kernel32!HeapAlloc`, a reserva de `0x104` bytes e a chamada ao construtor `0x66009A5E` pertencem a `0x660099B4`.
- `0x66032156` é wrapper que chama `0x66032196` em `0x66032168`. O callsite `0x6603227F` está dentro da função `0x66032196`, não dentro de `0x66032156`. O CFG corrigido de `0x66032196` alcança esse callsite em 94 instruções/101 arestas.
- `0x66032196` chama `0x66031F79`, `0x66032009`, `0x660099B4` e `0x6600993D` em caminhos distintos. Assim, a ligação ao processamento do selector/descritor permanece, agora com a fronteira de função correta.
- O CFG corrigido de `0x66032156` termina em seu próprio `RET` (26 instruções); o pós-fluxo anteriormente atribuído a ele deve ser reatribuído a `0x66032196` e está sendo revalidado em v63.
- A tabela candidata `0x6602818C` tem 23 métodos; a travessia com RET mostra que o método `0x66068854` tem 8 instruções e não acessa `+74h`. O aparente acesso em `0x66068884/0x66068887` está após o RET e não pertence a esse método; não há call xref nem referência absoluta para `0x66068884`.

Portanto, o hit `+74h` de v61 está **retirado** como evidência do método da tabela. A equivalência de `[EBX+80h]` com `child+74h` continua não demonstrada.

## v63 — fluxo descriptor com entrada de função corrigida

- Run `51201543764`: sucesso em todas as etapas.
- Artefato `17606803884`, SHA-256 `ea94ff03c3cb2913ec582eb79482944f4721edca294121f0a318dc5a6c086f89`.
- ZIP e `report_v63.json` baixados e parseados localmente.

A rotina `0x66032156` é um wrapper de 26 instruções que chama `0x66032196` em `0x66032168`. O CFG corrigido de `0x66032196` contém 160 instruções/179 arestas e mostra a sequência de chamadas a `0x66050CA9`, `0x660099B4`, `0x66031F79`, `0x66032009`, `0x6600993D`, `0x66007FC4`, `0x6600C9B4` e `0x660329D1`.

O chamador `0x66068595` define `EAX=[EDI+30h]`, empilha `[EAX+58h]` como arg2 e `[EAX+2Ch]` como arg1 para `0x66032156`; o wrapper encaminha esses argumentos para `0x66032196`. Nessa função, `EBX=[EBP+0Ch]`, portanto `EBX` deriva de `[EAX+58h]`.

`0x66032196` usa `[EBP+14h]` como objeto/interface de entrada ou saída: se nulo, pode chamar `0x660099B4` diretamente; em outro caminho chama o wrapper `0x6600993D`. O ponteiro resultante é passado como arg3 para `0x660329D1` em `0x66032360`. Já o retorno de `0x66007FC4` (estrutura auxiliar de `0x434` bytes) é armazenado em `[EBX+80h]`. São objetos/caminhos distintos. Não há acesso `+74h` no CFG de `0x66032196`.

`0x660329D1` grava em `[ESI+148h]` o resultado de `0x66032C79`; a proveniência de ESI e o contrato de `0x66050CA9` ainda serão rastreados. A relação de qualquer um desses campos com `child+74h` não está provada.

## v64 — identificação do campo +74h e origem imediata do valor

- Run `51201934414`: sucesso em todas as etapas.
- Artefato `17608006673`, SHA-256 `4a9909bdd79306f76f8a1523cee3da5a3ed80d94a0f39c2d6608fcba4376346a`.
- ZIP e `report_v64.json` baixados e parseados localmente.

A travessia com RET da função `0x66032196` identifica o campo solicitado:
- `0x66032382`: `EAX=[EBP+14h]` (objeto/interface em processamento);
- `0x66032385`: testa `[EBX+74h]`;
- `0x66032389`: `EDI=[EAX+A0h]`;
- `0x66032391`: `EAX=[EDI+28h]`;
- `0x66032394`: grava `EAX` em `[EBX+74h]`, somente se o campo estava nulo.

A proveniência de EBX foi estabelecida em v63: `EBX=[EBP+0Ch]`, encaminhado como arg2 desde `[EAX+58h]` no chamador `0x66068595`. Portanto, o código inicializa o campo `+74h` do objeto apontado por essa cadeia. Se esse objeto é o `child` da nomenclatura do projeto, este é o ponto exato de escrita de `child+74h`.

A origem imediata do valor armazenado é o campo `+28h` do objeto apontado por `[objeto_em_[EBP+14h]+A0h]`. O helper `0x66031F79` também lê um `[ESI+74h]` em `0x66031F90`, mas é outro registrador/base e não deve ser confundido com `[EBX+74h]`.

Os CFGs ret-bounded de `0x66050CA9`, `0x660329D1` e `0x66032C79` foram capturados; `0x660329D1` grava um resultado em `[ESI+148h]`. A origem do subobjeto `[objeto+A0h]` e o significado de seu campo `+28h` ainda precisam ser resolvidos.

## v65 — construtor e vtable-base do objeto de dispatch

- Run `51202216685`: sucesso em todas as etapas.
- Artefato `17606644712`, SHA-256 `38a2a56b917382d73d8f4db91b947cac67b59f1bafd522b4a31b14494f7b48eb`.
- ZIP e `report_v65.json` baixados e parseados localmente.

A vtable-base do objeto retornado por `0x66009A5E` é `0x6601AC20`, referenciada em `0x66009AC4`. Entradas: `+00=6604F3AE`, `+04=66009D91`, `+08=6600CAC1`, `+0C=660653E8`, `+10=66065499`, `+14=660657F7`, `+18=66066E6F`, `+1C=66068516`, `+20..+34=6607F99D`, `+38=660471A1`, `+3C=66063CCA`.

As rotinas `0x66009BD3`, `0x66009BF6`, `0x66009C70`, `0x66009CF3`, `0x66009A5E` e `0x660099B4` não mostraram acessos diretos a `+A0h` ou `+28h` nos CFGs delimitados. Portanto, a origem de `[objeto+A0h]` não está no trecho de construção inicial auditado; pode ser populada por um método posterior ou o objeto passado em `[EBP+14h]` pode já estar inicializado.

## v66 — métodos da vtable-base e leitura de +A0h

- Run `51202424689`: sucesso em todas as etapas.
- Artefato `17608527125`, SHA-256 `c42b65e4d9ed4fdb4a2d19d5cb0f7f92b64d0c9b1bb4cfa9f7b5ec1d0e4d9f8a`.
- ZIP e `report_v66.json` baixados e parseados localmente.

Na vtable `0x6601AC20`, os métodos `0x66066E6F` (slot `+18h`) e `0x66068516` (slot `+1Ch`) leem `[obj+A0h]`; `0x66065499` e `0x660657F7` leem campos `+74h` em outros receivers. Nos métodos examinados, os hits de `+A0h` foram leituras, não encontramos uma escrita que inicialize esse campo.

O alocador `0x660099B4` chama também `0x66009AF7` (`0x66009A1D`) antes de `0x66009BD3` e do método virtual `0x66009BF6`. `0x66009AF7` não estava incluído na varredura v65 e é o próximo candidato de inicialização; `0x66009BD3` também chama `0x66009D59`, `0x6605A060`, `0x6605A1CF` e `0x6605A34C`.

## v67 — inicialização do subobjeto +A0h e origem de +28h

- Run `51202752623`: sucesso em todas as etapas.
- Artefato `17609180438`, SHA-256 `81f6557fd4742045769bd288e2c50306ad69b68380f5eb778c1dcbbc731e279a`.
- ZIP e `report_v67.json` baixados e parseados localmente.

O candidato de inicialização está no bloco `0x6605A1CF`:
- `0x6605A269`: `ECX=[EBP+10h]` (ponteiro do subobjeto recebido);
- `0x6605A26C`: testa `[EBX+A0h]`;
- `0x6605A275`: `EAX=&[EBX+A0h]`;
- `0x6605A27D`: se o campo estava nulo, grava `ECX` em `[EBX+A0h]`;
- `0x6605A280`: chama `0x66032876` com o subobjeto;
- `0x6605A2E6`: lê `[subobjeto+28h]`.

Isso fecha a relação de dados: `0x66032196` lê `[objeto+ A0h]`, obtém `[subobjeto+28h]` e grava o resultado em `[EBX+74h]`. O valor copiado para `child+74h` vem, portanto, do campo `+28h` do subobjeto associado ao objeto de dispatch.

`0x66009AF7` não inicializa `+A0h`; ele cria a tabela em `[objeto+108h]`. `0x66005887`, `0x6600964D`, `0x66009D59`, `0x6605A060` e `0x6605A34C` não apresentaram escrita direta em `+A0h` nos CFGs auditados.

Limite: `0x6605A1CF` começa com uma chamada a `0x66009BD3` e não contém prólogo EBP no endereço de início; a entrada real da função e a origem de EBX ainda precisam ser recuperadas. O validador v68 fará essa recuperação e inspecionará `0x66032876`.

## v68 — entrada real do inicializador e subobjeto +28h

O validador `validate_v68.py` vai recuperar a função que contém `0x6605A1CF`, determinar a proveniência de EBX e analisar `0x66032876` para esclarecer a estrutura apontada por `[objeto+A0h]`. CI/readback v68 pendente.

## Conclusão e limites

**Conclusão sustentada por v39/v40/v41/v42/v43/v44/v45/v46/v47/v48/v49/v50/v51/v52/v53/v54/v55/v56/v57/v58/v59/v60/v61/v62/v63/v64/v65/v66/v67, com correção de CFG registrada:** o ProgID consumido pela rotina de conversão CLSID é proveniente do argumento de despacho COM de índice 0, solicitado como `VT_BSTR` e armazenado no union de `VARIANT [EBP-1Ch]`. O valor textual concreto é externo ao PE e não está provado pelo exame estático.

Ainda não se prova:
- o texto real do ProgID numa execução concreta;
- que o ProgID seja o CLSID textual `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` do descritor startup;
- qual CLSID concreto resulta da chamada;
- que o objeto obtido por `CoGetClassObject` seja a mesma instância da cadeia descritor/`child+74h`;
- a identidade do receptor e o destino semântico do slot `+14h`.

Nenhum binário foi executado ou modificado. Nenhum BSTR de `IClassFactory2::RequestLicKey` foi lido, copiado, emitido ou reconstruído. Não foi criado gerador de senha/licença.

## Estado das frentes

- PR #22: Draft, aberta, sem merge; v39–v67 validados, com artefatos inspecionados; v68 aguardando CI/readback.
- PR #20: aberta, não mesclada; checks `unit-tests` e `qt-smoke` concluídos com sucesso no head consultado.
- PR #21: aberta, não mesclada; `static-scaffold-check` concluído com sucesso no head consultado.

CI verde valida apenas os testes/auditorias executados e não substitui revisão funcional ou aprovação humana.
