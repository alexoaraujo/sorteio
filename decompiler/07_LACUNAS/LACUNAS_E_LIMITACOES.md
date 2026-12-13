# Lacunas e limitações da primeira passagem

## Bloqueios técnicos

1. Não foi encontrado código-fonte VB6 (`.vbp`, `.frm`, `.bas`, `.cls`).
2. `Sorteio.exe` e os EXEs utilitários são VB6 nativo sem símbolos; `objdump` fornece desmontagem x86, não decompilação VB6 de alto nível.
3. Não há Ghidra, IDA, VB Decompiler ou ferramenta equivalente instalada nesta sessão.
4. Não há banco SQL Server, backup MDF/LDF, scripts, schema ou definições de stored procedures.
5. Os dumps de metadados são apenas cabeçalhos; os exports `.123` agora incluem designer e listagens x86 dos métodos públicos dos dois OCXs. Os blobs `.ctx` são recursos OLE binários, não fonte VB6. A tradução semântica completa ainda não foi concluída.
6. Não foi possível executar os binários no Windows; nenhum EXE/DLL/OCX foi executado.

## Não comprovado

- Algoritmo RNG, semente, gerador, intervalo e distribuição.
- Política de números repetidos e critério de parada.
- Exata semântica de `SortearTodasBolas` e relação de chamada com `SortearBola`.
- Implementação e transação de `dbo.sp_BolaSorteada`.
- Definições das procedures `sp_SORTEIO`, `sp_NovaRodada`, `sp_Provaveis` etc.
- Tipos e convenção ByVal/ByRef de parâmetros/retornos ActiveX; nomes de propriedades associados a todos os slots COM/vtable.
- Comentários originais, nomes de variáveis locais e semântica dos eventos privados `UserControl_UnknownEvent_*`.
- Estrutura original `.vbp` e relações de projeto.

## Segurança e publicação

- Foram encontradas strings de conexão e valores de configuração potencialmente sensíveis nos binários. Não foram copiados para os relatórios.
- O pacote inclui DLLs/OCXs redistribuíveis de terceiros e instaladores. Os binários originais não foram publicados nesta branch; a publicação de redistribuíveis exige confirmar licença e autorização.
- A branch `decompiler` foi criada em `alexoaraujo/sorteio`, a partir de `main`. Foram publicados artefatos textuais de análise, não executáveis, bibliotecas ou credenciais.


## Atualização após segunda passagem

- O algoritmo de embaralhamento de `Proc_15_20_4BC830` está recuperado como Fisher–Yates descendente sobre 1..90.
- O consumidor `Proc_15_38_4D0750` e o binder ADO `Proc_11_0_49EF10` foram ligados por callsite x86.
- A procedure executada no caminho confirmado é `sp_SORTEIO`; `sp_BolaSorteada` permanece referência binária sem binder identificado.
- Os sete parâmetros ADO foram mapeados (3 Input, 4 Output), e o copyback dos quatro Outputs está confirmado.
- 25 métodos/acessores públicos dos controles próprios têm desmontagem x86 por faixa completa.
- `ctrlPainel.Bola`/`ZeraPainel` e `ctrlCartela15.Inicializa`/`TrocaCores`/`NumerosCartela`/`Sorteado` têm comportamento parcial reconstruído em `03_PSEUDOCODIGO/CONTROLES_ACTIVEX.md`; mapeamento completo de slots COM, chamadores e validação em runtime continuam pendentes.
- Ghidra ainda não foi executado; a tradução de assembly para pseudocódigo de alto nível, o corpo T-SQL e testes dinâmicos continuam pendentes.
