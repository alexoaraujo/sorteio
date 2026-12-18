# REV32-BE — CoGetClassObject, seleção de provider e dispatch de serviço

Data: 2026-12-18  
Branch: `decompiler`  
Runtime: `MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## 1. Execução e cobertura

- Run: [#50228240353](https://github.com/alexoaraujo/sorteio/actions/runs/50228240353)
- Job: `focused-readback`, conclusão `success`
- Artefato: ID `17196985627`
- SHA-256 do ZIP: `30d55da8b6b1339be50e06398290efb76e2ad1d8e7484e71ff3b829247f0f4bf`
- Endereços dirigidos: 94
- Pseudocódigos: 93; um endereço interno `0x660C9B4` não foi reconhecido como entrada de função.
- Referências cruzadas: 669.

## 2. Factory COM — `0x6606FF18`

A função chama diretamente `CoGetClassObject(CLSID, context, class-context, IID, out)`. Ela mapeia HRESULTs de ativação/registro para códigos VB6:
- `REGDB_E_CLASSNOTREG` → `0x800A02C9`;
- `REGDB_E_IIDNOTREG` → `0x800A02CA`;
- `CO_E_DLLNOTFOUND` → `0x800A02CB`;
- `CO_E_APPNOTFOUND` → `0x800A02CC`;
- `CO_E_DllGetClassObject` → `0x800A02CD`;
- `CLASS_E_CLASSNOTAVAILABLE` → `0x800A02CE`;
- `CO_E_APPDIDNTREG` → `0x800A02CF`.

Quando necessário, recupera descrição/ProgID por `0x660714F7`, registra o erro e libera BSTR/recursos. Isso confirma que os objetos de origem usados pelo binder são obtidos por ativação COM, não por uma tabela local de callbacks.

## 3. Caller do dispatcher — `0x660B702C`

O caller:
- normaliza flags em `object+0xD4`;
- lê a connection string em `object+0xD8`;
- trata BSTR/ANSI conforme o formato;
- compara prefixos com os valores retornados por `0x660BA0E5(0/1)`;
- reconhece explicitamente o prefixo `ODBC;` e outro literal em `0x6602E240`;
- em provider suportado, chama `0x660C3FCD(object+0xEC, object, provider)`;
- traduz o erro retornado e atualiza flags de estado.

O caminho é sensível ao provider/connection string. A presença explícita de `ODBC;` confirma um ramo ODBC, mas o literal de provider em `0x6602E240` ainda precisa ser extraído para identificar o segundo formato.

## 4. Dispatcher de serviço — `0x660C3FCD`

A função chama `0x660BA943(object)` para selecionar a origem, depois chama `0x660C3E03` ou `0x660C3C49` para garantir o connection point adequado. Ela prepara três VARIANTs e seleciona uma das interfaces de origem guardadas em:
- `context+0x88`;
- `context+0x90`;
- `context+0x8C`;
- `context+0x94`.

Em seguida invoca o método de vtable `+0x58` da interface de origem, passando múltiplos VARIANTs, flags derivados de `object+0xD4`, e um argumento opcional. Portanto, o ponteiro guardado nos campos `+0x88..+0x94` é a interface de serviço/origem usada pelo dispatcher; os ponteiros IConnectionPoint temporários são liberados depois do Advise e não são os armazenados nesses campos.

## 5. Seleção de provider — `0x660BA943`

A rotina lê e atualiza bits de `object+0xD4`. Se a seleção ainda não foi calculada, compara a connection string `object+0xD8` com o prefixo `0x660BA0E5(1)`. Define flags em `object+0xD6` (bit 3 ou bit 2) conforme o resultado e retorna o bit 19 de `object+0xD4`.

Esse resultado escolhe qual origem de serviço (os caminhos C3C49/C3E03) será usada. A implementação de `0x660BA0E5` e o conteúdo do literal `0x6602E240` são os próximos pontos para identificar nominalmente os providers.

## 6. Correção importante no modelo do binder

O readback completo de `0x660C410F` mostra que:
- `piStack_18` é o IConnectionPoint temporário usado para Advise;
- `piStack_8` é a interface de serviço/origem obtida antes do QueryInterface;
- após Advise, o runtime libera `piStack_18` e guarda `piStack_8` em `context+0x88..+0x94`;
- `0x660C3FCD` chama o método `+0x58` sobre essa interface de serviço, não sobre o IConnectionPoint.

Assim, o binder faz Advise no evento e mantém separadamente a interface de serviço usada para operações. O par cookie/connection-point continua em `context+0x80..+0x9C`.

## 7. Testes, limites e estado

**PASS**
- 93/94 alvos com pseudocódigo; um endereço não era entrada de função;
- 669 referências cruzadas;
- `CoGetClassObject` confirmado;
- tratamento de erros de ativação COM mapeado;
- dispatcher +0x58 e seleção por connection string recuperados;
- distinção entre IConnectionPoint temporário e interface de serviço persistida confirmada.

**PENDENTE**
- conteúdo de `0x660BA0E5(0/1)` e literal `0x6602E240`;
- corpos `0x660B9E62`, `0x660B71F7`, `0x660EB0A6` para cleanup/erro;
- identificar CLSIDs/IIDs dos providers e o contrato do método vtable `+0x58`;
- resolver discrepância entre outgoing IID B0 e sink IID B2;
- confirmar se esse binder de provider está ligado ao Sorteio.exe ou é runtime genérico.

**NÃO EXECUTADO:** CoGetClassObject em runtime, ativação COM, conexão SQL, ODBC real, execução da DLL ou compilação VB6.

**Estado REV32-BE: PARCIAL; ativação COM e dispatch provider-aware confirmados.**

## 8. Próximo marco — REV32-BF

1. analisar `0x660BA0E5` e extrair o literal `0x6602E240`;
2. analisar `0x660B9E62`, `0x660B71F7` e `0x660EB0A6` (cleanup/erro);
3. mapear CLSIDs/IIDs e vtable dos providers;
4. recuperar callers de `0x660C3FCD` e contrato do método `+0x58`;
5. consolidar quais interfaces pertencem ao fluxo SQL/ADO e quais são apenas serviços auxiliares do runtime.
