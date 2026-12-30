# Resultado da tentativa de registro COM — 2026-12-24

## Ação
Foi tentado registrar somente `D:\Program Files (x86)\Common Files\Designer\MSDE.DLL` com `C:\Windows\SysWOW64\regsvr32.exe`, em modo silencioso, usando o CLSID identificado no próprio binário. A chamada terminou com exit code 1 (runtime 4,59 s).

## Interpretação
O código diferente de zero significa que o registro não foi confirmado. Como a execução foi silenciosa, não há mensagem detalhada que permita distinguir entre falta de privilégio, falha de dependência ou erro interno. Não afirmar que o CLSID foi registrado e não repetir o registro sem diagnóstico.

## Próxima verificação
Consulta somente leitura preparada para:
- `HKCR\CLSID\{C0E45035-5775-11D0-B388-00A0C9055D8E}`
- `HKCR\CLSID\{3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}`
- TypeLib `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}`

A consulta aguarda execução no painel Desktop Commander.

## Segurança e preservação
- Nenhum registro manual foi criado.
- Não foi tentado registrar `MSDERUN.DLL`.
- Executável original e banco original preservados.
- Não iniciar o aplicativo nem conectar ao banco original até concluir os gates de compilação e testes.

## Estado
Registro COM: NÃO CONFIRMADO.
Build VB6: BLOQUEADO.
