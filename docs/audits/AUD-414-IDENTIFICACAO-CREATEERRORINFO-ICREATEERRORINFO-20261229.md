# AUD-414 — Identificação de CreateErrorInfo e contrato ICreateErrorInfo no runtime VB6

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** resolver estaticamente o IAT 0x66001A14 usado pelo helper 0x660D8351 e mapear as chamadas COM observadas.

## 1. Identidade do IAT

A tabela de imports PE de `MSVBVM60.DLL` 6.00.9782 identifica:

- IAT VA: `0x66001A14`
- DLL: `OLEAUT32.dll`
- Import: `CreateErrorInfo`
- Ordinal: `202`

A identificação foi feita por leitura estática da tabela de imports; nenhuma DLL foi carregada ou executada.

## 2. Mapeamento das chamadas de vtable em 0x660D8351

A rotina chama `CreateErrorInfo`, recebe o objeto de saída e executa chamadas nos seguintes offsets da vtable:

| Offset | Método ICreateErrorInfo | Argumento observado |
|---|---|---|
| +0x0C | SetGUID | endereço constante `0x6601AB38` |
| +0x10 | SetSource | DWORD em `[estrutura+4]` |
| +0x14 | SetDescription | DWORD em `[estrutura+8]` |
| +0x18 | SetHelpFile | DWORD em `[estrutura+0x0C]` |
| +0x1C | SetHelpContext | DWORD em `[estrutura+0x10]` |
| +0x00 | QueryInterface | IID em `0x660309A0`; ponteiro de saída local |

Após QueryInterface, o fluxo libera o objeto retornado e depois libera o objeto ICreateErrorInfo original, usando Release em +0x08. A sequência de offsets coincide com a interface COM ICreateErrorInfo herdada de IUnknown.

## 3. Wrapper 0x660D8F25 e contexto TLS

A desmontagem observada em AUD-413 mostra que `0x660D8F25`:
1. Obtém, via `0x660CDE13`, um ponteiro para `TLS_context+0x78`.
2. Lê o DWORD em `[TLS_context+0x78+0x1C]` e preserva-o em ESI.
3. Passa o ponteiro do bloco a `0x660D8351`, que constrói/popula um objeto de informação de erro COM por `CreateErrorInfo`.
4. Chama `0x660CDE2E`, que zera `[TLS_context+0x10]` e limpa o bit 0 de WORD `[TLS_context+0x76]`.
5. Retorna em EAX o DWORD previamente capturado de `[TLS_context+0x78+0x1C]`.

A interpretação segura é que o helper cria/preenche uma representação COM de informação de erro a partir de campos do bloco TLS e devolve outro campo desse bloco. Não se atribui semântica adicional ao DWORD retornado.

## 4. Relação com __vbaResume e dispatcher

Esta descoberta caracteriza a preparação de informação de erro no runtime, mas não identifica por si só a tabela de destinos consultada por `__vbaResume(-1/-2)`. Também não prova que o DWORD retornado por `0x660D8F25` seja endereço de handler ou destino de retomada.

A constante de GUID em `0x6601AB38` e o IID em `0x660309A0` não foram decodificados nesta etapa. O contrato de `SetErrorInfo`/publicação no thread error object não foi demonstrado pelo trecho analisado; não afirmar que o objeto foi publicado ao chamador.

## 5. Próximas verificações

1. Decodificar os GUIDs em `0x6601AB38` e `0x660309A0`.
2. Identificar a origem e o ciclo de vida do bloco `TLS_context+0x78`.
3. Rastrear separadamente o caminho de publicação/consumo de IErrorInfo, se houver.
4. Retomar a correlação com as tabelas de destino do dispatcher sem presumir que informação COM de erro seja a própria tabela de Resume.

## 6. Limites de execução

- Apenas leitura estática da tabela PE e desmontagem da DLL candidata 6.00.9782.
- Nenhuma execução do `Sorteio.exe`, DLL ou OCX/ActiveX.
- Nenhuma conexão com banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
