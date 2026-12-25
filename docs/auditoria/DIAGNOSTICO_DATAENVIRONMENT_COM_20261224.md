# Diagnóstico Data Environment / COM — 2026-12-24

## Escopo e preservação
Inspeção somente de leitura do projeto de staging em `D:\Ghidra_Loto\_build_validation_20261224\project`. O executável original `C:\loto\Sorteio.exe`, o Registro do Windows e o banco original não foram alterados durante a coleta destas evidências.

## Evidências
- `envJogoBingo.dsx`: 15.356 bytes; estrutura binária com strings UTF-16 de configuração, comandos ADO, consultas e procedimentos armazenados.
- `envJogoBingo.dsr` declara designer CLSID `{C0E45035-5775-11D0-B388-00A0C9055D8E}`.
- TypeLib registrado: `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}`, versão 1.0, Microsoft Data Environment Instance 1.0 (SP4).
- TypeLib aponta para caminho legado do `MSDERUN.DLL`, que existe.
- `MSDERUN.DLL` nas três localizações verificadas: 136.192 bytes, versão 6.00.8804, SHA256 `B49A5BDD1FD88DE34D807D68A8E18068EF906844D925D3A486F5BEA4A031EE84`.
- `MSDE.DLL`: versão 6.00.3005, 509.440 bytes, SHA256 `2BECFA27E398DB7A31E7664909F830A387DD4851ED71661CC6973D43768E74CC`, PE x86 (Machine 0x014C).
- Strings internas de `MSDE.DLL` identificam o designer CLSID, as subchaves `Implemented Categories` e `Instance CLSID`, além do GUID de instância `{3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}`.
- Extração da tabela PE de exports confirmou em `MSDE.DLL`: `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer`, `DllUnregisterServer`. `MSDERUN.DLL` também exporta essas funções.
- As quatro visões consultadas para o designer CLSID não continham a chave.
- Build VB6 falhou com: `Class {C0E45035-5775-11D0-B388-00A0C9055D8E} of control envJogoBingo was not a loaded control class.`

## Ação de registro
Foi preparada a chamada para registrar somente `D:\Program Files (x86)\Common Files\Designer\MSDE.DLL` com o registrador COM de 32 bits, seguida da verificação de CLSID/ProgID. A chamada aguarda execução no painel Desktop Commander; não declarar registro concluído até receber o resultado do dispositivo.

## Risco e limites
O registro COM altera o ambiente Windows compartilhado. Não registrar `MSDERUN.DLL` em separado enquanto a TypeLib/runtime existente não demonstrar necessidade. Não fabricar chaves COM. Após registro legítimo, repetir compilação somente no staging e inspecionar os logs; não iniciar o aplicativo nem conectar ao SQL Server.

## Estado
- Evidência binária DSX e PE: concluída.
- TypeLib/runtime: identificados e hashes consistentes.
- Classe designer: identificada no binário, ausente no Registro consultado.
- Registro COM: pendente de resultado.
- Build VB6: BLOQUEADO.
- Original e banco: preservados.
