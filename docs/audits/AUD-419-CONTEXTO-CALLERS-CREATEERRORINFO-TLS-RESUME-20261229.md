# AUD-419 — Contexto dos chamadores de CreateErrorInfo e separação do wrapper TLS

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Runtime:** MSVBVM60.DLL 6.00.9782

## 1. Objetivo e método

Foi feita desmontagem estática em torno dos CALLs relativos para `0x660D8351`, helper identificado em AUD-414/AUD-416 como construtor/preenchedor de `ICreateErrorInfo` com tentativa de publicação via `SetErrorInfo`.

A análise ficou limitada às instruções recuperadas em torno dos callsites. Não foi inferido nome de função para blocos cujo início/limite não estava provado. DLL não carregada nem executada.

## 2. Callers e condições observáveis

### 2.1 Callsite 0x660CA3F8

O fluxo:
- recebe HRESULT em `ESI` após chamada de método COM;
- testa HRESULT negativo;
- exige igualdade com `0x80020009`;
- só nesse caso prepara endereço local `[EBP-0x34]` e chama `0x660D8351`;
- em seguida passa a estrutura local a `0x6600E194` para limpeza.

Isto demonstra que esse chamador constrói/publica informação de erro COM em um ramo específico de HRESULT `0x80020009`. Não demonstra que o bloco local seja o subbloco TLS `TLS+0x78`.

### 2.2 Callsite 0x660CA85B

O fluxo anterior:
- examina campos de estado e o HRESULT armazenado;
- em um caminho específico, usa `TLS_context+0x78` e lê `[TLS_subblock+0x1C]`;
- chama `0x660CC5D6`, depois o helper de limpeza `0x660CDE2E`;
- em outro ramo, prepara uma estrutura local `[EBP-0x44]` e chama `0x660D8351`;
- limpa a estrutura local via `0x6600E194`.

O trecho mostra que uma rotina próxima usa tanto o subbloco TLS quanto o helper ErrorInfo, mas os caminhos são distintos no fluxo de controle mostrado. Não há base para afirmar que o objeto local passado em 0x660CA85B seja o mesmo bloco TLS.

### 2.3 Callsite 0x660CBC59

O fluxo:
- compara HRESULT com `0x80020009`;
- no ramo correspondente prepara `[EBP-0x2C]`;
- chama `0x660D8351`;
- recupera valor local e limpa a estrutura;
- segue com outra rotina de manutenção.

Assim como em 0x660CA3F8, a criação de ErrorInfo está condicionada a um HRESULT específico, não é uma operação incondicional de cada caminho.

### 2.4 Callsite 0x660D8421

A rotina local:
- zera uma estrutura de oito DWORDs em `[EBP-0x20..-0x4]`;
- transforma o argumento em um código HRESULT com prefixo `0x800A0000` quando aplicável;
- chama `0x660CDCE2` para preencher a estrutura;
- chama `0x660D8351` com a estrutura;
- limpa a estrutura e retorna o valor preservado.

Este é um caminho genérico de conversão de código em estrutura de informação de erro e tentativa de publicação. O nome semântico do chamador não foi atribuído.

### 2.5 Callsite 0x660DE2E1

O fluxo:
- prepara uma estrutura local iniciada em `[EBP-0x30]`;
- grava o argumento recebido em `[estrutura+0x1C]`;
- chama `0x660CDEEB` com a estrutura;
- chama `0x660D8351`;
- limpa a estrutura e retorna o valor preservado.

A gravação explícita em `[estrutura+0x1C]` confirma que esse campo é fornecido pelo chamador em pelo menos uma família de estruturas passadas ao helper ErrorInfo. Porém, isso não identifica o significado do DWORD nem prova que a estrutura seja o mesmo objeto de `TLS_context+0x78`.

## 3. Reavaliação da relação com Resume

Os resultados permitem refinar as conclusões anteriores:

1. `0x660D8351` é um helper geral de ErrorInfo, chamado por vários caminhos do runtime.
2. Alguns chamadores o invocam sob condições de HRESULT; outros convertem códigos/argumentos em uma estrutura local antes da chamada.
3. `0x660D8F25` permanece um wrapper separado: obtém `TLS+0x78`, lê seu DWORD `+0x1C`, chama ErrorInfo e limpa campos TLS.
4. O único CALL relativo candidato encontrado para `0x660D8F25` na seção `.text` é `0x660E40F6`, já ligado ao dispatcher usado no caminho alternativo de Resume.
5. Não foi demonstrado que os objetos locais dos demais chamadores sejam o subbloco TLS; tampouco que o DWORD `[TLS+0x78+0x1C]` seja endereço de destino ou índice da tabela de Resume.

## 4. Próxima prioridade técnica

Investigar o helper `0x660CDEEB` e a cadeia `0x660CDCE2`/estruturas locais para comparar layout e origem dos campos com `TLS+0x78`. Em paralelo, reconstruir os escritores do DWORD `[TLS+0x78+0x1C]` e do contexto usado por `0x660E4038`/`0x660E4063`. A comparação deve usar identidade de ponteiro e offsets efetivamente provados, não apenas coincidência de tamanho ou função aparente.

## 5. Limites e segurança

- Desmontagem estática de trechos da DLL 6.00.9782.
- Os callsites foram observados; nomes/limites completos de várias funções ainda não foram estabelecidos.
- Nenhuma execução ou carregamento de Sorteio.exe, MSVBVM60.DLL ou OCX/ActiveX.
- Nenhuma conexão com banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
