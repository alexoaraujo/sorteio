# AUD-370 — Reconstrução estática da inicialização e embaralhamento de matBolasSorteadas

**Data:** 2026-12-29  
**Fonte:** `frmSorteioRandomico.frm`, desassemblado do binário de referência  
**Rotina:** `Proc_15_20_4BC830`  
**Escopo:** construção do vetor de bolas e algoritmo de embaralhamento; análise estática.

## 1. Identidade e membros

A rotina começa em `004BC830`. Seu bloco de tratamento de erro registra as strings `SortearTodasBolas` e `frmSorteioRandomico` em `004BCB80–004BCBA4`, evidência nominal forte para a finalidade da rotina.

Os metadados do formulário registram:

- `matBolasSorteadas`: string nominal no índice `0x24`, descritor de membro no índice `0x25`, cujo endereço é `[ebx+0x84]` (`004D8585–004D85EB`).
- `QtBolaSorteada`: string nominal no índice `0x26`, descritor de membro em `+0x9C`, índice `0x27` (`004D85F4–004D864B`).
- `NBolaAtual`: string nominal no índice `0x28`, descritor de membro em `+0xA0`, índice `0x29` (`004D8654–004D86AB`).

**Distinção estrutural:** a rotina lê o ponteiro de dados do vetor em `[arg_8+0x90]`; o membro nomeado `matBolasSorteadas` está em `+0x84`. A evidência disponível não autoriza reduzir o descriptor/membro em `+0x84) ao ponteiro interno em `+0x90`, nem tipar completamente a estrutura de runtime VB6.

## 2. Inicialização dos 90 elementos

Em `004BC88B–004BC93E`:

1. O limite superior é inicializado com `0x5A` (90) em `004BC88B`.
2. O índice local começa em 1 (`004BC89D`).
3. O loop avança de um em um (`004BC8A5–004BC8B6`) até ultrapassar 90 (`004BC8BA–004BC8C5`).
4. O índice é convertido para string por `__vbaStrI2` (`004BC8F9–004BC909`).
5. O ponteiro de dados é lido de `[arg_8+0x90]`; o endereço do slot é calculado como base + índice * 4 (`004BC911–004BC920`).
6. `__vbaStrCopy` grava a string do índice no elemento (`004BC923`).

Isso comprova a inicialização de posições indexadas de 1 a 90 com as representações textuais de seus próprios números. O layout é compatível com slots de string de 4 bytes, mas não tipamos a estrutura subjacente além das operações observadas.

## 3. Embaralhamento

A rotina chama `rtcRandomize` em `004BC953–004BC960`. Em seguida, executa um loop descendente:

- `004BC96D–004BC985`: inicializa os limites e o índice em 90.
- `004BC987–004BC99C`: decrementa o índice até abaixo de 1.
- `004BC9C6`: chama `rtcRandomNext`.
- `004BC9CC–004BCA1A`: converte o valor aleatório em ponto flutuante, multiplica pelo índice corrente, aplica `__vbaFPFix`, soma a constante em `004090DC` e converte o resultado para inteiro de 16 bits.
- `004BCA59–004BCA72`: lê o elemento no índice corrente e converte sua string para inteiro de 16 bits, guardando-o em `var_28`.
- `004BCAD3–004BCAE2`: lê o elemento do índice aleatório.
- `004BCAE5–004BCAF7`: grava esse elemento no slot do índice corrente.
- `004BCB2F–004BCB59`: converte o valor temporariamente salvo para string e grava-o no slot do índice aleatório.

A sequência é um embaralhamento in-place por trocas, percorrendo os índices em ordem decrescente. O padrão é compatível com Fisher–Yates. A fórmula exata de mapeamento do valor de `rtcRandomNext` para o índice depende do valor binário da constante em `004090DC` e das semânticas VB6 de `rtcRandomNext`, `__vbaFPFix` e conversão; não fixamos aqui a distribuição nem a uniformidade estatística sem validar esses detalhes.

## 4. Ligação ao fluxo de sorteio

No frame `004D0750`:

- `004D082D–004D0844`: incrementa `QtBolaSorteada` como inteiro de 16 bits.
- `004D085B–004D089E`: usa o contador como índice e calcula o endereço do elemento no vetor por meio de `[arg_8+0x90]`.
- `004D08A4–004D08C0`: prepara e chama `004ADD10` com o elemento.
- `004D08C5–004D08E5`: move o resultado Variant/String e atualiza `NBolaAtual` via `__vbaStrCopy`.

A cadeia agora sustentada por evidência estática é:

`SortearTodasBolas`: inicializa `1..90` → embaralha o vetor em memória → frame de sorteio incrementa `QtBolaSorteada` → consulta o próximo slot → atualiza `NBolaAtual` → binder ADO encaminha o valor como `BolaSorteada`.

## 5. Consequências para a reconstrução C# e Python

A reconstrução pode agora implementar a lógica observada em uma unidade isolada e testável:

- vetor com 90 entradas textuais inicialmente equivalentes a `"1"` até `"90"`;
- embaralhamento descendente por trocas, sem reposição;
- contador de sorteio separado da bola atual;
- avanço do contador antes da leitura do slot, conforme `004D082D–004D089E`;
- valor atual preservado como string até a conversão específica do binder.

Não usar `Random.Shared.Shuffle`, `random.shuffle` ou Fisher–Yates padrão como equivalência automática sem reproduzir o intervalo, arredondamento, estado de RNG e compatibilidade da rotina VB6. A implementação deve separar a lógica estrutural confirmada do adaptador de RNG legado ainda não totalmente caracterizado. Testes determinísticos devem injetar uma sequência de índices aleatórios e validar permutação, ausência de duplicatas/perdas e ordem de acesso. A primeira implementação estrutural foi adicionada à branch em `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyBallSequence.cs` e `reconstruction/sorteio_python/src/sorteio_frame_4d0750/ball_sequence.py`; os testes Python estão em `tests/test_ball_sequence.py`, e o self-test C# foi ampliado. Os seletores são injetados, não representam o RNG VB6.

## 6. Estado da implementação e validação\n\nOs fontes e testes foram publicados na branch de auditoria. A tentativa de sincronizar os dois arquivos novos para o staging remoto terminou em timeout; a execução Python subsequente não encontrou o módulo novo e, portanto, não constitui teste válido da implementação. O build/self-test C# após a adição também permanece pendente. Não declarar os novos testes aprovados até repetir a validação com os arquivos efetivamente presentes no staging.\n\n## 7. Limites

Não houve execução de `Sorteio.exe`, carregamento/registro de ActiveX, conexão SQL, chamada de stored procedure ou DML. A rotina foi reconstruída apenas a partir do desassemblado estático. O comportamento exato do RNG e a relação completa entre descriptor `+0x84` e dados `+0x90` permanecem sujeitos a investigação adicional.
