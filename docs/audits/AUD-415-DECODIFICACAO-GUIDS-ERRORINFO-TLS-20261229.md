# AUD-415 — Decodificação dos GUIDs no caminho CreateErrorInfo

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** decodificar os dois endereços usados pela rotina 0x660D8351, corrigindo a incerteza registrada em AUD-414.

## 1. Método

Foram lidos 16 bytes nos endereços virtuais da imagem PE de `MSVBVM60.DLL` 6.00.9782, convertendo RVA para offset de arquivo. Não houve carregamento nem execução da DLL.

## 2. GUID em 0x6601AB38

Bytes observados: `00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00`.

Interpretação: `GUID_NULL` (`00000000-0000-0000-0000-000000000000`).

Esse endereço é passado à chamada de vtable +0x0C, identificada como `ICreateErrorInfo::SetGUID`. Portanto, o objeto de informação de erro é configurado com GUID nulo neste caminho.

## 3. IID em 0x660309A0

Bytes observados: `20 B1 F2 1C 7D 54 1B 10 8E 65 08 00 2B 2B D1 19`.

GUID interpretado em formato COM: `1CF2B120-547D-101B-8E65-08002B2BD119`, conhecido como IID_IErrorInfo.

A rotina passa esse IID a `QueryInterface` (+0x00) do objeto retornado por `CreateErrorInfo`. Isso confirma a consulta da interface `IErrorInfo`.

## 4. Implicação estritamente observável

Combinando AUD-413/AUD-414 e esta leitura:
- o runtime obtém um bloco de contexto associado a TLS;
- constrói um objeto `ICreateErrorInfo`;
- popula seus campos por SetGUID/SetSource/SetDescription/SetHelpFile/SetHelpContext;
- usa `GUID_NULL` como GUID;
- consulta `IErrorInfo` via QueryInterface;
- libera o objeto retornado e o objeto original por Release;
- limpa os campos TLS identificados em AUD-413.

No trecho desmontado não foi observada chamada a `SetErrorInfo` para publicar o objeto no thread error object. Não afirmar que este helper publica a informação de erro ao chamador. A rotina pode ser parte de uma limpeza/construção transitória de metadados, mas seu propósito completo não foi estabelecido.

## 5. Limites e próxima investigação

A origem e o ciclo de vida do bloco em `TLS_context+0x78` continuam em aberto. Também não foi demonstrado vínculo entre esse bloco e as tabelas de destino de `__vbaResume(-1/-2)`. A próxima etapa é rastrear os escritores/leitores dos offsets do bloco e o estado TLS ao redor dos helpers de Resume.

## 6. Segurança e escopo

- Apenas leitura estática da imagem PE e bytes da DLL candidata.
- Nenhuma execução do `Sorteio.exe`, DLL ou OCX/ActiveX.
- Nenhuma conexão com banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
