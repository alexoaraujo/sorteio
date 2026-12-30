# AUD-486 — RASTREAMENTO DO RECEIVER E ARGUMENTOS DOS CALLSITES 0x37C

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: ad4d04889fc21e270fe201f08f874706c9da68bb

## 1. Objetivo

Examinar os bytes de instrucoes ao redor dos callsites `0047E02F`, `0049E8A5` e `004C090C`, identificando como o receiver e preparado e que outras chamadas virtuais ocorrem nos mesmos procedimentos.

## 2. Evidencia: frmProgramacao, 0049E8A5

Procedimento: `Proc_10_17_49E0A0`, formulario `frmProgramacao`.

O bloco prepara uma estrutura de 16 bytes em stack a partir dos locais `[EBP-0x80]` a `[EBP-0x74]`, incluindo o valor imediato `0x400B` no primeiro DWORD. Em seguida:

- `0049E897`: `push 0x8001000D`;
- `0049E89C`: carrega `[EBP+8]`;
- `0049E89F`: le o primeiro DWORD do objeto;
- `0049E8A4`: passa o endereco do objeto;
- `0049E8A5`: chama `[EAX+0x37C]`;
- `0049E8B0`: encaminha o retorno a `__vbaObjSet`;
- `0049E8B7`: encaminha o objeto resultante a `__vbaLateIdSt`.

No mesmo procedimento, o mesmo receiver `[EBP+8]` e usado em chamadas indiretas por `+0x3A8` em `0049E83F` e por `+0x38C` em `0049E90B`. Isso demonstra que `+0x37C` integra um conjunto de acessos virtuais sobre o objeto recebido pelo procedimento, nao uma chamada isolada a uma propriedade de negocio.

Os valores `0x8001000D`, `0x400B` e os deslocamentos vizinhos sao registrados como operandos/valores observados. Seus significados COM nao sao presumidos nesta auditoria.

## 3. Evidencia: frmSorteioRandomico, 004C090C

Procedimento: `Proc_15_23_4BF5E0`, formulario `frmSorteioRandomico`.

Antes do callsite, o codigo usa um objeto local em `[EBP-0xC8]`:

- `004C08B3` a `004C08C2`: carrega o objeto local e chama `[EAX+0x28]`;
- `004C08C5` e `004C08CC`: verifica o HRESULT retornado;
- `004C0903` a `004C090B`: carrega separadamente o receiver de `[EBP+8]`;
- `004C090C`: chama `[EDX+0x37C]`;
- `004C0917`: encaminha o retorno a `__vbaObjSet`.

Assim, o objeto local usado na chamada `+0x28` e o receiver de `+0x37C` ocupam locais distintos. A sequencia nao autoriza trata-los como o mesmo objeto.

## 4. Evidencia: frmConfigGeralRodada, 0047E02F

Procedimento: `Form_Activate`, endereco `0047D770`.

O trecho imediatamente anterior a `0047E02F` usa um objeto local em `[EBP-0xC8]` e chama `[EAX+0x28]`, com verificacao do HRESULT. Depois, o resultado e transferido para locais VARIANT; o codigo prepara os quatro DWORDs de uma estrutura de 16 bytes e chama `[EDX+0x37C]` com `[EBP+8]` como receiver e argumento imediato `0x2E`.

Esse padrao e estruturalmente semelhante ao contexto de `frmSorteioRandomico`: uma chamada de interface sobre um objeto local precede uma chamada distinta pelo receiver do procedimento. A semelhanca nao demonstra identidade de classe nem contrato comum.

## 5. Conclusoes

1. Nos tres callsites, o ponteiro usado como receiver e carregado de `[EBP+8]`, isto e, do primeiro argumento/slot de parametro do procedimento nativo.
2. No procedimento de `frmProgramacao`, esse receiver tambem recebe chamadas nos deslocamentos `+0x3A8` e `+0x38C`.
3. Nos trechos de `frmConfigGeralRodada` e `frmSorteioRandomico`, chamadas por `+0x28` usam um objeto local distinto de `[EBP+8]`.
4. A preparacao do receiver nao revela o seu tipo concreto: o parametro recebido nao pode ser associado ao controle combo apenas pelo nome do procedimento.
5. Os operandos imediatos e os deslocamentos permanecem sem contrato COM documentado. Nao se traduzem em DISPIDs ou nomes de propriedades sem evidencia de assinatura.
6. O rastreamento atual nao resolve a origem anterior do argumento `[EBP+8]`, que depende da rotina de despacho/chamada do runtime VB6.

## 6. Proxima etapa

Investigar as entradas dos procedimentos e os thunks de evento no inventario Ghidra, procurando xrefs/callers para `0047B960`, `0047BCB0`, `0047D770`, `0049E0A0` e `004BF5E0`. O objetivo e identificar o contrato de chamada e a origem do primeiro argumento sem executar o binario.

## 7. Integridade e seguranca

- Desmontagem estatica de arquivo PE.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
