# ProbeInvokePartial — somente x86 isolado

Não registrar nem usar como provider. Em x86 Native Tools Command Prompt (MSVC) na pasta do probe:

    cl /nologo /EHsc /LD ProbeInvokeFixture.cpp oleaut32.lib uuid.lib /link /DEF:ProbeInvokeFixture.def /OUT:ProbeInvokeFixture.dll

Compilar ProbeInvokePartial.vbp em native code no VB6. DLL na pasta do EXE. Uma execução independente por modo 0..4, exemplo ProbeInvokePartial.exe 2. Log probe_invoke_N.txt. 0 sucesso BSTR; 1 E_FAIL VT_EMPTY; 2 E_FAIL VT_DISPATCH payload; 3 E_FAIL BSTR parcial; 4 DISP_E_EXCEPTION deferred. Modos 2/3 são anômalos e podem deixar alocação no processo de teste, não executar em loop ou em produção. LiveResult mede instâncias de payload, não refcount global; modo 3 requer instrumentação de heap/BSTR. Não alterar DLL de sistema nem concluir comportamento de ADODB.Field a partir deste fixture. Fontes preparadas, não compiladas ou executadas nesta revisão.