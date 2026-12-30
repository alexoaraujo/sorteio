# AUD-416 — Confirmação de publicação via SetErrorInfo no helper CreateErrorInfo

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** reavaliar o fluxo de informação de erro COM após identificar estaticamente os imports OLEAUT32 e seus callsites.

## 1. Imports confirmados

A tabela de imports de `MSVBVM60.DLL` 6.00.9782 contém:
- `OLEAUT32!SetErrorInfo`, IAT VA `0x66001A04`;
- `OLEAUT32!GetErrorInfo`, IAT VA `0x66001A0C`;
- `OLEAUT32!CreateErrorInfo`, IAT VA `0x66001A14`.

## 2. Publicação no helper 0x660D8351

A desmontagem estática de `0x660D8351` mostra:
- `0x660D835A`: chama `CreateErrorInfo` com ponteiro de saída local;
- `0x660D8383`: `ICreateErrorInfo::SetGUID(GUID_NULL)`;
- `0x660D8391`, `0x660D839D`, `0x660D83A9`, `0x660D83B5`: SetSource, SetDescription, SetHelpFile e SetHelpContext;
- `0x660D83C7`: QueryInterface com `IID_IErrorInfo`;
- `0x660D83D2`: chama `OLEAUT32!SetErrorInfo`, tendo preparado na pilha o ponteiro de `IErrorInfo` e o DWORD reservado zero;
- `0x660D83D8–0x660D83DE`: libera a referência obtida por QueryInterface;
- `0x660D83E1–0x660D83E7`: libera a referência original de ICreateErrorInfo.

A ordem dos argumentos na pilha corresponde a `SetErrorInfo(0, pErrorInfo)`. Portanto, ao contrário da ressalva anterior de AUD-414/AUD-415, há evidência direta de publicação do objeto `IErrorInfo` no contexto COM da thread, quando `QueryInterface` tem sucesso. O HRESULT de `SetErrorInfo` não é testado no trecho observado; não se afirma que a publicação sempre tenha sucesso.

## 3. GetErrorInfo: caminho de consumo separado

A rotina iniciada em `0x660D82E9`:
- zera uma estrutura de oito DWORDs;
- chama `OLEAUT32!GetErrorInfo(0, &local)` em `0x660D8300`;
- se a chamada retorna sucesso e objeto não nulo, consulta métodos da interface para preencher quatro campos da estrutura;
- libera o objeto em `0x660D8346`.

Esse caminho é consistente com consumo/extração de informações de erro COM, mas não foi demonstrado que seja o consumidor específico do handler VB6 de AUD-409, nem que se relacione à tabela de destinos de Resume.

## 4. Relação com o contexto TLS

AUD-413/AUD-414 mostram que `0x660D8F25` obtém um bloco via TLS, preserva o DWORD em `[block+0x1C]`, chama o helper de construção de erro e limpa campos do contexto antes de retornar. Com AUD-416, o helper chamado efetivamente tenta publicar `IErrorInfo` por `SetErrorInfo`.

A interpretação do DWORD retornado por `0x660D8F25`, a origem de cada campo do bloco e a relação desse bloco com os destinos de `__vbaResume(-1/-2)` continuam não resolvidas.

## 5. Correção de conclusão anterior

A frase de AUD-414/AUD-415 de que não havia chamada `SetErrorInfo` no trecho analisado fica superada por esta inspeção ampliada: a chamada está em `0x660D83D2), dentro do helper `0x660D8351`. O relatório anterior registrou apenas a região parcial de desmontagem; este relatório documenta a correção com o callsite exato.

## 6. Limites e segurança

- Análise estática de imports e desmontagem x86 da DLL; nenhuma DLL foi carregada ou executada.
- Não foi executado o `Sorteio.exe`, OCX/ActiveX ou código VB6.
- Nenhuma conexão com banco, procedure SQL ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
