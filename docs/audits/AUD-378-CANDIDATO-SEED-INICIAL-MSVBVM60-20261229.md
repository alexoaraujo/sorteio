# AUD-378 — Candidato a seed inicial do estado RNG no MSVBVM60 6.00.9782

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**DLL:** MSVBVM60.DLL 6.00.9782, SHA-256 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E  
**Escopo:** registrar a gravação estática de 0x00050000 e delimitar o que ainda precisa ser correlacionado.

## 1. Observação binária

Busca estática no arquivo local encontrou, na seção .text:
- file offset 0x93EE;
- VA preferencial 0x660093EE;
- bytes no contexto decodificado: `mov dword ptr [esi+4], 0x50000`.

A instrução grava 0x00050000 no campo DWORD em +4 de um objeto apontado por ESI. Esse deslocamento coincide com o campo [state+4] lido e atualizado pelos helpers rtcRandomNext/rtcRandomize reconstruídos em AUD-376.

## 2. Classificação provisória

A coincidência de offset e o valor são compatíveis com a inicialização do estado RNG para 0x00050000. Entretanto, até concluir a desmontagem do bloco/função que contém 0x660093EE e correlacionar a origem de ESI com o objeto retornado pelo accessor 0x660DD32D, a classificação permanece **candidato forte, não prova de identidade do objeto**.

Não alterar ainda o construtor C#/Python para assumir esse valor automaticamente. O estado inicial segue explicitamente injetado. O valor 0x00050000 continua apenas como fixture de teste até a correlação do objeto.

## 3. Próximas verificações

1. Desmontar a função completa que contém 0x660093EE, identificando início, chamadas e todos os caminhos de saída.
2. Identificar a origem do objeto em ESI e comprovar que [ESI+4] é o mesmo campo apontado por rtcRandomNext/rtcRandomize.
3. Correlacionar a função com o ciclo de criação do contexto/thread acessado pelo helper 0x660DD32D.
4. Confirmar se a gravação ocorre uma vez por contexto ou em outro ciclo de vida.
5. Só então habilitar o estado inicial padrão em C# e Python e criar um vetor de teste de sequência completa com Timer controlado.

## 4. Segurança

Leitura estática de bytes e desmontagem offline. MSVBVM60.DLL e Sorteio.exe não foram executados nem carregados. Nenhum ActiveX foi registrado; nenhum banco foi conectado; nenhuma procedure/DML foi executada. Nenhum arquivo de main foi alterado.
