# AUD-58 — Diagnóstico COM x86 e dependências do Data Environment
Data: 2026-12-24

## Escopo
Complemento somente de leitura ao AUD-57. Foram consultadas as visões COM de 32 e 64 bits via Microsoft.Win32.RegistryKey, sem usar reg.exe e sem alterar o Registro.

## Resultado COM por arquitetura
- Na visão Registry32, CLSID runtime `{3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}` está registrado como `DERuntime Object`.
- O InprocServer32 desse runtime aponta para a cópia legada de `MSDERUN.DLL`.
- Essa cópia, a cópia em Common Files\Designer e a cópia de referência do projeto têm exatamente o mesmo SHA-256 `B49A5BDD1FD88DE34D807D68A8E18068EF906844D925D3A486F5BEA4A031EE84`, versão 6.00.8804, 136.192 bytes.
- TypeLib `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}` versão 1.0 está registrada nas duas visões e aponta para a mesma cópia runtime.
- CLSID designer `{C0E45035-5775-11D0-B388-00A0C9055D8E}` está ausente tanto em Registry32 quanto em Registry64.
- HKCU\Software\Microsoft\Visual Basic\6.0\Designers existe, mas contém três outros designers; a entrada Data Environment esperada não está presente.

## Dependências
- `MSDERUN.DEP` existe na mídia original H:\shared\DataEnv, mas não está presente no diretório instalado Common Files\Designer.
- O DEP lista `ComCat.dll` e `msado15.dll`.
- `ComCat.dll` x86 existe em Windows\SysWOW64.
- ADO x86 está instalado em Common Files\System\ado; CLSID `ADODB.Connection` e InprocServer32 estão registrados na visão Registry32 apontando para o `msado15.dll` x86.
- A TypeLib ADO presente no registro consultado é versão 2.5. A visão Registry64 também tem ADO registrado, apontando para o binário de 64 bits. Não se conclui incompatibilidade apenas pela ausência da subchave 2.8.

## Relação com a falha
O runtime DERuntime e sua TypeLib estão registrados e resolvem para um binário existente e hash-consistente. O registro que falta é especificamente o servidor COM do designer `MSDE.DLL` e sua entrada per-user em Designers. A falha do build corresponde ao CLSID designer ausente.

Uma tentativa anterior de SelfReg de `MSDE.DLL` via regsvr32 x86 terminou com exit code 1, sem diagnóstico detalhado. Não foi repetida. O usuário remoto atual não possui token administrativo elevado. Isso impede atribuir a falha definitivamente a privilégio versus erro interno/dependência.

## Estado e próxima etapa
- Runtime x86: registrado e consistente.
- ADO x86 / COMCAT x86: presentes; ADO Connection registrado.
- Designer MSDE: registro ausente; bloqueador confirmado.
- Reparo no host: não executado.
- Próximo passo seguro: executar o componente Data Environment pelo Setup oficial em ambiente isolado/snapshot ou sessão administrativa com backup verificável; verificar o resultado de SelfReg/AddRegData; preservar MSDERUN.DLL 6.00.8804; depois abrir o DSR e reconstruir o projeto em staging.
- Não criar CLSID manualmente, não executar novo regsvr32 às cegas e não fazer downgrade de runtime.
