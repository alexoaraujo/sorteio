# Sonda Host LCID — Windows x86

## Objetivo
O protótipo instala breakpoints temporários em memória na MSVBVM60.DLL:
- RVA 0x4E94: gravação do Host LCID.
- RVA 0xCCCF4: ponto após MOV EAX,[0x6610E6A0] no getter ordinal #624; EAX contém o retorno.

## Compilação
No Developer Command Prompt x86:
```bat
cl /nologo /W4 /EHsc sonda_lcid_win32.cpp
```

## Execução
1. Inicie Sorteio.exe em VM/cópia de teste.
2. Obtenha o PID no Gerenciador de Tarefas.
3. Abra o prompt como administrador.
4. Execute sonda_lcid_win32.exe PID.
5. Acione o fluxo GeraSenhaMetaNEW e preserve toda a saída.

## Interpretação
- HOST_LCID_WRITE registra EAX e o DWORD em [EBP+1C] no ponto da gravação.
- RTC_GETHOSTLCID_RETURN registra EAX no retorno do getter #624.
- Compare com GetUserDefaultLCID() e GetSystemDefaultLCID() no mesmo Windows. Coincidência isolada não prova a origem; correlacione com argumento e pilha.
- A sonda não intercepta chamadas VB6 Format. Para validar 004DC188 será necessário capturar os Variants e resultados Format no chamador do EXE.

## Limitações
- Protótipo ainda não compilado nem executado neste ambiente.
- Exige processo x86 e permissões para DebugActiveProcess.
- Execute em ambiente descartável: o processo pode pausar durante eventos de depuração.
- Confirme os bytes e RVAs da DLL carregada antes de usar. Se houver falha, encerre a sonda e reinicie o alvo.
