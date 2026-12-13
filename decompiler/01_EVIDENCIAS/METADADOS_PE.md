# Metadados PE e tecnologia identificada

## `Sorteio/Sorteio.exe`

- Formato: PE32, Intel 386 (x86), aplicação GUI Windows.
- Base de imagem: `0x00400000`.
- Entry point: RVA `0x0000CC20` (VA `0x0040CC20`).
- Timestamp PE: 2004-06-02 15:49:08 (campo Time/Date do PE; pode não representar a data real de build).
- Versão de arquivo/produto recuperada do recurso VS_VERSION_INFO: `2.04`.
- Import principal identificado: `MSVBVM60.DLL`.
- Símbolos nativos: stripped; nomes de função e símbolos de depuração não estão disponíveis no PE.
- Indicadores: runtime VB6 e chamadas `__vba*`; forte evidência de Visual Basic 6 compilado para código nativo.

## `Utilitarios/AlteraConfig.exe`

- Formato: PE32, Intel 386 (x86), aplicação GUI Windows.
- Base de imagem: `0x00400000`.
- Entry point: RVA `0x00001D68` (VA `0x00401D68`).
- Timestamp PE: 2004-06-02 18:32:49.
- Versão de arquivo/produto: `1.04`.
- Import principal identificado: `MSVBVM60.DLL`.
- Strings identificam o formulário `frmConfigura`, eventos `cmdOk_Click` e `Form_Load`, rotina `RecuperaRegistro`, leitura de `META.INI` e chaves `[Nm_Server]`, `[Nm_Database]`, `[User]`, `[Password]`.
- O utilitário usa uma cadeia de conexão SQL Server construída a partir de valores de configuração. Host, usuário e quaisquer valores de credencial foram redigidos neste relatório.

## `Sorteio/ctrlCartela15.ocx`

- Formato: PE32 DLL, Intel 386 (x86).
- Base de imagem: `0x11000000`.
- Entry point: RVA `0x00001344` (VA `0x11001344`).
- Timestamp PE: 2004-06-02 15:07:28.
- Import principal: `MSVBVM60.DLL`.
- Compilação nativa confirmada pelo arquivo de metadados `ctrlCartela15.txt`.
- Endereços dos métodos no dump estão no intervalo `0x1100....`, coerente com a base de imagem.

## `Sorteio/ctrlPainel.ocx`

- Formato: PE32 DLL, Intel 386 (x86).
- Base de imagem: `0x11000000`.
- Entry point: RVA `0x000011FC` (VA `0x110011FC`).
- Timestamp PE: 2001-08-24 19:11:41.
- Import principal: `MSVBVM60.DLL`.
- Compilação nativa confirmada pelo arquivo `ctrlPainel.txt`.

## Limites da descompilação nesta execução

Os executáveis principais são VB6 nativo e estão sem símbolos. A ferramenta disponível nesta sessão foi GNU `objdump`/`strings`, não Ghidra/IDA/VB Decompiler. Assim, foram produzidos metadados PE, strings, imports, exports e desmontagem x86; não foi obtido um decompilado C/VB completo. Os nomes de rotinas e identificadores embutidos são evidência, mas não equivalem ao corpo-fonte original.
