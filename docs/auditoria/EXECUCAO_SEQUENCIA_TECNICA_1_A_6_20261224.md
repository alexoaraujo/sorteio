
## 16. Diagnóstico conclusivo do Data Environment e nova tentativa de build — 24/12/2026

### 16.1 Correção de interpretação COM

Os GUIDs das linhas `Object=` do VBP identificam TypeLibs (bibliotecas de tipos), não CLSIDs de coclasses. A consulta inicial desses GUIDs sob `HKCR\\CLSID` foi, portanto, uma verificação no ramo incorreto. A consulta correta à visão Registry32 confirmou que os oito TypeLibs ActiveX estão registrados, que suas entradas `InprocServer32`/coclasses correspondentes existem e que os caminhos registrados apontam para arquivos existentes com hashes iguais aos OCX copiados para staging. Esta correção substitui a hipótese anterior de que os oito controles não estariam registrados.

### 16.2 Referências recuperadas e staging

Foi comparado o VBP de validação com `decompiler\\02_CODIGO_RECUPERADO\\Project.vbp`. O descritor recuperado contém a referência `DERuntime` com TypeLib `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}`, versão `1.0`, e os oito `Object=` com GUIDs/versões válidos. A cópia de staging foi atualizada para usar essa referência e os oito registros canônicos. Foram criados backups `Project.vbp.pre_deruntime_fix.bak` e `Project.vbp.pre_ocx_fix.bak`.

Os oito OCX foram copiados para o diretório de staging a partir de `decompiler\\sorteio_original`. Quatro cópias independentes do workspace apresentaram hash idêntico por componente. Não foram sobrescritos os controles originais nem o executável legado.

### 16.3 Evidência do bloqueio real

Após a correção das referências e a disponibilização dos OCX no diretório do projeto, o VB6 gerou `envJogoBingo.log` com o diagnóstico:

- `Class {C0E45035-5775-11D0-B388-00A0C9055D8E} of control envJogoBingo was not a loaded control class.`
- `envJogoBingo.dsr` não pôde ser carregado.

A consulta Registry32 confirmou:
- TypeLib Data Environment `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}` presente.
- Coclass de runtime `{3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}` presente, apontando para `MSDERUN.DLL` cuja versão/hash coincidem com a cópia do workspace.
- CLSID de designer `{C0E45035-5775-11D0-B388-00A0C9055D8E}` ausente na visão de 32 bits.

Foi encontrada `MSDE.DLL` em `Common Files\\Designer`, versão `6.00.3005`, metadados Microsoft Corporation, 509.440 bytes, SHA-256 `2BECFA27E398DB7A31E7664909F830A387DD4851ED71661CC6973D43768E74CC`. A inspeção estática encontrou strings `DllRegisterServer`, `DllUnregisterServer`, `C0E45035` e `Data Environment`, o que a torna candidata ao componente de design-time. A assinatura Authenticode consta como `NotSigned`; isso não prova adulteração, mas exige validação de procedência antes de instalar/registrar.

### 16.4 Limite de privilégios e resultado de compilação

A conta Windows da sessão remota não pertence ao grupo local Administrators. Uma tentativa de registro não elevada de `MSDE.DLL` com o registrador x86 terminou com código 5 (acesso negado), sem criar a chave do designer em HKCU. Não foi executado registro elevado nem alteração global do Registro. Tentativas não elevadas com os OCX também não criaram novas chaves correspondentes em HKCU.

Após as correções em staging, `VB6.EXE /make` continuou retornando código 1; não foi produzido `Sorteio.exe`. Uma nova execução iniciada pelo fluxo de elevação também retornou código 1, sem artefato executável. O build permanece **BLOCKED**. A causa diretamente documentada pelo log é a classe de designer Data Environment não carregada; a origem oficial/compatibilidade de `MSDE.DLL` e o registro design-time ainda precisam ser validados.

### 16.5 Integridade e próxima ação

- `C:\\loto\\Sorteio.exe` e demais arquivos originais não foram modificados.
- Nenhuma DLL foi registrada globalmente; nenhum instalador foi executado.
- Alterações limitadas ao VBP e às cópias OCX do diretório de staging, com backups do VBP.
- Nenhuma conexão SQL foi aberta e nenhum banco foi alterado.
- Próxima ação: localizar/validar a mídia oficial compatível do Data Environment Designer para VB6, confirmar a procedência de `MSDE.DLL` e executar a instalação/registro sob conta administrativa autorizada; depois repetir o build em staging e examinar o próximo erro do compilador.

**Conclusão:** a dependência de runtime `DERuntime` e os TypeLibs dos OCX estão identificados; o bloqueio remanescente está no CLSID do Data Environment Designer. Não há compilação aprovada nem equivalência funcional demonstrada.