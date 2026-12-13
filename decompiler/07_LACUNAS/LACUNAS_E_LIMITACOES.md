# Lacunas e limitações da primeira passagem

## Bloqueios técnicos

1. Não foi encontrado código-fonte VB6 (`.vbp`, `.frm`, `.bas`, `.cls`).
2. `Sorteio.exe` e os EXEs utilitários são VB6 nativo sem símbolos; `objdump` fornece desmontagem x86, não decompilação VB6 de alto nível.
3. Não há Ghidra, IDA, VB Decompiler ou ferramenta equivalente instalada nesta sessão.
4. Não há banco SQL Server, backup MDF/LDF, scripts, schema ou definições de stored procedures.
5. O arquivo contém apenas dois dumps de metadados textuais de OCX; os corpos das rotinas não estão nesses arquivos.
6. Não foi possível executar os binários no Windows; nenhum EXE/DLL/OCX foi executado.

## Não comprovado

- Algoritmo RNG, semente, gerador, intervalo e distribuição.
- Política de números repetidos e critério de parada.
- Exata semântica de `SortearTodasBolas` e relação de chamada com `SortearBola`.
- Implementação e transação de `dbo.sp_BolaSorteada`.
- Definições das procedures `sp_SORTEIO`, `sp_NovaRodada`, `sp_Provaveis` etc.
- Tipos de parâmetros e retornos de métodos ActiveX.
- Comentários originais e nomes de variáveis locais não embutidos.
- Estrutura original `.vbp` e relações de projeto.

## Segurança e publicação

- Foram encontradas strings de conexão e valores de configuração potencialmente sensíveis nos binários. Não foram copiados para os relatórios.
- O pacote inclui DLLs/OCXs redistribuíveis de terceiros e instaladores. Os binários originais não foram publicados nesta branch; a publicação de redistribuíveis exige confirmar licença e autorização.
- A branch `decompiler` foi criada em `alexoaraujo/sorteio`, a partir de `main`. Foram publicados artefatos textuais de análise, não executáveis, bibliotecas ou credenciais.
